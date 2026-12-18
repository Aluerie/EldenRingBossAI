"""Run a decompiled battle script against a fake `ai` (mock.lua) and count what it queues.

lupa has no wheels for Python 3.14 yet, so this runs on 3.13 outside the project's environment:
uv run --no-project --python 3.13 --with lupa --with click python -m bossai.sim --help

The fake answers every question from `cfg`: `d` distance, `hp` HP rate, `ang` your angle from his front (0, 90 right,
180 behind), `me`/`you`/`ev` SpEffects on him, you or the event target, `int` the interrupts that fired, `num` his
numbered slots, `passed` seconds since each animation (for SetCoolTime), `guard` whether you guard, `role` his
team role in a group fight (`ROLE_TYPE_Kankyaku`), `fd` the distance to his partner, `r` his collision radius.
Random numbers are drawn evenly over the runs, so 1,000 runs give the odds to about 0.1%.
"""

from pathlib import Path
from typing import Any

import lupa.lua51 as lupa  # ty: ignore[import-not-found]

MOCK = Path(__file__).with_name("mock.lua")
OUT = Path(__file__).parent.parent / "out"


def find_script(chr_or_path: str) -> Path:
    """A battle script by path, by id (203000), or the one in bossai/out/cXXXX-*/ (the first, if there are several)."""
    path = Path(chr_or_path)
    if path.is_file():
        return path
    found = sorted(OUT.glob(f"c*/{chr_or_path}_battle.lua")) or sorted(OUT.glob(f"{chr_or_path}-*/*_battle.lua"))
    if not found:
        raise FileNotFoundError(f"no battle script for {chr_or_path}: run python -m bossai {chr_or_path} first")
    return found[0]


class Sim:
    def __init__(self, path: Path, runs: int = 1000) -> None:
        self.lua = lupa.LuaRuntime(unpack_returned_tuples=True)
        self.lua.execute(MOCK.read_text(encoding="utf-8"))
        self.lua.execute(path.read_text(encoding="utf-8").replace("\r", "").lstrip("\ufeff"))
        self.g = self.lua.globals()
        self.runs = runs
        self.errors: dict[str, int] = {}
        self.observed: dict[str, set[int]] = {}
        self.deleted: dict[str, set[int]] = {}

    def _lua(self, v: Any) -> Any:
        if isinstance(v, (set, tuple, frozenset, list)):
            return self.lua.table_from(dict.fromkeys(v, True))
        if isinstance(v, dict):
            return self.lua.table_from(v)
        return v

    def _go(self, what: str, idx: int | None = None, runs: int | None = None, **cfg: Any) -> list[tuple[str, float]]:
        self.g.cfg = self.lua.table_from({k: self._lua(v) for k, v in cfg.items()})
        n = runs or self.runs
        res, errs, obs, dels = self.g.simrun(what, n, idx)
        self.errors = dict(errs)
        self.observed = {k: set(v) for k, v in obs.items()}
        self.deleted = {k: set(v) for k, v in dels.items()}
        return sorted(((k, 100 * v / n) for k, v in res.items()), key=lambda x: (-round(x[1]), x[0]))

    def interrupt(self, **cfg: Any) -> list[tuple[str, float]]:
        """What `Interrupt` queues: "a3001 > a3005", "REPLAN", or "-" for nothing, with its share in percent."""
        return self._go("int", **cfg)

    def act(self, i: int, **cfg: Any) -> list[tuple[str, float]]:
        """What act `i` queues, after `Activate` has run with the same cfg."""
        return self._go("act", i, **cfg)

    def weights(self, **cfg: Any) -> dict[int, float]:
        """The weights `Activate` hands to `Common_Battle_Activate`, after cooldowns."""
        self._go("activate", runs=1, **cfg)
        return dict(self.g.weights)

    def registered(self, **cfg: Any) -> set[int]:
        """The act numbers `Activate` registers, leaving out those registered with a function the script never
        defines."""
        self._go("activate", runs=1, **cfg)
        acts = self.g.allacts
        return {int(k) for k, v in acts.items() if v.f is not None} if acts else set()

    @property
    def undefined(self) -> set[str]:
        """Globals the script reads but nothing defines: typos, missing functions."""
        return set(self.g.undefined)

    @property
    def unknown(self) -> set[str]:
        """`ai:` methods the mock doesn't know (they answer false)."""
        return set(self.g.unknown)


def show(result: list[tuple[str, float]]) -> str:
    return "  ".join(f"{k} {v:.0f}%" for k, v in result)


def sweep(sim: Sim, step: float = 0.5, top: float = 25.0, **cfg: Any) -> list[tuple[float, float, str]]:
    """`Interrupt` from 0 m to `top`: the distance bands where its answer stays the same."""
    rows: list[tuple[float, float, str]] = []
    prev, start = None, 0.0
    for i in range(int(top / step)):
        key = show(sim.interrupt(d=round(i * step + step / 2, 3), **cfg))
        if key != prev:
            if prev is not None:
                rows.append((start, round(i * step, 1), prev))
            prev, start = key, round(i * step, 1)
    rows.append((start, top, prev or "-"))
    return rows
