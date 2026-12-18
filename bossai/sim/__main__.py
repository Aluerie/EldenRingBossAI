"""Ask a battle script what it does: uv run --no-project --python 3.13 --with lupa --with click python -m bossai.sim

SCRIPT is a cXXXX id (its script in bossai/out/), a script id (203000) or a path to a decompiled *_battle.lua.
"""

import click

from bossai.sim import Sim, find_script, show, sweep

ACTIVATE_SPEFFECT = "INTERUPT_ActivateSpecialEffect"


def ints(text: str) -> tuple[int, ...]:
    return tuple(int(x) for x in text.split(",") if x)


def floats(text: str) -> tuple[float, ...]:
    return tuple(float(x) for x in text.split(",") if x)


def slots(text: str) -> dict[int, float]:
    return {int(k): float(v) for k, v in (x.split("=") for x in text.split(",") if x)}


def state(f):
    """The options every command shares."""
    for opt in reversed([
        click.option("--me", default="", help="SpEffects on him, comma-separated (phase flags, cooldowns)."),
        click.option("--you", default="", help="SpEffects on you, comma-separated (90: you are getting up)."),
        click.option("--hp", default=1.0, help="His HP rate, 0 to 1."),
        click.option("--ang", default=0.0, help="Your angle from his front: 0 in front, 90 right, 180 behind."),
        click.option("--num", default="", help="His numbered slots: 0=1,2=1."),
        click.option("--role", default="", help="His team role: Kankyaku (watching), Torimaki (surrounding)."),
        click.option("--fd", default=-1.0, help="Distance to his partner (TARGET_FRI_0); below 0: the same as to you."),
        click.option("--r", default=0.4, help="His collision radius (NpcParam hitRadius), for GetMapHitRadius."),
        click.option("--passed", default="", help="Seconds since he last played these animations: 3001=10,3010=5."),
        click.option("--runs", default=1000, help="Runs per answer."),
    ]):
        f = opt(f)
    return f


def setup(
    script: str,
    runs: int,
    me: str,
    you: str,
    hp: float,
    ang: float,
    num: str,
    role: str,
    fd: float,
    r: float,
    passed: str,
) -> tuple[Sim, dict]:
    sim = Sim(find_script(script), runs)
    cfg = {"me": ints(me), "you": ints(you), "hp": hp, "ang": ang, "num": slots(num), "r": r}
    if passed:
        cfg["passed"] = slots(passed)
    if role:
        cfg["role"] = f"ROLE_TYPE_{role}"
    if fd >= 0:
        cfg["fd"] = fd
    return sim, cfg


def report(sim: Sim) -> None:
    if sim.errors:
        click.echo(f"  script errors: {sim.errors}")


@click.group()
def main() -> None:
    """Run a decompiled battle script against a fake AI and print the odds of what it does."""


@main.command()
@click.argument("script")
@click.option("--d", "dists", default="1,3,5,7,9,12,16,20,30", help="Distances to try, comma-separated.")
@state
def weights(script: str, dists: str, runs: int, **kw) -> None:
    """The weights Activate gives each act at each distance, and their shares."""
    sim, cfg = setup(script, runs, **kw)
    for d in floats(dists):
        w = {k: v for k, v in sim.weights(d=d, **cfg).items() if v}
        total = sum(w.values()) or 1
        click.echo(
            f"{d:>5g} m  "
            + "  ".join(f"A{a}:{v:g} ({100 * v / total:.0f}%)" for a, v in sorted(w.items(), key=lambda x: -x[1]))
        )
    if sim.undefined or sim.unknown:
        click.echo(f"undefined globals: {sorted(sim.undefined)}; unknown ai methods: {sorted(sim.unknown)}")


