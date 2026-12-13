---
hide:
  - navigation
  - toc
---

# 🦁 Godfrey, First Elden Lord

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How Godfrey picks his next move, read from his two decompiled AI scripts and his animation timelines. Three bosses run them:

- **Godfrey, First Elden Lord (Golden Shade)** in Leyndell, Royal Capital: `472000_battle.lua`, the same script as Godfrey's, with a table of its own (SpEffect 12295).
- **Godfrey, First Elden Lord** in Leyndell, Ashen Capital: `472000_battle.lua`.
- **Hoarah Loux, Warrior**, the second half of that fight: another character with his own script, `472100_battle.lua`. His cards are marked SA.

New to these charts? [[How to Read|📖 How to read them]].

## 🔎 At a glance

The charts below at a glance: every roll's moves, with their share of it. Click a move for its card.

**The Golden Shade, and Godfrey above 80% HP: picking a new action**

<div class="bossai" data-boss="c4720" data-chart="choice" data-tldr></div>

**Godfrey, 50–80% HP**

<div class="bossai" data-boss="c4720" data-chart="hp80" data-tldr></div>

**Godfrey, below 50% HP**

<div class="bossai" data-boss="c4720" data-chart="phase2" data-tldr></div>

**Godfrey's follow-ups**

<div class="bossai" data-boss="c4720" data-chart="follow" data-tldr></div>

**Hoarah Loux: picking a new action**

<div class="bossai" data-boss="c4721" data-chart="choice" data-tldr></div>

**Hoarah Loux, below 30% HP**

<div class="bossai" data-boss="c4721" data-chart="phase2" data-tldr></div>

## 📊 Stats

On a first playthrough (NG), from the game's params, with each area's multipliers included.

| Stat | Golden Shade | Godfrey | Hoarah Loux |
|---|---|---|---|
| HP | 7,099 | 11,832 (his own; see below) | 21,904 |
| Poise | 120 | 120 | 120 |
| Damage multiplier | ×2.673 | ×3.64 | ×3.64 |
| Parries before a riposte | None of his attacks can be parried | None | None |
| Takes more damage from | – | – | Slash (+10%) |
| Takes less damage from | Standard, slash, strike (−10%), magic, fire (−20%), holy (−40%) | The same | Holy (−40%) |
| Resistance to poison, scarlet rot | Immune | 367 | 367 |
| Resistance to blood loss, frostbite | Immune | 601 | 601 |
| Resistance to sleep | 553 | 601 | 1,293 |
| Immune to | Every status but sleep | Madness, death blight | Madness, death blight |

Blood loss and frostbite deal 70% of their usual damage to Godfrey and Hoarah Loux.

==Damage numbers on Godfrey's cards are his, with the Golden Shade's in brackets: 1019 (748). Moves the Shade never uses have Godfrey's number alone.== All of their damage is physical. Godfrey's axe mostly deals standard damage and his stomps strike damage; every blow of Hoarah Loux's deals strike damage.

**One health bar for two characters.** In the Ashen Capital the health bar shows Hoarah Loux's HP from the start, under Godfrey's name: the event script passes every hit on Godfrey on to Hoarah Loux. Godfrey himself can't die. When his own HP falls to 1, a cutscene plays and Hoarah Loux takes his place, with the HP the bar shows and a bar named "Hoarah Loux, Warrior". Godfrey's own thresholds below (80%, 50%) are of his own 11,832 HP.

## 🌳 The Golden Shade, and Godfrey above 80% HP

Checked every time his previous action ends, top to bottom. Most attacks go on into a follow-up; he only comes back here when none of their checks match. The Shade keeps this table all fight.

<div class="bossai" data-boss="c4720" data-chart="choice"></div>

All his cooldowns are soft: a move on cooldown keeps a weight of 1.

## 🪓 Godfrey, 50–80% HP

The same table, with the **forward leap** (A23) instead of some of the walks. Below 80% his follow-ups change too: many of them become the **whirlwind** (a3011, a3014), unless one ended within the last 25 s.

<div class="bossai" data-boss="c4720" data-chart="hp80"></div>

## 💥 Godfrey below 50%: the great stomp and phase 2

