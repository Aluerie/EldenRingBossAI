---
hide:
  - navigation
  - toc
---

# 🐍 Messmer the Impaler

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How Messmer picks his next move, read from his decompiled AI script (`513000_battle.lua`) and his animation timelines. One script runs both halves of the fight: **Messmer the Impaler**, and, from half of his health bar on, **Base Serpent Messmer**.

New to these charts? [[How to Read|📖 How to read them]].

## 🔎 At a glance

The charts below at a glance: every roll's moves, with their share of it. Click a move for its card.

**Picking a new action**

<div class="bossai" data-boss="c5130" data-chart="choice" data-tldr></div>

**Follow-ups of strikes and fire**

<div class="bossai" data-boss="c5130" data-chart="strike" data-tldr></div>

**Follow-ups with the serpent**

<div class="bossai" data-boss="c5130" data-chart="serpent" data-tldr></div>

## 📊 Stats

On a first playthrough (NG), from the game's params, with the area's multipliers included, and without any Scadutree Blessing.

| Stat | Value |
|---|---|
| HP | 38,982, one bar for both phases |
| Poise | 120 |
| Damage multiplier | ×6.865 (included in every number on this page) |
| Parries before a riposte | 3 |
| Takes less damage from | Fire (−40%), standard, strike, pierce, magic, lightning (−20%); in phase 1 holy too (−40%) |
| Takes full damage from | Slash; in phase 2 holy too |
| Resistance to poison, scarlet rot, blood loss | 435 (a blood loss proc deals 65% of its usual damage) |
| Resistance to frostbite | 435 in phase 1, 316 in phase 2 (a proc deals 65% of its usual damage) |
| Immune to | Sleep, madness, death blight |

## 🩸 Two phases

When his HP falls to 50%, a map event plays the cutscene, puts the phase 2 character in his place with the same HP, and starts **phase 2** with the serpent's burning dive (a20003).

| His HP | Move |
|---|---|
| 90% or less | The **long burning combo** (A11) and the **burning charge** (A5) join his rolls |
| 40% or less, phase 2 | The **five snakes** (A33) join his rolls |

The long burning combo and the five snakes have their weight multiplied by 100 until he has used them once, so they come almost at once when you are in their range. Phase 2 is a new character with a clean memory: there the long burning combo is due once more.

**In phase 2:**

- The serpent takes over most of his rolls (A20–A24), and the single snake (A32) joins them.
- His old openings nearly vanish from close range: most have a weight of 1 to 10 next to the serpent's 20 to 50.
- New backing strikes (A34–A36) lead from one attack into the serpent or away from you.
- The strikes after a fan of fire no longer roll: the distance alone decides, and one more attack follows them.
- While you are knocked down or getting up he keeps attacking. In phase 1 he only circles you then.

## 🐍 The Base Serpent

The serpent is a character of its own, and never makes a decision. It stands hidden in the arena until Messmer's animation calls it: he vanishes, the serpent plays one attack, and he comes back where it ended. Damage to the serpent goes to his health bar.

**One part of the arena is marked**, a box of about 11 × 13 m, where the serpent doesn't fit:

| Who stands in it | What he can't do |
|---|---|
| Messmer | Turn into the serpent (A20–A24), or send a snake (A32) |
| Only you | Come up from below you (A22) |
| Both | The same as Messmer alone, and the five snakes become their on-the-spot version (A37), 10 times as likely |

## 🌳 Picking a new action

Checked every time his previous action ends, top to bottom.

<div class="bossai" data-boss="c5130" data-chart="choice"></div>

\* Not checks of their own in the script. They are moves in the ordinary rolls, but with a weight of 1,000 to 3,000 next to weights of 1 to 50.

**Shared cooldowns.** Some attacks also keep others away for a while, from follow-ups too:

| After | He doesn't pick |
|---|---|
| A fan of fire (a3004, a3016), for 10 s | A1, A6, A8, A9, A10 |
| A burning strike (a3008, a3009), for 10 s | A2, A3 |
| A fireball (a3013) or a side step, for 10 s | A6, A41 |
| A backing strike and lunge (a3034), for 10 s | A6, A16, A34, A41, A42 |
| A strike and retreat (a3035), for 10 s | A6, A35, A36, A41, A42 |
| The finisher after five snakes (a3037), for 45 s | A11 |
| A meteor after a leap back (a3036), for 45 s | A14 |

