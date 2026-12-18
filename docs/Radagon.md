---
hide:
  - navigation
  - toc
---

# 🔨 Radagon of the Golden Order

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How Radagon, the first half of the last fight, picks his next move, read from his decompiled AI script (`219000_battle.lua`) and his animation timelines. The Elden Beast that follows him is a boss of its own, with its own script (`220000_battle.lua`): it has [[Elden Beast|🌟 a page of its own]].

New to these charts? [[How to Read|📖 How to read them]].

## 🔎 At a glance

The charts below at a glance: every roll's moves, with their share of it. Click a move for its card.

**Picking a new action**

<div class="bossai" data-boss="c2190" data-chart="choice" data-tldr></div>

**Hammer follow-ups**

<div class="bossai" data-boss="c2190" data-chart="hammer" data-tldr></div>

**Spears, warps and grabs**

<div class="bossai" data-boss="c2190" data-chart="holy" data-tldr></div>

**Reactions**

<div class="bossai" data-boss="c2190" data-chart="react" data-tldr></div>

## 📊 Stats

From the game's params; [[Scaling]] explains how they grow on NG+ and with summons.

<div class="bossai-stats" data-chr="c2190" data-rows="21900078" data-labels="Radagon of the Golden Order"></div>

## 🩸 Three phases

| His HP | What changes |
|---|---|
| 70% or less | His next action is the **flying slam** (A12), and with it **phase 2** starts |
| 40% or less | His next action is the **three shatters** (A16), and with it **phase 3** starts |

The script checks his HP only when it picks a new action, so a combo he is in always ends first. Each change is an ordinary attack: nothing makes him invulnerable or cuts the damage he takes.

**From phase 2 on:**

- The hammer glows. Part of the damage of his slams (a3002, a3003, a3008) turns holy and the total grows, their shockwave turns holy as well, and his stomp reaches farther.
- The **warps** (A23, A24) join his rolls and most of his follow-ups.
- Four attacks share one long wait: the **flying spears** (A19), the **ground of light** (A20, A21) and the **spear throw to his right** (A22). They are in the roll only 20 s after a flying slam and 15 s after any of them. Each works on one side of him only. If you stand on the other side when it is picked, nothing plays, and he picks again.

**In phase 3:**

- The flying slam (A12) and the three shatters (A16) join his ordinary rolls, and so does the planted spear (A15).
- He no longer strafes (A33).
- After a planted spear or a follow-up swing (a3005) he warps in 80% of the time, so a sequence that used to end there goes on.

The charts' hit strips show the hits of every phase at once: both versions of a slam land at the same time.

## 🌳 Picking a new action

Checked every time his previous action ends, top to bottom. Most actions go on into a follow-up from the next charts; he only comes back here when none of their checks match.

<div class="bossai" data-boss="c2190" data-chart="choice"></div>

The act numbers are the script's own function names (A14 is `Act14`), and the a30xx codes are his animation ids.

**Why he stops hitting you when you are down.** The first check looks for a status you carry while you get up, lie on the ground or are held in a throw. As long as it is on, his only action is to walk towards you. It also works in the middle of a combo: he drops it at the moment you are knocked down.

## 🔨 Hammer follow-ups

Each attack has a point in its animation where the script checks how far away you are and can cut into the next attack. Unlike other bosses, he never checks your side here, only the distance.

<div class="bossai" data-boss="c2190" data-chart="hammer"></div>

**Switched-on follow-ups.** † marks an attack this answer doesn't switch on ([[How to Read#🔗 Actions and follow-ups|how that works]]). His follow-up points are used up once they fire.

- Every act that opens with an attack switches on that attack's point, except the leaping slam (A14).
- The points of the warps, the grabs, the planted spears, the early slam and the guard break are switched on with every new pick, so the first of each in a sequence always goes on.
- The ground of light to his right (A20) has no follow-up: its act switches on the heavy swing's point, which a3028 never sends.

This is why the leaping slam goes on into a3010 after a spear throw, but ends there when it is picked as A14 or after a heavy swing.

## ✨ Spears, warps and grabs

The same checks for the rest of his attacks. † as in [[#🔨 Hammer follow-ups|the hammer follow-ups]].

<div class="bossai" data-boss="c2190" data-chart="holy"></div>

## ⚡ Reactions

<div class="bossai" data-boss="c2190" data-chart="react"></div>

† as in [[#🔨 Hammer follow-ups|the hammer follow-ups]].

- **When you parry him.** Your first two parries of his attacks only stagger him, and he answers them with a grab or a planted spear 81% of the time. The third opens him to a riposte. He has no parry of his own.
- **Guard.** He guards only while he walks up to you after a projectile (A31). That guard is the parry-like swing that breaks your spells and arrows; it blocks 90% of the damage. A hit on it triggers the follow-up above.

## 🚪 Map events: outside the AI script

- **Start.** He stands still until you are within 20 m, then plays an entrance (a20010) and the AI takes over. Its first action is always a walk of 2.5 s.
- **Death.** The event script waits 3 s, then sets the flags that bring in the [[Elden Beast]].

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A14, a3012) in the heading. %%

### 🖌️ A1 Hammer swing

### 🖌️ A2 Quick swing

### 🖌️ A3 Heavy swing

### 🖌️ A4 Holy slam

### 🖌️ A5 Far swing

### 🈲 A8 Leaping grab

### 🖌️ A9 Spear throw

### 🖌️ A10 Stomp

### 🖌️ A12 Flying slam

### 🖌️ A13 Slam with waves

### 🖌️ A14 Leaping slam

### 🖌️ A15 Planted spear

### 🖌️ A16 Three shatters

### 🖌️ A17 Fast strike

### 🖌️ A18 Small spears

### 🖌️ A19 Flying spears

### 🖌️ A20 Ground of light, right

### 🖌️ A21 Ground of light, left

### 🖌️ A22 Spear throw, right

### 🖌️ A23 Warp in

### 🖌️ A24 Warp away

### 🖌️ A30 Walk up

### 🖌️ A31 Guarded walk

### 🖌️ A33 Strafe, then attack

### 🖌️ A34 Turn around

### 🖌️ a3001 Second swing

### 🖌️ a3002 Slam

### 🖌️ a3003 Delayed slam

### 🖌️ a3005 Follow-up swing

### 🖌️ a3006 Holy slam finisher

### 🖌️ a3008 Slam after the heavy swing

### 🖌️ a3009 Holy slam

### 🖌️ a3010 Slam with a ground wave

### 🈲 a3014 Leaping grab

### 🖌️ a3015 Spear throw

### 🖌️ a3016 Stomp

### 🈲 a3017 Grab out of his guard

### 🖌️ a3018 Flying slam

### 🖌️ a3021 Leaping slam

### 🖌️ a3022 Planted spear

### 🖌️ a3024 Small spears

### 🖌️ a3025 More small spears

### 🖌️ a3026 Fast strike

### 🖌️ a3027 Flying spears

### 🖌️ a3028 Ground of light, right

### 🖌️ a3029 Ground of light, left

### 🖌️ a3030 Spear throw, right

### 🖌️ a3032 Early slam

### 🈲 a3033 Grab after a parry

### 🖌️ a3034 Planted spear after a parry

### 🖌️ a3035 Second spear throw

### 🖌️ a3036 Planted spear

### 🖌️ a20001 Warp in

### 🖌️ a20006 Warp away

### 🖌️ a20003 Swing out of the warp

### 🖌️ a20004 Slam out of the warp

### 🖌️ a20005 Planted spear out of the warp
