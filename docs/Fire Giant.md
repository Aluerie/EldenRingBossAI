---
hide:
  - navigation
  - toc
---

# ⛰️ Fire Giant

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How the Fire Giant picks his next move, read from his decompiled AI script (`476000_battle.lua`), his animation timelines and the map's event script. He is two characters in the Mountaintops of the Giants: one for each phase, both running this script.

- **Phase 1** (NpcParam 47600050, animation group a000) has two tables: the second starts with the flare-up (A9), below 60% of his HP or when a part of his body breaks.
- **Phase 2** (NpcParam 47601050, animation group a001) starts after a cutscene, when phase 1's body runs out of HP. Its moves are new, and its tables change with what he did in the last 30 to 60 s.

New to these charts? [[How to Read|📖 How to read them]].

## 🔎 At a glance

The charts below at a glance: every roll's moves, with their share of it. Click a move for its card.

**Phase 1: picking a new action**

<div class="bossai" data-boss="c4760" data-chart="choice" data-tldr></div>

**Phase 1: after the flare-up**

<div class="bossai" data-boss="c4760" data-chart="fire" data-tldr></div>

**Phase 2: picking a new action**

<div class="bossai" data-boss="c4760" data-chart="phase2" data-tldr></div>

**Phase 2: within 60 s of a 12760 move**

<div class="bossai" data-boss="c4760" data-chart="p2a" data-tldr></div>

**Phase 2: within 30 s of a 12761 move**

<div class="bossai" data-boss="c4760" data-chart="p2b" data-tldr></div>

**Phase 2: within both**

<div class="bossai" data-boss="c4760" data-chart="p2ab" data-tldr></div>

**Follow-ups**

<div class="bossai" data-boss="c4760" data-chart="follow" data-tldr></div>

## 📊 Stats

On a first playthrough (NG), from the game's params, with the area's multipliers included.

| Stat | Phase 1 | Phase 2 |
|---|---|---|
| HP | 22,898 | 43,263 (his health bar) |
| Poise | 120 | 120 |
| Damage multiplier | ×3.53 | ×3.53 |
| Parries before a riposte | None: no animation of his has a parry window | None |
| Takes more damage from | Slash (+10%) | The same |
| Takes less damage from | Fire (−50%), holy (−20%) | The same |
| Resistance to poison, scarlet rot, blood loss, sleep | 566 | 566 |
| Resistance to frostbite | 1,217 | 1,217 |
| Immune to | Madness, death blight | The same |

**One health bar for both phases.** The bar shows phase 2's body. The map event passes the damage phase 1's body takes on to it, and phase 2 starts when phase 1's body is at 0 HP, so if every point is passed on, the bar has 20,365 HP (47%) left by then.

**His size.** His collision radius (NpcParam `hitRadius`) is 10 m in phase 1 and 7 m in phase 2. The tables' distances are measured edge to edge, so a distance below 0 means you are under him; the approaches take his radius off, and the cards give them as the script measures them.

**Under him.** The side checks only count you between −6 m and 99 m away (−11 m for "in front" in phase 1). Deeper under him than that, every side check fails, and he reads the last row of the distance band ("behind").

## 🌳 Phase 1: picking a new action

Checked every time his previous action ends, top to bottom. A few attacks go on into a follow-up; he only comes back here when none of their checks match.

<div class="bossai" data-boss="c4760" data-chart="choice"></div>

\* When you are 10 m or more above him and within 15 m across, the script multiplies some weights of the roll it then reads: in phase 1, the snow sweep (A4), the lunging strike (A6), the fell sun (A8) and the body roll (A14) by 1,000, the sideways roll (A16) by 10,000. Wherever they are in the roll, he nearly always picks one of them. In phase 2: the two fell suns (A27) and the sideways roll the other way (A34) by 1,000, the sideways roll (A30) by 10,000.

- **The flare-up** (A9) comes once phase 1's body is at 60% of its HP or less (the bar then shows about 79%, if every point is passed on), or once a part of his body has broken (see below). It puts SpEffect 12705 on him for good, and he reads the next table from then on.
- **Cut short.** The lunge (A12), the body roll (A14), the sideways sweep (A15) and the sideways roll (A16) end on a signal (5032) that makes him drop the rest of the animation and pick a new action at once.

**A flare-up that may not come.** Within 20 m, the flare-up starts with the body roll (a3014), with a3020 queued behind it. The body roll's own signal (5032) clears everything queued, so by the script he never reaches a3020 that way: he picks again, and as long as you stay within 20 m, the body roll comes again.

## 🔥 Phase 1: after the flare-up

