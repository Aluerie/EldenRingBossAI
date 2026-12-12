---
hide:
  - navigation
  - toc
---

# 🦋 Malenia, Blade of Miquella

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How Malenia picks her next move, read from her decompiled AI script (`212000_battle.lua`) and her animation timelines. One script runs both halves of the fight: **Malenia, Blade of Miquella**, and, once that health bar is empty, **Malenia, Goddess of Rot**.

New to these charts? [[How to Read|📖 How to read them]].

## 🔎 At a glance

The charts below at a glance: every roll's moves, with their share of it. Click a move for its card.

**Picking a new action**

<div class="bossai" data-boss="c2120" data-chart="choice" data-tldr></div>

**Slash follow-ups**

<div class="bossai" data-boss="c2120" data-chart="slash" data-tldr></div>

**Follow-ups of everything else**

<div class="bossai" data-boss="c2120" data-chart="other" data-tldr></div>

**Reactions**

<div class="bossai" data-boss="c2120" data-chart="react" data-tldr></div>

## 📊 Stats

On a first playthrough (NG), from the game's params, with the area's multipliers included.

| Stat | Value |
|---|---|
| HP | 18,473, then 80% of that again in phase 2 |
| Poise | 80 |
| Damage multiplier | ×3.796 (included in every number on this page) |
| Parries before a riposte | 3 |
| Takes less damage from | Holy (−40%), magic and lightning (−20%), physical (−10%) |
| Takes full damage from | Fire |
| Resistance to poison and scarlet rot | 1,481 |
| Resistance to sleep | 689 |
| Resistance to blood loss | 421 (a proc deals 70% of its usual damage) |
| Resistance to frostbite | 306 (a proc deals 70% of its usual damage) |
| Immune to | Madness, death blight |

## 🩸 Two phases

She can't die in the first phase. When a hit takes her HP down to 1, a map event plays the cutscene, gives her a new health bar with 80% of her HP, and starts **phase 2** with Scarlet Aeonia (a20002).

**In phase 2:**

- New moves join her rolls: the thrust (A10, A11), the flying thrusts (A12), the clones (A13) and Scarlet Aeonia (A14).
- Rot butterflies burst with her thrusts and the long leap.
- She runs up to you half the time. In phase 1 she always walks, unless you are 30 m away.
- She steps in (A23) much more often, and strafes (A22) only at 2.6–5.4 m.

Three moves wait for her HP. Until she has used one for the first time, its weight is 0 above the threshold and 20 times higher below it, so it comes almost at once. After that it is an ordinary move with a long cooldown, in both phases.

| Her HP | Move |
|---|---|
| 72% or less, either phase | **Flurry of slashes** (A16) |
| 64% or less, phase 2 | **Clones** (A13) |
| 42% or less, phase 2 | **Scarlet Aeonia** (A14) |

The thresholds only hold for her own picks. Some follow-ups and reactions below go straight to the same moves with no look at her HP.

## 💗 Healing

Her attacks carry an effect that gives her HP back when they hit. The share of her full HP depends on the attack:

| Attack | Her HP back |
|---|---|
| The second hits of the flurry (a3038) | 0.4% |
| Slashes, kicks, each slash of the flurry | 1.6% |
| Heavy double slash, long leap, thrusts, first hit of a flying thrust | 3.2% |
| Scarlet Aeonia, both hits | 4.8% |
| Lunges (a3013, a3014) | 6.4% |
| Grab, second flying thrust, dashing thrust, the big hits of the clones | 10.6% |

## 🌳 Picking a new action

Checked every time her previous action ends, top to bottom.

<div class="bossai" data-boss="c2120" data-chart="choice"></div>

The act numbers are the script's own function names (A14 is `Act14`), and the a30xx codes are her animation ids.

## ⚔️ Slash follow-ups

Each slash has a point in its animation where the script checks how far away you are and can cut into the next attack. She never checks your side here, only the distance, and whether you are guarding: up close that makes the **kick** (a3020) the likeliest answer.

