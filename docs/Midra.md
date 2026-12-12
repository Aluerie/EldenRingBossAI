---
hide:
  - navigation
  - toc
---

# 🔥 Midra, Lord of Frenzied Flame

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How Midra picks his next move, read from his two decompiled AI scripts and his animation timelines. The fight has two characters: **Midra** (`505000_battle.lua`), and, once that health bar is empty, **Midra, Lord of Frenzied Flame** (`505100_battle.lua`).

New to these charts? [[How to Read|📖 How to read them]].

## 🔎 At a glance

The charts below at a glance: every roll's moves, with their share of it. Click a move for its card.

**Lord of Frenzied Flame: picking a new action**

<div class="bossai" data-boss="c5051" data-chart="choice" data-tldr></div>

**Slash follow-ups**

<div class="bossai" data-boss="c5051" data-chart="slash" data-tldr></div>

**Fire and grab follow-ups**

<div class="bossai" data-boss="c5051" data-chart="flame" data-tldr></div>

**Reactions**

<div class="bossai" data-boss="c5051" data-chart="react" data-tldr></div>

**Midra, the first health bar: picking a new action**

<div class="bossai" data-boss="c5050" data-chart="human" data-tldr></div>

**His follow-ups**

<div class="bossai" data-boss="c5050" data-chart="hfollow" data-tldr></div>

## 📊 Stats

On a first playthrough (NG), from the game's params, with the area's multipliers included, and without any Scadutree Blessing.

| Stat | Midra | Lord of Frenzied Flame |
|---|---|---|
| HP | 5,863 | 47,172 |
| Poise | 80 | 80 |
| Damage multiplier | ×7.269 | ×7.269 (included in every number on this page) |
| Parries before a riposte | 1 | 3 |
| Takes less damage from | Fire (−40%), standard, strike, pierce, magic, lightning, holy (−20%) | The same |
| Takes full damage from | Slash | Slash |
| Resistance to poison, scarlet rot | 323 | 726 |
| Resistance to blood loss, frostbite | 444 (a proc deals 50% of its usual damage) | 444 (a proc deals 65% of its usual damage) |
| Immune to | Sleep, madness, death blight | The same |

## 👁️ Madness

Nearly all of his fire builds up madness on top of its damage.

| Attack | Madness |
|---|---|
| The big flames: great flame (A10), beam (A13), waves of fire | 140 |
| Each stream of fire (A9, A11, A22) | 90 |
| A blade trailing fire | 70 |
| The first Midra's grab | 70 for each of its two hits |
| The first Midra's scream | 40 |
| Frenzied explosion (A14) | 30 |

## 🩸 HP thresholds

| His HP | What changes |
|---|---|
| The first bar is empty | 5 s later the cutscene plays, and the **Lord of Frenzied Flame** takes over with a health bar of his own. He opens with two sweeps of fire (a20000). |
| 70% or less | The **frenzied explosion** (A14) comes at once, and again every 110 s or so. The first one starts **phase 2**. |
| Below 60% | The **fire dance** (A6) joins his close rolls, with a weight of 80 next to weights of 10 to 40. Again after 70 s. |

"Phase 2" is this page's name for it: the game has no cutscene there, only a permanent mark that the first explosion leaves on him.

**In phase 2** his rolls gain the burning slash (A7), the grab (A8), the great flame (A10), the beam (A13) and the fiery slash (A17), and his flying slash gets a follow-up.

## 🌳 Picking a new action

Checked every time his previous action ends, top to bottom. This is the Lord of Frenzied Flame; the first health bar has its [[#🕯️ The first health bar|own charts]] below.

<div class="bossai" data-boss="c5051" data-chart="choice"></div>

\* Not a check of its own in the script. A14 is a move in the ordinary rolls, but with a weight of 1,000 next to weights of 10 to 80.

The act numbers are the script's own function names (A14 is `Act14`), and the a30xx codes are his animation ids.

## ⚔️ Slash follow-ups

Each attack has a point in its animation where the script checks how far away you are and can cut into the next one.

<div class="bossai" data-boss="c5051" data-chart="slash"></div>

## 🔥 Fire and grab follow-ups

<div class="bossai" data-boss="c5051" data-chart="flame"></div>

The fire dance, the great flame, the beam and the frenzied explosion have no follow-up. He always goes back to picking a new action after them.

## ⚡ Reactions

<div class="bossai" data-boss="c5051" data-chart="react"></div>

- **When you parry him.** Your first two parries stagger him, and 1.2 s later he answers from the chart above. The third opens him to a riposte.
- **The grab in phase 1.** It isn't in his rolls yet, but a parry can already bring it out.

## 🕯️ The first health bar

Midra starts with a grab (SA8), and whenever 70 s have passed since the last one, the grab is his only choice again. He never reacts to what you do. The cards of this form are marked SA, as they come from the other script.

<div class="bossai" data-boss="c5050" data-chart="human"></div>

**His follow-ups**

<div class="bossai" data-boss="c5050" data-chart="hfollow"></div>

## 🚪 Map events: outside the AI script

- **The end of the first bar.** He can't die there: an event waits for his HP to fall to 1, and swaps the characters after the cutscene.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A14, a3012) in the heading. %%

### 🖌️ SA1 First swing

### 🖌️ SA2 Two swings

### 🖌️ SA3 Three swings

### 🖌️ SA4 Swing around

### 🖌️ SA5 Scream

### 🈲 SA6 Grab

### 🖌️ SA7 Shove

### 🈲 SA8 Grab first

### 🖌️ SA43 Turn around

### 🖌️ a000_3001 Frenzied swings

### 🖌️ a000_3003 Two more swings

### 🖌️ a000_3005 Two more swings

### 🖌️ a000_3007 Swing around

### 🖌️ a000_3010 Second swing

### 🖌️ A1 Slash

### 🖌️ A2 Late slash

### 🖌️ A3 Two advancing slashes

### 🖌️ A4 Two quick slashes

### 🖌️ A6 Fire dance

### 🖌️ A7 Burning slash

### 🈲 A8 Grab

### 🖌️ A9 Burst of fire

### 🖌️ A10 Great flame

### 🖌️ A11 Two sweeps of fire

### 🖌️ A13 Beam

### 🖌️ A14 Frenzied explosion

### 🖌️ A15 Short slash

### 🖌️ A16 Flying slash

### 🖌️ A17 Fiery slash

### 🖌️ A18 Rushing slashes

### 🖌️ A20 Jab

### 🖌️ A21 Jab and back off

### 🖌️ A22 Six streams of fire

### 🖌️ A40 Walk up

### 🖌️ A43 Turn around

### 🖌️ a3000 Slash

### 🖌️ a3001 Two more slashes

### 🖌️ a3002 Late slash

### 🖌️ a3003 Short slash

### 🖌️ a3004 Burst of light

### 🖌️ a3006 Lunging slash

### 🖌️ a3007 Two quick slashes

### 🖌️ a3008 Dash through fire

### 🈲 a3012 Grab

### 🖌️ a3013 Burst after a missed grab

### 🖌️ a3014 Burst of fire

### 🖌️ a3015 Stop short

### 🖌️ a3016 Two sweeps of fire

### 🖌️ a3017 Slash out of the fire

### 🖌️ a3019 Beam

### 🖌️ a3024 Flying slash
