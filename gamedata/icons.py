"""Take the icons the website uses out of the game's menu textures.

Usage: uv run --group icons python -m gamedata.icons
Reads menu/hi/01_common.tpf.dcx and 01_common.sblytbnd.dcx from paths.UNPACKED and writes PNGs to docs/assets/icons/:

- Statuses: the icons the game shows when a status procs (atlas SB_Condition).
- Damage types: the affinity icons of the Ash of War menu (SB_MainMenu_02): Standard for physical, Sacred for holy,
  and Magic, Fire and Lightning. Strike, slash and pierce have no affinity, so they are cooked: the Standard icon with
  its blade painted out, and a glyph from game-icons.net (gamedata/glyphs/, by Lorc, CC BY 3.0) in pale stone.
- Items: inventory icons (MENU_ItemIcon_<EquipParamGoods iconId>), such as the Great Runes.

Each framed icon is cut to its opaque square, without the soft shadow around it."""

import io
import re
import struct
from functools import cache
from pathlib import Path

import click
from PIL import Image, ImageChops, ImageFilter, ImageOps

from gamedata.archives import open_bnd, read_dcx
from gamedata.paths import UNPACKED

MENU = UNPACKED / "menu" / "hi"
OUT = Path(__file__).resolve().parent.parent / "docs" / "assets" / "icons"
GLYPHS = Path(__file__).resolve().parent / "glyphs"
SIZE = 64  # framed icons
ITEM_SIZE = 96  # item art, drawn larger

# (atlas, sprite) -> file name, which the CSS uses.
STATUSES = {
    "MENU_RE_bleed": "blood-loss",
    "MENU_RE_Cold": "frostbite",
    "MENU_RE_Poison": "poison",
    "MENU_RE_Plague": "scarlet-rot",
    "MENU_RE_Sleep": "sleep",
    "MENU_RE_Mad": "madness",
    "MENU_RE_Death": "death-blight",
}
AFFINITIES = {
    "MENU_FL_40141": "physical",  # Standard
    "MENU_FL_40145": "holy",  # Sacred
    "MENU_FL_40146": "magic",
    "MENU_FL_40148": "fire",
    "MENU_FL_40150": "lightning",
}
COOKED = ("strike", "slash", "pierce")
# EquipParamGoods iconId -> file name.
ITEMS = {
    3200: "great-rune-morgott",
    3201: "great-rune-godrick",
    3203: "great-rune-rykard",
    3204: "great-rune-radahn",
    3205: "great-rune-mohg",
    3206: "great-rune-malenia",
    597: "margits-shackle",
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


@cache
def _tpf() -> bytes:
    return read_dcx(MENU / "01_common.tpf.dcx")


@cache
def _atlas(name: str) -> Image.Image:
    return Image.open(io.BytesIO(tpf_texture(_tpf(), name))).convert("RGBA")


@cache
def _sprites() -> dict[str, tuple[str, int, int, int, int]]:
    """{sprite name: (atlas, x, y, width, height)} over every atlas."""
    out = {}
    for layout, data in open_bnd(MENU / "01_common.sblytbnd.dcx").items():
        for m in re.finditer(r'name="(\w+)\.png" x="(\d+)" y="(\d+)" width="(\d+)" height="(\d+)"', data.decode()):
            x, y, w, h = (int(v) for v in m.groups()[1:])
            out[m[1]] = (layout.removesuffix(".layout"), x, y, w, h)
    return out


def sprite(name: str) -> Image.Image:
    atlas, x, y, w, h = _sprites()[name]
    return _atlas(atlas).crop((x, y, x + w, y + h))


def framed(icon: Image.Image) -> Image.Image:
    """The icon's opaque square, at SIZE."""
    square = icon.getchannel("A").point(lambda a: 255 if a > 200 else 0).getbbox()  # the shadow is see-through
    if square is None:
        raise click.ClickException("an icon is empty")
    return icon.crop(square).resize((SIZE, SIZE), Image.Resampling.LANCZOS)


def blank_standard() -> Image.Image:
    """The Standard affinity icon with its blade painted out: each pixel of the diagonal band taken from 22 px beside
    it on the same row, where the stone and the mist at the bottom look the same, then blended in softly."""
    icon = sprite("MENU_FL_40141")
    band = Image.new("L", icon.size, 0)
    patched = icon.copy()
    for y in range(6, 65):
        centre = 52 - (y - 8) * 0.40
        for x in range(icon.width):
            if abs(x - centre) <= 10:
                band.putpixel((x, y), 255)
                beside = icon.getpixel((x - 22 if x - 22 >= 8 else x + 22, y))
                assert isinstance(beside, tuple)  # RGBA
                patched.putpixel((x, y), beside)
    patched = Image.composite(patched, icon, band.filter(ImageFilter.GaussianBlur(3)).point(lambda a: min(255, a * 2)))
    return Image.composite(
        patched.filter(ImageFilter.GaussianBlur(0.8)), patched, band.filter(ImageFilter.GaussianBlur(2))
    )


def cooked(glyph: Image.Image, blank: Image.Image) -> Image.Image:
    """A glyph (an alpha mask) on the blank Standard icon: pale stone with a soft shadow and a lighter rim."""
    size = blank.size
    shape = Image.new("L", size, 0)
    shape.paste(glyph.resize((48, 48), Image.Resampling.LANCZOS), (13, 11))
    shadow = shape.filter(ImageFilter.GaussianBlur(2)).point(lambda a: int(a * 0.7))
    shadow = shadow.transform(size, Image.Transform.AFFINE, (1, 0, -2, 0, 1, -2))
    out = Image.composite(Image.new("RGBA", size, (0, 0, 0, 255)), blank, shadow)
    stone = ImageOps.autocontrast(blank.convert("L"), cutoff=2).point(lambda v: 118 + v * 0.40).convert("RGBA")
    out = Image.composite(stone, out, shape)
    rim = ImageChops.multiply(shape.filter(ImageFilter.FIND_EDGES).point(lambda a: min(255, a * 2)), shape)
    out = Image.composite(Image.new("RGBA", size, (225, 222, 214, 255)), out, rim.point(lambda a: a // 2))
    out.putalpha(blank.getchannel("A"))
    return out


def save(icon: Image.Image, name: str, source: str) -> None:
    icon.save(OUT / f"{name}.png", optimize=True)
    click.echo(f"{name}.png  ({source})")


@click.command(help="\b\n" + (__doc__ or "").replace("\n\n", "\n\n\b\n"))  # \b: keep the lines as written
def main():
    OUT.mkdir(parents=True, exist_ok=True)
    for name, file in (STATUSES | AFFINITIES).items():
        save(framed(sprite(name)), file, name)
    blank = blank_standard()
    for file in COOKED:
        save(framed(cooked(Image.open(GLYPHS / f"{file}.png").getchannel(0), blank)), file, f"glyphs/{file}.png")
    for icon_id, file in ITEMS.items():
        name = f"MENU_ItemIcon_{icon_id:05}"
        save(sprite(name).resize((ITEM_SIZE, ITEM_SIZE), Image.Resampling.LANCZOS), file, name)


if __name__ == "__main__":
    main()
