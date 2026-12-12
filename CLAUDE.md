# 🧠 EldenRingBossAI

How Elden Ring's bosses pick their moves: scripts that read the game files, and a website that charts them. The site is an Obsidian vault in `docs/`, published with Material for MkDocs. It is a port of SekiroBossAI (`D:\CODE\SekiroBossAI`); a fix to shared code (`website/hooks/`, `bossai.js`, `gamedata/`, the CSS) may apply to both.

## ✍️ Writing conventions

- Only use syntax that renders in both Obsidian and MkDocs: wikilinks, `![[embeds]]`, `> [!callouts]`, `==highlight==`, `%% comments %%`, inline `<span class="...">`. No MkDocs-only syntax.
- Headings start with an emoji. Heading links must include it.
- Styles live only in `docs/.obsidian/snippets/eldenring.css`.
- A boss page is named after the fight (`Morgott.md`). It opens with `## 🔎 At a glance` (its charts with `data-tldr`), then `## 📊 Stats`, then the full charts.
- What every page would repeat lives in `How to Read.md` instead.
- Pages and cards say what happens and why, with no advice for the player.
- Never change what is written under a page's `## 📝 My notes`.
- Derive moves from the game files only, not from guides. Before charting an event or interrupt, check that something actually triggers it.
- Damage numbers include the area's multiplier (`events.txt` has it; `attacks.csv` is raw).

## 🔧 Checking changes

- `NO_MKDOCS_2_WARNING=1 uv run mkdocs build` must finish without warnings. Look at a changed chart in a browser too: the build doesn't run `bossai.js`.
- `uv run ruff check`, `uv run ruff format --check` and `uv run ty check` must pass (`uv sync --all-groups` first).

## 🧠 Boss AI

`uv run python -m bossai cXXXX` extracts a boss into `bossai/out/cXXXX-Name/`, committed together with a hand-written summary on top of its `README.md`. `bossai/README.md` explains the files, the scripts and the chart format. All game and tool paths are in `gamedata/paths.py`. Never write to the game's install folder.
