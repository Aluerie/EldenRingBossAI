---
hide:
  - navigation
  - toc
---

# 💀 Rykard, Lord of Blasphemy

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How Rykard picks his next move, read from his decompiled AI script (`471000_battle.lua`), his animation timelines and the map's event script. He is two characters in Volcano Manor, both running this script:

- **Phase 1** is the God-Devouring Serpent (NpcParam 47100038, animation group a000, SpEffect 11900).
- **Phase 2** is Rykard (NpcParam 47101038, animation group a001, SpEffect 11901), who appears after a cutscene once the serpent is at 1% of its HP. Below 50% of his HP, a map event swaps 11901 for 11902, and he reads other tables. His sword moves build up a great skull, which a cycle of map events then runs.

The serpent's cards are A1 to A29, Rykard's SA3 to SA31: the same script, played with each body's own animations.

New to these charts? [[How to Read|📖 How to read them]].

## 🔎 At a glance

The charts below at a glance: every roll's moves, with their share of it. Click a move for its card.

**Phase 1: the serpent picks a new action**

<div class="bossai" data-boss="c4710" data-chart="serpent" data-tldr></div>

**Phase 2: Rykard picks a new action**

<div class="bossai" data-boss="c4710" data-chart="rykard" data-tldr></div>

**Phase 2: while the skull is out**

<div class="bossai" data-boss="c4710" data-chart="rykardOut" data-tldr></div>

**Phase 2, HP ≤ 50%: picking a new action**

<div class="bossai" data-boss="c4710" data-chart="low" data-tldr></div>

**Phase 2, HP ≤ 50%: while the skull is out**

<div class="bossai" data-boss="c4710" data-chart="lowOut" data-tldr></div>

**Follow-ups**

<div class="bossai" data-boss="c4710" data-chart="follow" data-tldr></div>

## 📊 Stats

On a first playthrough (NG), from the game's params, with the area's multipliers included.

| Stat | Phase 1: the serpent | Phase 2: Rykard |
|---|---|---|
| HP | 30,440 | 59,174 |
| Poise | 120 | 120 |
| Damage multiplier | ×3.244 | ×3.244 |
| Parries before a riposte | None: no animation of his has a parry window | None |
| Takes less damage from | Fire (−80%), magic and holy (−40%), strike (−35%), lightning (−20%), standard, slash and pierce (−10%) | The same |
| Resistance to poison, scarlet rot, blood loss, sleep | 557 | 557 |
| Resistance to frostbite | 248 | 248 |
| Immune to | Madness, death blight | The same |

**Two health bars.** The serpent's bar reads "God-Devouring Serpent", Rykard's "Rykard, Lord of Blasphemy". No event passes damage from one to the other.

**His size.** Both bodies have a collision radius (NpcParam `hitRadius`) of 7.5 m. The cards give the approaches as the script measures them.

## 🐍 Phase 1: the serpent

Checked every time its previous action ends. The sides come in this order: behind, in front, front-right, front-left, right, left; the first that matches is read.

<div class="bossai" data-boss="c4710" data-chart="serpent"></div>

- **Two strikes, three strikes** (A2, A3): each strike after the first only comes if the one before hit you, or if you are still within 18 m in front of the serpent as it ends.
- **The spit** (A6) can cut into the grab (a3013): see the follow-ups.

## 🗡️ Phase 2: Rykard

When the serpent is at 1% of its HP, it plays a20001, a cutscene plays, and Rykard appears, playing a20002. His AI starts then, and his first pick is always a 3 s wait (SA31).

The checks above the sides come first: the skull cycle's steps, below.

<div class="bossai" data-boss="c4710" data-chart="rykard"></div>

**While the skull is out** (SpEffect 11947, for 25 s)

<div class="bossai" data-boss="c4710" data-chart="rykardOut"></div>

## ☠️ The skull cycle

A cycle of map events builds the great skull from his sword moves:

1. **Charges.** The second swing (a001_3022), the slow sword strike (SA17, a001_3030) and two of their follow-ups (a001_3023, a001_3034) each put SpEffect 11940 on him. 3 s after the first, an event puts 11930 on him and a visual effect in the arena; after the second, 11931 and a second effect; after the third, 11941 and a third.
2. **The great skull.** With 11941 on, his next pick is the great skull (SA19). If one of his animations sends a signal before that, he drops it and plays the great skull (a001_3033) at once. Its SpEffect 11942 makes an event fire four bullets from the arena, clear 11941 and put 11947 on him.
3. **The skull is out.** For 25 s, with 11947 on, he reads the "skull is out" table, and no charge counts.
4. **The slam.** After the 25 s the event puts 11945 on him: his next pick, or the next signal of one of his animations, is the great fiery slam (SA30, a001_3039). Its SpEffect 11946 makes an event remove the effects and clear 11941, 11945, 11947 and 11946, and the charges can build again.

