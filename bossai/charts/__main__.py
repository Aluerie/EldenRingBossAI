"""Write the website's chart JSON from its builder: uv run python -m bossai.charts c5130 (or "all")."""

import importlib
from pathlib import Path

import click


@click.command()
@click.argument("chrs", nargs=-1, required=True)
def main(chrs: tuple[str, ...]) -> None:
    """Build the charts of CHRS (cXXXX ids, or "all")."""
    if chrs == ("all",):
        chrs = tuple(sorted(f.stem for f in Path(__file__).parent.glob("c*.py")))
    for c in chrs:
        importlib.import_module(f"bossai.charts.{c}")


if __name__ == "__main__":
    main()
