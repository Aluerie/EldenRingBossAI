---
hide:
  - navigation
  - toc
---

# 🩸 Mohg, Lord of Blood and Mohg, the Omen

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How Mohg picks his next move, read from his decompiled AI script (`480000_battle.lua`) and his animation timelines. Two bosses run this one script: **Mohg, the Omen** in the Subterranean Shunning-Grounds, and **Mohg, Lord of Blood** in Mohgwyn Palace. The Omen has a table of his own at the top of the script (SpEffect 10635), which differs from Lord of Blood's first phase in one weight; only Lord of Blood marks you, changes phase and sets his weapon on fire.

New to these charts? [[How to Read|📖 How to read them]].

## 🔎 At a glance

The charts below at a glance: every roll's moves, with their share of it. Click a move for its card.

**Picking a new action**

<div class="bossai" data-boss="c4800" data-chart="choice" data-tldr></div>

**Phase 2: picking a new action**

<div class="bossai" data-boss="c4800" data-chart="phase2" data-tldr></div>

**Spear follow-ups**

<div class="bossai" data-boss="c4800" data-chart="follow" data-tldr></div>

**Phase 2 follow-ups**

<div class="bossai" data-boss="c4800" data-chart="follow2" data-tldr></div>

## 📊 Stats

On a first playthrough (NG), from the game's params, with each area's multipliers included.

| Stat | Lord of Blood | The Omen |
|---|---|---|
| HP | 18,389 | 14,001 |
| Poise | 110 | 110 |
| Damage multiplier | ×3.796 | ×3.244 |
| Parries before a riposte | None of his attacks can be parried | None of his attacks can be parried |
| Takes less damage from | Physical (−10%), magic, lightning, holy (−40%), fire (−80%) | The same |
| Resistance to poison, scarlet rot, frostbite | 654 | Immune |
| Resistance to blood loss | 291 | Immune |
| Resistance to sleep | 1,406 | Immune |
| Immune to | Madness, death blight | Every status |

Blood loss deals 50% of its usual damage to Lord of Blood, and frostbite 70%.

==Damage numbers on the cards are for Lord of Blood, with the Omen in brackets: 759 (649). Moves only Lord of Blood's phase 2 uses have his number alone.==

Most of his fire, and every hit of his phase 2 spear, carries SpEffect 10690 ("Mohg - Bullet"), which builds up blood loss on you for 2 s after the hit.

## 🩸 HP thresholds and phase 2

Lord of Blood only; the Omen keeps one table all fight.

| His HP | What changes |
|---|---|
| Below 90% | His next action is the **first mark** (A34) |
| Below 70% | His next action is the **second mark** |
| Below 50% | His next action is the **third mark**, and the one after it the **phase change** (A35) |

Each mark stays on him (SpEffects 10641 to 10643), and the arena's event script puts a matching mark on you, a visual effect only. The checks come before any other, so a mark comes wherever you stand. If he drops below 70% before the first mark, the second waits for the first.

**The phase change** (a3023) starts phase 2 the moment it begins (SpEffect 10630). From 1.3 s to 11.2 s in he takes half damage. At 3.5 s, 5.3 s and 7.9 s the event script puts SpEffects on you that, by their params, take 40%, 40% and 50% of your HP and build up 999 blood loss, while he heals 8%, 8% and 12% of his HP. At 8.1 s his weapon catches fire for good (SpEffect 10631): from then on his spear attacks play their phase 2 animations (group `a001_`), which add fire and a burst of flame to most hits.

**In phase 2:**

