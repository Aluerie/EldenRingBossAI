---
hide:
  - navigation
  - toc
---

# 🪓 Godrick the Grafted

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How Godrick picks his next move, read from his decompiled AI script (`475000_battle.lua`) and his animation timelines. Two bosses run this script:

- **Godrick the Grafted** in Stormveil Castle. Below 60% HP he grafts a dragon's head onto his arm: phase 2.
- **Godefroy the Grafted** in the Golden Lineage Evergaol, Altus Plateau. His row lacks the SpEffect that starts phase 2 (14780), so he keeps the phase 1 tables all fight.

New to these charts? [[How to Read|📖 How to read them]].

## 🔎 At a glance

The charts below at a glance: every roll's moves, with their share of it. Click a move for its card.

**Phase 1: picking a new action**

<div class="bossai" data-boss="c4750" data-chart="choice" data-tldr></div>

**Phase 2: picking a new action**

<div class="bossai" data-boss="c4750" data-chart="phase2" data-tldr></div>

**Follow-ups**

<div class="bossai" data-boss="c4750" data-chart="follow" data-tldr></div>

## 📊 Stats

On a first playthrough (NG), from the game's params, with each area's multipliers included.

| Stat | Godrick (Stormveil Castle) | Godefroy (Altus Plateau) |
|---|---|---|
| HP | 6,081 | 12,420 |
| Poise | 105 | 105 |
| Damage multiplier | ×1.495 | ×2.473 |
| Parries before a riposte | None: no animation of his has a parry window | None |
| Takes less damage from | Magic, fire, lightning (−20%), holy (−40%) | The same |
| Resistance to poison, scarlet rot, blood loss, frostbite, sleep | 319 | 335 |
| Immune to | Madness, death blight | The same |

==Damage numbers on the cards are Godrick's. Godefroy deals 65% more.== His axe and arms deal physical damage; the dragon head of phase 2 deals fire.

**His size.** His collision radius (NpcParam `hitRadius`) is 1.3 m. The script adds it to most of its distances, and the cards give them with it added: "approaches to 4.5 m" is 3 m plus his radius plus 0.2 m.

## 🌳 Phase 1: picking a new action

Checked every time his previous action ends, top to bottom. Many attacks go on into a follow-up; he only comes back here when none of their checks match.

<div class="bossai" data-boss="c4750" data-chart="choice"></div>

\* Not checks of their own in the script; the moves are added to the roll below with a weight of 200, next to weights of 10 to 60. "Out of his reach" is two pairs of map areas: when he stands in one area of a pair (the map event puts SpEffect 14790 or 14794 on him) and you in the other (14792 or 14796 on you).

- **The whirlwind** (A10) never comes in the first 10 s of the fight, nor for 15 s after A30 or A31 (timer 0).
- **The charging flurry** (A12) joins his rolls once his HP is down to 90%. In phase 2 no table has it.
- **The rock slams** (A16) change at 60% HP: three slams (a3031) instead of two (a20005). Only Godefroy ever gets there in phase 1.

## 🐉 Phase 2: the dragon head

When a hit leaves him below 60% HP, the shared behaviour script (`c9997.hks`) plays a20010, as long as he has SpEffect 14780 (only Godrick's row in Stormveil has it). a20010 puts SpEffect 14771 on him for good, which turns his wind shots (a3035, a3037) and the wind leap (a3036) into fire. 7.4 s in, SpEffect 14785 has the map event play a cutscene, put SpEffect 14750 on him (phase 2) and show the dragon head, then play a20011: fire breath from 3 s to 7.2 s (371 fire). Its follow-up comes at 7.2 s.

From then on he reads the table below, and his combos change: the lunging swings end on the dragon arm, and many follow-ups become the **dragon grab** (a3034) when you are within 3.5 m.

<div class="bossai" data-boss="c4750" data-chart="phase2"></div>

\* "You guarding" sets the dragon grab (A19) to 200 in whatever roll comes below.

## 🔗 Follow-ups

Each attack has a point in its animation where the script checks where you are and can cut into the next attack. The checks look all around him unless they say otherwise.

<div class="bossai" data-boss="c4750" data-chart="follow"></div>

"Nothing" means the check found no answer: the animation plays out and he picks a new action.

**The whirlwind's chain.** Under 20 m, the whirlwind mostly goes on into a step (a3032 or a3033 by the side you are on; a3014 or a3038 in phase 2), whose own follow-up at 1.4 s is the wind leap or the wind shots.

## 🎯 Reactions

<div class="bossai" data-boss="c4750" data-chart="react"></div>

\* One roll of 1 to 100 runs down the list: each move takes its share only while its conditions hold, and a share it can't take falls to the next move. The leap (A25) takes whatever is left.

**A reaction that never fires.** The script has an answer for you being knocked down (it would pick A7, A8 or A5 by distance), but it only watches you for falling off your horse (type 83), not for the knockdown it checks (type 90).

## 🚪 Map events: outside the AI script

- **Stormveil Castle.** The first time, a cutscene plays and he starts with a20000; on later attempts he waits until you enter the arena. Then his AI starts and his health bar appears, reading "Godrick the Grafted".
- **Phase 2.** See above: a cutscene, then a20011.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A10, a3012) in the heading. %%

### 🖌️ A1 Axe swing

### 🖌️ A2 Lunging swings

### 🖌️ A5 Leaping slam

### 🖌️ A6 Two swings

### 🖌️ A7 Heavy slam

### 🖌️ A8 Axe slam

### 🖌️ A9 Leaping strikes

### 🖌️ A10 Whirlwind

### 🖌️ A12 Charging flurry

### 🖌️ A16 Rock slams

### 🖌️ A17 Flame strikes

### 🖌️ A18 Fire breath

### 🖌️ A19 Dragon grab

### 🖌️ A20 Sweeping breath

### 🖌️ A21 Turn

### 🖌️ A22 Walk in

### 🖌️ A25 Leap

### 🖌️ A30 Rock slams, out of reach

### 🖌️ A31 Whirlwind, out of reach

### 🖌️ a3001 Lunging swings

### 🖌️ a3006 Leaping slam

### 🖌️ a3007 Backstep swing

### 🖌️ a3008 Overhead slam

### 🖌️ a3010 Close swing

### 🖌️ a3012 Arm swing and breath

### 🖌️ a3013 Fire breath

### 🖌️ a3017 Fire breath

### 🖌️ a3018 Dragon arm swing

### 🖌️ a3023 Quick swing

### 🖌️ a3024 Quick dragon swing

### 🖌️ a3025 Axe slam

### 🖌️ a3026 Advancing breath

### 🖌️ a3032 Wind step

### 🖌️ a3034 Dragon grab

### 🖌️ a3035 Wind shots

### 🖌️ a3036 Wind leap