Once his HP is below 50%, his next action in front of him (120°) is the **great stomp** (A8, a3019); elsewhere he leaps to the side (A24) and checks again. 3.9 s into the stomp, SpEffect 12290 starts phase 2, and SpEffect 5401 moves him onto animation group `a001_`: from then on every stomp and leap (a3001, a3009, a3034, a6000, a6002, a6003, the whirlwinds a3011 and a3014) adds a bigger shockwave that can't be blocked (510).

<div class="bossai" data-boss="c4720" data-chart="phase2"></div>

**Beyond 7.5 m in front of him** the forward leap (A23) is alone in its roll, so its cooldown can't hold it back: he leaps every time. Anywhere else but in front, beyond 5 m, he leaps to the side (A24).

## 🔗 Godfrey's follow-ups

Each attack has a point in its animation where the script checks where you are and can cut into the next attack. The Golden Shade uses the same checks, but never the whirlwind.

<div class="bossai" data-boss="c4720" data-chart="follow"></div>

"Nothing" means the check found no answer: the animation plays out and he picks a new action.

## ⚡ Godfrey's reactions

Only while he isn't attacking (every attack puts SpEffect 5039 on him while it plays).

<div class="bossai" data-boss="c4720" data-chart="react"></div>

## 👊 Hoarah Loux: picking a new action

Hoarah Loux fights with his bare hands and grabs. Many of his moves weigh far more than the rest: the **charging grab** (SA10) 200 and the **roar** (SA13) 100, next to weights of 10 to 40. Their cooldowns bring them down to 1 for 10 and 15 s.

<div class="bossai" data-boss="c4721" data-chart="choice"></div>

**His grabs share cooldowns.** After any grab (a3016, a3017, a3019), the grabs SA7 to SA10 and the leaping grab (SA16) drop to 1 for 15 s; after the charging grab (a3020), SA7 to SA9 and SA16 drop for 3 s, and SA10 itself for 10 s; after the leaping grab (a3033), all of them for 20 s. If a grab catches you, a throw follows.

**The roar** (SA13) does no damage. Its follow-up is the **whirlwind** (a3038), within 20 m, unless one ended within the last 25 s.

## 💥 Hoarah Loux below 30%: the great stomp

Once his HP is below 30%, his next action in front of him (120°) is the **great stomp** (SA11, a3022); elsewhere he walks in (SA30) and checks again. 4 s into the stomp, SpEffect 12290 starts phase 2 and moves him onto group `a001_`: from then on his bursts are the bigger shockwave that can't be blocked (510), and the **leaping grab** (SA16) joins his rolls.

<div class="bossai" data-boss="c4721" data-chart="phase2"></div>

**Walking in** (SA30) stops at 30 m in phase 2, so beyond 5 m anywhere but in front of him it ends at once and he picks again.

## 🔗 Hoarah Loux's follow-ups

