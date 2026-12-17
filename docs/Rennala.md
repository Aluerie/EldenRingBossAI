---
hide:
  - navigation
  - toc
---

# 🌕 Rennala, Queen of the Full Moon

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How Rennala picks her next move, read from her two decompiled AI scripts and her animation timelines. The fight in the Raya Lucaria Grand Library has two parts, and each is a character of its own:

- **Phase 1**, floating among her scholars: `203000_battle.lua`. Most of this part is run by the map's event script, not by her AI.
- **Phase 2**, after a cutscene: another character with its own script, `203100_battle.lua`. Her cards are marked SA.

New to these charts? [[How to Read|📖 How to read them]].

## 🔎 At a glance

The charts below at a glance: every roll's moves, with their share of it. Click a move for its card.

**Phase 1: picking a new action**

<div class="bossai" data-boss="c2030" data-chart="choice" data-tldr></div>

**Phase 2: picking a new action**

<div class="bossai" data-boss="c2031" data-chart="choice" data-tldr></div>

**Phase 2: follow-ups**

<div class="bossai" data-boss="c2031" data-chart="follow" data-tldr></div>

## 📊 Stats

On a first playthrough (NG), from the game's params, with the area's multipliers included.

| Stat | Phase 1 | Phase 2 |
|---|---|---|
| HP | 3,494 | 4,097 |
| Poise | None to break (−1) | 80 |
| Damage multiplier | ×1.831 | ×1.831 |
| Parries before a riposte | None of her attacks can be parried | None |
| Takes more damage from | Standard, slash, pierce (+10%) | The same |
| Takes less damage from | Magic (−80%), fire, lightning, holy (−20%) | Magic (−80%), fire, lightning, holy (−40%) |
| Resistance to poison, scarlet rot, frostbite | 327 | 535 |
| Resistance to blood loss | 327 | 327 |
| Immune to | Sleep, madness, death blight | The same |

==Damage numbers on the cards include the ×1.831.== Almost all of her damage is magic; only her staff swings deal strike damage too.

**Her size.** Her collision radius (NpcParam `hitRadius`) is 0.6 m in phase 1 and 0.8 m in phase 2.

## 🛡️ Phase 1: the barrier

She starts phase 1 inside a barrier (SpEffect 14361): she takes no damage of any kind. The map's event script, not her AI, takes it down:

1. When the fight starts, one scholar starts to glow (SpEffect 14394), picked at random. A glowing scholar sings (its a3010 to a3012 put SpEffect 14396 on it), and loses its glow when it takes damage.
2. Once no scholar glows and none sings, the barrier goes one step down: 14361 becomes 14368, then 14369. Each has its own look, and each keeps all damage out. Then another scholar starts to glow.
3. The third time, the barrier breaks: SpEffect 14357 goes on her and her AI picks again, so she **falls** (A3).

She takes no damage until 5.7 s into the fall (SpEffect 14578, which 14579 takes away), and lies on the floor from 3.8 s to 10.4 s (SpEffect 14358). 10 s after she lands, another scholar starts to glow. When a scholar sings while she lies there, the map event stands her up (SpEffect 14356), and her next action is the **rising burst** (A4): its SpEffect 14387 turns into 14361, the barrier.

## 🌳 Phase 1: picking a new action

Checked every time her previous action ends, top to bottom.

<div class="bossai" data-boss="c2030" data-chart="choice"></div>

**Before her first fall she never attacks.** The song (A2) needs SpEffect 14359, which the fall puts on her for good; until then every action is a drift (A20).

**The song** calls one scholar within 10 m of her (SpEffect 14351): it moves to a new spot (its a3006), then plays a3003. The song's second part (a3001) signals the scholars at 5.1 s and 5.4 s. Only a called scholar answers, while it has SpEffect 14354 (the first 10 s of its a3003): the first signal starts its a3004, the second its a20001, which fires a bullet.

## 🌕 Phase 2: picking a new action

