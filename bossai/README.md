# 🧠 Boss AI

Reads an enemy's AI straight from the game files: the decompiled Lua battle script, the attack params and the animation timelines (TAE). The result is a list of every move with its timings, and a flowchart of how the enemy picks them.

## 🧰 Setup

Everything is set in [`gamedata/paths.py`](../gamedata/paths.py). It needs:

| What | Used for |
|---|---|
| Elden Ring install | `oo2core_6_win64.dll` (Oodle) |
| Files unpacked with UXM Selective Unpack into `C:\_GAMES\Modding\_ELDEN RING` | `chr/` (animation timelines), `script/` (AI scripts), `map/mapstudio/` (enemy placements), `event/` (map event scripts), `msg/engus/` (names), `action/` (shared behaviour scripts) |
| `regulation.bin` unpacked with WitchyBND into `regulation-bin/` there | Params |
| Smithbox | Param layouts, enums and community row names (English only for Elden Ring) |
| DSAnimStudio | `Res/TAE.Template.ER.xml`: names and layouts of TAE events |
| DSLuaDecompiler | Turns the compiled Lua into readable Lua |
| DarkScript3 | `Resources/er-common.emedf.json`: names and layouts of event instructions |

Instead of UXM, `uv run python -m gamedata.unpack <patterns>` takes single files out of the game's archives (it needs Nuxe's keys). It only reads the install and writes to the unpacked folder.

## 🚀 Usage

```sh
uv run python -m bossai c2130
```

The character id is the `cXXXX` of the model (Margit and Morgott share `c2130`). It writes `bossai/out/c2130-Margit-and-Morgott/`:

| File | What |
|---|---|
| `NNNNNN_battle.lua` | Decompiled battle script: picks the moves |
| `NNNNNN_logic.lua` | Decompiled logic script: target and state handling |
| `attacks.csv` | Every BehaviorParam row: name, damage by type, guard stamina damage (`stamina`), `poise` damage, `stagger` level, whether it can be blocked, grabs, SpEffects. For a bullet, the damage of the bullets it turns into |
| `timeline.txt` | Every animation: hits, bullets, parry windows (`PARRY`), the point his next attack can start (`CANCEL`), SpEffects and event messages, with their timings. `*` marks the ones the scripts mention |
| `speffects.txt` | Every SpEffect the scripts, the animations or his NpcParam rows mention, with its name |
| `events.txt` | His HP, damage multiplier, poise and radius, the SpEffects he starts with, then every map event that names him, decoded |
| `README.md` | A hand-written summary on top, a generated reference below: acts with their weights and cooldowns, signals from animations, SpEffect checks, slots and timers, with line numbers |

It also writes the website's `cXXXX.names.json`, `cXXXX.hits.json` and `cXXXX.combos.json`. `uv run python -m bossai common` writes `out/common/`, the shared scripts every enemy's script calls into.

`out/` is committed, so the scripts can be read without the game. The Meaning columns come from `bossai/glossary.csv` (`key,meaning`): `speffect:16200`, `speffect:213005_battle:5025`, `number:213005_battle:5`, `timer:213005_battle:3`, `named:213005_battle:Run_Odds`.

## 📖 Reading the battle script

`Goal.Activate` runs each time the previous action ends. It fills `probabilities[n]` (weights) and `acts[n]`, then `Common_Battle_Activate` picks one by weight.

- `ai:GetDist(TARGET_ENE_0)` is the distance to you, from the edge of his collision circle (NpcParam `hitRadius`) to the edge of yours, so it goes below 0 when you stand under a big boss. `IsInsideTargetCustom(TARGET_SELF, TARGET_ENE_0, AI_DIR_TYPE_F, 120, -1, 7)` is a cone in front of him, 120° wide in full, 7 m long.
- `SetCoolTime(ai, goal, anim, seconds, weight, cooldownWeight)` replaces the weight while the animation is on cooldown: `1` is a soft cooldown (still in the roll at weight 1), `0` a hard one. A weight of 0 stays 0.
- `Approach_Act_Flex` walks up to a distance before the attack, or runs, by a chance in percent. It adds nothing when you are already that close, and the approach lasts at most its `walkLife` or `runLife` seconds; the simulator shows both: `walk<5.6 2s`. What he does when that time runs out is not settled (see `TODO.md`).
- `random < 40` is 39%: the roll is 1 to 100.
- State lives in numbered slots (`SetNumber`), timers (`SetTimer`) and named slots (`SetStringIndexedNumber`).

