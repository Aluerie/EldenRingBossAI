# 🎞️ Boss clips

Short video clips of a boss's moves, shown on the cards of its [boss AI flowchart](../bossai/README.md#-charts-on-the-website): a card with a clip gets a **▶ clip** button that plays it inside the card.

The clips are cut out of screen recordings using an animation log. The log says when the boss started each animation and which act it was in, so every move is cut to the frame without any manual trimming.

## 🧰 Setup

- **TarnishedTool with the animation log**: the `current-animation` branch of [the fork](https://github.com/Aluerie/TarnishedTool/tree/current-animation). Its **Log** checkbox is on the Target tab, next to **Current Animation**; target options must be on.
- **OBS** recording to `D:\recordings`, with **Tools → WebSocket Server Settings → Enable WebSocket server** on. Put the server password in `~\.obs-websocket-password` (only the password, one line); it never goes in the repo.
- **ffmpeg** on the `PATH`. With an NVIDIA GPU it decodes the recordings on the GPU, about 3× faster.
- `uv sync --group clips`.

All paths are in [`gamedata/paths.py`](../gamedata/paths.py).

## 🧾 The animation log

One CSV file per session in `ANIMATION_LOGS` (`%AppData%\TarnishedTool\AnimationLogs\<time>.csv`), one row each time the locked-on enemy starts an animation:

| Column | Meaning |
|---|---|
| `unix_ms` | When it started, on the system clock: milliseconds since 1970 |
| `npc_id` | The enemy's NpcParam row, e.g. `21300534` |
| `act` | The act its AI chose last, e.g. `14` |
| `animation` | The animation id with its group, e.g. `1003008` for a001_3008 |
| `new_target` | `1` on the first row after a new lock-on, a new log or a loading screen (that animation was already playing), else `0` |
| `restart` | `1` when the same animation started over, else `0` |

It goes on logging the last enemy locked on after the lock is lost, and stays on through loading screens.

## 🎬 Recording

1. Turn the animation log on, and lock on to the boss.
2. `uv run python -m clips record` starts an OBS recording; press Enter to stop it. It also writes `<video>.sync.json` next to the video, which lines the video's time up with the log's.
3. Force each act a few times with the tool's **Loop Act**, rare ones included. Turn off any overlays first: they end up in the clips.

Only recordings made with `clips record` are used: one started from OBS itself has no `.sync.json`.

### 🗺️ A whole playthrough

Nothing needs to be set per boss: each log row names its enemy, and the commands below without a boss go over every boss that has a chart. So for a run, turn the log on once, start `clips record`, and play. Lock on to each boss at least once: the log follows the last enemy locked on, so locking on to a mob in a boss fight logs the mob until you lock back on to the boss. A move already going when you lock on, or when the log or a load starts, is left out, since its start wasn't seen.

Afterwards, without naming a boss:

```
uv run python -m clips cut
```

```
uv run python -m clips publish
```

`cut` lists the enemies it left out for having no chart; name one (`cut c4750`) to cut it anyway.

## ✂️ Cutting and picking

```
uv run python -m clips cut c2130
```

This cuts every logged move that has a recording into `D:\recordings\clips\c2130-Margit-and-Morgott\`:

- `A14\`: one clip per take of an act's card, from its first animation to the end of its last one (`a20005 → a20007 → a20006`), plus its recovery. A second script's acts (`SA12`) and a partner's (`BA12`) need the chart's `prefixes` rules (see `bossai/README.md`); without them they'd be filed under the `A` card with the same number.
- `card_a3012\`: one clip per take of a card that isn't an act: a follow-up named by its animation. It starts at the card's first animation (any of them, for `a3015 / a3029`) and goes on through its later ones. Its act number doesn't matter: follow-ups cut into whatever act he was in. Cards that show no animation (walking) get no clip.
- `a3010\`: one clip per take of a single animation, for timing.

Each clip has a `.webp` still next to it. `takes.json` lists every take ever cut, so a clip you delete stays deleted (`--redo` cuts everything again).

Then it updates `picks.json`, the take each card uses. A card with no take yet gets its best one: not interrupted by a stagger, not cut off, showing the most of the card's animations, newest first. A card that already has a take keeps it, so recording again never changes clips you were happy with.

## 📋 What's left to record

```
uv run python -m clips status
```

```
uv run python -m clips status c2130
```

`status` shows, for every chart, how many of its cards have a clip on the website (and how many have a take picked but not published). Name a boss, or add `--details`, to list what is missing: the act numbers to force, by script, then the cards that can't be forced (follow-ups), to provoke by hand.

## 🔁 Updating some clips

To replace a few clips, record those moves again, cut, then name the cards to re-pick: each gets its best take, and the other cards stay as they are.

```
uv run python -m clips cut c2130
```

```
uv run python -m clips pick c2130 A14 A21
```

To reject one take instead, delete its `.mp4` in `D:\recordings\clips\c2130-Margit-and-Morgott\A14\` and run `pick c2130`: the next best take is picked. `pick c2130 --all` re-picks every card.

Then `publish` (below) encodes only the cards whose take changed.

## 🚀 Publishing

```
uv run python -m clips publish c2130
```

```
uv run python -m clips push
```

`publish` encodes each newly picked card clip small for the web (432p, 60 fps, ~0.1 MB a second) into `D:\CODE\EldenRingClips\c2130-Margit-and-Morgott\`, and writes `docs/assets/bossai/c2130.clips.json`, which tells the chart which cards have a clip. `push` uploads the EldenRingClips repo (it has to be created on GitHub first, with Pages on), whose GitHub Pages site serves the clips. Clips already encoded are kept (delete `D:\CODE\EldenRingClips\c2130-Margit-and-Morgott` to encode them all again, after changing the encoding say). That repo keeps one commit, replaced on every push, so re-publishing never makes it grow.

The website shows the new clips once EldenRingBossAI is deployed too, since it needs the new `.clips.json`.

## 👀 Previewing locally

`uv run mkdocs serve` shows the clips as soon as `clips publish` has made them, before any push: on a local preview the chart loads them from `D:\CODE\EldenRingClips` (served on port 8001 by the `website/hooks/clips.py` hook) instead of GitHub. Reload the page after publishing.
