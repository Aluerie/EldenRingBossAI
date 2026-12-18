"""Boss stats for the website: HP, poise, damage, defence and status resistances from NG to NG+7, alone and with
the fight's NPC summons, from NpcParam, SpEffectParam, ClearCountCorrectParam and MultiPlayCorrectionParam.

Usage: uv run python -m bossai.stats [c2130 ...]
Writes docs/assets/bossai/cXXXX.stats.json for the models given, or for every model a page's stats block names
(<div class="bossai-stats" data-chr="c2130" data-rows="21300534"></div>). assets/bossai/stats.js draws the tables;
the website's "Scaling" page explains the numbers.

How the game scales a boss (docs/Scaling.md says what has been checked):

- Area scaling: one of the row's starting SpEffects (spEffectID0-31), named "Area Scaling - Tier N". Its rates
  multiply HP, stamina, damage, defence and status resistances. HP already counts it on NG.
- NG+: the row's GameClearSpEffectID multiplies on top from NG+1, and so does ClearCountCorrectParam row N for NG+N
  (row 1 is all 1). That row's SuperArmorDamageRate scales the poise damage he takes, so poise is divided by it.
- DLC bosses also have dlcGameClearSpEffectID, applied on NG+ once the DLC has been beaten, the same on every cycle.
- Summons: the row's multiPlayCorrectionParamId names a MultiPlayCorrectionParam row, whose client1-3SpEffectId is
  the SpEffect the boss gets with 1, 2 or 3 co-op phantoms. Its saReceiveDamageRate scales poise damage taken.
  Only fights with NPC summon signs get these: the map events place them (npc_summons), and a fight's count goes
  up to its number of different NPCs.
"""

import json
import math
import re
import struct
import sys
from collections import Counter, defaultdict
from functools import cache
from pathlib import Path

import click

from gamedata.emevd import INIT_COMMON, all_events, calls, decode
from gamedata.fmg import npc_names
from gamedata.msb import maps, placements
from gamedata.names import health_bars
from gamedata.params import names, param

ROOT = Path(__file__).parent.parent
DOCS = ROOT / "docs"
CHARTS = DOCS / "assets" / "bossai"
OUT = Path(__file__).parent / "out"
CYCLES = range(8)  # NG, NG+1 ... NG+7
SUMMONS = range(4)  # alone, then 1 to 3 co-op phantoms
# (what, SpEffectParam rate, ClearCountCorrectParam rate). The DLC completion SpEffects use physicsAttackRate for
# damage rather than physicsAttackPowerRate; a SpEffect without a field counts as 1.
RATES = (
    ("hp", ("maxHpRate",), "MaxHpRate"),
    ("damage", ("physicsAttackPowerRate", "physicsAttackRate"), "PhysicsAttackRate"),
    ("defence", ("physicsDiffenceRate",), "PhysicsDefenseRate"),
    ("poisonResist", ("registPoizonChangeRate",), "PoisionResistRate"),
    ("rotResist", ("registDiseaseChangeRate",), "DiseaseResistRate"),
    ("bloodResist", ("registBloodChangeRate",), "BloodResistRate"),
    ("frostResist", ("registFreezeChangeRate",), "FreezeResistRate"),
    ("sleepResist", ("registSleepChangeRate",), "SleepResistRate"),
    ("madnessResist", ("registMadnessChangeRate",), "MadnessResistRate"),
    ("blightResist", ("registCurseChangeRate",), "CurseResistRate"),
    ("poiseTaken", ("saReceiveDamageRate",), "SuperArmorDamageRate"),
)
# Status effects: (label, NpcParam resistance, the rate above, SpEffectParam flag that turns it off).
STATUSES = (
    ("Poison", "resist_poison", "poisonResist", "disablePoison"),
    ("Scarlet rot", "resist_desease", "rotResist", "disableDisease"),
    ("Blood loss", "resist_blood", "bloodResist", "disableBlood"),
    ("Frostbite", "resist_freeze", "frostResist", "disableFreeze"),
    ("Sleep", "resist_sleep", "sleepResist", "disableSleep"),
    ("Madness", "resist_madness", "madnessResist", "disableMadness"),
    ("Death blight", "resist_curse", "blightResist", "disableCurse"),
)
IMMUNE = 999  # a resistance of 999 or more never fills
# Damage types: (label, NpcParam and SpEffectParam cut field). The game files call holy "dark".
CUTS = (
    ("Standard", "neutralDamageCutRate"),
    ("Slash", "slashDamageCutRate"),
    ("Strike", "blowDamageCutRate"),
    ("Pierce", "thrustDamageCutRate"),
    ("Magic", "magicDamageCutRate"),
    ("Fire", "fireDamageCutRate"),
    ("Lightning", "thunderDamageCutRate"),
    ("Holy", "darkDamageCutRate"),
)
# Status procs that deal less than their usual damage: SpEffectParam field (percent), label.
PROCS = (("bloodDamageRate", "Blood loss"), ("freezeDamageRate", "Frostbite"))
# Starting SpEffects that add parries before a riposte (their Smithbox names say how many).
PARRIES = {6030: 2, 6031: 3, 6032: 4}