The act numbers are the script's own function names (A14 is `Act14`), and the a30xx codes are his animation ids.

## ⚔️ Follow-ups of strikes and fire

Each attack has a point in its animation where the script checks where you are and can cut into the next one. Unlike most bosses here, he also checks your side: within 60° of where he faces he lunges after you, and otherwise he turns with a quick strike.

<div class="bossai" data-boss="c5130" data-chart="strike"></div>

The long burning combo (A11), the leap and fire blast (A12), the meteor (A14) and the two lunges (A17) have no follow-up. He always goes back to picking a new action after them.

## 🐍 Follow-ups with the serpent

<div class="bossai" data-boss="c5130" data-chart="serpent"></div>

## ⚡ Reactions

He has none. The script has a check for projectiles, but it sits inside the check for his own follow-up points, where it can't be reached by a projectile alone.

- **When you parry him.** Your first two parries only stagger him, with no answer of his own. The third opens him to a riposte.

## 🚪 Map events: outside the AI script

- **Start.** He opens the fight with a meteor (a20025) as you enter the arena. The first thing his script picks after it is a walk (A42), in both phases.
- **The snakes.** Six hidden snakes wait in the arena: one for the single snake (A32), five for the five snakes (A33, A37). A signal in his animation brings them out.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A14, a3012) in the heading. %%

### 🖌️ A1 Two thrusts

### 🖌️ A2 Two fast strikes

### 🖌️ A3 Two burning strikes

### 🖌️ A4 Fan of fire and leap back

### 🖌️ A5 Burning charge

### 🖌️ A6 Side step and strike

### 🖌️ A7 Fireball

### 🖌️ A8 Dash strike

### 🖌️ A9 Fan of fire and strike

### 🖌️ A10 Fan of fire behind him

### 🖌️ A11 Long burning combo

### 🖌️ A12 Leap and fire blast

### 🈲 A13 Grab

### 🖌️ A14 Meteor

### 🖌️ A16 Jab and leap

### 🖌️ A17 Two lunges

### 🖌️ A18 Lunging strike

### 🖌️ A19 Quick strike

### 🖌️ A20 Serpent: three bites

### 🖌️ A21 Serpent: one sweep

### 🖌️ A22 Serpent: up from below you

### 🖌️ A23 Serpent: burning dive

### 🖌️ A24 Serpent: four hits

### 🖌️ A32 One snake

### 🖌️ A33 Five snakes

### 🖌️ A34 Backing strike and lunge

### 🖌️ A35 Strike and retreat, then the serpent

### 🖌️ A36 Strike and retreat

### 🖌️ A37 Five snakes, on the spot

### 🖌️ A40 Turn around

### 🖌️ A41 Side step

### 🖌️ A42 Walk up

### 🖌️ A44 Strafe

### 🖌️ A45 Run up

### 🖌️ a3001 Two burning thrusts

### 🖌️ a3002 Lunging strike

### 🖌️ a3003 Quick strike

### 🖌️ a3004 Fan of fire and strike

### 🖌️ a3006 Burning lunge and blast

### 🖌️ a3007 Burning strike

### 🖌️ a3008 Burning strike

### 🖌️ a3011 Burning charge

### 🖌️ a3013 Fireball

### 🖌️ a3014 Dash strike

### 🖌️ a3015 Side step and strike

### 🖌️ a3019 Burning strike, backing off

### 🖌️ a3020 Burning strike and blast

### 🖌️ a3021 Leap and fire blast

### 🖌️ a3023 Burning lunge

### 🖌️ a3024 Quick burning strike

### 🖌️ a3029 Two fast strikes

### 🖌️ a3036 Meteor

### 🖌️ a3037 Two thrusts and a finisher

### 🖌️ a3038 Into the burning dive

### 🖌️ a3039 Slide back

### 🖌️ a20003 Serpent: burning dive

### 🖌️ a20022 One snake

### 🖌️ a20036 Backing strike and lunge

### 🖌️ a20037 Strike and retreat

### 🖌️ a20040 Two sweeping strikes

### 🖌️ a20042 Serpent: one sweep

### 🖌️ a20043 Two burning thrusts
