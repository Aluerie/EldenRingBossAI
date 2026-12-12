"""Extract what is needed to read an enemy's AI: decompiled Lua scripts, attack data and animation timelines.

Usage: uv run python -m bossai c2130
Writes bossai/out/c2130-Margit-and-Morgott/, and the generated reference part of its README.md. "common" instead of
an id writes bossai/out/common/: the shared scripts every enemy's script calls into. If a character has no animations
of its own, they come from the model its BehaviorParam rows belong to, or from --anim. Paths to the game and tools are
in gamedata/paths.py.
"""

import csv
import json
import re
import subprocess
import sys
import tempfile
from collections import defaultdict
from dataclasses import dataclass
from functools import cache
from pathlib import Path

import click

from bossai import reference
from gamedata.archives import open_bnd
from gamedata.emevd import calls, decode
from gamedata.msb import placements
from gamedata.names import chr_folder, chr_name
from gamedata.params import enum, names, param
from gamedata.paths import CHR, LUA_DECOMPILER, SCRIPTS
from gamedata.tae import read_tae

OUT = Path(__file__).parent / "out"
# The website's chart data: cXXXX.json written by hand, cXXXX.names.json by this command.
CHARTS = Path(__file__).parent.parent / "docs" / "assets" / "bossai"
# Animation ids are group * 1000000 + number: a SpEffect's animIdOffset swaps a whole group in.
GROUP = 1000000
# SpEffects that almost every animation adds; they only clutter the timeline.
NOISE = {31, 5980, 6090, 6097, 18740}
# TAE event types.
JUMP, HIT, BULLET, SPFX = 0, 1, 2, (66, 67)
# TAE RequestMsgMapList: an event message that map events wait for with "IF Character Has Event Message".
MESSAGE = 231
# TAE JumpTable ids worth showing. PARRY is the moment a parry catches the attack.
PARRY, COMBO = 5, 23
# Damage types: AtkParam's fields and how the game calls them.
DAMAGE = {"atkPhys": "physical", "atkMag": "magic", "atkFire": "fire", "atkThun": "lightning", "atkDark": "holy"}


@dataclass
class Move:
    """One BehaviorParam row: what a hit or bullet event with its judge id does."""

    judge: int
    row: int
    kind: str  # attack, bullet or speffect
    attacks: list  # the AtkParam rows that deal its damage: one for a hit, one or more for a bullet that splits
    name: str

    @property
    def first(self):
        return self.attacks[0] if self.attacks else None

    @property
    def hurts(self):
        return any(hurts(a) for a in self.attacks)


def clean_name(text):
    """'Sword + Spear' from the row name '[Morgott] Sword + Spear'; an unnamed row is only the tag."""
    return re.sub(r"^\[[^\]]*\]\s*", "", text or "").strip()


def hurts(a):
    """Whether an attack deals damage to the player (a zero-damage one only shoves or starts a grab)."""
    return bool(a["opposeTarget"] and (any(a[k] for k in DAMAGE) or a["throwFlag"]))


