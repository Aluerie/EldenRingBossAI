---
hide:
  - navigation
  - toc
---

# 👻 Royal Knight Loretta

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How Royal Knight Loretta picks her next move, read from her decompiled AI script (`325210_battle.lua`) and her animation timelines. She fights on horseback at Caria Manor. She shares her model and animations with [[Loretta|🐎 Loretta, Knight of the Haligtree]], and her script is a variant of that one: most moves and checks are the same, but her HP thresholds bring different moves.

New to these charts? [[How to Read|📖 How to read them]].

## 🔎 At a glance

The charts below at a glance: every roll's moves, with their share of it. Click a move for its card.

**Picking a new action**

<div class="bossai" data-boss="c3252" data-chart="rk-choice" data-tldr></div>

**HP 50–80%**

<div class="bossai" data-boss="c3252" data-chart="rk-p1hp" data-tldr></div>

**Phase 2**

<div class="bossai" data-boss="c3252" data-chart="rk-p2" data-tldr></div>

**Sword follow-ups**

<div class="bossai" data-boss="c3252" data-chart="follow" data-tldr></div>

**Sorcery follow-ups**

<div class="bossai" data-boss="c3252" data-chart="rk-magic" data-tldr></div>

## 📊 Stats

On a first playthrough (NG), from the game's params, with the area's multipliers included.

| Stat | Caria Manor |
|---|---|
| HP | 4,215 |
| Poise | 80 |
| Damage multiplier | ×1.76 |
| Parries before a riposte | 1 |
| Takes more damage from | Nothing |
| Takes less damage from | Standard, slash, strike, pierce (−10%), magic, fire (−40%), holy (−20%) |
| Immune to | Every status |

==Damage on her own cards (SA1 to SA42) is Caria Manor's. The follow-up cards (a3000 to a6001) are shared with the Haligtree fight and show its damage: here she deals 46% of it.== Her glaive deals physical damage; her homing swords, soul darts and arrows deal magic damage, and her halberd charge both.

**Her sides.** Most of her checks split the space around her four ways: in front (100°), on her left, on her right (each from 50° to 160° off her front), and behind (40°). Her glaive attacks mostly come on her right; on her left she has a few slashes of her own (a3019 to a3022) and leaps back to cast.

## 🩸 Phases

| | What changes |
|---|---|
| Her first action | The **homing swords** (SA11, a3013): they put SpEffect 13800 on her, which starts phase 1 |
| HP below 80% | The **magic halberd charge** (SA9) joins her rolls at 4–7.5 m in front or on her right; a few other weights at 4–7.5 m drop |
| HP below 50% | Her next action in front or on her right is the **phase change** (SA8) |
| Phase 2 | The **greatbow arrows** (SA19, SA20) join her rolls at a weight of 100 next to weights of 10 to 40 |

**The phase change** (a3009). 1.2 s in, SpEffect 13801 replaces 13800 for good, and SpEffect 5401 moves her onto the `a001_` animations: from then on her homing swords come 8 at a time instead of 5, and her soul darts five at a time. Her arrows (a3035, a3036) have no `a001_` version, so they stay single. At 2.2 s she casts the homing swords (a3025) wherever you are.

**Compared with the Haligtree fight**, each of her stages comes one step later: her table at 50–80% is the Haligtree's phase 2 without the long halberd charge, and her phase 2 is the Haligtree's 50–80% table, arrows included. Her script has no arrow timer (the phase change still starts SpEffect 13803, but nothing reads it) and never weights the long halberd charge (SA22, a3034).

## 🌳 Picking a new action

Checked every time her previous action ends, top to bottom. Many attacks go on into a follow-up from the charts further down; she only comes back here when none of their checks match.

<div class="bossai" data-boss="c3252" data-chart="rk-choice"></div>

The act numbers are the script's own function names with an S in front (SA14 is `Act14` of `325210_battle.lua`), so they don't clash with the Haligtree fight's cards.

