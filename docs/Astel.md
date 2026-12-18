---
hide:
  - navigation
  - toc
---

# 🌌 Astel

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How Astel picks his next move, read from his decompiled AI script (`462000_battle.lua`) and his animation timelines. Two bosses run this one script: **Astel, Naturalborn of the Void**, and **Astel, Stars of Darkness** in Yelough Anix Tunnel. They differ in their stats and in one move: only Stars of Darkness can call copies of himself. The smaller stars that hang from cave ceilings share the model, but have a script and moves of their own.

New to these charts? [[How to Read|📖 How to read them]].

## 🔎 At a glance

The charts below at a glance: every roll's moves, with their share of it. Click a move for its card.

**Picking a new action**

<div class="bossai" data-boss="c4620" data-chart="choice" data-tldr></div>

**The teleport**

<div class="bossai" data-boss="c4620" data-chart="teleport" data-tldr></div>

**Follow-ups and reactions**

<div class="bossai" data-boss="c4620" data-chart="follow" data-tldr></div>

## 📊 Stats

From the game's params; [[Scaling]] explains how they grow on NG+ and with summons.

<div class="bossai-stats" data-chr="c4620" data-rows="46200062 46200952" data-labels="Naturalborn of the Void|Stars of Darkness"></div>

==Damage numbers on the cards are for Naturalborn of the Void, with Stars of Darkness in brackets: 802 (1092).==

## 🩸 HP thresholds and phase 2

| His HP | What changes |
|---|---|
| Below 97% | The **teleport** (A30) joins his rolls |
| 85% or less | A teleport can end in a **hand grab** (a3017) next to you, instead of far away |
| 60% or less | The teleport's weight grows 80 times, so it is almost certainly one of his next picks. Even in the 40–50 s after another teleport it keeps a weight of 80. This one (a20015) starts **phase 2** |
| 10% or less | If you are under him as an attack ends, he can teleport at once |

**In phase 2:**

- The first time he finishes coming back far away (a20016), he always follows with the **meteors** (a3013). If a20016 is cut off before its end, this moves to the next one. From then on, at the end of a20016, the meteors come every time you are 30 m or more away, 69% of the time at 10–30 m if he last cast them 30 s ago or more, and never under 10 m.
- Farther than 40 m from you, the meteors (A11) have a weight of 999: they always come, unless they are on cooldown.
- Stars of Darkness calls his **copies** whenever the script decides to come back with a grab.

Everything else stays the same in both phases.

## 🌳 Picking a new action

Checked every time his previous action ends, top to bottom.

<div class="bossai" data-boss="c4620" data-chart="choice"></div>

His collision circle has a radius of 8 m, and the script measures from its edge. "10 m" is therefore 18 m from his centre, and a distance below 0 means you are under him.

The act numbers are the script's own function names (A14 is `Act14`), and the a30xx codes are his animation ids. A49 is a second copy of the teleport that is only in the long-range roll.

## 🌀 The teleport

He vanishes with an explosion around him, and the script decides where he comes back and what he opens with.

<div class="bossai" data-boss="c4620" data-chart="teleport"></div>

- **The grab counter.** A counter (number slot 10) decides between the grab and the long range. The first teleport at 85% HP or less always ends in the grab and sets it to 1. After that the grab comes 60% of the time, and each teleport without it adds 1. At 4 the counter starts over, so the grab is guaranteed again.
- **After the grab** (a3017), hit or miss, he teleports once more, to about 55 m, and opens from there.
- **Where he comes back.** The far warp puts him 55 m from you: in front, front-left or front-right (10/41 each), to your left (6/41) or to your right (5/41), never behind you. The grab comes back 13 m away, only in front or to the front sides. The script was written to check for open ground in each direction first and to fall back on a fixed point of the arena, but it overwrites the results of those checks, so it never avoids a direction with no ground.
- **The second chance never runs.** A second signal (SpEffect 5036) comes 0.1 s after the first one to warp him to that fixed point if the first warp failed. In a3003 and after the grab, the first signal is still on when it comes, so the script runs the first warp again instead (and rolls a new direction). Only the teleport into phase 2 (a20015) can reach the fallback.
- **Staying in place.** Sometimes he comes back where he was, and number slot 13 (1 once the warp has worked) stays at 0. The likely cause is a direction with no ground: the warp fails, and the second chance that should catch it never runs. Whether he then skips a20016 and its opener has to be checked in the game.

**The copies of Stars of Darkness.** Eight copies wait at set spots. While he is gone (a20006, 9.9 s long) he sends out a sound that wakes them. Each then grabs for you once with the same hand grab (a3017), and a map event puts it back in its place 5.5 s later. At the end of a20006 he comes back with a grab of his own. They disappear for good when he dies.

## ⚡ Follow-ups and reactions

<div class="bossai" data-boss="c4620" data-chart="follow"></div>

He doesn't react to projectiles while he teleports.

## 🚪 Map events: outside the AI script

- **Naturalborn of the Void** starts to act when you enter the arena.
- **Stars of Darkness** is hidden until you enter his area or hit him. The first time you meet him, he appears with the animation that ends a long-range teleport (a20016). On later tries he is already there.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A14, a3012) in the heading. %%

### 🖌️ A1 Two pincer bites

### 🖌️ A2 Hand slam

### 🖌️ A3 Hand slam, other hand

### 🖌️ A4 Two-hand slam

### 🖌️ A5 Hand swipe → follow-up

### 🖌️ A6 Swipes with both hands

### 🖌️ A9 Swipe → slam

### 🖌️ A10 Hand swipe

### 🖌️ A11 Meteors

### 🖌️ A12 Laser

### 🖌️ A14 Far swipe

### 🖌️ A15 Pincer bite

### 🖌️ A20 Three stinger stabs

### 🖌️ A21 Tail slam

### 🈲 A23 Pincer grab

### 🈲 A24 Gravity grab

### 🖌️ A30 Teleport

### 🖌️ A41 Walk in

### 🖌️ A49 Teleport

### 🖌️ a3000 Two pincer bites

### 🖌️ a3003 Teleport

### 🖌️ a20015 Teleport into phase 2

### 🖌️ a20005 Teleport and call the copies

### 🖌️ a20016 Come back far away

### 🖌️ a3004 Hand swipe

### 🖌️ a3005 Swipes with both hands

### 🖌️ a3006 Double swipe

### 🖌️ a3008 Pincer bite

### 🖌️ a3009 Quick double swipe

### 🖌️ a3010 Three stinger stabs

### 🖌️ a3012 Laser

### 🖌️ a3013 Meteors

### 🈲 a3015 Pincer grab

### 🈲 a3016 Gravity grab

### 🈲 a3017 Hand grab

### 🖌️ a3023 Slam after the swipe

### 🖌️ a3024 Two-hand slam

### 🖌️ a3025 Very far swipe

### 🖌️ a3026 Far swipe

### 🖌️ a3027 Second tail slam

### 🖌️ a3028 Second tail slam, other version
