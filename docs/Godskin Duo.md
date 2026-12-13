---
hide:
  - navigation
  - toc
---

# 👥 Godskin Duo

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How the Godskin Duo fight works, read from the map's event scripts, the two Godskins' decompiled AI scripts and their animation timelines. The **Godskin Noble** runs `357000_battle.lua`: his charts are on [[Godskin Noble|🧵 the Godskin Noble page]]. The charts here are the **Godskin Apostle**'s, from `356000_battle.lua`. They are the same for his fights alone, in the Divine Tower of Caelid and, first of three, in Spiritcaller Cave.

New to these charts? [[How to Read|📖 How to read them]].

## 🔎 At a glance

The Apostle's charts below at a glance: every roll's moves, with their share of it. Click a move for its card.

**Picking a new action**

<div class="bossai" data-boss="c3560" data-chart="choice" data-tldr></div>

**After the fire burst: picking a new action**

<div class="bossai" data-boss="c3560" data-chart="burst" data-tldr></div>

**With a team role**

<div class="bossai" data-boss="c3560" data-chart="group" data-tldr></div>

**Follow-ups**

<div class="bossai" data-boss="c3560" data-chart="follow" data-tldr></div>

**Follow-ups after the fire burst**

<div class="bossai" data-boss="c3560" data-chart="follow2" data-tldr></div>

## 📊 Stats

On a first playthrough (NG), from the game's params, with each area's multipliers included. The Noble's are on his page.

| Stat | Godskin Duo | Divine Tower of Caelid | Spiritcaller Cave |
|---|---|---|---|
| HP | 6,668 (his own; the bar has 26,350) | 13,597 | 9,848 |
| Poise | 80 | 80 | 80 |
| Damage multiplier | ×3.53 | ×3.585 | ×3.244 |
| Parries before a riposte | 2 | 2 | 2 |
| Takes more damage from | Slash (+10%) | The same | The same |
| Takes less damage from | Strike (−10%), magic, lightning (−20%), fire, holy (−40%) | The same | The same |
| Resistance to poison, scarlet rot, frostbite | 346 | 351 | Immune |
| Resistance to blood loss, sleep | 251 | 255 | Sleep 248, blood loss immune |
| Immune to | Madness, death blight | Madness, death blight | Every status but sleep |

==Damage numbers on the Apostle's cards are the Duo's. In the Divine Tower of Caelid he deals 2% more, in Spiritcaller Cave 8% less.== His glaive's blows deal standard damage, its thrusts pierce.

## 🩹 One health bar for two

The health bar, "Godskin Duo", belongs to neither Godskin: it is a third character with no AI and no collision (26,350 HP). Both Godskins belong to an entity group whose every hit the event script passes on to it. When the bar runs out, both Godskins die and the fight is won.

Each Godskin also has his own HP: the Noble 8,000, the Apostle 6,668. Their scripts' HP checks (the fire burst below 60%) read these, not the bar. When one's own HP runs out, he dies, and the bar keeps what it has.

## ♻️ Bringing a partner back

The event script brings a dead Godskin back:

1. 20 s after one dies, if the other's HP is above 0, the survivor gets a request: SpEffect 15504 on the Noble, 15454 on the Apostle.
2. The request adds his **bring his partner back** move (Noble A20, Apostle A18, a3038) to every roll at 100: half of his picks while it lasts (see "Added to every roll" below).
3. 3.2 s into it, the move signals the event script (SpEffect 15506 from the Noble, 15456 from the Apostle), and the event script spawns the dead one again from an enemy generator. The move's start clears the request (SpEffects 15505, 15455 take its slot).
4. If the survivor dies while the request stands, the dead one comes back all the same.

If both are dead and no request stands, the event script waits 10 s and brings one of them back, picked at random. It never does any of this once the bar has run out.

**Waking a partner.** While one Godskin sleeps (SpEffect 5110, from the sleep animations), the other adds a **roar** (Noble A21, Apostle A19) to every roll at 100. The roar reaches 30 m and carries a SpEffect (15502 from the Noble, 15452 from the Apostle) that each one's logic script answers by waking up (a12002).

## 👥 Team roles

In a group fight the game hands out roles to the enemies that fight you together, and both Godskins' think rows allow them (`thinkAttr_doAdmirer`). With a "watching" or "surrounding" role, each script reads a table of its own instead of the usual ones: they keep their distance, step aside or walk around you, and they never start the fire burst. The Noble's table is on his page, the Apostle's below.

## 🌳 The Apostle: picking a new action

Checked every time his previous action ends, top to bottom. Most attacks go on into a follow-up; he only comes back here when none of their checks match.

<div class="bossai" data-boss="c3560" data-chart="choice"></div>

All his cooldowns are soft but one: after the **ring of fire** (A9) he doesn't use it again for 30 s, nor the three moves that come with it (A6 to A8) for 5 s.