## 🌋 Phase 2: HP ≤ 50%

A map event puts SpEffect 11902 on him once his HP is at 50% or less; it replaces 11901. The three strikes (SA3), the fiery slam (SA10), the sweeps (SA15, SA16), the lunging grab (SA20) and the approach (SA22) come in now. The skulls (SA18) send a second stream, and the sword swing (SA11) can go on into a different strike.

<div class="bossai" data-boss="c4710" data-chart="low"></div>

**While the skull is out** (SpEffect 11947, for 25 s)

<div class="bossai" data-boss="c4710" data-chart="lowOut"></div>

## 🔗 Follow-ups

Each of these attacks has a point in its animation where it sends a signal, and the script checks where you are and can cut into the next attack.

<div class="bossai" data-boss="c4710" data-chart="follow"></div>

- **The skull cycle's cut-ins** come first, at any signal: the strikes' (5032) count too, though no other check answers them.
- **After the second swing or the slow sword strike**: each of a001_3023, a001_3037, a001_3034 and a001_3024 is skipped if it came in the last 10 s, and the next check is read. The three sword strikes (a001_3024), between 15 and 22 m, are the last check.
- "None" means the check found no answer: the animation plays out and he picks a new action.

## 🎯 Reactions

He has none: the script answers no projectile, item or hit of yours, only the signals of his own animations.

## 🚪 Map events: outside the AI script

- **The start.** The serpent's AI starts when you come within 40 m of it, playing a20002. Its health bar appears then.
- **The serpent's last 1%.** At 1% of its HP the event waits for SpEffect 11955 (from a4100 or a4101) to be gone, then plays a20001. If you are still alive when it ends (SpEffect 11920), the cutscene plays.
- **Phase 2 and below 50%.** See above.
- **The serpent's body.** SpEffects 11943 and 11948 on the serpent trigger behaviours 1070 and 1071 from its body every 1 s and 2 s; the event clears both when it goes down.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A10, a3002) in the heading. %%

### 🖌️ A1 Strike

### 🖌️ A2 Two strikes

### 🖌️ A3 Three strikes

### 🖌️ A4 Thrashing with fire blobs

### 🖌️ A5 Lunging strike

### 🖌️ A6 Spit

### 🖌️ A7 Long charge

### 🖌️ A8 Two strikes to his left

### 🖌️ A9 Two strikes to his right

### 🖌️ A10 Fiery slam

### 🖌️ A15 Sweep to his left

### 🖌️ A16 Sweep to his right

### 🖌️ A20 Grab

### 🖌️ A21 Turn

### 🖌️ A22 Approach

### 🖌️ A25 Step back

### 🖌️ A28 Earth burst

### 🖌️ A29 Strike with fire blobs

### 🖌️ a3013 Grab

### 🖌️ SA3 Three strikes

### 🖌️ SA10 Fiery slam

### 🖌️ SA11 Sword swing

### 🖌️ SA12 Three sword strikes

### 🖌️ SA13 Strike with fire blobs

### 🖌️ SA14 Slow strike with fire blobs

### 🖌️ SA15 Sweep to his left

### 🖌️ SA16 Sweep to his right

### 🖌️ SA17 Slow sword strike

### 🖌️ SA18 Skulls

### 🖌️ SA19 Great skull

### 🖌️ SA20 Lunging grab

### 🖌️ SA21 Turn

### 🖌️ SA22 Approach

### 🖌️ SA27 Two sword thrusts

### 🖌️ SA30 Great fiery slam

### 🖌️ SA31 Wait

### 🖌️ a001_3001 Two strikes

### 🖌️ a001_3002 Forward strike

### 🖌️ a001_3022 Second swing

### 🖌️ a001_3023 Sword strike and rock

### 🖌️ a001_3024 Three sword strikes

### 🖌️ a001_3033 Great skull

### 🖌️ a001_3034 Long sword strike

### 🖌️ a001_3035 Strike

### 🖌️ a001_3036 Strike

### 🖌️ a001_3037 Two sword thrusts

### 🖌️ a001_3039 Great fiery slam