def floor(x):
    """Round down, past float32 noise."""
    return math.floor(x + 1e-3)


def rates(effect, kind="sp"):
    """{what: rate} of a SpEffect ("sp") or ClearCountCorrectParam row ("cc"); 1 where it has none."""
    out = {}
    for what, sp_fields, cc_field in RATES:
        x = 1.0
        if effect and kind == "sp":
            for f in sp_fields:
                x *= effect.get(f, 1.0)
        elif effect:
            x = effect.get(cc_field, 1.0)
        out[what] = x
    return out


def times(*parts):
    """The product of several {what: rate}."""
    return {what: math.prod(p[what] for p in parts) for what, _, _ in RATES}


def starting(r, effects):
    """The row's starting SpEffects that exist, in order, without repeats."""
    ids = (r.get(f"spEffectID{i}", -1) for i in range(32))
    return [e for e in dict.fromkeys(ids) if e > 0 and e in effects]


@cache
def usual_value(field):
    """The most common value of a SpEffectParam field: what changes nothing."""
    return Counter(e.get(field) for e in param("SpEffectParam").values()).most_common(1)[0][0]


def has_parry_windows(chr_num):
    """Whether any of the model's animations has a parry window, from its timeline.txt (None: not extracted)."""
    found = sorted(OUT.glob(f"c{chr_num:04d}-*/timeline.txt"))
    if not found:
        return None
    return bool(re.search(r"\d PARRY$", found[0].read_text(encoding="utf-8"), re.MULTILINE))


# Common event that places an NPC's white summon sign for a boss: InitializeCommonEvent(0, 90005780, boss entity,
# flag, flag, NPC entity, sign type 20, ...).
SIGN_TEMPLATE = 90005780
NPC_WHITE_SIGN = 20  # DarkScript3's "Summon Sign Type"; 21-23, which 90005790 places, are not helpers


def placed(entity):
    """(map, NpcParam row) of the enemy an entity id stands for, from the MSB files: as in gamedata.msb.placements,
    its think row and NpcParam row follow 0x48 bytes after the entity id. None if no map has it."""
    npcs = param("NpcParam")
    key = struct.pack("<i", entity)
    for map_name, data in maps().items():
        i = data.find(key)
        while i >= 0:
            if i + 0x50 <= len(data) and struct.unpack_from("<i", data, i + 0x4C)[0] in npcs:
                return map_name, struct.unpack_from("<i", data, i + 0x4C)[0]
            i = data.find(key, i + 1)
    return None


def npc_name(row):
    """The name of an NPC's row: its in-game name where the row has one, else Smithbox's without the brackets."""
    text = npc_names().get(param("NpcParam")[row]["nameId"])
    return text or re.sub(r"\s*\(.*$", "", names("NpcParam").get(row, str(row)))