Phase 2 starts with her entrance (a20005, played by the map event): she gathers for 4 s, then the same shots as the charged volley (SA16): 183 magic each from 4.2 s to 6.1 s, and 458 at 6.1 s. After that, checked every time her previous action ends, top to bottom.

<div class="bossai" data-boss="c2031" data-chart="choice"></div>

\* Not a check of its own in the script: the walk in (SA41) is added to her first roll with a weight of 1,000,000.

- **The full moon** (SA5) needs ground 2 m around her on all sides (the script checks eight directions). Within 5 m she casts it only above 60% HP.
- **Right after a shot** means the end of one of her attacks that puts SpEffect 5032 on her (the shots SA1 to SA4, SA9, SA16 and the leap back a3015), or 5031 (the three bursting shots, SA8). Between 5 and 10 m, the swings then come at most once every 10 s.
- Her cooldowns at weight 5 or 10 are not soft: next to weights of 15 to 80 they still count.

## 🐺 Her summons

Below 60% HP, the four summons join her rolls with weights of 30 to 200. Each comes once per fight (its event flag stays set), and none within 15 s of another (timer 2). The summon animation sends a SpEffect, and the map event brings the summon in beside her:

| Card | Animation | SpEffect | Summon | Event flags (in, gone) |
|---|---|---|---|---|
| SA25 | a3030 | 14575 | Flying Dragon | 14003970, 14003971 |
| SA26 | a3031 | 14580 | Bloodhound Knight | 14003920, 14003921 |
| SA27 | a3032 | 14585 | Troll | 14003960, 14003961 |
| SA28 | a3033 | 14595 | Four wolves | 14003935, 14003936 |

**While a summon fights, she doesn't attack.** From 5.9 s into the summon, SpEffect 14590 stays on her, and every new action is the top of the chart: a step back (SA43) once, then keeping away (SA47) or turning to you (SA42). When the summon dies (or all four wolves do), the map event clears 14590 and makes her pick again.

## 🔗 Phase 2 follow-ups

<div class="bossai" data-boss="c2031" data-chart="follow"></div>

**Follow-ups that never play.** The comet (SA4) watches for signal 5026 and the swings (SA12, SA13) for 5028, which would play a3004 and a3011. None of her animations sends either signal.

## 🎯 Phase 2 reactions

"Not summoning" means no SpEffect 5034, which her summon animations carry from start to end.

<div class="bossai" data-boss="c2031" data-chart="react"></div>

## 🚪 Map events: outside the AI script

- **Start.** Phase 1 begins when you enter the arena or hit her. Her AI starts and her health bar appears ("Rennala, Queen of the Full Moon") once you are inside the inner area.
- **Phase 2.** When phase 1 dies, a cutscene plays and the phase 2 character appears with its entrance (a20005) and a health bar of its own, under the same name.
- **After the fight.** A third, non-fighting Rennala takes her place.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A3, SA5, a3015) in the heading. %%

### 🖌️ A1 Lie still

### 🖌️ A2 Song

### 🖌️ A3 Fall

### 🖌️ A4 Rising burst

### 🖌️ A20 Drift

### 🖌️ SA1 Glintstone shot

### 🖌️ SA2 Sliding shots

### 🖌️ SA3 Sliding shots, other side

### 🖌️ SA4 Comet

### 🖌️ SA5 Full moon

### 🖌️ SA8 Three bursting shots

### 🖌️ SA9 Eight-shot volley

### 🖌️ SA12 Three swings

### 🖌️ SA13 Three stepping swings

### 🖌️ SA15 Staff swing

### 🖌️ SA16 Charged volley

### 🖌️ SA20 Leap back or teleport

### 🖌️ SA25 Summon the dragon

### 🖌️ SA26 Summon the Bloodhound Knight

### 🖌️ SA27 Summon the troll

### 🖌️ SA28 Summon the wolves

### 🖌️ SA41 Walk in

### 🖌️ SA42 Turn

### 🖌️ SA43 Step back

### 🖌️ SA47 Keep away

### 🖌️ a3007 Charged volley

### 🖌️ a3015 Leap back

### 🖌️ a3017 Teleport