Most of his follow-ups check whether you are down: getting up, knocked down or thrown (SpEffect 90), or under SpEffect 51 (it makes you take 20% more damage; the game files don't name it). Then most of them become grabs.

<div class="bossai" data-boss="c4721" data-chart="follow"></div>

<div class="bossai" data-boss="c4721" data-chart="follow2"></div>

## ⚡ Hoarah Loux's reactions

Only while he isn't attacking. When you hit him, the grab (a3016) waits until what he is doing ends; the blow (a3034) cuts in at once.

<div class="bossai" data-boss="c4721" data-chart="react"></div>

**His "step back".** Where the script asks for a step back (a6001) in these reactions, the animation carries him 10.7 m forward.

## 🚪 Map events: outside the AI script

- **Leyndell, Royal Capital (the Golden Shade).** He waits (a30000) until you come within 25 m. Then he plays a20000 and his health bar appears, reading "Godfrey, First Elden Lord"; on later visits the fight starts when you enter the area. Below 60% HP the event script sets a flag (11002852); his AI doesn't read it.
- **Leyndell, Ashen Capital.** The first time, a cutscene plays when you enter the arena; Godfrey then starts with a20020, the hits of a3010's flurry, with its own follow-up (a3002, 80%, within 5 m in front of him). On later attempts the fight starts when you enter the arena. When Godfrey's HP reaches 1, the second cutscene plays, Hoarah Loux appears with a lunging grab (a20020), and his AI starts at once.
- **The whirlwind's camera.** While Hoarah Loux leaps into the whirlwind (a3038, SpEffect 12298), the event script switches the camera.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A10, a3012, SA4, a000_3008) in the heading. %%

### 🖌️ A1 Two axe swings

### 🖌️ A2 Swing and stomp

### 🖌️ A3 Stomp and swing

### 🖌️ A4 Lunging swing

### 🖌️ A5 Leaping slam

### 🖌️ A6 Quick strike

### 🖌️ A7 Two stepping swings

### 🖌️ A8 Great stomp

### 🖌️ A9 Heavy swing

### 🖌️ A12 Stomp

### 🖌️ A20 Walk in

### 🖌️ A22 Strafe

### 🖌️ A23 Leap forward

### 🖌️ A24 Leap to the side

### 🖌️ a3000 Two axe swings

### 🖌️ a3001 Swing and stomp

### 🖌️ a3002 Swing

### 🖌️ a3003 Swing

### 🖌️ a3004 Swing

### 🖌️ a3005 Stepping swing

### 🖌️ a3007 Heavy swing

### 🖌️ a3010 Rushing flurry

### 🖌️ a3011 Whirlwind

### 🖌️ a3012 Swing

### 🖌️ a3014 Whirlwind

### 🖌️ a3015 Lunging swing

### 🖌️ a3016 Leaping slam

### 🖌️ a3017 Quick strike

### 🖌️ a3020 Swing

### 🖌️ a3021 Swing

### 🖌️ a3030 Quick swing

### 🖌️ a3031 Heavy swing

### 🖌️ a3034 Stomp

### 🖌️ a6000 Leap forward

### 🖌️ SA1 Quick blow

### 🖌️ SA2 Two stepping blows

### 🖌️ SA3 Lunging blow with a burst

### 🖌️ SA4 Lunging blow

### 🖌️ SA5 Leaping blow

### 🖌️ SA6 Long lunging blow

### 🖌️ SA7 Grab

### 🖌️ SA8 Lunging grab

### 🖌️ SA9 Close grab

### 🖌️ SA10 Charging grab

### 🖌️ SA11 Great stomp

### 🖌️ SA12 Kick

### 🖌️ SA13 Roar

### 🖌️ SA14 Blow with a burst

### 🖌️ SA15 Turning blows

### 🖌️ SA16 Leaping grab

### 🖌️ SA17 Blow with a burst, close

### 🖌️ SA18 Burst, then blow

### 🖌️ SA30 Walk in

### 🖌️ SA32 Strafe

### 🖌️ SA33 Dash

### 🖌️ SA34 Dash to a side

### 🖌️ a000_3000 Quick blow

### 🖌️ a000_3004 Heavy blow

### 🖌️ a000_3005 Lunging blow with a burst

### 🖌️ a000_3006 Slam

### 🖌️ a000_3007 Lunging blow

### 🖌️ a000_3008 Blow

### 🖌️ a000_3010 Rushing flurry

### 🖌️ a000_3011 Lunging blow

### 🖌️ a000_3012 Leaping blow

### 🖌️ a000_3013 Long lunging blow

### 🖌️ a000_3016 Grab

### 🖌️ a000_3017 Lunging grab

### 🖌️ a000_3018 Quick blow with a burst

### 🖌️ a000_3019 Close grab

### 🖌️ a000_3020 Charging grab

### 🖌️ a000_3024 Two blows

### 🖌️ a000_3026 Kick

### 🖌️ a000_3031 Blow with a burst

### 🖌️ a000_3033 Leaping grab

### 🖌️ a000_3034 Blow with a burst, close

### 🖌️ a000_3035 Burst, then blow

### 🖌️ a000_3036 Lunging blow with a burst

### 🖌️ a000_3037 Blow with a burst

### 🖌️ a000_3038 Whirlwind

### 🖌️ a000_6001 Dash forward

### 🖌️ a000_6002 Dash, left

### 🖌️ a000_6003 Dash, right
