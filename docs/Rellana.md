---
hide:
  - navigation
  - toc
---

# 🌙 Rellana, Twin Moon Knight

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How Rellana picks her next move, read from her decompiled AI script (`530000_battle.lua`) and her animation timelines.

New to these charts? [[How to Read|📖 How to read them]].

## 🔎 At a glance

The charts below at a glance: every roll's moves, with their share of it. Click a move for its card.

**Picking a new action**

<div class="bossai" data-boss="c5300" data-chart="choice" data-tldr></div>

**Slash follow-ups**

<div class="bossai" data-boss="c5300" data-chart="slash" data-tldr></div>

**Magic and side steps**

<div class="bossai" data-boss="c5300" data-chart="magic" data-tldr></div>

**Reactions**

<div class="bossai" data-boss="c5300" data-chart="react" data-tldr></div>

## 📊 Stats

On a first playthrough (NG), from the game's params, with the area's multipliers included, and without any Scadutree Blessing.

| Stat | Value |
|---|---|
| HP | 29,724 |
| Poise | 120 |
| Damage multiplier | ×5.666 (included in every number on this page) |
| Parries before a riposte | 2 |
| Takes less damage from | Slash and magic (−40%), fire (−25%), standard, strike and holy (−20%) |
| Takes full damage from | Pierce, lightning |
| Resistance to poison, scarlet rot, sleep | 296 |
| Resistance to blood loss, frostbite | 408 (a proc deals 65% of its usual damage) |
| Immune to | Madness, death blight |

**Why the multiplier is so high.** The Shadow of the Erdtree scales its enemies twice: the attack power like a late base-game area (×3.777), then the damage itself once more (×1.5 here).

## 🩸 HP thresholds and phase 2

| Her HP | What changes |
|---|---|
| Below 72% | The **two great magic swings** (A20) join her rolls |
| Below 55% | She **sets her swords alight** (A10), and **phase 2** starts |
| Below 24% | The **twin moons** (A26) join her rolls |

Each new move has its weight multiplied by 1000 until she has used it once, so it comes the next time she picks an action at a distance where it is in the roll. Two things can hold it back:

- **The roll at 11–20 m in phase 1 doesn't have A10 in it.** At that distance she can't start phase 2, however low her HP is.
- **The twin moons** are out of the roll while she stands in one marked part of the arena, and for 2 s after.

**In phase 2:**

- One sword burns and the other glows with magic. Each hit deals 453 more, fire or magic, or both when the swords strike as one, and many slashes throw a wave or a burst of fire as well.
- She opens with the **enchanted opening** (A11) as soon as you are closer than 20 m.
- She runs up to you before an attack. In phase 1 she walks, unless you are 30 m away.
- She stops strafing (A32).
- The **long combo** (a3022) joins her follow-ups, and her side steps throw a magic wave.

## 🌳 Picking a new action

Checked every time her previous action ends, top to bottom.

<div class="bossai" data-boss="c5300" data-chart="choice"></div>

\* These four aren't checks of their own in the script. They are moves in the ordinary rolls, but with a weight of 1,000 to 15,000 next to weights of 5 to 40.

**Small shifts.** For 15 s after a side step with a wave (a20022, a20023) she favours the leaping slash (×1.5), the twin moons (×2) and stepping in (×2.4), and uses the magic waves (A23, A25) half as much. For 3 s after stepping in, the circling slashes (A7, A8) have a tenth of their weight, and she doesn't strafe or step back.

The act numbers are the script's own function names (A14 is `Act14`), and the a30xx codes are her animation ids.

## ⚔️ Slash follow-ups

Each attack has a point in its animation where the script checks how far away you are and can cut into the next one. She never checks your side, only the distance. From farther than about 5 m most of her slashes end the sequence.

<div class="bossai" data-boss="c5300" data-chart="slash"></div>

The five slashes (a3021), the long combo (a3022) and the finishers a3008, a3010 and a3012 always end a sequence.

## ✨ Magic and side steps

<div class="bossai" data-boss="c5300" data-chart="magic"></div>

## ⚡ Reactions

She reacts to projectiles and items only while she walks, runs or steps in, never during an attack.

<div class="bossai" data-boss="c5300" data-chart="react"></div>

- **When you parry her.** Your first parry only staggers her (a20010 or a20011, by the side of her attack), with no answer of her own. The second opens her to a riposte.

## 🚪 Map events: outside the AI script

- **Start.** She stands still until you enter the arena, and the AI starts half a second later.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A14, a3012) in the heading. %%

### 🖌️ A1 First slash

### 🖌️ A2 Opening slash

### 🖌️ A3 Double cut

### 🖌️ A4 Both swords

### 🖌️ A5 Leaping slash

### 🖌️ A6 Spinning dash

### 🖌️ A7 Circling slashes, left

### 🖌️ A8 Circling slashes, right

### 🖌️ A9 Five slashes

### 🖌️ A10 Swords alight

### 🖌️ A11 Enchanted opening

### 🖌️ A20 Two great magic swings

### 🖌️ A21 Magic missiles

### 🖌️ A22 Magic missiles and dive

### 🖌️ A23 Magic wave

### 🖌️ A25 Quick magic wave

### 🖌️ A26 Twin moons

### 🖌️ A30 Run up

### 🖌️ A32 Strafe

### 🖌️ A33 Step in

### 🖌️ A34 Step back

### 🖌️ a3000 First slash

### 🖌️ a3001 Second slash

### 🖌️ a3002 Crossing slash

### 🖌️ a3003 Slash

### 🖌️ a3004 Quick slash

### 🖌️ a3005 Wide slash

### 🖌️ a3006 Opening slash

### 🖌️ a3007 Heavy slash

### 🖌️ a3008 Crossing finisher

### 🖌️ a3009 Double cut

### 🖌️ a3010 Low slash

### 🖌️ a3011 Both swords

### 🖌️ a3012 Both swords, second blow

### 🖌️ a3013 Leaping slash

### 🖌️ a3015 Two fast slashes

### 🖌️ a3016 Slash, wait, slash

### 🖌️ a3017 Slash and leap back

### 🖌️ a3018 Diving slashes

### 🖌️ a3019 Circling slashes, left

### 🖌️ a3020 Circling slashes, right

### 🖌️ a3021 Five slashes

### 🖌️ a3022 Long combo

### 🖌️ a3026 Five magic waves

### 🖌️ a3027 Fire spin

### 🖌️ a3030 Two great magic swings

### 🖌️ a3031 Magic missiles

### 🖌️ a3032 Magic missiles, again

### 🖌️ a3033 Magic wave

### 🖌️ a3034 Magic wave after a combo

### 🖌️ a3035 Quick magic wave

### 🖌️ a3036 Twin moons

### 🖌️ a6000 Step in

### 🖌️ a6002 Side step, left

### 🖌️ a6003 Side step, right

### 🖌️ a20022 Side step with a wave, left

### 🖌️ a20023 Side step with a wave, right
