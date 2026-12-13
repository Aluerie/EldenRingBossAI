---
hide:
  - navigation
  - toc
---

# 🧵 Godskin Noble

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How the Godskin Noble picks his next move, read from his decompiled AI script (`357000_battle.lua`) and his animation timelines. Three fights run this script: alone in **Volcano Manor**, second of three in **Spiritcaller Cave**, and with the Godskin Apostle as the **Godskin Duo** in Crumbling Farum Azula. The Duo's shared health bar, its revivals and the Apostle's own charts are on [[Godskin Duo|👥 the Godskin Duo page]].

New to these charts? [[How to Read|📖 How to read them]].

## 🔎 At a glance

The charts below at a glance: every roll's moves, with their share of it. Click a move for its card.

**Picking a new action**

<div class="bossai" data-boss="c3570" data-chart="choice" data-tldr></div>

**After the fire burst: picking a new action**

<div class="bossai" data-boss="c3570" data-chart="burst" data-tldr></div>

**With a team role**

<div class="bossai" data-boss="c3570" data-chart="group" data-tldr></div>

**Follow-ups**

<div class="bossai" data-boss="c3570" data-chart="follow" data-tldr></div>

**Follow-ups after the fire burst**

<div class="bossai" data-boss="c3570" data-chart="follow2" data-tldr></div>

## 📊 Stats

On a first playthrough (NG), from the game's params, with each area's multipliers included.

| Stat | Volcano Manor | Spiritcaller Cave | Godskin Duo |
|---|---|---|---|
| HP | 10,061 | 11,815 | 8,000 (his own; see the Duo page) |
| Poise | 80 | 80 | 80 |
| Damage multiplier | ×2.673 | ×3.244 | ×3.53 |
| Parries before a riposte | 1 | 1 | 1 |
| Takes more damage from | Slash (+10%) | The same | The same |
| Takes less damage from | Strike (−35%), magic, lightning (−20%), fire, holy (−40%) | The same | The same |
| Resistance to poison, scarlet rot, frostbite | 338 | Immune | 346 |
| Resistance to blood loss | 246 | Immune | 251 |
| Resistance to sleep | 246 | 248 | 251 |
| Immune to | Madness, death blight | Every status but sleep | Madness, death blight |

==Damage numbers on the cards are Volcano Manor's. In Spiritcaller Cave he deals 21% more, in the Duo 32% more.== Most of his attacks are physical: his rapier pierces or deals standard damage, his slap, tail and rolls strike.

**His size.** In Volcano Manor his collision radius (NpcParam `hitRadius`) is 0.7 m; everywhere else it is 1.8 m. The script measures distances from the edge of that circle, and the approach distances on the cards take 1.8 m off, so in Volcano Manor he stops 1.1 m farther from you.

## 🌳 Picking a new action

Checked every time his previous action ends, top to bottom. Most attacks go on into a follow-up; he only comes back here when none of their checks match.

<div class="bossai" data-boss="c3570" data-chart="choice"></div>

Beyond 4 m he only checks whether you are in front of him; nearer, the sides too. All his cooldowns are soft: a move on cooldown keeps a weight of 1.

**His partner.** Within 7 m of his partner, the script first sets a step away from them (A31, A32), but every table below overwrites it, so it never counts.

## 🔥 The fire burst

The first time he picks an action below 60% of his HP, it is the **fire burst** (A15, a3029). From its start, SpEffect 15501 replaces his starting SpEffect 15500 for good. The burst's own follow-up is the floating slam (a3016) within 3.5 m, and the roll (a3020) anywhere farther.

From then on:

- His table changes (the chart below): the **floating slam** (A11) and the **roll** (A12) join it at 100 within 4 m (unless you are behind him), the roll also out to 10 m in front of him, the **thrust flurry** (A10) at 150 at 4–7.5 m in front, and the **belly fire** (A22) at 150 within 2.5 m in front. The other weights stay, so these come far more often than the rest.
- He runs whenever he approaches before the lunging thrust (A2) or the fireball (A14).
- Many follow-ups add the **triple thrust** (a3011), and it becomes the only answer to several of them while you are down.

<div class="bossai" data-boss="c3570" data-chart="burst"></div>

The floating slam and the roll each wait 55 s after themselves and 10 s after the other.

## 🎳 The roll

3.6 s into the roll (a3020), SpEffects 15517 (10.5 s) and 15518 (9 s) go on him. While both are on, every new action is **roll on** (A23, a3021); in the last 1.5 s, the **end of the roll** (A24, a3022). Both checks come before any other, team roles included. While he rolls, the end of the roll also cuts in at once when you are getting up, knocked down or thrown (SpEffect 90) within 5 m in front of him (150°). The end of the roll clears SpEffect 15517 (SpEffect 15519 takes its slot).