**Follow-ups are interrupts.** Unlike in Sekiro, combos are rarely written into an act. At a set moment an animation adds a SpEffect (5025 to 5034, 162xx), `Goal.Interrupt` sees it, checks where you are, and cuts into the next attack. "Signals from animations" in the generated reference lists which animation sends which.

## 🎯 Reading the attacks

- **Parry.** TAE JumpTable 5 is the moment a parry catches the attack. AtkParam's `isDisableParry` is not it: every attack of Morgott's has it set, parryable ones too. The window is an event of its own, so `cXXXX.hits.json` gives it to the nearest physical hit.
- **Phases.** A hit's `StateInfo` makes it count only while he has a SpEffect with that state. Morgott's slashes carry two hits at the same time, one per phase.
- **Animation groups.** An animation id is group × 1,000,000 + number. A SpEffect with `animIdOffset` moves him onto another group, and animations that group lacks come from group 0. `a001_3007` is 1003007.
- **Bullets** are often shells: the damage sits in the bullet they turn into (`HitBulletID`) or drop (`intervalCreateBulletId`).
- **Area scaling** is a starting SpEffect (70xx to 72xx) that multiplies HP and damage. `attacks.csv` has the raw numbers, `events.txt` the multiplier.

## 🗺️ Beyond the AI script

- **Map events** (`events.txt`): entrances, health bars, phase flags.
- **Shared behaviour** (`action/script/c9997.hks`): reactions to your hits that no AI script mentions. Morgott's change to phase 2 and Margit's Shackle are both there.

## 🌳 Charts on the website

A boss's flowchart is data in `docs/assets/bossai/cXXXX.json`, drawn by `bossai.js`. [`c2130.json`](../docs/assets/bossai/c2130.json) is the example to copy:

