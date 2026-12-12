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

On a first playthrough (NG), from the game's params, with each area's multipliers included.

| Stat | Naturalborn of the Void | Stars of Darkness |
|---|---|---|
| HP | 11,170 | 18,618 |
| Poise | 120 | 120 |
| Damage multiplier | ×2.673 | ×3.64 |
| Resistance to poison, scarlet rot, blood loss | 553 | 601 |

Both take 40% less damage from magic, fire, lightning and holy, and 10% less from physical attacks. Blood loss deals 70% of its usual damage. Both are immune to frostbite, sleep, madness and death blight.

==Damage numbers on the cards are for Naturalborn of the Void, with Stars of Darkness in brackets: 802 (1092).==

## 🩸 HP thresholds and phase 2

| His HP | What changes |
|---|---|
| Below 97% | The **teleport** (A30) joins his rolls |
| 85% or less | A teleport can end in a **hand grab** (a3017) next to you, instead of far away |
| 60% or less | The teleport's weight grows 80 times, so it is almost certainly one of his next picks. Even in the 40–50 s after another teleport it keeps a weight of 80. This one (a20015) starts **phase 2** |
| 10% or less | If you are under him as an attack ends, he can teleport at once |

**In phase 2:**

- The first time he comes back far away, he always follows with the **meteors** (a3013). From then on he uses them after most long-range teleports.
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
- **A free spot.** He looks for open ground in several directions around you, mostly in front of you. If there is none, he uses a fixed point of the arena.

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
