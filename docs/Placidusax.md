---
hide:
  - navigation
  - toc
---

# 🐉 Dragonlord Placidusax

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How Dragonlord Placidusax picks his next move, read from his decompiled AI script (`452000_battle.lua`), his animation timelines and the map's event script. He is one character (NpcParam 45200072) at Crumbling Farum Azula, with one health bar.

- **Phase 1** lasts until his HP is below 65%. Then he roars and vanishes (A30), which starts phase 2 for good (SpEffect 16890).
- **Phase 2** keeps most of his moves and adds his vanishes: attacks out of warps. Below 45% and 30% HP, a new move each comes first, once, and then joins his rolls.

New to these charts? [[How to Read|📖 How to read them]].

## 🔎 At a glance

The charts below at a glance: every roll's moves, with their share of it. Click a move for its card.

**Picking a new action**

<div class="bossai" data-boss="c4520" data-chart="choice" data-tldr></div>

**Follow-ups**

<div class="bossai" data-boss="c4520" data-chart="follow" data-tldr></div>

**Out of a vanish**

<div class="bossai" data-boss="c4520" data-chart="warps" data-tldr></div>

## 📊 Stats

On a first playthrough (NG), from the game's params, with the area's multipliers included.

| Stat | Value |
|---|---|
| HP | 26,652 |
| Poise | 160 |
| Damage multiplier | ×3.75 |
| Parries before a riposte | None: no animation of his has a parry window |
| Takes less damage from | Magic, fire, lightning and holy (−40%)<br>Standard, slash and strike (−35%)<br>Pierce (−10%) |
| Resistance to poison, scarlet rot, blood loss, frostbite | 542 |
| Immune to | Sleep, madness, death blight |

**His size.** His collision radius (NpcParam `hitRadius`) is 10 m. The script measures distances edge to edge, so a distance below 0 means you are under him; the cards give them as the script measures them.

## 🌳 Picking a new action

Checked every time his previous action ends, top to bottom. A few attacks go on into a follow-up; he only comes back here when none of their checks match.

<div class="bossai" data-boss="c4520" data-chart="choice"></div>

\* In phase 1, 50 m or more away, the lightning storm from afar (A19) has a weight of 9,999 instead of 30, and no cooldown: wherever it is in the roll, he nearly always picks it, again and again while you stay that far.

- **The sides.** "On his left" and "on his right" are 100° cones out to 16 m. Past 16 m only "behind him" (130°) is checked, and the rest goes by distance.
- **Phase 2's moves.** The vanish (A31) comes in with phase 2. The charge across the arena (A32) comes first, alone, the first time his HP is below 45%; the storm and fire beams (A33) the first time it is below 30%. Each joins his rolls after that, with a hard cooldown.
- **Gone in phase 2:** the foreleg strike (A7), the flying charge (A13), the charge (A14) and the lightning storm from afar (A19). After the storm and fire beams (A33), the lightning storm (A18) is gone too.
- **The phase change can wait.** Below 65% HP in phase 1, the roar (A30) has a weight of 10, and from 30 m the lightning storm from afar (A19) is in the same roll at 30, or 9,999 from 50 m. Far from him, phase 2 comes late.

## 🔗 Follow-ups

Each of these attacks has a point in its animation where the script checks where you are and can cut into the next attack.

<div class="bossai" data-boss="c4520" data-chart="follow"></div>

"Nothing" means the check found no answer: the animation plays out and he picks a new action. "To his front-left (180°)" is the half of the circle centred on his front-left.

After the fire breath (A8) or the tail sweep (A9), something always follows: the bite and fire breath (a20019) at most once every 40 s, and the move with no damage (a20020) otherwise.

## ⚡ Out of a vanish

After the roar that starts phase 2 he comes back charging (a3033), and after a vanish (A31) he is gone at once. Then up to three attacks follow, each from a warp: he appears 15 to 40 m from you, the distance depending on the attack, on a side with open ground. The bites out of a warp (a001_3003) and with sparks (a001_3006) and the flying charge (a001_3018) end it; a bite out of a warp can still go on into its own follow-up (fire breath or a bite with sparks).

<div class="bossai" data-boss="c4520" data-chart="warps"></div>

Which attack comes is kept in his numbered slot 10, which every end of the chain puts back to 0.

## 🎯 Reactions

He has none: the script answers no projectile, item or hit of yours.

## 🚪 Map events: outside the AI script

- **The start.** He lies still until you come into the arena, hurt him, or one of a few states lands on him (stateInfo 2, 5, 6, 260 or 436). Then he plays his entrance (a20000), his AI starts and his health bar appears.
- **Phase 2.** The roar (A30) sends a signal (5029) that makes the map event change the weather.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A10, a3002) in the heading. %%

### 🖌️ A1 Two bites

### 🖌️ A2 Lunging bite

### 🖌️ A3 Two bites with sparks

### 🖌️ A4 Bite, backing off

### 🖌️ A5 Lunging bite, to a side

### 🖌️ A6 Two heavy strikes

### 🖌️ A7 Foreleg strike

### 🖌️ A8 Fire breath

### 🖌️ A9 Tail sweep

### 🖌️ A13 Flying charge

### 🖌️ A14 Charge

### 🖌️ A15 Strike, then fire from afar

### 🖌️ A17 Lightning ball

### 🖌️ A18 Lightning storm

### 🖌️ A19 Lightning storm, from afar

### 🖌️ A30 Roar and vanish

### 🖌️ A31 Vanish

### 🖌️ A32 Vanish, then a charge across the arena

### 🖌️ A33 Storm and fire beams

### 🖌️ a3001 Two bites

### 🖌️ a3003 Bite

### 🖌️ a3004 Fire breath

### 🖌️ a3005 Fire breath, on

### 🖌️ a3006 Bite with sparks

### 🖌️ a3007 Two bites with sparks

### 🖌️ a3017 Strike and projectile

### 🖌️ a20019 Bite and fire breath

### 🖌️ a20020 No damage

### 🖌️ a001_3000 Two bites out of a warp

### 🖌️ a001_3001 Two bites out of a warp

### 🖌️ a001_3002 Lunging bite out of a warp

### 🖌️ a001_3003 Bite out of a warp

### 🖌️ a001_3006 Bite with sparks out of a warp

### 🖌️ a001_3018 Flying charge out of a warp