def npc_rows(chr_num):
    """Return the NpcParam ids for a character: rows whose id starts with its number."""
    return sorted(i for i in param("NpcParam") if i // 10000 == chr_num)


def decompile(chr_num, npcs, placed, out):
    """Decompile every battle and logic script the character's NPC rows and placements use. Return the script ids
    and the (battle, logic) pairs the think rows name."""
    # Map events can switch an enemy to a think row no NpcParam row names, so take every think row that starts with
    # the character's number too, and the ones the maps give.
    rows = {i for i in npcs if i // 10000 == chr_num} | {i for i in param("NpcThinkParam") if i // 10000 == chr_num}
    rows |= {t for _, _, t, _ in placed}
    # A think row names a battle script and a logic script; fetch only those.
    wanted, pairs = set(), set()
    for i in sorted(rows):
        think = param("NpcThinkParam").get(i)
        if think:
            wanted |= {(think["battleGoalID"], "battle"), (think["logicId"], "logic")}
            pairs.add((think["battleGoalID"], think["logicId"]))
    goals = {g for g, _ in wanted if g > 0}
    found = {}
    for bnd in sorted(SCRIPTS.glob("*.luabnd.dcx")):
        for name, blob in open_bnd(bnd).items():
            m = re.match(r"(\d+)_(battle|logic)\.lua$", name)
            if m and (int(m[1]), m[2]) in wanted:
                found.setdefault(name, {})[blob] = bnd.name
    with tempfile.TemporaryDirectory() as tmp:
        for name, versions in found.items():
            for n, (blob, where) in enumerate(versions.items()):
                stem = name.removesuffix(".lua") + (f"_v{n + 1}" if len(versions) > 1 else "")
                src = Path(tmp) / f"{stem}.lua"
                src.write_bytes(blob)
                subprocess.run([LUA_DECOMPILER, src, "-o", out / f"{stem}.lua"], check=True, capture_output=True)
                print(f"{stem}.lua (from {where})")
    return sorted(goals), pairs


def write_common():
    """Decompile every shared script of aicommon.luabnd.dcx into out/common/: the helpers boss scripts call
    (Common_Battle_Activate, Approach_Act_Flex, SetCoolTime), the goals behind AddSubGoal and ai_define.lua's
    constants."""
    out = OUT / "common"
    out.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory() as tmp:
        for name, blob in sorted(open_bnd(SCRIPTS / "aicommon.luabnd.dcx").items()):
            if not name.endswith(".lua"):  # aiCommon.luagnl and .luainfo list the goals; they aren't code
                continue
            src = Path(tmp) / Path(name).name
            src.write_bytes(blob)
            subprocess.run([LUA_DECOMPILER, src, "-o", out / src.name], check=True, capture_output=True)
            print(src.name)
    print(f"Wrote {out}")


def ai_constants():
    """{name: number} of the shared constants in ai_define.lua (aicommon.luabnd.dcx), which scripts sometimes use
    as slot numbers."""
    blob = open_bnd(SCRIPTS / "aicommon.luabnd.dcx")["ai_define.lua"]
    with tempfile.TemporaryDirectory() as tmp:
        src, dec = Path(tmp) / "ai_define.lua", Path(tmp) / "ai_define.dec.lua"
        src.write_bytes(blob)
        subprocess.run([LUA_DECOMPILER, src, "-o", dec], check=True, capture_output=True)
        text = dec.read_text(encoding="utf-8", errors="replace")
    return {m[1]: int(m[2]) for m in re.finditer(r"^([A-Za-z_]\w*) = (-?\d+)\s*$", text, re.MULTILINE)}


def bullet_attacks(bullet):
    """The AtkParam rows a bullet damages you with. A bullet is often only a shell: the damage sits in the bullets it
    turns into when it lands (HitBulletID) or leaves behind as it flies (intervalCreateBulletId)."""
    bullets, atk = param("Bullet"), param("AtkParam_Npc")
    found, seen, todo = {}, set(), [bullet]
    while todo:
        i = todo.pop(0)
        if i in seen or i not in bullets:
            continue
        seen.add(i)
        b = bullets[i]
        a = atk.get(b["atkId_Bullet"])
        if a and hurts(a):
            found[b["atkId_Bullet"]] = a
        todo += [b["HitBulletID"], b["intervalCreateBulletId"]]
    return list(found.values())


def behaviors(npcs):
    """Return the character's moves, one per BehaviorParam row."""
    variations = {param("NpcParam")[i]["behaviorVariationId"] for i in npcs}
    beh, atk = param("BehaviorParam"), param("AtkParam_Npc")
    # BehaviorParam's own names only say who the row belongs to; the attack's and the bullet's say what it is.
    attack_names, bullet_names, own = names("AtkParam_Npc"), names("Bullet"), names("BehaviorParam")
    rows = []
    for var in sorted(variations):
        base = 200000000 + var * 1000
        for rid in range(base, base + 1000):
            if rid not in beh:
                continue
            ref = beh[rid]["refId"]
            kind = {0: "attack", 1: "bullet", 2: "speffect"}.get(beh[rid]["refType"], "?")
            attacks, name = [], ""
            if kind == "attack":
                attacks = [atk[ref]] if ref in atk else []
                name = clean_name(attack_names.get(ref))
            elif kind == "bullet":
                attacks = bullet_attacks(ref)
                name = clean_name(bullet_names.get(ref))
                if not name or name == "Bullet":
                    name = clean_name(attack_names.get(ref)) or name
            rows.append(Move(rid % 1000, rid, kind, attacks, name or clean_name(own.get(rid))))
    return rows


def damage(a):
    """Damage by type: "230 physical", or "170 physical + 100 holy"."""
    return " + ".join(f"{a[k]} {name}" for k, name in DAMAGE.items() if a[k]) or "0"


def distinct(values):
    """The different values joined with " / ", for a bullet that splits into several damaging ones."""
    return " / ".join(dict.fromkeys(map(str, values)))


def write_attacks(rows, out):
    """attacks.csv: one line per BehaviorParam row, with the attack's damage and how it can be defended."""
    attr = enum("ATKPARAM_ATKATTR_TYPE")
    head = "judge behavior kind name damage type stamina poise stagger blockable grab hits speffects note"
    with open(out / "attacks.csv", "w", newline="", encoding="utf-8") as f:
        w = csv.writer(f, lineterminator="\n")
        w.writerow(head.split())
        for m in rows:
            if not m.attacks:
                note = "SpEffect" if m.kind == "speffect" else "deals no damage: only a visual or a carrier"
                w.writerow([m.judge, m.row, m.kind, m.name, *[""] * 9, note])
                continue

            def each(what, attacks=m.attacks):
                return distinct(what(a) for a in attacks)

            def target(a):
                return "player" if a["opposeTarget"] else ("allies/objects only" if a["friendlyTarget"] else "nobody")

            speffects = {a[f"spEffectId{i}"] for a in m.attacks for i in range(5)}
            w.writerow([
                m.judge,
                m.row,
                m.kind,
                m.name,
                each(damage),
                each(lambda a: attr.get(a["atkAttribute"], a["atkAttribute"])),
                each(lambda a: a["atkStam"]),
                each(lambda a: f"{a['atkSuperArmor']:g}"),
                each(lambda a: a["dmgLevel"]),
                each(lambda a: "no" if a["disableGuard"] else "yes"),
                each(lambda a: {1: "grab start", 2: "grab hit"}.get(a["throwFlag"], "")),
                each(target),
                " ".join(str(i) for i in sorted(speffects) if i > 0),
                "",
            ])


def anim_label(aid):
    """a3007 for group a000, a001_3007 for the animations a SpEffect's animIdOffset swaps in."""
    return f"a{aid}" if aid < GROUP else f"a{aid // GROUP:03d}_{aid % GROUP}"


def moves_by_group(rows, npcs):
    """{animation group: {judge id: Move}}. Rows that start with an animIdOffset SpEffect play that group, so their
    behavior variation names its hits. Key None holds every variation, for groups no row starts in."""
    offsets = param("SpEffectParam")
    group_vars = defaultdict(set)
    for npc, ids in starting_speffects(npcs).items():
        offset = max((offsets[i]["animIdOffset"] for i in ids if i in offsets), default=-1)
        group_vars[max(offset, 0) // GROUP].add(param("NpcParam")[npc]["behaviorVariationId"])
    out = {None: {m.judge: m for m in rows}}
    for group, variations in group_vars.items():
        out[group] = out[None] | {m.judge: m for m in rows if (m.row - 200000000) // 1000 in variations}
    return out


@cache
def state_speffects():
    """{state info: [SpEffect ids]}: which SpEffects put a character in a state. An attack event's StateInfo makes it
    count only in that state, which is how one animation deals different damage in each phase."""
    out = defaultdict(list)
    for i, row in param("SpEffectParam").items():
        if row["stateInfo"] > 0:
            out[row["stateInfo"]].append(i)
    return out


def state_note(state, own):
    """ "  (only with SpEffect 16204)" for an attack event that needs a state: the SpEffects that give it, the
    character's own (`own`) if it has any."""
    if state <= 0:
        return ""
    ids = state_speffects().get(state, [])
    ids = [i for i in ids if i in own] or ids[:4]
    return f"  (only with SpEffect {'/'.join(map(str, ids))})" if ids else f"  (only in state {state})"


def events_of(anims, aid):
    """The animation's events; one that imports another's events has none of its own."""
    anim = anims[aid]
    return anim.events or (anims[anim.imported_from].events if anim.imported_from in anims else [])


def jumps(events, table):
    """[(start, end)] of one JumpTable id."""
    return [(e.start, e.end) for e in events if e.type == JUMP and e.args.get("JumpTableID") == table]


def is_attack(aid):
    return 3000 <= aid % GROUP < 100000


def write_timeline(anims, rows, npcs, scripts_text, out):
    """timeline.txt: per animation, its hitboxes, bullets, parry windows and SpEffects with timings."""
    groups = moves_by_group(rows, npcs)
    sp_names = names("SpEffectParam")
    used = {int(n) for n in re.findall(r"\b(\d{4,5})\b", scripts_text)}
    own = {i for row in starting_speffects(npcs).values() for i in row}
    own |= {e.args["SpEffectID"] for anim in anims.values() for e in anim.events if e.type in SPFX}
    lines = [
        "Times are seconds into the animation. * = the AI scripts mention this animation id.",
        "a001_3007 is animation 3007 of group a001: a SpEffect with animIdOffset 1000000 swaps a whole group in",
        "(e.g. a later phase), and the scripts then name the same numbers.",
        "PARRY: a parry catches the attack. CANCEL: from here his next queued attack can start.",
        "",
    ]
    for aid in sorted(anims):
        if not is_attack(aid):
            continue
        anim, events = anims[aid], events_of(anims, aid)
        length = max((e.end for e in events if e.end < 1000), default=0)
        mark = "*" if aid % GROUP in used else " "
        imported = f"  (events imported from {anim_label(anim.imported_from)})" if anim.imported_from else ""
        lines.append(f"{mark} {anim_label(aid)}  ~{length:.2f}s{imported}")
        by_judge = groups.get(aid // GROUP, groups[None])
        for e in events:
            span = f"{e.start:6.2f}-{min(e.end, 99):5.2f}"
            if e.type in (HIT, BULLET):
                judge = e.args["BehaviorJudgeID"]
                m = by_judge.get(judge)
                what = "HIT" if e.type == HIT else "BULLET"
                deals = distinct(map(damage, m.attacks)) if m and m.attacks else "no damage"
                note = state_note(e.args.get("StateInfo", 0), own)
                lines.append(f"    {span} {what} j{judge} {m.name if m else '?'}: {deals}{note}")
            elif e.type == JUMP and e.args.get("JumpTableID") in (PARRY, COMBO):
                lines.append(f"    {span} {'PARRY' if e.args['JumpTableID'] == PARRY else 'CANCEL'}")
            elif e.type == MESSAGE:
                lines.append(f"    {span} MSG {e.args['EzStateRequestID']} (event message: see events.txt)")
            elif e.type in SPFX and e.args.get("SpEffectID") not in NOISE:
                sid = e.args["SpEffectID"]
                lines.append(f"    {span} SPFX {sid} {sp_names.get(sid, '')}".rstrip())
    missing = sorted(n for n in used if 3000 <= n < 4000 and n not in {a % GROUP for a in anims})
    if missing:
        lines += [
            "",
            "Animation ids in the AI scripts that this character does not have: " + " ".join(map(str, missing)),
        ]
    (out / "timeline.txt").write_text("\n".join(lines) + "\n", encoding="utf-8", newline="\n")


def attack_hits(anims, aid, groups):
    """[(event, Move)] for the hits and bullets of an animation that can hurt the player."""
    by_judge = groups.get(aid // GROUP, groups[None])
    found = [(e, by_judge.get(e.args.get("BehaviorJudgeID"))) for e in events_of(anims, aid) if e.type in (HIT, BULLET)]
    return [(e, m) for e, m in found if m and m.hurts]


def write_names(anims, rows, npcs, chr_id):
    """docs/assets/bossai/cXXXX.names.json: {animation label: what the game files call its hits}, for the chart
    cards' hover text on animation ids."""
    groups = moves_by_group(rows, npcs)
    out = {}
    for aid in sorted(anims):
        hits = [m.name for _, m in attack_hits(anims, aid, groups) if m.name] if is_attack(aid) else []
        if hits:
            out[anim_label(aid)] = " · ".join(dict.fromkeys(hits))
    path = CHARTS / f"{chr_id}.names.json"
    path.write_bytes((json.dumps(out, indent=1, ensure_ascii=False) + "\n").encode("utf-8"))


def parried(hits, windows):
    """Indexes of the hits a parry can catch. Parry windows are events of their own, so each goes to the physical
    hit that is out at that moment or comes next; failing that, the one that ended last before it."""
    out = set()
    for start, end in windows:
        near = [
            (max(e.start - end, start - e.end, 0), abs(e.start - start), i)
            for i, (e, m) in enumerate(hits)
            if e.type == HIT and any(a["atkPhys"] for a in m.attacks)
        ]
        if near:
            best = min(near)
            # Both phases' versions of one hit share the window.
            out |= {i for gap, off, i in near if (gap, off) == best[:2] and best[0] <= 0.3}
    return out


def write_hits(anims, rows, npcs, chr_id):
    """docs/assets/bossai/cXXXX.hits.json: {animation label: [[start s, end s, marks], ...]}, when each hitbox is
    out, for the timing strips on the chart cards. Marks: p a parry catches it, n can't be blocked, g grab,
    b a projectile or an explosion it leaves. The versions of a hit for each phase count once."""
    groups = moves_by_group(rows, npcs)
    out = {}
    for aid in sorted(anims):
        if not is_attack(aid):
            continue
        hits = attack_hits(anims, aid, groups)
        caught = parried(hits, jumps(events_of(anims, aid), PARRY))
        strip = {}
        for i, (e, m) in enumerate(hits):
            marks = "p" if i in caught else ""
            marks += "n" if any(a["disableGuard"] for a in m.attacks if hurts(a)) else ""
            marks += "g" if any(a["throwFlag"] for a in m.attacks) else ""
            marks += "b" if e.type == BULLET else ""
            at = (round(e.start, 2), round(min(e.end, e.start + 5), 2))
            strip[at] = "".join(sorted(set(strip.get(at, "") + marks)))
        if strip:
            out[anim_label(aid)] = [[*at, marks] for at, marks in strip.items()]
    # One line per animation, so a change shows up as one line in a diff.
    lines = [f" {json.dumps(k)}: {json.dumps(v, separators=(',', ':'))}" for k, v in out.items()]
    path = CHARTS / f"{chr_id}.hits.json"
    path.write_bytes(("{\n" + ",\n".join(lines) + "\n}\n").encode("utf-8"))


def write_combos(combos, chr_id):
    """docs/assets/bossai/cXXXX.combos.json: {battle script id: {act function: {animation: check}}}, the range and
    angle checks that keep each act's combo going, for the chart cards (a chart's "scripts" says which script
    its cards come from)."""
    path = CHARTS / f"{chr_id}.combos.json"
    path.write_bytes((json.dumps(combos, indent=1, ensure_ascii=False) + "\n").encode("utf-8"))


def starting_speffects(npcs):
    """{NpcParam id: [SpEffect ids]}: the SpEffects each row gives the character from the start."""
    rows = param("NpcParam")
    return {i: [v for k, v in rows[i].items() if re.fullmatch(r"spEffectID\d+", k) and v > 0] for i in npcs}


def map_events(entities):
    """{(map, event, template, params): [(name, args)]}: every map event run that names one of the entities. A run
    of a common_func template is keyed by the map and event that started it, plus the template's id."""
    runs = {}
    for c in calls():
        key = (c.map, c.origin, c.event, c.params) if c.origin is not None else (c.map, c.event, None, c.params)
        runs.setdefault(key, []).append(decode(c.instruction))
    return {
        k: v
        for k, v in runs.items()
        if any(x in entities for _, args in v for name, x in args.items() if "Entity" in name and isinstance(x, int))
    }


def entity_thinks(placed):
    """{entity: {think row}}: per placed enemy, every think row it runs: the one the map gives it and the ones its
    map events switch it to (Set Character AI ID)."""
    runs = {}
    for _, entity, think, _ in placed:
        if entity:
            runs.setdefault(entity, set()).add(think)
    for steps in map_events(set(runs)).values():
        for name, args in steps:
            if name == "Set Character AI ID" and args.get("Entity ID") in runs:
                runs[args["Entity ID"]].add(args["AI ID"])
    return runs


def ai_runs(runs):
    """[{(battle, logic)}]: per placed enemy, the script pairs of its think rows. One enemy's scripts share its
    AI's slots."""
    thinks = param("NpcThinkParam")
    return [{(thinks[t]["battleGoalID"], thinks[t]["logicId"]) for t in rows if t in thinks} for rows in runs.values()]


def hit_radii(placed, runs, npcs):
    """{battle script id: {radius}}: the collision radius of the enemies that run each battle script, which
    ai:GetMapHitRadius(TARGET_SELF) reads (NpcParam hitRadius). A script no placed enemy
    runs gets the radii of all the character's rows, under the key None."""
    thinks, rows = param("NpcThinkParam"), param("NpcParam")

    def radius(npc):
        return round(rows[npc]["hitRadius"], 2)

    out = {None: {radius(i) for i in npcs if i in rows}}
    for _, entity, think, npc in placed:
        if npc not in rows:
            continue
        for t in runs.get(entity) or {think}:
            if t in thinks:
                out.setdefault(thinks[t]["battleGoalID"], set()).add(radius(npc))
    return out


def stats(npcs):
    """Lines with each NpcParam row's HP, poise, damage and collision radius. The area's difficulty is a starting
    SpEffect that multiplies HP, damage and poise (7110 for Leyndell), so those are given multiplied."""
    npc_param, effects = param("NpcParam"), param("SpEffectParam")
    lines = ["Stats (NpcParam, multiplied by his starting SpEffects):"]
    for npc, ids in starting_speffects(npcs).items():
        row = npc_param[npc]
        hp, power = 1.0, 1.0
        for i in ids:
            # A conditional SpEffect (below some HP share) isn't on from the start.
            if i in effects and effects[i]["conditionHp"] <= 0:
                hp *= effects[i]["maxHpRate"]
                # Attack power, then damage: the DLC's scaling has both, the base game's only the first.
                power *= effects[i]["physicsAttackPowerRate"] * effects[i]["physicsAttackRate"]
        lines.append(
            f"  {npc}: HP {row['hp'] * hp:.0f} ({row['hp']} ×{hp:.4g}), damage ×{power:.4g}, "
            f"poise {row['superArmorDurability']:g}, radius {row['hitRadius']:g} m"
        )
    return lines


def write_events(npcs, entities, out):
    """events.txt: the SpEffects the character starts with, then every map event that names it, decoded. Map events
    do what the AI scripts can't see: HP thresholds, SpEffect swaps, AI swaps, leashes, health bars."""
    sp_names = names("SpEffectParam")

    def sp(i):
        return f"{i} {sp_names.get(i, '')}".rstrip()

    def value(name, v):
        if isinstance(v, float):
            return f"{v:g}"
        if "Entity" in name and v in entities:
            return f"{v} (him)"
        if "SpEffect" in name and v > 0:
            return sp(v)
        return str(v)

    lines = [*stats(npcs), "", "Starting SpEffects (NpcParam spEffectID0-31):"]
    for npc, ids in starting_speffects(npcs).items():
        lines += [f"  {npc}:"] + [f"    {sp(i)}" for i in ids]
    lines += [
        "",
        "Map events that name him (entity " + ", ".join(map(str, sorted(entities))) + "), as they run.",
        "IF lines add to a condition group (negative: OR, positive: AND, 0: the event waits for it).",
        "Runs of shared common_func templates come after the map's own events.",
    ]
    found = map_events(entities)
    # A template runs once per enemy it is given: print it once, with every start listed above it.
    by_template = {}
    for map_name, event, template, params in found:
        if template:
            by_template.setdefault(template, []).append((map_name, event, params))
    for map_name, event, template, params in sorted(found, key=lambda k: (k[2] is not None, k[2] or 0, k[:2])):
        if template:
            starts = by_template.pop(template, None)
            if starts is None:
                continue
            lines += ["", f"== common_func template {template}, started by:"]
            lines += [f"     {m} event {e}, given {' '.join(map(str, p))}" for m, e, p in sorted(starts)]
            lines.append("   as run by the first of them:")
        else:
            lines += ["", f"== {map_name} event {event}"]
        for n, (name, args) in enumerate(found[map_name, event, template, params]):
            lines.append(f"  {n:3}  {name}  " + "; ".join(f"{k}: {value(k, v)}" for k, v in args.items()))
    (out / "events.txt").write_text("\n".join(lines) + "\n", encoding="utf-8", newline="\n")


def write_speffects(anims, scripts_text, npcs, out):
    """speffects.txt: every SpEffect the scripts, animations or NpcParam rows mention, with its name."""
    ids = {int(n) for n in re.findall(r"\b(\d{4,7})\b", scripts_text)}
    ids |= {i for row in starting_speffects(npcs).values() for i in row}
    ids |= {e.args["SpEffectID"] for a in anims.values() for e in a.events if e.type in SPFX}
    rows = param("SpEffectParam")
    sp_names = names("SpEffectParam")
    lines = [f"{i}\t{sp_names.get(i, '')}".rstrip() for i in sorted(ids) if i in rows]
    (out / "speffects.txt").write_text("id\tname\n" + "\n".join(lines) + "\n", encoding="utf-8", newline="\n")


def has_animations(chr_id):
    """Whether the model's anibnd has animations of its own."""
    path = CHR / f"{chr_id}.anibnd.dcx"
    tae = open_bnd(path).get(f"{chr_id}.tae") if path.exists() else None
    return bool(tae and read_tae(tae))


def animation_source(chr_id, npcs, override):
    """Return the character id whose anibnd holds the animations: the override, the character itself, or the
    model its behavior rows belong to (behaviorVariationId 21300 is c2130)."""
    if override:
        return override
    if has_animations(chr_id):
        return chr_id
    for var in sorted({param("NpcParam")[i]["behaviorVariationId"] for i in npcs}):
        other = f"c{var // 10:04d}"
        if has_animations(other):
            return other
    sys.exit(f"No {chr_id}.anibnd.dcx; give the model whose animations it uses with --anim.")


@click.command(help="\b\n" + (__doc__ or "").replace("\n\n", "\n\n\b\n"))  # \b: keep the lines as written
@click.argument("character")
@click.option("--anim", help="Character id whose animations to read, when it differs, e.g. c2130.")
def main(character, anim):
    """Extract one character, given as its id such as c2130 or 2130, or "common" for the shared scripts."""
    if character.lower() == "common":
        write_common()
        return
    chr_id = character.lower() if character.lower().startswith("c") else f"c{character}"
    chr_num = int(chr_id[1:])
    # Which think row each placed enemy runs is set in the maps, not in NpcParam; scripts can branch on it.
    placed = placements(chr_num)
    # Its own rows, and the rows its placed enemies use when they are another number's.
    npcs = sorted(set(npc_rows(chr_num)) | {npc for _, _, _, npc in placed})
    if not npcs:
        sys.exit(f"No NpcParam rows for {chr_id}.")
    out = OUT / chr_folder(chr_id)
    out.mkdir(parents=True, exist_ok=True)
    npc_names = names("NpcParam")
    print("NPC rows:", ", ".join(f"{i} {npc_names.get(i, '')}".strip() for i in npcs))
    for map_name, entity, think, npc in placed:
        print(f"  {map_name}: entity {entity}, NpcParam {npc} {npc_names.get(npc, '')}, think row {think}")
    goals, pairs = decompile(chr_num, npcs, placed, out)
    print("AI scripts:", ", ".join(map(str, goals)))
    scripts_text = "\n".join(p.read_text(encoding="utf-8", errors="replace") for p in out.glob("*.lua"))

    anim_id = animation_source(chr_id, npcs, anim)
    if anim_id != chr_id:
        print(f"Animations from {anim_id}.anibnd.dcx")
    anims = read_tae(open_bnd(CHR / f"{anim_id}.anibnd.dcx")[f"{anim_id}.tae"])
    rows = behaviors(npcs)
    write_attacks(rows, out)
    write_timeline(anims, rows, npcs, scripts_text, out)
    write_names(anims, rows, npcs, chr_id)
    write_hits(anims, rows, npcs, chr_id)
    write_speffects(anims, scripts_text, npcs, out)
    write_events(npcs, {entity for _, entity, _, _ in placed} - {0}, out)
    runs = entity_thinks(placed)
    radii = hit_radii(placed, runs, npcs)
    combos = reference.write(out, pairs, anims, chr_name(chr_id) or chr_id, ai_constants(), ai_runs(runs), radii)
    write_combos(combos, chr_id)
    print(f"Wrote {out}")


if __name__ == "__main__":
    main()
