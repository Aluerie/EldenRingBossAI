# 🧠 EldenRingBossAI

How Elden Ring's bosses pick their moves, read from the game's own files and charted on a website. The Sekiro version is [SekiroBossAI](https://github.com/Aluerie/SekiroBossAI).

Charted so far: **Morgott, the Omen King**.

## 🗂️ Layout

| Path | What |
|---|---|
| `gamedata/` | Readers for Elden Ring's game files (archives, params, maps, event scripts, texts, animation timelines). Game and tool paths are in `paths.py` |
| `bossai/` | Reads a boss's AI from the game files into `bossai/out/`. [`bossai/README.md`](bossai/README.md) explains the output and the charts |
| `clips/` | Cuts boss move clips out of recordings for the chart cards. See [`clips/README.md`](clips/README.md) |
| `docs/` | The Obsidian vault and the website content: one page per fight |
| `docs/assets/bossai/` | Chart data (`cXXXX.json`, plus generated names, range checks, hit timings and clips) and the script that draws it (`bossai.js`) |
| `docs/assets/icons/` | Status, damage type and item icons cut from the game's menu textures by `uv run --group icons python -m gamedata.icons` (glyphs for the strike, slash and pierce icons in `gamedata/glyphs/`) |
| `docs/.obsidian/snippets/eldenring.css` | Styles, shared by Obsidian and the website |
| `mkdocs.yml` | Website settings |
| `website/hooks/` | `obsidian.py` converts Obsidian syntax; `bossai.py` puts the charts' moves in the search index; `clips.py` serves local clips during `mkdocs serve`; `icons.py` puts game icons in the text, a Great Rune by the title and a line of icons under it |
| `TODO.md` | Open tasks |

## 👀 Local preview

```sh
uv sync
uv run mkdocs serve
```

Then open <http://127.0.0.1:8000/EldenRingBossAI/>.

## 🚀 Publishing

Every push to `main` builds and deploys the site to GitHub Pages via `.github/workflows/deploy.yml`. Clips are published separately: see [`clips/README.md`](clips/README.md).
