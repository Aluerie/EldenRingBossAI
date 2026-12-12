---
hide:
  - navigation
  - toc
---

# 👑 Morgott, the Omen King

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How Morgott, the Omen King of Leyndell, picks his next move, read from his decompiled AI script (`213005_battle.lua`) and his animation timelines. Margit shares his model but runs a script of his own (`213000_battle.lua`), so this page is about Morgott only.

New to these charts? [[How to Read|📖 How to read them]].

## 🔎 At a glance

The charts below at a glance: every roll's moves, with their share of it. Click a move for its card.

**Picking a new action**

<div class="bossai" data-boss="c2130" data-chart="choice" data-tldr></div>

**Sword follow-ups**

<div class="bossai" data-boss="c2130" data-chart="sword" data-tldr></div>

**Other follow-ups**

<div class="bossai" data-boss="c2130" data-chart="special" data-tldr></div>

## 📊 Stats

On a first playthrough (NG), from the game's params, with Leyndell's area multipliers included.

| Stat | Value |
|---|---|
| HP | 10,399 |
| Poise | 80 |
| Damage multiplier | ×2.67 (included in every number on this page) |
| Parries before a riposte | 3 |
| Takes more damage from | Slash (+10%) |
| Takes less damage from | Holy (−40%) |
| Resistance to poison, scarlet rot, blood loss, frostbite | 338 |
| Resistance to sleep | 553 |
| Immune to | Madness, death blight |

Blood loss and frostbite deal 70% of their usual damage to him. His own slashes build up blood loss: 30 each with the cane sword, 70 with the first bleed blade plunge and the grab.

## 🩸 HP thresholds and phase 2

| His HP | What changes |
|---|---|
| 80% or less | His next action is the **rain of spears** (A15). From then on A15 and the **spear flurry** (A21) are in his rolls |
| 60% or less | The next hit he takes starts **phase 2** (a3024): an explosion around him, then puddles of light |
| Below 30% | The **ten-hit flurry** (A19) joins every roll while you are in front of him or to a side, within 8 m |

**The change to phase 2.** At 60% HP he only becomes ready for it: the animation starts on the next hit that can make him flinch. The explosion (802 damage) comes 5.17 s in, the puddles (668 each) 4.53 s in. For the first 8 s he takes 30% of your damage.

**In phase 2:**

- The **bleed blade** (A14) and the **blood grab** (A24) join his rolls, and the quick grab (a3036) his follow-ups.
- His cane slashes trade 60 physical damage for 100 holy, before the multiplier: 615 damage becomes 722, for example.
- His hammers, heavy finishers and spear toss leave a puddle of light that bursts for 748.

The charts' hit strips show his phase 1 animations; where phase 2 swaps in its own version, the hits land at almost the same times.

## 🌳 Picking a new action

Checked every time his previous action ends, top to bottom. Most actions go on into a follow-up from the next two charts; he only comes back here when none of their checks match.

<div class="bossai" data-boss="c2130" data-chart="choice"></div>

Distances are between your centre and his, as the script measures them. The act numbers are the script's own function names (A14 is `Act14`), and the a30xx codes are his animation ids.

## ⏲️ The tempo counter: why he strafes or jumps away

The script keeps a counter (number slot 5) that makes him back off after a long stretch of attacks:

- **Up by 1** with every new action, and by 1 more when a single action reaches four follow-up points.
- **Up by 3** with each move that steps away or to the side: A5, A43, A47, a3002 and a20008.
- **Above 4**, farther than 7 m and in front of you, he strafes (A44) 71% of the time; the other 29% the counter goes back to 0 and he attacks. Closer in, he strafes only right after a step, and the back step (A43) gets weight 100.
- **Above 8**, within 5 m, the slash and leap back (A5) has a weight of 1,000,000: it always comes, unless it is on cooldown.
- Strafing sets it **back to 0**.

## 🔗 Sword follow-ups