**Before her first action.** Until the homing swords (SA11) have put SpEffect 13800 on her, the script has only that move, a gallop (SA21, SA40) from 12 m away while her HP is full, and the side gallop behind her. If you hurt her before she has cast it, she casts it from any distance.

**Room to gallop.** Unlike the Haligtree's, her two gallops (SA21, SA40) first look for 2 m of ground ahead; without it she gallops to the side, or else steps back.

## 💔 HP 50–80%

<div class="bossai" data-boss="c3252" data-chart="rk-p1hp"></div>

## 🌀 Phase 2

<div class="bossai" data-boss="c3252" data-chart="rk-p2"></div>

The two arrows share a soft 20 s cooldown: after one of them, both drop to weight 1 for 20 s.

## 🔗 Sword follow-ups

The same checks as the Haligtree fight's. Nearly all of them look on her right, from 10° to 170° off her front ("on her right (160°)"); after the quick slash (a3007) and the moves on her left, on her left.

<div class="bossai" data-boss="c3252" data-chart="follow"></div>

"Nothing" means the check found no answer: the animation plays out and she picks a new action. A follow-up starts as soon as the animation allows it, which is before its second check: the slash (a3000), the thrust (a3001), the slash and homing swords (a3006) and the thrust (a3015) only reach their second check when the first found nothing.

## ⚡ Sorcery follow-ups

These answers change with her phase and HP. Unlike the Haligtree fight's, her homing swords and slash (a3017, a3018) have answers in phase 1 too.

<div class="bossai" data-boss="c3252" data-chart="rk-magic"></div>

In phase 2 her homing swords are a001_3025, which sends the soul dart's signal (SpEffect 13816) instead of 13817, so they take the soul dart's answers.

## 🎯 Reactions

Only while she isn't attacking (every attack puts SpEffect 5039 on her while it plays), and never while she sleeps.

<div class="bossai" data-boss="c3252" data-chart="react"></div>

The step back clears what she was doing. The script also catches your projectiles (within 10 m in front of her) and your items, but does nothing with them.

**Moves she never uses.** SA22 (the long halberd charge) and SA41 (a step back) are never weighted. The script's after-attack step (`AfterAttackAct`) never runs: every act returns a chance of 0 for it.

## 🚪 Map events: outside the AI script

- **The first time**, she is not there (the event disables her) until you come near. Then she appears (a20010), her AI starts and her health bar appears, reading "Royal Knight Loretta". On later attempts her AI and health bar start when you enter the arena (and event flag 1035502805 is set).
- **Leaving her ground.** When she is inside a set area (1035502840) while you stand in one of five others, the event puts SpEffect 13806 (a visual effect) on her, turns off her collision for 1 s, moves her to one of six set points chosen by where you are, and plays her entrance (a20010) again.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (SA10, a3012) in the heading. %%

### 🖌️ SA1 Slash

### 🖌️ SA2 Charging slash

### 🖌️ SA3 Stepping heavy slash

### 🖌️ SA4 Hoof stomp

### 🖌️ SA5 Slash and homing swords

### 🖌️ SA6 Quick slash

### 🖌️ SA7 Veering slash

### 🖌️ SA8 Phase change

### 🖌️ SA9 Magic halberd charge

### 🖌️ SA10 Buck

### 🖌️ SA11 Homing swords (opening)

### 🖌️ SA12 Slash to her left

### 🖌️ SA13 Thrust to her left

### 🖌️ SA14 Heavy slash

### 🖌️ SA15 Soul dart

### 🖌️ SA16 Homing swords

### 🖌️ SA17 Leaping soul dart

### 🖌️ SA18 Leaping homing swords

### 🖌️ SA19 Greatbow arrow

### 🖌️ SA20 Leaping greatbow arrow

### 🖌️ SA21 Gallop

### 🖌️ SA40 Gallop forward

### 🖌️ SA42 Side gallop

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

### 🖌️ a3035 Greatbow arrow

### 🖌️ a3036 Leaping greatbow arrow

### 🖌️ a6001 Step back
