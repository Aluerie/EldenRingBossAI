"""Which follow-up answers leave the next move's own follow-up switched off.

A follow-up SpEffect only interrupts while the script observes it (AddObserveSpecialEffectAttribute). Each act switches
on the ones its attack sends; each `Interrupt` branch may switch on the ones its next attack sends, and may switch off
the one that fired. A branch that picks an attack without switching its signal on leaves that attack's follow-up to
chance: it goes on only if an earlier step of the sequence switched it on and it hasn't been switched off since.

Which animation sends which signal comes from the "Signals from animations" table of the boss's generated README.md.
"""

import re
from dataclasses import dataclass, field
from pathlib import Path

from bossai.sim import Sim

ACTIVATE_SPEFFECT = "INTERUPT_ActivateSpecialEffect"
ANGLES = (0.0, 90.0, 180.0, 270.0)


def senders(readme: Path, script: str) -> dict[int, set[str]]:
    """Signal -> the animations that send it ("a3000"), from the script's "Signals from animations" table."""
    text = readme.read_text(encoding="utf-8")
    part = text.split(f"### 📜 `{script}`", 1)
    if len(part) < 2:
        return {}
    section = part[1].split("### 📜 ", 1)[0]
    table = section.split("#### 📡 Signals from animations", 1)
    if len(table) < 2:
        return {}
    out: dict[int, set[str]] = {}
    for line in table[1].split("\n#### ", 1)[0].splitlines():
        cells = [c.strip() for c in line.strip().strip("|").split("|")]
        if len(cells) < 2 or not cells[0].isdigit():
            continue
        # "a3000 @1.07, a3011 @1.30" or "a000_3003 @0.5"; bold or † marks don't matter here.
        # "a3000 @1.07, a3011 @1.30": the script's own group. Another group's ("a001_3002 @2.50", swapped in by a
        # phase) shares the script's animation ids, so it is left out rather than taken for the same animation.
        out[int(cells[0])] = set(re.findall(r"\ba(\d+)(?:†)? @", cells[1]))
    return {s: {f"a{a}" for a in anims} for s, anims in out.items()}


def self_checks(path: Path) -> set[int]:
    """SpEffects on him that `Interrupt` (and what it calls) checks: the phase flags among them."""
    text = path.read_text(encoding="utf-8", errors="replace")
    start = text.find("Interrupt = function")
    return (
        {int(x) for x in re.findall(r"HasSpecialEffectId\(TARGET_SELF, (\d+)\)", text[start:])} if start >= 0 else set()
    )


@dataclass
class Flag:
    signal: int
    anim: str
    mark: int
    bands: set[str] = field(default_factory=set)
    angles: set[float] = field(default_factory=set)
    where: set[tuple] = field(default_factory=set)


def check(sim: Sim, path: Path, sends: dict[int, set[str]], top: float = 40.0, step: float = 0.5, **cfg) -> dict:
    """The follow-up answers that pick an attack without switching its own follow-up on."""
    sent_by = {a: {s for s, anims in sends.items() if a in anims} for a in set().union(*sends.values())}
    base = tuple(cfg.pop("me", ()))
    registered = sim.registered(d=5.0, me=base, **cfg)
    # Always on: what every act switches on, at a middle distance.
    always: set[int] | None = None
    for i in sorted(registered):
        sim.act(i, d=5.0, me=base, **cfg)
        seen = set().union(*sim.observed.values()) if sim.observed else set()
        always = seen if always is None else always & seen
    always = always or set()
    dists = [round(k * step + step / 2, 3) for k in range(int(top / step))]

    handlers: set[int] = set(sends)

    def run(sig: int, me: tuple[int, ...], hp: float, ang: float, d: float) -> list[tuple[str, int]]:
        """The (animation, signal) pairs this answer picks without switching on; "-" alone if it does something."""
        res = sim.interrupt(d=d, hp=hp, ang=ang, me=(sig, *me), sig=(sig,), int=(ACTIVATE_SPEFFECT,), **cfg)
        out: list[tuple[str, int]] = []
        for key, _ in res:
            if key in ("-", "ERROR") or key.startswith("REPLAN"):
                continue
            out.append(("-", 0))
            last = key.split(" > ")[-1]
            on = sim.observed.get(key, set()) | always
            if sig not in sim.deleted.get(key, set()):
                on = on | {sig}
            out += [(last, s) for s in sorted((sent_by.get(last, set()) & handlers) - on)]
        return out

    # The signals Interrupt answers at all, then the SpEffects it checks besides them: the phase flags.
    handlers = {
        s for s in sends if any(run(s, base, hp, ang, d) for hp in (1.0, 0.3) for ang in ANGLES for d in dists[::2])
    }
    variants = [base] + [(*base, x) for x in sorted(self_checks(path) - handlers - set(base))]
    found: dict[tuple, Flag] = {}
    for sig in sorted(handlers):
        for me in variants:
            for hp in (1.0, 0.3):
                for ang in ANGLES:
                    for d in dists:
                        for last, s in run(sig, me, hp, ang, d):
                            if last == "-":
                                continue
                            f = found.setdefault((sig, last, s), Flag(sig, last, s))
                            f.bands.add(f"{d - step / 2:g}")
                            f.angles.add(ang)
                            f.where.add((me, hp))
    return {"always": always, "handlers": handlers, "flags": list(found.values()), "variants": variants}