@cache
def npc_summons():
    """({boss entity // 10: {NPC names}}, {map: {NPC names}}): the NPCs whose white summon signs the map events place.
    Most signs come from the common event 90005780, which names the boss; a boss's entities share their tens (Godfrey
    11050801 and Hoarah Loux 11050800). The few placed directly (Alexander for the Fire Giant) name no boss: they
    count for the bosses in the map file their NPC stands in."""
    by_boss, by_map = defaultdict(set), defaultdict(set)
    for events in all_events().values():
        for event in events.values():
            for ins in event.instructions:
                if ins.key != INIT_COMMON or len(ins.args) < 28:
                    continue
                _, template, boss, _, _, npc, kind = struct.unpack_from("<7i", ins.args)
                if template == SIGN_TEMPLATE and kind == NPC_WHITE_SIGN and (where := placed(npc)):
                    by_boss[boss // 10].add(npc_name(where[1]))
    for c in calls():
        name, args = decode(c.instruction)
        white = name == "Place NPC Summon Sign" and args.get("Sign Type") == NPC_WHITE_SIGN
        if white and (where := placed(args["Summoned NPC Entity ID"])):
            by_map[where[0]].add(npc_name(where[1]))
    return by_boss, by_map


def fight(row, r, effects, cc, multi, parry_windows, signs):
    """Everything the page shows of one NpcParam row."""
    start = starting(r, effects)
    base = times(*(rates(effects[e]) for e in start))
    clear = rates(effects.get(r["GameClearSpEffectID"])) if r["GameClearSpEffectID"] > 0 else rates(None)
    dlc_id = r.get("dlcGameClearSpEffectID", -1)
    dlc = rates(effects.get(dlc_id)) if dlc_id > 0 and dlc_id in effects else None
    mp = multi.get(r["multiPlayCorrectionParamId"])
    clients = [None] + ([effects.get(mp[f"client{n}SpEffectId"]) for n in (1, 2, 3)] if mp else [])

    def values(summons, after_dlc):
        """{what: [NG ... NG+7]} with this many summons."""
        party = rates(clients[summons]) if summons < len(clients) else None
        out: dict[str, list] = {k: [] for k in ("hp", "poise", "damage", "defence")}
        resist: dict[str, list] = {label: [] for label, *_ in STATUSES}
        for n in CYCLES:
            parts = [base, party or rates(None)]
            if n:
                parts += [clear, rates(cc.get(n), "cc")]
                if after_dlc and dlc:
                    parts.append(dlc)
            m = times(*parts)
            out["hp"].append(floor(r["hp"] * m["hp"]))
            # A poise below 0 never breaks: no table value.
            poise = r["superArmorDurability"]
            out["poise"].append(round(poise / m["poiseTaken"], 1) if poise >= 0 else None)
            out["damage"].append(round(m["damage"], 3))
            out["defence"].append(round(r["def_phys"] * m["defence"]))
            for label, field, what, _ in STATUSES:
                resist[label].append(round(r[field] * m[what]))
        return out | {"resist": resist}

    immune = []
    for label, field, _, flag in STATUSES:
        if r[field] >= IMMUNE or any(effects[e].get(flag) for e in start):
            immune.append(label)
    # A starting SpEffect that cuts every damage type alike is a barrier (Rennala's 14361), which the fight takes
    # away: shown on its own line, and left out of the damage taken by type.
    barriers, cuts = [], {}
    for e in start:
        alike = {round(effects[e].get(field, 1.0), 3) for _, field in CUTS}
        if len(alike) == 1 and alike != {1.0}:
            barriers.append({"id": e, "rate": alike.pop()})
    shown = [e for e in start if e not in {b["id"] for b in barriers}]
    for label, field in CUTS:
        cuts[label] = round(r[field] * math.prod(effects[e].get(field, 1.0) for e in shown), 3)
    procs = {}
    for f, label in PROCS:
        rate = math.prod(effects[e].get(f, usual_value(f)) / usual_value(f) for e in start)
        if abs(rate - 1) > 1e-6:
            procs[label] = round(rate * 100)
    # None: no animation of the model has a parry window.
    parries = None if parry_windows is False else max([PARRIES[e] for e in start if e in PARRIES], default=1)
    # Summon counts up to the fight's number of NPCs with a sign: none for most bosses.
    most = min(len(signs), len(clients) - 1) if len(clients) > 1 else 0
    table = {str(s): values(s, False) for s in SUMMONS if s <= most}
    return {
        "row": row,
        "rowName": names("NpcParam").get(row, ""),
        "areaScaling": next((n for e in start if "Area Scaling" in (n := names("SpEffectParam").get(e, ""))), ""),
        "radius": round(r["hitRadius"], 2),
        "parries": parries,
        "immune": immune,
        "cuts": cuts,
        "barriers": barriers,
        "procs": procs,
        "summonSigns": sorted(signs),
        "summons": table,
        "afterDlc": {str(s): values(s, True) for s in SUMMONS if str(s) in table} if dlc else None,
    }


def stats(chr_num):
    """Every placed enemy of the model, once per NpcParam row, with its health bar name where it has one."""
    npc, effects = param("NpcParam"), param("SpEffectParam")
    cc, multi = param("ClearCountCorrectParam"), param("MultiPlayCorrectionParam")
    bars, text = health_bars(), npc_names()
    parry_windows = has_parry_windows(chr_num)
    by_boss, by_map = npc_summons()
    out, seen = [], set()
    for map_name, entity, _, row in placements(chr_num):
        if row in seen:
            continue
        seen.add(row)
        signs = by_boss.get(entity // 10, set()) | by_map.get(map_name, set())
        f = fight(row, npc[row], effects, cc, multi, parry_windows, signs)
        out.append({"name": text.get(bars.get(entity), ""), "map": map_name} | f)
    return out


def page_models():
    """Every model a page's stats block names."""
    found = set()
    for f in DOCS.glob("*.md"):
        for chrs in re.findall(r'class="bossai-stats"[^>]*data-chr="([^"]+)"', f.read_text(encoding="utf-8")):
            found |= set(chrs.split())
    return sorted(found)


@click.command(help="\b\n" + (__doc__ or "").replace("\n\n", "\n\n\b\n"))  # \b: keep the lines as written
@click.argument("models", nargs=-1)
def main(models):
    """Write the stats of the models given (c2130 or 2130), or of every model a page's stats block names."""
    models = [m.lower() if m.lower().startswith("c") else f"c{m}" for m in models] or page_models()
    if not models:
        sys.exit("No models given, and no page has a stats block.")
    for chr_id in models:
        data = stats(int(chr_id[1:]))
        if not data:
            print(f"{chr_id}: not placed in any map")
            continue
        path = CHARTS / f"{chr_id}.stats.json"
        path.write_text(json.dumps({"fights": data}, ensure_ascii=False) + "\n", encoding="utf-8", newline="\n")
        print(f"{chr_id}: {', '.join(str(f['row']) for f in data)} -> {path.name}")


if __name__ == "__main__":
    main()
