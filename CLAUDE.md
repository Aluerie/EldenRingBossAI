# 🧠 EldenRingBossAI

How Elden Ring's bosses pick their moves: scripts that read the game files, and a website that charts them. The site is an Obsidian vault in `docs/`, published with Material for MkDocs. It is a port of SekiroBossAI (`D:\CODE\SekiroBossAI`); a fix to shared code (`website/hooks/`, `bossai.js`, `gamedata/`, the CSS) may apply to both.

## ✍️ Writing conventions

- Only use syntax that renders in both Obsidian and MkDocs: wikilinks, `![[embeds]]`, `> [!callouts]`, `==highlight==` or `<mark>`, `%% comments %%`, inline `<span class="...">`, HTML tables. Don't use MkDocs-only syntax (`!!!` admonitions, `===` content tabs).
- Headings start with an emoji. Heading links must include it.
- Styles live only in `docs/.obsidian/snippets/eldenring.css`, which is published as `assets/eldenring.css`.
- Page order in the navigation comes from `docs/.nav.yml`; add new pages there.
- A boss page is named after the fight (`Morgott.md`). It opens with `## 🔎 At a glance` (its charts with `data-tldr`, drawn small enough for one screen), then `## 📊 Stats`, then the full charts.
- A boss's health bars are *phases*: "in phase 2", "the final phase", tags `Phase 2`/`Phase 3`. Say "bar" only for the bar itself ("one bar for both phases", "his health bar").
- What every page would repeat lives in `How to Read.md` instead.
- Pages and cards say what happens and why, with no advice for the player.
- Never change what is written under a page's `## 📝 My notes`.
- Derive moves from the game files only, not from guides. Before charting an event or interrupt, check that something actually triggers it.
- A card's text (`"d"`) says what happens, in words. No hit or warning times, no HP damage numbers, no "can't be blocked/parried": the hit strip shows those. No damage types either, on cards or pages: the site is for hitless and speedrun play, where they don't matter (say what a move looks like, "a fire blast", not what it deals). Status buildup, distances and timings that aren't hits (waits, follow-up checks, effect durations) stay.

## 🔧 Checking changes

- `NO_MKDOCS_2_WARNING=1 uv run mkdocs build` must finish without warnings. Broken wikilinks and images are reported as warnings.
- A changed chart: `uv run python -m bossai.tools check cXXXX` must show `missing -; unused -; stray at -`, and look at it in a browser, since the build doesn't run `bossai.js`: `uv run --with playwright python -m bossai.tools shots <page-slug> --out <folder>` takes the screenshots.
- `uv run ruff check`, `uv run ruff format --check` and `uv run ty check` must pass (`uv sync --all-groups` first). Dependencies live in `pyproject.toml` (`uv add`, groups `website`, `clips` and `dev`), locked in `uv.lock`.

## 🧠 Boss AI

`uv run python -m bossai cXXXX` extracts a boss into `bossai/out/cXXXX-Name/`, committed together with a hand-written summary on top of its `README.md`. `bossai/README.md` explains the files, the scripts and the chart format. All game and tool paths are in `gamedata/paths.py`. Never write to the game's install folder.

To analyse a new boss, follow "Analysing a new boss" in `bossai/README.md`: the simulator (`bossai.sim`) and the lookups (`bossai.tools`). Take a chart's weights and follow-ups from the simulator rather than adding them up by hand. Pitfalls met before:

- A boss with two phases is often two entities with different NpcParam rows. Take each phase's stats from the row its entity uses (`python -m bossai cXXXX` prints which entity has which row), not from the row names.
- Many attacks are sampled at 60 fps: take distances from `bossai.tools motion`, not from frame counts.
- `bossai.js` knows the tags `grab`, `p2`, `p3`, `hp` and `low`; the chart's `tags` renames them (`"hp": "HP < 50%"`). Any other tag shows on cards only if `tags` names it, and never on the at-a-glance chips.
- A weight of 1,000 next to weights of 10 to 60 is not a check of its own: chart it as a move "nearly always" picked, with a footnote.
