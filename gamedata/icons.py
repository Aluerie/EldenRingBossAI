"""Take the status effect icons out of the game's menu textures, for the website.

Usage: uv run --group icons python -m gamedata.icons
Reads menu/hi/01_common.tpf.dcx and 01_common.sblytbnd.dcx from paths.UNPACKED and writes one 64 px PNG per status
to docs/assets/icons/. The icons are the ones the game shows when a status procs (atlas SB_Condition); each is cut
to its opaque square, without the soft shadow around it.

The damage type icons in the same folder are not the game's (its menus spell damage types out): they are SVGs from
game-icons.net, credited in mkdocs.yml."""

import io
import re
import struct
from pathlib import Path

import click
from PIL import Image

from gamedata.archives import open_bnd, read_dcx
from gamedata.paths import UNPACKED

MENU = UNPACKED / "menu" / "hi"
OUT = Path(__file__).resolve().parent.parent / "docs" / "assets" / "icons"
ATLAS = "SB_Condition"
SIZE = 64
# Sprite name in the atlas -> file name, which the CSS uses.
STATUSES = {
    "MENU_RE_bleed": "blood-loss",
    "MENU_RE_Cold": "frostbite",
    "MENU_RE_Poison": "poison",
    "MENU_RE_Plague": "scarlet-rot",
    "MENU_RE_Sleep": "sleep",
    "MENU_RE_Mad": "madness",
    "MENU_RE_Death": "death-blight",
}


def tpf_texture(tpf: bytes, name: str) -> bytes:
    """The DDS file of the texture called `name` in a TPF."""
    if tpf[:4] != b"TPF\0":
        raise ValueError("not a TPF")
    for i in range(struct.unpack_from("<i", tpf, 8)[0]):
        offset, size, _, _, _, _, name_at, _ = struct.unpack_from("<IiBBBBIi", tpf, 0x10 + i * 0x14)
        end = name_at
        while tpf[end : end + 2] != b"\0\0":
            end += 2
        if tpf[name_at:end].decode("utf-16le") == name:
            return tpf[offset : offset + size]
    raise KeyError(name)


@click.command(help="\b\n" + (__doc__ or "").replace("\n\n", "\n\n\b\n"))  # \b: keep the lines as written
def main():
    layout = open_bnd(MENU / "01_common.sblytbnd.dcx")[f"{ATLAS}.layout"].decode()
    sprites = {
        m["name"]: tuple(int(m[k]) for k in ("x", "y", "w", "h"))
        for m in re.finditer(
            r'name="(?P<name>\w+)\.png" x="(?P<x>\d+)" y="(?P<y>\d+)" width="(?P<w>\d+)" height="(?P<h>\d+)"', layout
        )
    }
    atlas = Image.open(io.BytesIO(tpf_texture(read_dcx(MENU / "01_common.tpf.dcx"), ATLAS)))
    OUT.mkdir(parents=True, exist_ok=True)
    for sprite, name in STATUSES.items():
        x, y, w, h = sprites[sprite]
        icon = atlas.crop((x, y, x + w, y + h))
        square = icon.getchannel("A").point(lambda a: 255 if a > 200 else 0).getbbox()  # the shadow is see-through
        if square is None:
            raise click.ClickException(f"{sprite} is empty in {ATLAS}")
        icon = icon.crop(square).resize((SIZE, SIZE), Image.Resampling.LANCZOS)
        icon.save(OUT / f"{name}.png", optimize=True)
        click.echo(f"{name}.png  ({sprite}, {square[2] - square[0]}x{square[3] - square[1]} px)")


if __name__ == "__main__":
    main()