Each attack has a point in its animation where the script checks where you are and can cut into the next attack. That is how his combos are made: nothing in them is fixed in advance, and a combo goes on for as long as you stand where a check matches.

<div class="bossai" data-boss="c2130" data-chart="sword"></div>

\* A25 can cut in after a3000, a3003, a3005, a3011, a3012, a3016 and a3028. It uses the same random number as the check below it, so where A25 was possible but didn't come, the chances of that check shift; the cards say to what.

## ⚡ Other follow-ups

The same checks for his dash, spears, hammers, daggers and bleed blade.

<div class="bossai" data-boss="c2130" data-chart="special"></div>

Two reactions aren't in the charts:

- **Projectiles.** He reacts to arrows and spells only while he walks or strafes, since only those animations carry the marker the script checks. In phase 2, farther than 8 m away, he side steps. Otherwise he drops the walk and picks a new action, running instead of walking up to you.
- **Margit's Shackle** works on him too, but only in phase 1 and at most twice. The game's shared behaviour script plays a long stun (a20010) and counts the uses; the change to phase 2 switches the reaction off.

## 🚪 Map events: outside the AI script

- **Entrance.** The arena's event script plays his entrance, then hands him to the AI, whose first action is always to walk up to you (A40).
- **Phase 2.** The moment of the explosion sets a flag that changes the arena and swaps the name id on his health bar. Both ids read "Morgott, the Omen King".

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A14, a3012) in the heading. %%

### 🖌️ A1 Slash

### 🖌️ A2 Quick slash

### 🖌️ A3 Spear thrust

### 🖌️ A4 Turning slash → hammer

### 🖌️ A5 Slash and leap back

### 🖌️ A6 Two dagger cuts

### 🖌️ A8 Tail swipe

### 🖌️ A10 Dash → slash and hammer

### 🖌️ A13 Two dagger throws

### 🖌️ A14 Bleed blade plunge

### 🖌️ A15 Rain of spears

### 🖌️ A18 Spear toss

### 🖌️ A19 Ten-hit flurry

### 🖌️ A20 Dash slash

### 🖌️ A21 Spear flurry

### 🖌️ A23 Lunging slash

### 🈲 A24 Blood grab

### 🖌️ A25 Step away → dagger → heavy slash

### 🖌️ A26 Spear thrust or spear flurry

### 🖌️ A40 Walk in

### 🖌️ A42 Turn around

### 🖌️ A43 Back step

### 🖌️ A44 Strafe

### 🖌️ A47 Side step

### 🖌️ a3001 Second slash

### 🖌️ a3002 Slash and step away

### 🖌️ a3003 Two slashes

### 🖌️ a3004 Turning slash → hammer

### 🖌️ a3005 Heavy slash

### 🖌️ a3006 Spear toss

### 🖌️ a3007 Holy hammer

### 🖌️ a3009 Bleed blade, two swings

### 🖌️ a3010 Quick slash

### 🖌️ a3011 Follow-up slash

### 🖌️ a3012 Chasing slash

### 🖌️ a3013 Two-slash finisher

### 🖌️ a3016 Slash after the spear

### 🖌️ a3018 Dash

### 🖌️ a3019 Slash → hammer

### 🖌️ a3020 Four hits → hammer

### 🖌️ a3021 Keep dashing

### 🖌️ a3025 Dashing spear and cane

### 🖌️ a3026 Ten-hit flurry

### 🖌️ a3028 Dash slash

### 🖌️ a3029 Spear flurry

### 🖌️ a3031 Leaping hammer

### 🖌️ a3033 Lunging slash

### 🖌️ a3035 Seven-hit combo

### 🈲 a3036 Quick blood grab

### 🖌️ a3037 Two dagger throws

### 🖌️ a20008 Dagger cut, leap back, throw

### 🖌️ a20009 Two dagger slashes

### 🖌️ a20007 Dagger → heavy slash
