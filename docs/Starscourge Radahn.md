---
hide:
  - navigation
  - toc
---

# 🌠 Starscourge Radahn

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How Starscourge Radahn picks his next move in the Radahn Festival, read from his decompiled AI script (`473000_battle.lua`), his animation timelines and the map's event scripts. He is not the [[Radahn|☄️ Promised Consort Radahn]] of Shadow of the Erdtree, who has a model and a script of his own.

New to these charts? [[How to Read|📖 How to read them]].

## 🔎 At a glance

The charts below at a glance: every roll's moves, with their share of it. Click a move for its card.

**Before the swords: the bow**

<div class="bossai" data-boss="c4730" data-chart="bow" data-tldr></div>

**Picking a new action, swords drawn**

<div class="bossai" data-boss="c4730" data-chart="choice" data-tldr></div>

**Sword follow-ups**

<div class="bossai" data-boss="c4730" data-chart="follow" data-tldr></div>

**Gravity follow-ups**

<div class="bossai" data-boss="c4730" data-chart="gravity" data-tldr></div>

## 📊 Stats

On a first playthrough (NG), from the game's params, with the area's multipliers included.

| Stat | Wailing Dunes |
|---|---|
| HP | 9,572 |
| Poise | 200 |
| Damage multiplier | ×2.473 (included in every number on this page) |
| Parries | None: no animation of his has a parry window |
| Takes less damage from | Holy (−40%), magic, fire, lightning (−20%), standard, slash, strike (−10%) |
| Takes full damage from | Pierce |
| Resistance to poison, blood loss, frostbite | 335 |
| Resistance to scarlet rot | 244 |
| Resistance to sleep | 548 |
| Immune to | Madness, death blight |

His swords deal physical damage. From phase 2 on, several of them add as much magic again, and his gravity moves are mostly magic.

**His sides.** Most checks split the space around him four ways: in front (120°), on his left and on his right (each from 30° to 150° off his front), and behind (60°). Many attacks come in a left and a right version, and he picks the one on your side.

## 🩸 Stages and phases

"Phase" here is this page's name for each part; the game only keeps a SpEffect on him for each.

| | What changes |
|---|---|
| The start | 40 m or more in front of him, he draws his **bow** (A35); closer, his **swords** (A33) |
| With the bow | Arrows by distance, out to 120 m and beyond. Within 40 m in front of him, or once his HP is 80% or less, he puts the bow away (A34) |
| Phase 1 | His swords. At 80% HP or less, his next action is the **gravity stomp** (A10) if you are within 100 m in front; otherwise he walks up until you are |
| Phase 2 | Starts with the gravity stomp. His sword attacks take their phase 2 versions (the `a001_` animations), and the **gravity hold** (A14) comes every 35 s. At 50% HP or less his next action is the **falling star** (A13) |
| Phase 3 | Starts with the first falling star. He **gathers meteors** (A12) and launches them, and the **whirling charge** (A16) joins his rolls at a weight of 200. Below 20% HP, a falling star again every 180 s |

**The gravity stomp** (a3029) puts SpEffect 5401 on him, which moves him onto the `a001_` animations for good, and SpEffect 13903, the mark of phase 2. Then, if you are within 30 m on any side, it goes on into the **gravity pull** (a20012), and that into a slam if you are within 20 m in front.

**The falling star** (a3035). 3.8 s in he gets SpEffect 13906. The event script waits for it, hides him and turns off his AI, then 5 s later puts him back on you (just above you, or by a helper character when you are outside the main field) and plays the fall (a3037): a heavy hit, most of it fire. The first one also changes the weather for good. The leap itself gives him SpEffect 13904, the mark of phase 3, and 13928, which holds back the next one for 180 s.

**Meteors** (phase 3). The gathering (A12, a3031) leaves four meteors around him and replaces SpEffect 13924 with 13920. With 13920 on, the next gravity hold launches them (a3027), which brings 13924 back. Each of the gathering and the launch also holds back the next gathering for 35 s, and the gathering holds back the gravity hold for 35 s too. So the two take turns, about every 35 s.

## 🏹 Before the swords: the bow

Checked every time his previous action ends, top to bottom, until he draws his swords.

<div class="bossai" data-boss="c4730" data-chart="bow"></div>

## 🌳 Picking a new action, swords drawn

Checked every time his previous action ends, top to bottom. Many attacks go on into a follow-up from the charts further down; he only comes back here when none of their checks match.

