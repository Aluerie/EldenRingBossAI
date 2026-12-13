---
hide:
  - navigation
  - toc
---

# 🐎 Loretta, Knight of the Haligtree

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How Loretta, Knight of the Haligtree picks her next move, read from her decompiled AI script (`325200_battle.lua`) and her animation timelines. She fights on horseback at the Haligtree Promenade. She shares her model with [[Royal Knight Loretta|👻 Royal Knight Loretta]], whose script is a variant of hers.

New to these charts? [[How to Read|📖 How to read them]].

## 🔎 At a glance

The charts below at a glance: every roll's moves, with their share of it. Click a move for its card.

**Picking a new action**

<div class="bossai" data-boss="c3252" data-chart="choice" data-tldr></div>

**HP 50–80%**

<div class="bossai" data-boss="c3252" data-chart="p1hp" data-tldr></div>

**Phase 2**

<div class="bossai" data-boss="c3252" data-chart="p2" data-tldr></div>

**Phase 2, arrow ready**

<div class="bossai" data-boss="c3252" data-chart="arrow" data-tldr></div>

**Sword follow-ups**

<div class="bossai" data-boss="c3252" data-chart="follow" data-tldr></div>

**Sorcery follow-ups**

<div class="bossai" data-boss="c3252" data-chart="magic" data-tldr></div>

## 📊 Stats

On a first playthrough (NG), from the game's params, with the area's multipliers included.

| Stat | Haligtree Promenade |
|---|---|
| HP | 13,398 |
| Poise | 80 |
| Damage multiplier | ×3.80 (included in every number on this page) |
| Parries before a riposte | 1 |
| Takes more damage from | Nothing |
| Takes less damage from | Standard, slash, strike, pierce (−10%), magic, fire (−40%), holy (−20%) |
| Resistance to poison, scarlet rot, sleep | 400 |
| Resistance to blood loss, frostbite | 654 |
| Immune to | Madness, death blight |

Her glaive deals physical damage; her homing swords, soul darts and arrows deal magic damage, and her halberd charges both.

**Her sides.** Most of her checks split the space around her four ways: in front (100°), on her left, on her right (each from 50° to 160° off her front), and behind (40°). Her glaive attacks mostly come on her right; on her left she has a few slashes of her own (a3019 to a3022) and leaps back to cast.

## 🩸 Phases

| | What changes |
|---|---|
| Her first action | The **homing swords** (A11, a3013): they put SpEffect 13800 on her, which starts phase 1 |
| HP below 80% | The **greatbow arrows** (A19, A20) join her rolls at a weight of 100 next to weights of 10 to 40, and the **magic halberd charge** (A9) at 4–7.5 m in front or on her right; a few other weights at 4–7.5 m drop |
| HP below 50% | Her next action in front or on her right is the **phase change** (A8) |
| Phase 2 | The arrows leave her rolls, and the **long halberd charge** (A22) joins them within 4 m at a weight of 100. Every 20 s, an arrow comes first (the arrow chart) |

**The phase change** (a3009). 1.2 s in, SpEffect 13801 replaces 13800 for good, and SpEffect 5401 moves her onto the `a001_` animations: from then on her homing swords come 8 at a time instead of 5, her soul darts five at a time, and her arrows four at a time. At 2.2 s she casts the homing swords (a3025) wherever you are.

**The arrow timer.** The phase change also starts SpEffect 13803, which lasts 20 s and then turns into 13804. While 13804 is on, every new action comes from the arrow chart. Only a phase 2 arrow (a001_3028 or a001_3029) ends it: as it fires it puts SpEffect 13805 on her, which turns back into 13803 after 0.1 s, and the 20 s start over. The long halberd charge and the side gallop in that chart leave the timer as it is, so the next action comes from the arrow chart again.

## 🌳 Picking a new action

Checked every time her previous action ends, top to bottom. Many attacks go on into a follow-up from the charts further down; she only comes back here when none of their checks match.

<div class="bossai" data-boss="c3252" data-chart="choice"></div>

**Before her first action.** Until the homing swords (A11) have put SpEffect 13800 on her, the script has only that move, a gallop (A21, A40) from 12 m away while her HP is full, and the side gallop behind her. If you hurt her before she has cast it, she casts it from any distance. Its 1 s cooldown is soft: alone in its roll it still comes.

**Odd sides.** Below 50% HP, on her right she starts the phase change, but on her left or behind she gallops to the side (A42) instead. Beyond 20 m most tables only check whether you are in front of her.

## 💔 HP 50–80%

<div class="bossai" data-boss="c3252" data-chart="p1hp"></div>