## ➕ Added to every roll

After the table is set up, these come on top of it, whichever table it came from.

<div class="bossai" data-boss="c3570" data-chart="extras"></div>

Before the fire burst every table adds up to 100, so each of these is picked half the time.

## 👥 With a team role

In a group fight the game hands out roles to the enemies that fight you together; the Godskins' think rows allow them (`thinkAttr_doAdmirer`). With a "watching" or "surrounding" role (`ROLE_TYPE_Kankyaku`, `ROLE_TYPE_Torimaki`) the script reads this table instead; the two roles' tables are the same, line for line. Here it asks whether **you are facing him**, not where you are around him.

<div class="bossai" data-boss="c3570" data-chart="group"></div>

This check comes before the HP check, so with a role he never starts the fire burst, and the moves that come only after it stay out.

## 🔗 Follow-ups

Each attack has a point in its animation where the script checks where you are and can cut into the next attack. All of them look in front of him (120°), but the fire burst's, which looks all around. "You down" is SpEffect 30 on you: knocked down or grabbed.

<div class="bossai" data-boss="c3570" data-chart="follow"></div>

"Nothing" means the check found no answer: the animation plays out and he picks a new action.

## ⚡ Follow-ups after the fire burst

<div class="bossai" data-boss="c3570" data-chart="follow2"></div>

## 🎯 Reactions

Only while he isn't attacking (every attack puts SpEffect 5039 on him while it plays), and never while he sleeps.

<div class="bossai" data-boss="c3570" data-chart="react"></div>

<div class="bossai" data-boss="c3570" data-chart="react2"></div>

**Moves he never uses.** The script has a table for SpEffect 15507 (the floating slam in front, else a side step), but nothing in the game files gives him 15507; the roll's start would clear it (SpEffect 15508). A34 (a turn) and A35 (a3033 with a check for SpEffect 15451, the Apostle's) are never weighted.

## 🚪 Map events: outside the AI script

- **Volcano Manor.** He lies waiting (a30001) until you come within 26 m, hit him, or put certain states on him. Then he gets up (a20001), his AI starts and his health bar appears, reading "Godskin Noble". On later attempts the fight starts when you enter the arena.
- **Spiritcaller Cave.** His AI starts and his health bar appears 5 s after the Godskin Apostle dies; 5 s after he dies, the Spiritcaller Snail's fight begins.
- **Godskin Duo.** See [[Godskin Duo|👥 the Duo page]].

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A10, a3012) in the heading. %%

### 🖌️ A1 Two thrusts

### 🖌️ A2 Lunging thrust

### 🖌️ A3 Two backstepping thrusts

### 🖌️ A4 Quick thrust

### 🖌️ A5 Stepping thrust

### 🖌️ A6 Two stepping thrusts

### 🖌️ A7 Tail swipe

### 🖌️ A9 Two slams

### 🖌️ A10 Thrust flurry

### 🖌️ A11 Floating slam

### 🖌️ A12 Roll

### 🖌️ A13 Fire pillars

### 🖌️ A14 Fireball

### 🖌️ A15 Fire burst

### 🖌️ A16 Slam

### 🖌️ A17 Long lunging thrust

### 🖌️ A18 Slap

### 🖌️ A19 Belly bump

### 🖌️ A20 Bring his partner back

### 🖌️ A21 Roar

### 🖌️ A22 Belly fire

### 🖌️ A23 Roll on

### 🖌️ A24 End of the roll

### 🖌️ A30 Strafe

### 🖌️ A31 Step back

### 🖌️ A32 Side step

### 🖌️ A33 Walk in

### 🖌️ a3000 Two thrusts

### 🖌️ a3001 Lunging thrust

### 🖌️ a3003 Quick thrust

### 🖌️ a3004 Stepping thrust

### 🖌️ a3006 Backhand thrust

### 🖌️ a3009 Slam

### 🖌️ a3010 Long lunging thrust

### 🖌️ a3011 Triple thrust

### 🖌️ a3012 Two slams

### 🖌️ a3013 Veering slam

### 🖌️ a3014 Long lunging thrust

### 🖌️ a3015 Thrust flurry

### 🖌️ a3016 Floating slam

### 🖌️ a3020 Roll

### 🖌️ a3027 Fireball

### 🖌️ a3030 Backstep thrust

### 🖌️ a3031 Slam

### 🖌️ a3032 Long lunging thrust

### 🖌️ a3035 Slap

### 🖌️ a3036 Two backstepping thrusts

### 🖌️ a3037 Belly bump

### 🖌️ a6001 Step back