**His partner.** Within 7 m of his partner, the script first sets a side step (A22), but every table below overwrites it, so it never counts.

## 🔥 The Apostle's fire burst

The first time he picks an action below 60% of his HP, it is the **fire burst** (A11, a3029). From its start, SpEffect 15451 replaces his starting SpEffect 15450 for good. Its follow-up, within 15 m: the **fire spin** (a3025) or his two advances (a3021, a3022).

From then on five moves join his table at 100 each, far above the rest: the **stretching lunge** (A6) and the **spinning advance** (A7) at 5–10 m in front of him, the **ring of fire** (A9) within 5 m unless you are behind him, the **three lunging slashes** (A17) within 5 m in front or on his left, and the **fire spin** (A8) at 3–5 m. He runs when he approaches before the fireball (A10) and the lunging overhead (A16), and his follow-ups reach farther.

<div class="bossai" data-boss="c3560" data-chart="burst"></div>

The stretching lunge, the spinning advance and the fire spin each wait 20 s after themselves and 5 s after one another.

## ➕ Added to every roll

<div class="bossai" data-boss="c3560" data-chart="extras"></div>

## 🧍 The Apostle with a team role

He asks whether you are facing him, not where you are around him. The watching and surrounding roles' tables are the same, line for line.

<div class="bossai" data-boss="c3560" data-chart="group"></div>

## 🔗 The Apostle's follow-ups

Each attack has a point in its animation where the script checks where you are and can cut into the next attack. "You down" is SpEffect 30 on you: knocked down or grabbed.

<div class="bossai" data-boss="c3560" data-chart="follow"></div>

"Nothing" means the check found no answer: the animation plays out and he picks a new action.

## ⚡ The Apostle's follow-ups after the fire burst

<div class="bossai" data-boss="c3560" data-chart="follow2"></div>

## 🎯 The Apostle's reactions

Only while he isn't attacking (every attack puts SpEffect 5039 on him while it plays), and never while he sleeps. Unlike the Noble, he has no reaction to your hits.

<div class="bossai" data-boss="c3560" data-chart="react"></div>

<div class="bossai" data-boss="c3560" data-chart="react2"></div>

**Moves he never uses.** A24 is weighted 0 and its function doesn't exist; A30 (a3032 with a check for SpEffect 15451) is never weighted.

## 🚪 Map events: outside the AI script

- **Crumbling Farum Azula (the Duo).** Both lie waiting (a30001) until you enter the arena or hit either of them. Then both get up (a20001), their AIs start and the bar appears. On later attempts the fight starts when you enter the arena.
- **Divine Tower of Caelid.** His AI starts and his health bar appears when you enter the area or hit him.
- **Spiritcaller Cave.** He comes first; 5 s after he dies, the Godskin Noble's fight begins.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A10, a3012) in the heading. %%

### 🖌️ A1 Slash

### 🖌️ A2 Two lunging slashes

### 🖌️ A3 Windmill

### 🖌️ A4 Thrust and yank

### 🖌️ A5 Backstep slash

### 🖌️ A6 Stretching lunge

### 🖌️ A7 Spinning advance

### 🖌️ A8 Fire spin

### 🖌️ A9 Ring of fire

### 🖌️ A10 Fireball

### 🖌️ A11 Fire burst

### 🖌️ A12 Slash and leap back

### 🖌️ A13 Two slashes, veering

### 🖌️ A14 Two slashes

### 🖌️ A15 Heavy slash

### 🖌️ A16 Lunging overhead

### 🖌️ A17 Three lunging slashes

### 🖌️ A18 Bring his partner back

### 🖌️ A19 Roar

### 🖌️ A20 Strafe

### 🖌️ A21 Step back

### 🖌️ A22 Side step

### 🖌️ A23 Walk in

### 🖌️ a3001 Two slashes

### 🖌️ a3002 Two slashes, veering

### 🖌️ a3003 Two slashes

### 🖌️ a3004 Quick slash

### 🖌️ a3005 Heavy slash

### 🖌️ a3006 Two lunging slashes

### 🖌️ a3007 Lunging overhead

### 🖌️ a3009 Heavy slash, veering

### 🖌️ a3011 Windmill

### 🖌️ a3012 Thrust and yank

### 🖌️ a3013 Backstep slash

### 🖌️ a3014 Two quick thrusts

### 🖌️ a3015 Thrust

### 🖌️ a3021 Stretching lunge

### 🖌️ a3022 Spinning advance

### 🖌️ a3025 Fire spin

### 🖌️ a3027 Fireball

### 🖌️ a3030 Slash and leap back

### 🖌️ a3031 Two slashes, veering

### 🖌️ a3032 Two slashes

### 🖌️ a3033 Heavy slash

### 🖌️ a3034 Lunging overhead

### 🖌️ a3035 Three lunging slashes

### 🖌️ a3036 Three lunging slashes

### 🖌️ a6001 Step back

### 🖌️ a6002 Side step