- `acts`: every move, keyed by act (`A14`) or, for a follow-up, by animation (`a3012`). `n` name, `m` animations, `cd` cooldown (the card shows a soft part with ⏳ and a part that says `hard` with 🔒, in red), `d` description, `t` tags (`grab`, `p2`, `p3`, `hp`, `low`), `mv: 1` for movement. A top-level `tags` renames them: `{"hp": "HP ≤ 80%"}`.
- `scripts`: the battle script each card prefix comes from: `{"": "c2130/213005"}`. A second script's cards are `SA1`, a partner's `BA1`, a third's `LA1`.
- `prefixes`: how the clip cutter tells which script chose an act: `[{"p": "S", "group": 1}]` or `[{"p": "B", "npc": [21300014]}]`.
- `charts`: a ladder (`start` plus `ladder`) is a column of checks, the first match wins. Other nodes are `{"if": question, "at": ["a3007", "A3"], "kids": [[label, node], ...]}` (`at` only on a follow-up check: the acts and animations whose follow-up point it is, which gives their cards a "↪ follow-ups" button to it; not on a pick chart's cooldown checks), `{"pick": [{"a": "A14", "w": 100, "only": "...", "also": "..."}]}` (`w` a weight, or `p` a fixed chance in percent; the card shows its share of the roll, ⚖️ 24%, with the weight on hover) and `{"note": "html"}`.

The page goes in `docs/` and in `docs/.nav.yml`: copy `Morgott.md`. `data-tldr` on a chart's div draws it at a glance, with chips for cards.

A page's `## 📊 Stats` is a `<div class="bossai-stats" data-chr="c2130" data-rows="21300534" data-labels="Morgott, the Omen King"></div>`, drawn by `stats.js` from `cXXXX.stats.json`. `uv run python -m bossai.stats` writes that file for every model a page's stats block names (or for the models given): each placed NpcParam row's HP, poise, damage, defence and status resistances from NG to NG+7, alone and with 1 to 3 summons, and its damage cuts, immunities and parries. `bossai/stats.py`'s docstring says which params it reads; the website's Scaling page explains the numbers. `data-rows` picks the rows in order (by default those with a health bar), `data-labels` names them, split by `|`.

Before publishing a chart, `uv run python -m bossai.tools check cXXXX` lists the cards a chart names that `acts` lacks, the cards in `acts` no chart uses, and the moves an `at` names that are neither a card nor in a card's animations: all three should be `-`.

## 🔬 Analysing a new boss

1. Find its model with `uv run python -m bossai.tools boss <name>`, then `uv run python -m bossai cXXXX`. Read its `README.md` reference, `events.txt` (stats, phases, map events) and the battle script.
2. Run the script with the simulator to get the weights and the follow-ups right, instead of adding them up by hand. `lupa` has no wheels for Python 3.14 yet, so it runs on 3.13 outside the project: `uv run --no-project --python 3.13 --with lupa --with click python -m bossai.sim ...`
   - `weights cXXXX --me 20010612 --hp 0.4 --num 0=1`: every act's weight at each distance, with its share. `--me` takes the SpEffects on him (phase flags, cooldown flags), `--you` the ones on you, `--ang` your angle (180: behind him), `--role` a team role in a group fight (`Kankyaku`, `Torimaki`), `--fd` the distance to his partner.
   - `signal cXXXX 20010600`: what `Interrupt` does with that follow-up signal, by distance band.
   - `act cXXXX 3,8 --d 5`: what each act queues, and the signals it switches on.
   - `interrupt cXXXX Shoot`: the reactions to other interrupts, by distance band.
   - `marks cXXXX`: the follow-up answers that pick an attack whose own follow-up isn't set up. It plays every opener's sequences and says whether an earlier step set it up never or only sometimes: those picks get "no follow-up here" or "follows up only if set up earlier" on the chart. It needs the boss's `README.md`, and takes the same `--me`, `--hp` options as `weights`. `--group 001` reads the signals of another animation group (`a001_`), for a body that plays it.
   - Script errors (a variable that is never set) show up as `ERROR` with their message. `weights` also lists undefined globals.
3. Look things up with `uv run python -m bossai.tools`:
   - `boss <part of a name>`: the model (`cXXXX`) and NpcParam rows of a boss, from health bar and Smithbox names. Rows of 9 digits are human-shaped NPCs on `c0000`, which run the shared `029999_battle.lua`.
   - `stats <NpcParam ids>`: HP, poise, damage cuts, resistances, and what his starting SpEffects change (the area's multiplier on resistances, the proc damage of 95001/95002).
   - `speffect <ids>`: what a SpEffect does: its fields that differ from the usual value.
   - `find cXXXX <ids>`: every param row and animation event that names an id. For "what gives him this?".
   - `motion cXXXX [anims]`: how far he moves, at each hit and at the end. Animations sampled at 60 fps are halved.
   - `bullets <base>`, `throws <chr number>`, `player-anims <ids>` (what his grab does to you), `squeeze <script> <first> <last>` (a long `Interrupt` made short).
   - `shots <pages> --out <folder>`, with `uv run --with playwright`: builds the site and screenshots every chart and stats block, with the page's console errors.
4. Write the chart's JSON and run `bossai.tools check cXXXX`, run `python -m bossai.stats cXXXX` for its stats block, add the page, its nav and index entries, and lines in `glossary.csv` for the SpEffects the reference leaves unexplained. Run `python -m bossai cXXXX` again so the Meaning columns fill in, and write the summary on top of its `README.md`.
