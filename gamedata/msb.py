"""Find where a character is placed in the maps, and with which NpcParam and NpcThinkParam rows."""

import struct
from functools import cache

from gamedata.archives import read_dcx
from gamedata.params import param
from gamedata.paths import MAPSTUDIO


@cache
def maps():
    """{map name: unpacked MSB bytes} for every unpacked map."""
    return {path.name.split(".")[0]: read_dcx(path) for path in sorted(MAPSTUDIO.glob("*.msb.dcx"))}


def placements(chr_num):
    """[(map, entity id, think row, NpcParam row)] for every enemy of the character in the maps' MSB files.

    Rather than reading the whole MSB layout, this looks for an enemy's type data, which starts with its think row
    followed by its NpcParam row: two int32s side by side, both real rows. The enemy belongs to the character of its
    think row (the id starts with the character number). The entity id, which event scripts use, is 0x48 bytes
    before the think row."""
    npcs = param("NpcParam")
    found = set()
    for map_name, data in maps().items():
        for think in (i for i in param("NpcThinkParam") if i and i // 10000 == chr_num):
            needle = struct.pack("<i", think)
            at = data.find(needle, 0x60)
            while at != -1:
                (npc,) = struct.unpack_from("<i", data, at + 4) if at + 8 <= len(data) else (0,)
                if at % 4 == 0 and npc in npcs and npc:
                    (entity,) = struct.unpack_from("<i", data, at - 0x48)
                    found.add((map_name, entity, think, npc))
                at = data.find(needle, at + 1)
    return sorted(found)