The two arrows share a soft 20 s cooldown: after one of them, both drop to weight 1 for 20 s.

## 🌀 Phase 2

<div class="bossai" data-boss="c3252" data-chart="p2"></div>

The long halberd charge (A22) has a soft 20 s cooldown.

## 🏹 Phase 2, arrow ready

<div class="bossai" data-boss="c3252" data-chart="arrow"></div>

## 🔗 Sword follow-ups

Each attack has a point in its animation where the script checks where you are and can cut into the next attack. Nearly all of these look on her right, from 10° to 170° off her front ("on her right (160°)"); after the quick slash (a3007) and the moves on her left, on her left.

<div class="bossai" data-boss="c3252" data-chart="follow"></div>

"Nothing" means the check found no answer: the animation plays out and she picks a new action. A follow-up starts as soon as the animation allows it (CANCEL in the timeline), which is before its second check: the slash (a3000), the thrust (a3001), the slash and homing swords (a3006) and the thrust (a3015) only reach their second check when the first found nothing.

## ⚡ Sorcery follow-ups

These answers change with her phase and HP.

<div class="bossai" data-boss="c3252" data-chart="magic"></div>

**Branches that never run.** In phase 2 her homing swords are a001_3025, which sends the soul dart's signal (SpEffect 13816) instead of 13817, so they take the soul dart's answers, and the script's phase 2 answers to 13817 never come. Her homing swords and slash (a3017, a3018) only have answers in phase 2.

## 🎯 Reactions

Only while she isn't attacking (every attack puts SpEffect 5039 on her while it plays), and never while she sleeps.

<div class="bossai" data-boss="c3252" data-chart="react"></div>

The step back clears what she was doing. The script also catches your projectiles (within 10 m in front of her) and your items, but does nothing with them.

**Moves she never uses.** A41 (a step back) is never weighted. The script's after-attack step (`AfterAttackAct`) never runs: every act returns a chance of 0 for it.

## 🚪 Map events: outside the AI script

- **The first time**, she waits mounted (a30001) until you come near or hurt her. On later attempts the event places her at her start and waits for you to enter the arena (and for event flag 15002855).
- **Then** the event plays a20011 and the hoof stomp (a3005) on her, starts the AI of entity 15005850 (hers, or a group she is in) and, 2 s later, shows her health bar.
- **At 55% HP** a map event (15002861) ends, but nothing in it acts on her.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A10, a3012) in the heading. %%

### 🖌️ A1 Slash

### 🖌️ A2 Charging slash

### 🖌️ A3 Stepping heavy slash

### 🖌️ A4 Hoof stomp

### 🖌️ A5 Slash and homing swords

### 🖌️ A6 Quick slash

### 🖌️ A7 Veering slash

### 🖌️ A8 Phase change

### 🖌️ A9 Magic halberd charge

### 🖌️ A10 Buck

### 🖌️ A11 Homing swords (opening)

### 🖌️ A12 Slash to her left

### 🖌️ A13 Thrust to her left

### 🖌️ A14 Heavy slash

### 🖌️ A15 Soul dart

### 🖌️ A16 Homing swords

### 🖌️ A17 Leaping soul dart

### 🖌️ A18 Leaping homing swords

### 🖌️ A19 Greatbow arrow

### 🖌️ A20 Leaping greatbow arrow

### 🖌️ A21 Gallop

### 🖌️ A22 Long halberd charge

### 🖌️ A40 Gallop forward

### 🖌️ A42 Side gallop

### 🖌️ a3000 Slash

### 🖌️ a3001 Thrust

### 🖌️ a3002 Slash

### 🖌️ a3003 Charging slash

### 🖌️ a3004 Stepping heavy slash

### 🖌️ a3006 Slash and homing swords

### 🖌️ a3007 Quick slash

### 🖌️ a3011 Magic halberd charge

### 🖌️ a3015 Thrust

### 🖌️ a3016 Quick slash

### 🖌️ a3017 Homing swords and slash

### 🖌️ a3018 Homing swords and slash

### 🖌️ a3019 Slash to her left

### 🖌️ a3020 Thrust to her left

### 🖌️ a3021 Quick slash to her left

### 🖌️ a3022 Slash to her left

### 🖌️ a3023 Heavy slash

### 🖌️ a3024 Soul dart

### 🖌️ a3025 Homing swords

### 🖌️ a3026 Leaping soul dart

### 🖌️ a3028 Greatbow arrow

### 🖌️ a3029 Leaping greatbow arrow

### 🖌️ a3034 Long halberd charge

### 🖌️ a6001 Step back