<div class="bossai" data-boss="c4730" data-chart="choice"></div>

**The gravity hold and the gathering are checks of their own.** In phase 2 and 3, as soon as 35 s have passed since his last gravity stomp, gathering or gravity hold, the gravity hold is his next action wherever you are. The gathering comes first when it is due as well, but only with you in front of him or at his side within 10 m.

The act numbers are the script's own function names (A14 is `Act14`), and the a30xx codes are his animation ids.

## ⚔️ Sword follow-ups

At a set point in each of these attacks, the script checks where you are and may cut straight into the next one. When nothing matches, the attack plays out and he picks a new action.

<div class="bossai" data-boss="c4730" data-chart="follow"></div>

A follow-up only counts if the act that started the sequence asked for it. The two slashes in place (A7), the sword dance (A11), the six slashes (A17), the slam with orbs picked on its own (A9) and the whirling charge (A16) don't, so nothing follows them.

## 🌀 Gravity follow-ups

<div class="bossai" data-boss="c4730" data-chart="gravity"></div>

\* Only when the slam with orbs comes after the lift-off. Picked on its own (A9), it has no follow-up.

**Glides.** a3023 and a3038 are short glides that check again as each one ends. Within the front half they go on until you are close enough for the attack that ends them; with you behind him they stop, and he picks a new action.

## 🚪 Map events: outside the AI script

- **Start.** His AI is off until you come within 220 m of him. Then the event script turns it on, gives him a 3 s boost to his sight (SpEffect 13918) and gives you SpEffect 13925, which halves how much he favours you as a target over other characters (its `targetPriority` is 0.5). His health bar appears once his AI is in combat.
- **The falling star.** See above: the event script hides him for 5 s and brings him down on you.
- **Death.** When his HP reaches 0, the event script waits 4 s, waits for his death, takes SpEffect 13925 off you and shows the banner.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A14, a3012) in the heading. %%

### 🖌️ A1 Leaping slash

### 🖌️ A2 Lunging slash

### 🖌️ A3 Two-sword slash

### 🖌️ A4 Stepping slash

### 🖌️ A5 Dashing slash

### 🖌️ A6 Two-sword slam

### 🖌️ A7 Two slashes in place

### 🖌️ A8 Two slashes

### 🖌️ A9 Slam with orbs

### 🖌️ A10 Gravity stomp

### 🖌️ A11 Sword dance

### 🖌️ A12 Gathering meteors

### 🖌️ A13 Falling star

### 🖌️ A14 Gravity hold

### 🖌️ A15 Gravity pull

### 🖌️ A16 Whirling charge

### 🖌️ A17 Six slashes

### 🖌️ A20 Scattershot

### 🖌️ A21 Arrow rain

### 🖌️ A22 Fast bolt

### 🖌️ A30 Walk up

### 🖌️ A31 Turn around

### 🖌️ A32 Side step

### 🖌️ A33 Draw the swords

### 🖌️ A34 Put the bow away

### 🖌️ A35 Draw the bow

### 🖌️ a3000 Leaping slash

### 🖌️ a3001 Lunging slash, right

### 🖌️ a3002 Second lunge, right

### 🖌️ a3003 Lunging slash, left

### 🖌️ a3004 Second lunge, left

### 🖌️ a3006 Turning slash, right

### 🖌️ a3007 Turning slash, left

### 🖌️ a3008 Stepping slash, right

### 🖌️ a3009 Two slashes, leaping back

### 🖌️ a3010 Stepping slash, left

### 🖌️ a3011 Two slashes, leaping back, left

### 🖌️ a3012 Three slashes and a shockwave

### 🖌️ a3013 Three slashes and a shockwave, left

### 🖌️ a3016 Side-stepping slash, right

### 🖌️ a3017 Side-stepping slash, left

### 🖌️ a3018 Lunging slash, far

### 🖌️ a3019 Lunging slash, far, left

### 🖌️ a3023 Glide

### 🖌️ a3024 Landing slam

### 🖌️ a3025 Slam with orbs

### 🖌️ a3026 Lift-off

### 🖌️ a3027 Meteor launch

### 🖌️ a3038 Glide

### 🖌️ a6002 Side step, slashing

### 🖌️ a6003 Side step, slashing, left

### 🖌️ a20011 Lunge after the step

### 🖌️ a20012 Gravity pull

### 🖌️ a20013 Gravity slam