<div class="bossai" data-boss="c2120" data-chart="slash"></div>

\* **The script fails.** The script adds up its chances with a variable that is never set (`Atk3036`). The game stops the calculation there, and the slash simply ends. The same kind of mistake ends every sequence after the slash with a leap back (a3027) and the kick out of a stagger (a3021).

## 🎯 Follow-ups of everything else

The same checks for her other moves.

<div class="bossai" data-boss="c2120" data-chart="other"></div>

\** **After a missed grab at low HP**, 4.8–12.8 m away in phase 2: at 72% HP or less the flurry (a3038) takes over 97% of the roll if it wasn't used yet, and at 64% and 42% the clones and Scarlet Aeonia join it the same way.

The flurry, the long leap (a3006), the clones, Scarlet Aeonia and the delayed four-slash dash (a3033) have no follow-up at all. She always goes back to picking a new action after them.

## ⚡ Reactions

<div class="bossai" data-boss="c2120" data-chart="react"></div>

\*** **The stagger counter.** Her first flinch starts a 10 s timer. If you make her flinch again before it runs out, she can break out of it: in phase 1 at 59%, growing by 10% for every second since the first flinch; in phase 2 at 39%, growing by 8%. A counter resets the timer, so the next flinch starts over.

- **When you parry her.** Your first two parries only stagger her, and half a second later she answers from the chart above. The third opens her to a riposte.
- **The short hop** (a3039) also protects her phase: during it the event that ends phase 1 can't run.

## 🚪 Map events: outside the AI script

- **Start.** On the first try she opens the fight with a leap (a3006) right after the cutscene. On later tries she waits until you enter the arena, and the AI starts at once.
- **The clones.** Four copies of her wait hidden in the arena. While a3037 plays, an event brings each to her place, 1.9, 2.5, 3.3 and 4.2 s in, and has it attack once.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A14, a3012) in the heading. %%

### 🖌️ A1 Slash

### 🖌️ A2 Quick slash

### 🖌️ A3 Heavy double slash

### 🖌️ A4 Dashing slash

### 🖌️ A7 Circle step, left

### 🖌️ A8 Circle step, right

### 🖌️ A9 Four-slash dash

### 🖌️ A10 Thrust

### 🖌️ A11 Broken-off thrust

### 🖌️ A12 Flying thrusts

### 🖌️ A13 Clones

### 🖌️ A14 Scarlet Aeonia

### 🈲 A15 Grab

### 🖌️ A16 Flurry of slashes

### 🖌️ A22 Strafe

### 🖌️ A23 Step in

### 🖌️ a3001 Second slash

### 🖌️ a3002 Turning slash

### 🖌️ a3003 Third slash

### 🖌️ a3004 Slash and thrust

### 🖌️ a3005 Delayed slash

### 🖌️ a3006 Long leap

### 🖌️ a3008 Dashing slash

### 🖌️ a3009 Late slash

### 🖌️ a3013 Lunge

### 🖌️ a3014 Lunge

### 🖌️ a3015 Leap back

### 🖌️ a3016 Thrust

### 🖌️ a3017 Flying thrusts

### 🖌️ a3019 Scarlet Aeonia

### 🖌️ a3020 Kick

### 🖌️ a3021 Kick out of a stagger

### 🈲 a3022 Grab

### 🖌️ a3024 Quick slash

### 🖌️ a3025 Circle step, left

### 🖌️ a3026 Circle step, right

### 🖌️ a3027 Slash and leap back

### 🖌️ a3030 Four-slash dash

### 🖌️ a3031 Dash out of the thrust

### 🖌️ a3032 Dashing thrust

### 🖌️ a3033 Delayed four-slash dash

### 🖌️ a3034 Four slashes

### 🖌️ a3036 Slash and step back

### 🖌️ a3037 Clones

### 🖌️ a3038 Flurry of slashes

### 🖌️ a3039 Short hop back

### 🖌️ a6000 Step in

### 🖌️ a6002 Side step, left

### 🖌️ a6003 Side step, right