<div class="bossai" data-boss="c4760" data-chart="fire"></div>

The fireball (A7), the fell sun (A8) and the fire hand crush (A13) come in only now.

## 🦵 Breaking his parts

Phase 1's body has two parts the map event gives 225 HP each (parts 8 and 9). For every 25 HP a part loses, the event puts a SpEffect on him with its own visual effect (12730 to 12738 for part 9, 12740 to 12748 for part 8). When a part is at 0, it puts SpEffect 12750 on him; the next hit on that part makes the shared behaviour script (`c9997.hks`) play a20010, which puts SpEffect 12752 on him. From then on his next pick is the flare-up (A9), whatever his HP, and the event makes both parts unbreakable (99,999 HP).

## 🌋 Phase 2

When phase 1's body runs out of HP, a cutscene plays, and phase 2's body appears in its place, playing a001_20000: a strike, then pillars of fire. Its AI starts when you hit it or come within 70 m, and SpEffect 12780 goes on it then.

Many of his moves put a SpEffect on him as they start, and his tables look for them:

- **12760, for 60 s**: the fire stream (A20), the fire spray (A21), the crawling charge (A25), the volcano (A28), the strike and fire pillars (A29).
- **12761, for 30 s**: the heavy strike (A23), the heaviest strike (A24), the two fell suns (A27).

While one is on, the moves that set it mostly leave his rolls (some go to 0), and the others take their place.

**The volcano** (A28) comes first, before any table, once his HP is at 60% or less, when you are 6 m or more away. It puts SpEffect 5020 on him, and the check doesn't come again. If phase 1's damage is passed on in full, phase 2 starts at 47%, so the volcano is his first move as soon as you are 6 m away.

**With neither on him**

<div class="bossai" data-boss="c4760" data-chart="phase2"></div>

**Within 60 s of a 12760 move**

<div class="bossai" data-boss="c4760" data-chart="p2a"></div>

**Within 30 s of a 12761 move**

<div class="bossai" data-boss="c4760" data-chart="p2b"></div>

**Within both**

<div class="bossai" data-boss="c4760" data-chart="p2ab"></div>

\* See the footnote under phase 1.

## 🔗 Follow-ups

Each of these attacks has a point in its animation where the script checks where you are and can cut into the next attack.

<div class="bossai" data-boss="c4760" data-chart="follow"></div>

"Nothing" means the check found no answer: the animation plays out and he picks a new action. Every check also needs you within 40 m (the flare-up's, 99 m).

## 🎯 Reactions

He has none: the script answers no projectile, item or hit of yours.

## 🚪 Map events: outside the AI script

- **The start.** Phase 1's AI starts when you hit him or come within 120 m. His health bar appears then, reading "Fire Giant", for phase 2's body (see "One health bar for both phases").
- **Parts and phase 2.** See above.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A10, a3002) in the heading. %%

### 🖌️ A1 Strike

### 🖌️ A2 Strike and follow-up

### 🖌️ A3 Two slashes, backing off

### 🖌️ A4 Snow sweep

### 🖌️ A5 Two stomps

### 🖌️ A6 Lunging strike

### 🖌️ A7 Fireball

### 🖌️ A8 Fell sun

### 🖌️ A9 Body roll and flare-up

### 🖌️ A10 Charging strike

### 🖌️ A11 Leap back and slash

### 🖌️ A12 Lunge

### 🖌️ A13 Fire hand crush

### 🖌️ A14 Body roll

### 🖌️ A15 Sideways sweep

### 🖌️ A16 Sideways roll

### 🖌️ A17 Side stomp

### 🖌️ A18 Slow strike

### 🖌️ a3002 Second strike

### 🖌️ a3004 Slash, coming back in

### 🖌️ a3009 Fell sun

### 🖌️ a3015 Forward slash

### 🖌️ A20 Fire stream

### 🖌️ A21 Fire spray

### 🖌️ A22 Strike and follow-up

### 🖌️ A23 Heavy strike

### 🖌️ A24 Heaviest strike

### 🖌️ A25 Crawling charge

### 🖌️ A26 Two fireballs

### 🖌️ A27 Two fell suns

### 🖌️ A28 Volcano

### 🖌️ A29 Strike and fire pillars

### 🖌️ A30 Sideways roll

### 🖌️ A31 Strike

### 🖌️ A32 Close strike

### 🖌️ A33 Lunge and follow-up

### 🖌️ A34 Sideways roll, other way

### 🖌️ A40 Turn

### 🖌️ a001_3003 Second strike

### 🖌️ a001_3014 Fire shot

### 🖌️ a001_3016 Two quick hits
