---
hide:
  - navigation
  - toc
---

# 🌟 Elden Beast

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How the Elden Beast, the second half of the last fight, picks its next move, read from its decompiled AI script (`220000_battle.lua`) and its animation timelines. It comes in after [[Radagon|🔨 Radagon of the Golden Order]], who runs a script of his own, with a health bar of its own.

New to these charts? [[How to Read|📖 How to read them]].

## 🔎 At a glance

The charts below at a glance: every roll's moves, with their share of it. Click a move for its card.

**Picking a new action**

<div class="bossai" data-boss="c2200" data-chart="choice" data-tldr></div>

**Follow-ups**

<div class="bossai" data-boss="c2200" data-chart="follow" data-tldr></div>

## 📊 Stats

From the game's params; [[Scaling]] explains how they grow on NG+ and with summons.

<div class="bossai-stats" data-chr="c2200" data-rows="22000078" data-labels="Elden Beast"></div>

## 🩸 Stages

Its script keeps track of the fight in stages, each a SpEffect that replaces the one before; this page names them after the move that starts them.

| | What changes |
|---|---|
| Its first action | Always **light from above** (A34), which starts stage 2 |
| Stage 2, HP 80% or less | The **ring of light** (A32) gets a weight of 100 next to weights of 10, and starts the stage after the ring |
| After the ring | The **charge** (A19) and the two **flying rains of light** (A30, A31) join the rolls. At 50% HP or less, **Elden Stars** (A22) gets a weight of 100 and starts the stage after Elden Stars |
| After Elden Stars | At 30% HP or less, the **three rings** (A33) get a weight of 100 and start the last stage |

The three big moves come back: the ring 340 s after the last one (until Elden Stars), Elden Stars 200 s after the last one, the three rings 240 s after the last one. Each of them leaves a SpEffect on it for that long. Within 10 m it steps away before a ring.

Each stage changes the rolls only through these moves: the ring, Elden Stars and the three rings, and from the ring on the charge and the flying rains. Every other weight stays the same for the whole fight.

## 🌳 Picking a new action

Checked every time its previous action ends, top to bottom. Distances are from the edge of its body, 10 m in radius, so they go below 0 when you stand under it.

<div class="bossai" data-boss="c2200" data-chart="choice"></div>

\* Not checks of their own in the script. The big moves are in the ordinary rolls, with a weight of 1,000 next to weights of 5 to 30, everywhere except 100 m away or more and behind it beyond 8 m.

**Shared waits.** The rain of light (A14) and the two flying rains (A30, A31) all wait 25 s after any of them.

## 🔗 Follow-ups

<div class="bossai" data-boss="c2200" data-chart="follow"></div>

**The swords that never come.** The script has one more follow-up, for the last stage: a turn (a6011) and a sword beam (a3023), which the map's event script would join with four copies of the Elden Beast slamming beams around it. The script never asks to be told when the last stage starts, so this check only runs along with another follow-up, and every one of those clears what it queued. By the files, it never plays.

## 🚪 Map events

- **Start.** Once Radagon's death has set its flag, or once you hit it, the event script plays the cutscene, places the Elden Beast and plays its entrance (a20000), then shows its health bar.
- **Camera.** During its entrance and the rings (A32, A33) it carries SpEffect 18606, and the event script switches to another camera while it does.
- **Death.** When its HP reaches 0, the event script waits 4 s and for its death, then shows the banner.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A14, a000_3003) in the heading. %%

### 🖌️ A1 Burst of light

### 🖌️ A3 Sword sweep

### 🖌️ A4 Light bolt

### 🖌️ A5 Sword strike

### 🖌️ A6 Sword dance

### 🖌️ A7 Wave swipe

### 🖌️ A8 Light from above

### 🈲 A10 Grab

### 🖌️ A11 Lunging sweep

### 🖌️ A12 Lunging slash

### 🖌️ A13 Four sword beams

### 🖌️ A14 Rain of light

### 🖌️ A15 Sword stabs

### 🖌️ A18 Swim away

### 🖌️ A19 Charge

### 🖌️ A20 Three light bolts

### 🖌️ A21 Pillar of light

### 🖌️ A22 Elden Stars

### 🖌️ A24 Turn around

### 🖌️ A30 Flying rain of light

### 🖌️ A31 Flying rain of light, second pass

### 🖌️ A32 Ring of light

### 🖌️ A33 Three rings

### 🖌️ A34 Light from above, opening

### 🖌️ A35 Swim closer

### 🖌️ a000_3003 Two sweeps

### 🖌️ a000_3010 Sword strike

### 🖌️ a000_3018 Second lunging slash

### 🖌️ a000_3031 Turning sweep

### 🖌️ a000_3034 Third slash
