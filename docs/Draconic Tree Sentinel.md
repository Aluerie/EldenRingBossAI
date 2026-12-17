---
hide:
  - navigation
  - toc
---

# 🛡️ Draconic Tree Sentinel

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How the Draconic Tree Sentinel picks his next move, read from his decompiled AI script (`325000_battle.lua`) and his animation timelines. Two are placed in the game, both running this script:

- **The boss** in the Capital Outskirts.
- **Another one** in Crumbling Farum Azula.

He fights on horseback, with a weapon on his right and a shield on his left, and the script picks by which side of him you are on as much as by distance. Below 60% HP he puts lightning on his weapon: phase 2, a loop of three tables.

New to these charts? [[How to Read|📖 How to read them]].

## 🔎 At a glance

The charts below at a glance: every roll's moves, with their share of it. Click a move for its card.

**Phase 1: picking a new action**

<div class="bossai" data-boss="c3250" data-chart="choice" data-tldr></div>

**Phase 2: the first 35 s of lightning**

<div class="bossai" data-boss="c3250" data-chart="lightning" data-tldr></div>

**Phase 2: after 35 s of lightning**

<div class="bossai" data-boss="c3250" data-chart="charged" data-tldr></div>

**Phase 2: after the lightning burst**

<div class="bossai" data-boss="c3250" data-chart="spent" data-tldr></div>

**Follow-ups**

<div class="bossai" data-boss="c3250" data-chart="follow" data-tldr></div>

## 📊 Stats

On a first playthrough (NG), from the game's params, with each area's multipliers included.

| Stat | Capital Outskirts | Crumbling Farum Azula |
|---|---|---|
| HP | 8,398 | 13,362 |
| Poise | 80 | 80 |
| Damage multiplier | ×2.673 | ×3.53 |
| Parries before a riposte | 1 | 1 |
| Takes less damage from | Slash (−35%), fire, lightning (−40%), magic, holy (−20%), standard, strike, pierce (−10%) | The same |
| Resistance to poison, scarlet rot, sleep | 338 | 346 |
| Resistance to blood loss, frostbite | 553 | 566 |
| Immune to | Madness, death blight | The same |

**His size.** His collision radius (NpcParam `hitRadius`) is 1.1 m. The tables' distances are measured edge to edge, as the script does; only the run of the charging strike (A24) takes his radius off, stopping at 8.9 m.

**Sides.** The tables check "in front" as a cone of 80° (120° for his opening and the lightning infusion), then a 160° cone on each side, from 10° to 170° off his front. What is left is "behind": the back 20°.

**He rarely comes to you.** No act walks or runs up to you, apart from the run before the charging strike (A24) and the walk before his opening. His attacks play where he stands; the fireballs, lightning and charges (A23, A24, A25) cover the distance.

## 🐴 Before his opening

Until he has played his opening (a3013, A6), he reads this table. The opening puts SpEffect 13707 on him for good.

<div class="bossai" data-boss="c3250" data-chart="open"></div>

## 🌳 Phase 1: picking a new action

Checked every time his previous action ends, top to bottom. Many attacks go on into a follow-up; he only comes back here when none of their checks match.

<div class="bossai" data-boss="c3250" data-chart="choice"></div>

- **His shield side.** Only on his left, within 2 m, do the shield attacks (A9 to A14) come in.
- **The fireballs** (A7, A22) share their cooldown: either one puts both on it for 15 s.

## ⚡ Phase 2: the lightning loop

Below 60% HP his next pick is the lightning infusion (A18, a3027). It puts SpEffect 13708 on him for good, and from then on he reads one of three tables, in a loop:

1. **The first 35 s of lightning** (13700 on him). SpEffect 5401 moves him onto animation group a001: his weapon attacks are the same, with lightning added. Homing lightning (A21) and the lightning spread (A26) join his rolls.
2. **After 35 s of lightning** (13702). The lightning slam (A19) joins: under 4 m, in front or on his left, it is his only move. Its follow-up, when you are within 15 m, is the lightning burst (a001_3032), which ends the lightning. Beyond 15 m it has no follow-up, and he stays in this table.
3. **After the lightning burst**, for 25 s (13706). He is back on animation group a000: no lightning on his weapon, but homing lightning and the spread stay in his rolls. When the 25 s are over, his next pick is the lightning infusion again, and the loop starts over.

**The first 35 s of lightning**

<div class="bossai" data-boss="c3250" data-chart="lightning"></div>

**After 35 s of lightning**

<div class="bossai" data-boss="c3250" data-chart="charged"></div>

**After the lightning burst**

<div class="bossai" data-boss="c3250" data-chart="spent"></div>

## 🔗 Follow-ups

Each attack has a point in its animation where the script checks where you are and can cut into the next attack.

<div class="bossai" data-boss="c3250" data-chart="follow"></div>

"Nothing" means the check found no answer: the animation plays out and he picks a new action.

- **On his right, within 5 m.** Almost every weapon follow-up checks the 160° cone on his right side. Straight in front of him, or on his left, his weapon combos stop after their first attack.
- **Chains.** The follow-up swings and slams have follow-ups of their own, so as long as you stay on his right within 5 m, a combo can go on for a long time.
- **In phase 2** the follow-ups play the same animation numbers, on group a001 while the lightning is on. The slam (A20) sends a different signal at its first point then (5037 instead of 5038), so its answer changes.

## 🎯 Reactions

He has none. The script answers a projectile fired at him from in front within 10 m, while he isn't attacking, but the answer adds no move: he goes on with what he was doing.

**When you parry him or break his poise.** The shared behaviour script (`c9997.hks`) gives him no extra parry resistance (none of SpEffects 6030 to 6032), so one parry staggers him (a8500). Both that stagger and a poise break (a8700) put SpEffect 13703 on him for a while; a hit while it is on makes him play a20000 to a20003, by the side the hit comes from.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A10, a3013) in the heading. %%

### 🖌️ A1 Swing

### 🖌️ A2 Quick swing

### 🖌️ A3 Shield strike

### 🖌️ A4 Heavy slam

### 🖌️ A5 Horse strike

### 🖌️ A6 Opening

### 🖌️ A7 Fireball

### 🖌️ A8 Fireball while backing off

### 🖌️ A9 Shield slash

### 🖌️ A10 Shield thrust

### 🖌️ A11 Two shield thrusts

### 🖌️ A12 Short shield slash

### 🖌️ A13 Another shield slash

### 🖌️ A14 Heavy shield thrust

### 🖌️ A15 Sideways shield slash

### 🖌️ A16 Quick slam

### 🖌️ A17 Slam

### 🖌️ A18 Lightning infusion

### 🖌️ A19 Lightning slam

### 🖌️ A20 Slam (a3029)

### 🖌️ A21 Homing lightning

### 🖌️ A22 Fireball (variant)

### 🖌️ A23 Shield strike and charge

### 🖌️ A24 Charging strike

### 🖌️ A25 Advancing swing

### 🖌️ A26 Lightning spread

### 🖌️ A40 Walk in

### 🖌️ A41 Side step

### 🖌️ a3001 Second swing

### 🖌️ a3002 Follow-up swing

### 🖌️ a3004 Slam with shockwave

### 🖌️ a3010 Long slam

### 🖌️ a3032 Lightning burst
