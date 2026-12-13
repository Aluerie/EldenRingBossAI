"""Builders of the website's charts: each `cXXXX.py` here writes `docs/assets/bossai/cXXXX.json`.

The JSON is what the site reads; edit the builder and run `uv run python -m bossai.charts cXXXX`, rather than the
JSON. The format is in bossai/README.md. Morgott's c2130.json was written by hand and has no builder.
"""

import json
from pathlib import Path
from typing import Any

CHARTS = Path(__file__).parent.parent.parent / "docs" / "assets" / "bossai"


def w(a: str, n: float, only: str | None = None, also: str | None = None) -> dict[str, Any]:
    """A card in a roll by weight. `only`: when it is in the roll at all; `also`: any other remark."""
    d: dict[str, Any] = {"a": a, "w": n}
    if only:
        d["only"] = only
    if also:
        d["also"] = also
    return d


def p(a: str, n: float | None = None, only: str | None = None, also: str | None = None) -> dict[str, Any]:
    """A card in a roll by a fixed chance in percent, or the only card of its roll."""
    d: dict[str, Any] = {"a": a}
    if n is not None:
        d["p"] = n
    if only:
        d["only"] = only
    if also:
        d["also"] = also
    return d


def roll(*items: dict[str, Any], sort: bool = True) -> dict[str, Any]:
    """A roll: by weight (highest first) when every card has one."""
    cards = list(items)
    if sort and all("w" in i for i in cards):
        cards.sort(key=lambda i: -i["w"])
    return {"pick": cards}


def q(text: str, *kids: tuple[str, dict[str, Any]]) -> dict[str, Any]:
    """A check and its answers: ("label", node) pairs, tried top to bottom."""
    return {"if": text, "kids": [list(k) for k in kids]}


def fu(start: str, *nodes: dict[str, Any]) -> dict[str, Any]:
    """A follow-up chart: a start box and the checks under it."""
    return {"start": start, "kids": [["", n] for n in nodes]}


def act(n: str, m: str, d: str, cd: str | None = None, t: list[str] | None = None, mv: int = 0) -> dict[str, Any]:
    """A card: name, animations, description, cooldown, tags, movement."""
    o: dict[str, Any] = {"n": n, "m": m}
    if cd:
        o["cd"] = cd
    if t:
        o["t"] = t
    if mv:
        o["mv"] = 1
    o["d"] = d
    return o


def save(chr_: str, data: dict[str, Any]) -> None:
    """Write the chart and print the cards a chart names but that don't exist, and the ones no chart uses."""
    used: set[str] = set()

    def walk(x: Any) -> None:
        if isinstance(x, dict):
            if "a" in x:
                used.add(x["a"])
            for v in x.values():
                walk(v)
        elif isinstance(x, list):
            for v in x:
                walk(v)

    walk(data["charts"])
    missing, unused = sorted(used - set(data["acts"])), sorted(set(data["acts"]) - used)
    print(f"{chr_}: no card {missing or '-'}, unused card {unused or '-'}")
    (CHARTS / f"{chr_}.json").write_bytes((json.dumps(data, ensure_ascii=False, indent=1) + "\n").encode())
