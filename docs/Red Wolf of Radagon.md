---
hide:
  - navigation
  - toc
---

# 🐺 Red Wolf of Radagon

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How the Red Wolf picks his next move, read from his decompiled AI script (`318100_battle.lua`) and his animation timelines. Two bosses run this script:

- **Red Wolf of Radagon** in the Raya Lucaria Academy.
- **Red Wolf of the Champion** in Gelmir Hero's Grave, Mt. Gelmir.

The red wolves in the field run it too. The two bosses (and the wolf in the Consecrated Snowfield) have rows named "Sword" that start with SpEffect 16902. The script checks it all through for the sword attacks, and the charts show only the branches with it.

New to these charts? [[How to Read|📖 How to read them]].

## 🔎 At a glance

The charts below at a glance: every roll's moves, with their share of it. Click a move for its card.

**Picking a new action**

<div class="bossai" data-boss="c3181" data-chart="choice" data-tldr></div>

**Follow-ups**

<div class="bossai" data-boss="c3181" data-chart="follow" data-tldr></div>

## 📊 Stats

On a first playthrough (NG), from the game's params, with each area's multipliers included.

| Stat | Raya Lucaria | Red Wolf of the Champion |
|---|---|---|
| HP | 2,205 | 3,162 |
| Poise | 120 | 120 |
| Damage multiplier | ×1.758 | ×2.279 |
| Parries before a riposte | None: no animation of his has a parry window | None |
| Takes more damage from | Slash (+10%) | The same |
| Takes less damage from | Magic (−40%), fire, lightning, holy (−20%) | The same |
| Resistance to poison, scarlet rot, sleep | 324 | 332 |
| Resistance to blood loss, frostbite | 530 | 544 |
| Immune to | Madness, death blight | The same |

==Damage numbers on the cards are the Raya Lucaria wolf's. The Red Wolf of the Champion deals 30% more.== His sword and his other attacks deal physical damage; his glintblades and comet deal magic.

**His size.** His collision radius (NpcParam `hitRadius`) is 1 m. The script doesn't add it to its distances: "runs to 6 m" is 6 m between the two of you.

## 🌳 Picking a new action

Checked every time his previous action ends, top to bottom. Many attacks go on into a follow-up; he only comes back here when none of their checks match.

<div class="bossai" data-boss="c3181" data-chart="choice"></div>

- **Circling first.** Until he has circled you once (A23), every pick at 7 m or more is the circle.
- **Behind him** means the back 120°; **in front**, the front 60°. Both look only 50 m out, so beyond that he reads the "at his side" table.
- **The comet** (A7) and **two dashes and a high jump** (A9) are in no table: only follow-ups pick them.

**What it never does.** The script has a howl (a3018, A8): it would be picked when he has SpEffect 16904 or 16941, or at half weight with 16940, and nothing in the game gives him any of them. His team tables (the "watching" and "surrounding" roles of a group fight) never come up either: he fights you alone.

## 🔗 Follow-ups

Each attack has a point in its animation where the script checks where you are and can cut into the next attack. The checks look all around him unless they say otherwise.

<div class="bossai" data-boss="c3181" data-chart="follow"></div>

"Nothing" means the check found no answer: the animation plays out and he picks a new action.

- **The side dash and the glintblades.** After many attacks he dashes 17 m sideways (a3013, a3014). The side dash has a follow-up of its own, which the script watches for after every pick: under 12 m he lunges in (A4), from 12 to 22 m he leaps in with the high jump slash (A14).
- **Circling.** Several follow-ups first walk around you for 1.5–3 s. Within 5 m of you that walk becomes the side leap, which fires a glintblade (A26).
- **At 30% HP**, the first follow-up of the charge, the slashes or a leap is **two dashes and a high jump** (A9). It comes once.
- **a3010** is a dead end: the script waits for a follow-up from it, but it sends none, so he picks a new action when it ends.

## 🎯 Reactions

<div class="bossai" data-boss="c3181" data-chart="react"></div>

One roll of 1 to 100 runs down each list: a move takes its share only while its conditions hold, and a share it can't take falls to the next move.

**A reaction that never fires.** The script has an answer for you being knocked down (SpEffect 6992 on you: the heavy strike, A2), but it never watches you for it.

## 🚪 Map events: outside the AI script

- **Raya Lucaria.** He waits in a30002 with his AI off. The first time, once flag 14002855 is set and you are in the arena, he plays a20002; on later attempts he is moved to another spot (14002856) and waits for the same. Then his AI starts and his health bar appears, reading "Red Wolf of Radagon".
- **Gelmir Hero's Grave.** His AI starts when you enter the arena, with the health bar "Red Wolf of the Champion". At 60% HP a map event sets a flag (30092802) that the AI doesn't read.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A10, a3013) in the heading. %%

### 🖌️ A1 Three-hit combo

### 🖌️ A2 Heavy strike

### 🖌️ A3 Charge

### 🖌️ A4 Lunge and sword combo

### 🖌️ A5 Turning sword slash

### 🖌️ A6 Glintblade dash

### 🖌️ A7 Comet

### 🖌️ A9 Two dashes and a high jump

### 🖌️ A10 Sword combo

### 🖌️ A11 Two sword slashes

### 🖌️ A13 Heavy sword slash

### 🖌️ A14 High jump slash

### 🖌️ A22 Back away

### 🖌️ A23 Circle

### 🖌️ A25 Leap back

### 🖌️ A26 Side leap

### 🖌️ A27 Leap forward

### 🖌️ a3004 Quick strike

### 🖌️ a3008 Slash and dash

### 🖌️ a3010 a3010

### 🖌️ a3013 Side dash

### 🖌️ a3019 Sword combo