- He deals 10% more damage (not in the cards' numbers), his defences are ×1.3, and he takes 15% less poise damage.
- He always runs when he approaches.
- His table changes: the **leaping slam** (A8), the **leap back** (A9), the **slash and thrust** (A12) and the **charging thrust** (A16) join it, and he no longer turns toward you or uses the blood pool from behind.
- His spear follow-ups can lead to the charges, the long rush and the leaping slam (the last chart).

## 🌳 Picking a new action

Checked every time his previous action ends, top to bottom. Most attacks go on into a follow-up from the last two charts; he only comes back here when none of their checks match.

<div class="bossai" data-boss="c4800" data-chart="choice"></div>

**The blood bullet's weight** (A2) is always the leaping slash's (A6). After the act weights, the script runs twelve cooldown lines meant for the blood launches and blood pools, and each one writes A2's weight from another act's: the last one, A6. So A2's own weights and its 15 s cooldown never count, it drops to 1 for 8 s after the stepping blood pool (a3017), and it stays in phase 2, where the script meant to take it out.

**Within 3 m** the stepping slash (A5) and the two lunging slashes (A11) leave every roll.

## ⏲️ The attack counter: why he backs away or strafes

The script counts his attacks (named slot `Attack_Cnt`): every attack he picks here adds 1, and a strafe (A24) sets it back to 0. The more attacks since the last strafe, the more weight backing away and strafing get:

| Attacks since the last strafe | Back away (A23) | Strafe (A24) |
|---|---|---|
| 0–3 | ×1 | ×1 |
| 4–5 | ×1.2 | ×1.5 |
| 6–8 | ×1.5 | ×3 |
| 9 or more | ×2 | ×4 |

The weights on the charts are the ×1 ones. Backing away and strafing also block each other for a while: after walking back he doesn't back away for 10 s, after a strafe he doesn't strafe for 10 s, and after either he uses neither for 5 s.

## 🔥 Phase 2: picking a new action

Lord of Blood from the phase change on. The script checks no sides here: only a narrow cone behind him, then the distance.

<div class="bossai" data-boss="c4800" data-chart="phase2"></div>

## 🔗 Spear follow-ups

Each attack has a point in its animation where the script checks where you are and can cut into the next attack. That is how his combos are made: nothing in them is fixed in advance, and a combo goes on for as long as you stand where a check matches. These checks work in both fights and both phases; the phase 2 answers are Lord of Blood's.

<div class="bossai" data-boss="c4800" data-chart="follow"></div>

"Nothing" means the check found no answer: the animation plays out and he picks a new action.

## ⚡ Phase 2 follow-ups

The checks after the attacks only phase 2 uses. The backstep slash (a3026) and the slash and thrust (a3029) can also come in the first phase or from the Omen, but their checks answer only in phase 2 (a3026), or are never reached before it (a3029).

<div class="bossai" data-boss="c4800" data-chart="follow2"></div>

**Moves he never uses.** No roll picks the script's acts for a3000 and a3021, nor its separate acts for a3014 and a3015 (those two still come as follow-ups). It also has a reaction to SpEffect 10620 (the leap back or the charging thrust) that only a3036 sends, an animation nothing plays. a3005, a3032 and a3035 to a3039 aren't played either.

## 🚪 Map events: outside the AI script

- **Mohgwyn Palace.** The first time, the arena's event script plays a cutscene, then his entrance animation (a20020); on later attempts the fight starts when you enter the arena. His health bar reads "Mohg, Lord of Blood". When phase 2 starts, the event script sets a flag (12052802). The marks and the phase change's effects on you are this arena's events too: they watch his SpEffects (10641 to 10643, 10645 to 10648).
- **Subterranean Shunning-Grounds.** He waits (a30001) until you come into the area or hurt him. Then he gets up (a20001), and 3 s later his health bar appears, reading "Mohg, the Omen"; his AI starts 1 s after it. On later attempts the fight starts when you enter the arena. Below 60% HP the event script sets a flag (35002802); his AI doesn't read it.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A10, a3012) in the heading. %%

### 🖌️ A2 Blood bullet

### 🖌️ A4 Quick slash

### 🖌️ A5 Stepping slash

### 🖌️ A6 Leaping slash

### 🖌️ A7 Body slam and thrust

### 🖌️ A8 Leaping slam

### 🖌️ A9 Leap back, blood bullet

### 🖌️ A10 Hand explosion

### 🖌️ A11 Two lunging slashes

### 🖌️ A12 Slash and thrust

### 🖌️ A15 Blood pool

### 🖌️ A16 Charging thrust

### 🖌️ A17 Hand explosion and lunge

### 🖌️ A21 Turn

### 🖌️ A22 Walk in

### 🖌️ A23 Back away

### 🖌️ A24 Strafe

### 🖌️ A34 Mark

### 🖌️ A35 Phase change

### 🖌️ a3001 Blood bullet

### 🖌️ a3008 Leaping slash

### 🖌️ a3009 Body slam and thrust

### 🖌️ a3011 Hand explosion

### 🖌️ a3012 Slash

### 🖌️ a3013 Slash, other side

### 🖌️ a3014 Blood launch

### 🖌️ a3015 Blood launch, close

### 🖌️ a3017 Blood pool, stepping in

### 🖌️ a3020 Charging thrust

### 🖌️ a3022 Leap back, blood bullet

### 🖌️ a3024 Two thrusts

### 🖌️ a3026 Backstep slash

### 🖌️ a3027 Leaping slam

### 🖌️ a3029 Slash and thrust

### 🖌️ a3030 Lunging thrust

### 🖌️ a3031 Body charge

### 🖌️ a3034 Long rush