@main.command("act")
@click.argument("script")
@click.argument("acts", default="")
@click.option("--d", "dists", default="3,12", help="Distances to try, comma-separated.")
@state
def act_(script: str, acts: str, dists: str, runs: int, **kw) -> None:
    """What each act queues (every registered one by default), and the follow-up signals it switches on."""
    sim, cfg = setup(script, runs, **kw)
    registered = sim.registered(d=floats(dists)[0], **cfg)
    for i in ints(acts) or sorted(registered):
        if i not in registered:
            click.echo(f"A{i}: not registered")
            continue
        for d in floats(dists):
            out = sim.act(i, d=d, **cfg)
            seen = sorted(set().union(*sim.observed.values())) if sim.observed else []
            click.echo(f"A{i} at {d:g} m: {show(out)}" + (f"  observes {seen}" if seen else ""))
            report(sim)


@main.command("signal")
@click.argument("script")
@click.argument("signals")
@click.option("--top", default=25.0, help="Farthest distance.")
@click.option("--step", default=0.5, help="Distance step.")
@state
def signal(script: str, signals: str, top: float, step: float, runs: int, **kw) -> None:
    """Interrupt's answer to follow-up SIGNALS (SpEffects, comma-separated), by distance band."""
    sim, cfg = setup(script, runs, **kw)
    for sig in ints(signals):
        click.echo(f"== {sig}")
        # The signal is on him (HasSpecialEffectId) and is what activated (GetSpecialEffectActivateInterruptId).
        fired = {"me": (sig, *cfg["me"]), "sig": (sig,), "int": (ACTIVATE_SPEFFECT,)}
        for a, b, key in sweep(sim, step, top, **(cfg | fired)):
            click.echo(f"  {a:g}-{b:g} m: {key}")
        report(sim)


@main.command("interrupt")
@click.argument("script")
@click.argument("kinds")
@click.option("--top", default=25.0, help="Farthest distance.")
@click.option("--step", default=0.5, help="Distance step.")
@state
def interrupt(script: str, kinds: str, top: float, step: float, runs: int, **kw) -> None:
    """Interrupt's answer to other KINDS (Shoot, FindAttack, Damaged...: comma-separated), by distance band."""
    sim, cfg = setup(script, runs, **kw)
    for kind in kinds.split(","):
        click.echo(f"== {kind}")
        for a, b, key in sweep(sim, step, top, **(cfg | {"int": (f"INTERUPT_{kind}",)})):
            click.echo(f"  {a:g}-{b:g} m: {key}")
        report(sim)


@main.command()
@click.argument("script")
@click.option("--group", default="", help="Another animation group this body plays, e.g. 001 for a001_.")
@state
def marks(script: str, group: str, runs: int, **kw) -> None:
    """Follow-up answers that can pick an attack whose own follow-up is switched off. Plays every opener's
    sequences at fixed distances, phases and sides, tracking which follow-up signals are switched on. Needs the
    boss's README.md from python -m bossai."""
    from bossai.sim.marks import bands, walk

    path = find_script(script)
    sim, cfg = setup(script, runs, **kw)
    cfg.pop("hp", None), cfg.pop("ang", None)
    res = walk(sim, path, path.parent / "README.md", group, **cfg)
    click.echo(f"follow-up handlers: {sorted(res['handlers'])}")
    click.echo(f"tried --me variants: {[list(v) for v in res['variants']]}, HP 100% and 30%, angles 0/90/180/270")
    seen = res["seen"]
    flagged = set()
    for f in sorted(res["local"], key=lambda f: (f.signal, f.anim)):
        e = seen.get((f.signal, f.anim))
        flagged.add((f.signal, f.anim))
        if e is None or (not e.on and not e.off):
            kind = "never reached from an opener"
        elif not e.on:
            kind = "never on"
        elif not e.off:
            continue  # an earlier step always switched it on
        else:
            kind = f"off {e.off} of {e.on + e.off} times"
        click.echo(f"after {f.signal}: {f.anim} ({f.mark}) not switched on, {kind}; {bands(f.bands)}")
    for (sig, anim), e in sorted(seen.items()):
        if e.off and (sig, anim) not in flagged:
            click.echo(
                f"after {sig}: {anim} switched on at the pick but used up earlier, off {e.off} of {e.on + e.off} times"
            )
    report(sim)


if __name__ == "__main__":
    main()
