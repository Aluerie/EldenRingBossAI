---
hide:
  - navigation
  - toc
---

# 🔨 Radagon of the Golden Order

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How Radagon, the first half of the last fight, picks his next move, read from his decompiled AI script (`219000_battle.lua`) and his animation timelines. The Elden Beast that follows him is a boss of its own, with its own script (`220000_battle.lua`): its charts are [[#🌌 The Elden Beast|further down]] this page.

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

**The Elden Beast: picking a new action**

<div class="bossai" data-boss="c2200" data-chart="choice" data-tldr></div>

**The Elden Beast's follow-ups**

<div class="bossai" data-boss="c2200" data-chart="follow" data-tldr></div>

## 📊 Stats

From the game's params; [[Scaling]] explains how they grow on NG+ and with summons.

<div class="bossai-stats" data-chr="c2190 c2200" data-rows="21900078 22000078" data-labels="Radagon|Elden Beast"></div>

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

**Switched-on follow-ups.** A follow-up point only works if a step of the same sequence switched it on, and it is used up once it fires.

- Every act that opens with an attack switches on that attack's point, except the leaping slam (A14).
- Each answer on these charts switches on the points of the moves it picks, except on the cards marked † ("ends there, unless its follow-up was switched on earlier"). Such a move goes on only if an earlier step of the sequence switched its point on and it hasn't fired yet.
- The points of the warps, the grabs, the planted spears, the early slam and the guard break are switched on with every new pick, so the first of each in a sequence always goes on.

This is why the leaping slam goes on into a3010 after a spear throw, but ends there when it is picked as A14 or after a heavy swing. And why, after a stomp, the fast strike goes on into a second swing or a grab in some sequences only: those where an earlier step, such as the small spears up close, switched its point on.

## ✨ Spears, warps and grabs

The same checks for the rest of his attacks. Cards marked † work as in [[#🔨 Hammer follow-ups|the hammer follow-ups]].

<div class="bossai" data-boss="c2190" data-chart="holy"></div>

## ⚡ Reactions

<div class="bossai" data-boss="c2190" data-chart="react"></div>

† As in [[#🔨 Hammer follow-ups|the hammer follow-ups]]: the spear throw goes on only if something earlier in the sequence switched its follow-up on.

- **When you parry him.** Your first two parries of his attacks only stagger him, and he answers them with a grab or a planted spear 81% of the time. The third opens him to a riposte. He never parries you.
- **Guard.** He guards only while he walks up to you after a projectile, and his guard blocks 90% of the damage. A hit on it triggers the follow-up above.

## 🚪 Map events: outside the AI script

- **Start.** He stands still until you are within 20 m, then plays an entrance (a20010) and the AI takes over. Its first action is always a walk of 2.5 s.
- **Death.** The event script waits 3 s, then sets the flags that bring in the Elden Beast.

## 🌌 The Elden Beast

The second half of the fight, with a health bar of its own. Its script keeps track of the fight in stages, each a SpEffect that replaces the one before; this page names them after the move that starts them.

| | What changes |
|---|---|
| Its first action | Always **light from above** (SA34), which starts stage 2 |
| Stage 2, HP 80% or less | The **ring of light** (SA32) gets a weight of 100 next to weights of 10, and starts the stage after the ring |
| After the ring | The **charge** (SA19) and the two **flying rains of light** (SA30, SA31) join the rolls. At 50% HP or less, **Elden Stars** (SA22) gets a weight of 100 and starts the stage after Elden Stars |
| After Elden Stars | At 30% HP or less, the **three rings** (SA33) get a weight of 100 and start the last stage |

The three big moves come back: the ring 340 s after the last one (until Elden Stars), Elden Stars 200 s after the last one, the three rings 240 s after the last one. Each of them leaves a SpEffect on it for that long. Within 10 m it steps away before a ring.

Each stage changes the rolls only through these moves: the ring, Elden Stars and the three rings, and from the ring on the charge and the flying rains. Every other weight stays the same for the whole fight.

## 🌳 The Elden Beast: picking a new action

Checked every time its previous action ends, top to bottom. Distances are from the edge of its body, 10 m in radius, so they go below 0 when you stand under it.

<div class="bossai" data-boss="c2200" data-chart="choice"></div>

\* Not checks of their own in the script. The big moves are in the ordinary rolls, with a weight of 1,000 next to weights of 5 to 30, everywhere except 100 m away or more and behind it beyond 8 m.

**Shared waits.** The rain of light (SA14) and the two flying rains (SA30, SA31) all wait 25 s after any of them.

## 🔗 The Elden Beast's follow-ups

<div class="bossai" data-boss="c2200" data-chart="follow"></div>

**The swords that never come.** The script has one more follow-up, for the last stage: a turn (a6011) and a sword beam (a3023), which the map's event script would join with four copies of the Elden Beast slamming beams around it. The script never asks to be told when the last stage starts, so this check only runs along with another follow-up, and every one of those clears what it queued. By the files, it never plays.

## 🚪 The Elden Beast's map events

- **Start.** Once Radagon's death has set its flag, or once you hit it, the event script plays the cutscene, places the Elden Beast and plays its entrance (a20000), then shows its health bar.
- **Camera.** During its entrance and the rings (SA32, SA33) it carries SpEffect 18606, and the event script switches to another camera while it does.
- **Death.** When its HP reaches 0, the event script waits 4 s and for its death, then shows the banner.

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

### 🌌 The Elden Beast

### 🖌️ SA1 Burst of light

### 🖌️ SA3 Sword sweep

### 🖌️ SA4 Light bolt

### 🖌️ SA5 Sword strike

### 🖌️ SA6 Sword dance

### 🖌️ SA7 Wave swipe

### 🖌️ SA8 Light from above

### 🈲 SA10 Grab

### 🖌️ SA11 Lunging sweep

### 🖌️ SA12 Lunging slash

### 🖌️ SA13 Four sword beams

### 🖌️ SA14 Rain of light

### 🖌️ SA15 Sword stabs

### 🖌️ SA18 Swim away

### 🖌️ SA19 Charge

### 🖌️ SA20 Three light bolts

### 🖌️ SA21 Pillar of light

### 🖌️ SA22 Elden Stars

### 🖌️ SA24 Turn around

### 🖌️ SA30 Flying rain of light

### 🖌️ SA31 Flying rain of light, second pass

### 🖌️ SA32 Ring of light

### 🖌️ SA33 Three rings

### 🖌️ SA34 Light from above, opening

### 🖌️ SA35 Swim closer

### 🖌️ a000_3003 Two sweeps

### 🖌️ a000_3010 Sword strike

### 🖌️ a000_3018 Second lunging slash

### 🖌️ a000_3031 Turning sweep

### 🖌️ a000_3034 Third slash
