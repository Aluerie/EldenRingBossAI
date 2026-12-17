"""Where the game files and modding tools live on this PC. Edit these when something moves."""

from pathlib import Path

# Game install: its Oodle DLL, and the packed archives (Data0-3, DLC) that `gamedata.unpack` reads.
GAME = Path(r"C:\_GAMES\ELDEN RING\Game")
OODLE = GAME / "oo2core_6_win64.dll"

# Files taken out of the archives with `python -m gamedata.unpack`, kept outside the game folder so the install
# stays as it is.
UNPACKED = Path(r"C:\_GAMES\Modding\_ELDEN RING")
CHR = UNPACKED / "chr"  # cXXXX.anibnd.dcx: animation timelines
SCRIPTS = UNPACKED / "script"  # *.luabnd.dcx: AI scripts
MAPSTUDIO = UNPACKED / "map" / "mapstudio"  # *.msb.dcx: which enemies stand where, with their NpcParam and think rows
EVENTS = UNPACKED / "event"  # *.emevd.dcx: map event scripts
MSG = UNPACKED / "msg" / "engus"  # *.msgbnd.dcx: the game's English text
# regulation.bin is encrypted, so the params are read from a copy unpacked with WitchyBND: one .param file per param,
# plus _witchy-bnd4.xml, which holds the regulation version.
REGULATION = UNPACKED / "regulation-bin"

# Nuxe: the archives' public keys and the list of the file names in each.
NUXE_KEYS = Path(r"C:\_GAMES\Modding\Nuxe 1.2.1\res\BinderKeys\EldenRing_PC")

# Smithbox: param field layouts (Defs) and community row names.
SMITHBOX = Path(r"C:\_GAMES\Modding\Smithbox_2_2_5_2026_08_29_a")
PARAM_DEFS = SMITHBOX / "Assets" / "PARAM" / "ER" / "Defs"
ROW_NAMES = SMITHBOX / "Assets" / "PARAM" / "ER" / "Param Row Names"

# DSAnimStudio's TAE event template for Elden Ring, and the Lua decompiler.
TAE_TEMPLATE = Path(r"C:\_GAMES\Modding\DSAS_4.9.9_HOTFIX_b\Res\TAE.Template.ER.xml")
LUA_DECOMPILER = Path(r"C:\_GAMES\Modding\DSLuaDecompiler\DSLuaDecompiler.exe")
# DarkScript3's definitions of the event instructions: names and argument layouts.
EMEDF = Path(r"C:\_GAMES\Modding\Darkscript3_6_3\Resources\er-common.emedf.json")

# Boss clips: animation logs (clips/README.md says what they hold) and OBS recordings with the clips cut from them. The
# OBS WebSocket password is read from OBS_PASSWORD_FILE, never from the repo.
ANIMATION_LOGS = Path.home() / "AppData" / "Roaming" / "TarnishedTool" / "AnimationLogs"
RECORDINGS = Path(r"D:\recordings")
CLIPS = RECORDINGS / "eldenring-clips"
OBS_PASSWORD_FILE = Path.home() / ".obs-websocket-password"
# Local checkout of the EldenRingClips repo: the published clips, served by its GitHub Pages site.
CLIPS_REPO = Path(r"D:\CODE\EldenRingClips")