def bands(points: set[str], step: float = 0.5) -> str:
    """ "0, 0.5, 1, 5" -> "0-1.5, 5-5.5"."""
    xs = sorted(float(p) for p in points)
    out: list[tuple[float, float]] = []
    for x in xs:
        if out and x - out[-1][1] <= step + 1e-9:
            out[-1] = (out[-1][0], x)
        else:
            out.append((x, x))
    return ", ".join(f"{a:g}-{b + step:g} m" for a, b in out)


def times(readme: Path, script: str) -> dict[str, list[tuple[float, int]]]:
    """Animation -> the signals it sends, in time order, from the same table as `senders`."""
    text = readme.read_text(encoding="utf-8")
    section = text.split(f"### 📜 `{script}`", 1)[1].split("### 📜 ", 1)[0]
    table = section.split("#### 📡 Signals from animations", 1)[1].split("\n#### ", 1)[0]
    out: dict[str, list[tuple[float, int]]] = {}
    for line in table.splitlines():
        cells = [c.strip() for c in line.strip().strip("|").split("|")]
        if len(cells) < 2 or not cells[0].isdigit():
            continue
        for a, t in re.findall(r"\ba(\d+)(?:†)? @([\d.]+)", cells[1]):
            out.setdefault(f"a{a}", []).append((float(t), int(cells[0])))
    return {a: sorted(v) for a, v in out.items()}


@dataclass
class Seen:
    """A follow-up answer that picks `anim`: how often it was reached with `anim`'s own signal on, and off."""

    signal: int
    anim: str
    on: int = 0
    off: int = 0
    off_dists: set[float] = field(default_factory=set)
    openers: set[str] = field(default_factory=set)


def walk(sim: Sim, path: Path, readme: Path, dists=(1, 2, 3, 4, 5, 6, 8, 10, 13, 16, 20, 25, 30, 40), **cfg) -> dict:
    """Play every opener's sequences, tracking which follow-up signals are switched on. Your distance may change
    between any two steps, so every answer a sequence can reach is reached.

    Returns the local flags of `check` (answers that pick an attack without switching its follow-up on), each with how
    often the walk reached it with that follow-up on and off, and the walk's other offs (an always-on signal that an
    earlier step of the sequence used up)."""
    sends = senders(readme, path.name)
    sent = times(readme, path.name)
    local = check(sim, path, sends, top=40.0, step=0.5, **cfg)
    handlers, variants = local["handlers"], local["variants"]
    cfg.pop("me", None)
    memo: dict[tuple, list[tuple[str, set[int], set[int]]]] = {}

    def answer(sig, me, hp, ang, d):
        key = (sig, me, hp, ang, d)
        if key not in memo:
            res = sim.interrupt(d=d, hp=hp, ang=ang, me=(sig, *me), sig=(sig,), int=(ACTIVATE_SPEFFECT,), **cfg)
            memo[key] = [(k, sim.observed.get(k, set()), sim.deleted.get(k, set())) for k, _ in res]
        return memo[key]

    seen: dict[tuple[int, str], Seen] = {}

    def play(queue, obs, me, hp, ang, opener, depth, visited):
        """`queue`: the animations still to play; their signals fire in order, each one he observes asks Interrupt."""
        events = [(a, s) for a in queue for _, s in sent.get(a, []) if s in handlers]
        step(events, set(obs), me, hp, ang, opener, depth, visited)

    def step(events, obs, me, hp, ang, opener, depth, visited):
        state = (tuple(events), frozenset(obs))
        if depth > 30 or state in visited:
            return
        visited.add(state)
        for n, (_, s) in enumerate(events):
            if s not in obs:
                continue
            rests = set()
            for d in dists:
                for k, add, dele in answer(s, me, hp, ang, d):
                    new = (obs - dele) | add
                    if k == "-":
                        rests.add(frozenset(new))
                        continue
                    if k.startswith("ERROR") or "REPLAN" in k:
                        continue
                    anims = re.findall(r"a\d+", k)
                    if not anims:
                        continue
                    last = anims[-1]
                    own = {x for _, x in sent.get(last, []) if x in handlers}
                    if own:
                        e = seen.setdefault((s, last), Seen(s, last))
                        e.openers.add(opener)
                        if own <= new:
                            e.on += 1
                        else:
                            e.off += 1
                            e.off_dists.add(d)
                    play(anims, new, me, hp, ang, opener, depth + 1, visited)
            # Nothing picked: the animation plays on to its next signal, with what the check switched on and off.
            for rest in rests:
                step(events[n + 1 :], set(rest), me, hp, ang, opener, depth + 1, visited)
            return

    for me in variants:
        for hp in (1.0, 0.3):
            acts = sorted(sim.registered(d=5.0, me=me, hp=hp, **cfg))
            for ang in ANGLES:
                visited: set = set()
                for d in dists:
                    for i in acts:
                        sim.act(i, d=d, me=me, hp=hp, ang=ang, **cfg)
                        outs = {k: set(v) for k, v in sim.observed.items()}
                        for k, obs in outs.items():
                            play(re.findall(r"a\d+", k), obs, me, hp, ang, f"A{i}", 0, visited)
    return {"handlers": handlers, "variants": variants, "seen": seen, "local": local["flags"]}
