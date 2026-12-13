---
hide:
  - navigation
  - toc
---

# 🦯 Margit, the Fell Omen

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How Margit, the Fell Omen picks his next move, read from his decompiled AI script (`213000_battle.lua`) and his animation timelines. Two fights run this script: Margit at Stormveil Castle, and Margit in the Capital Outskirts. He shares his model with [[Morgott|👑 Morgott, the Omen King]], but has a script and animations of his own (group `a002_`).

New to these charts? [[How to Read|📖 How to read them]].

## 🔎 At a glance

The charts below at a glance: every roll's moves, with their share of it. Click a move for its card.

**Picking a new action**

<div class="bossai" data-boss="c2130" data-chart="margit" data-tldr></div>

**Cane and dagger follow-ups**

<div class="bossai" data-boss="c2130" data-chart="margit-cane" data-tldr></div>

**Other follow-ups**

<div class="bossai" data-boss="c2130" data-chart="margit-other" data-tldr></div>

## 📊 Stats

On a first playthrough (NG), from the game's params, with each area's multipliers included.

| Stat | Stormveil Castle | Capital Outskirts |
|---|---|---|
| HP | 4,175 | 8,193 |
| Poise | 80 | 80 |
| Damage multiplier | ×1.50 (included in every number on this page) | ×2.28 |
| Parries before a riposte | 2 | 2 |
| Takes more damage from | Slash (+10%) | Slash (+10%) |
| Takes less damage from | Holy (−40%) | Holy (−40%) |
| Resistance to poison, scarlet rot, blood loss, frostbite | 316 | 332 |
| Immune to | Sleep, madness, death blight | Sleep, madness, death blight |

At Stormveil, blood loss and frostbite deal 70% of their usual damage to him; in the Capital Outskirts, their full damage. The Capital Outskirts fight deals about 1.5 times the damage on this page.

His cane attacks deal strike damage; his daggers, hammer and golden sword deal holy damage. None of them builds up blood loss, unlike Morgott's.

## 🩸 HP thresholds and phase 2

| His HP | What changes |
|---|---|
| Below 65% | His next action is the **phase change** (SA21), and the **leaping hammer** (SA9) joins his rolls |

**The phase change.** Farther than 6 m in his front half, he plays it (a3026) at once. Closer, he first slashes and leaps back (a3025); behind him, he side steps. When the phase change doesn't follow, the script remembers it, and his next action plays it at once, wherever you are. 0.4 s into a3026 he starts phase 2 for good; then comes a hammer swing (344) and a leap at you (449, and 449 from the shockwave).

**In phase 2:**

- The **holy hammer** (SA13), the **golden sword slash** (SA14) and the **sword slash** (SA15) join his rolls. Within 10 m in front of him, SA14 and SA15 have a weight of 100 next to weights of 10 to 50.
- The **leaping thrust slam** (SA7) leaves his rolls, and the second dagger throw leads to the leaping hammer instead of the leaping thrust slam.
- His cane follow-ups can turn into the holy hammer or the hammer slam, his tail swipe into the spinning sword, and, with you 7.5 m away or more, his thrust slam and heavy slashes into two dagger throws.
- While you get up from a knockdown, his heavy attacks can turn into the **leaping hammer**, at most once every 15 s.

## 🌳 Picking a new action

Checked every time his previous action ends, top to bottom. Most attacks go on into a follow-up from the next two charts; he only comes back here when none of their checks match.

<div class="bossai" data-boss="c2130" data-chart="margit"></div>

The act numbers are the script's own function names with an S in front (SA14 is `Act14` of `213000_battle.lua`), so they don't clash with Morgott's cards. The a002_30xx codes are his animation ids.

**His first action** is never the two dagger throws (SA20) or the leaping thrust slam (SA7): the script takes both out of the first roll.

**Projectiles.** The script copies Morgott's reaction to projectiles: while he walks or strafes, drop the walk, pick again and run. It never fires for Margit. It waits for a marker (SpEffect 16233) that only Morgott's walking animations carry; Margit's own walks (group `a002_`) don't.

## ⏲️ The tempo counter: why he strafes or leaps away

The script keeps a counter (number slot 7) that makes him back off after a long stretch of attacks:

- **Up by 1** with every new action, and by 1 more for every four follow-up signals within one action. The signals that repeat, during the dash and after the heavy attacks, count every time.
- **Up by 3** with the slash and leap back (SA5) and the dagger, leap back and throw (a3009); **up by 2** with the side step (SA47).
- **Above 4**, farther than 7 m and in front of you, he strafes (SA44) 71% of the time; the other 29% the counter goes back to 0 and he attacks. Closer in, he strafes only right after a step or a leap back.
- **Above 8**, within 5 m, the slash and leap back (SA5) has a weight of 1,000,000: it always comes, unless it is on cooldown.
- Strafing sets it **back to 0**.

## 🔗 Cane and dagger follow-ups

Each attack has a point in its animation where the script checks where you are and can cut into the next attack. That is how his combos are made: nothing in them is fixed in advance, and a combo goes on for as long as you stand where a check matches.

<div class="bossai" data-boss="c2130" data-chart="margit-cane"></div>

\* The slash (a3000), the second slash (a3001), the follow-up and stepping slashes (a3005, a3007), the slow slash (a3006), the quick slash (a3011), the dash slash (a3016) and the sword slash (a3032) send a second signal a moment after their own check.

"Once per action" moves can come only once until he picks a new action: the dash slash and the dagger throws share one such limit, the holy hammer and the hammer slam another. A projectile you throw or cast clears the first limit.

## ⚡ Other follow-ups

The same checks after his heavy attacks, his dagger throws, and his phase 2 hammer and sword.

<div class="bossai" data-boss="c2130" data-chart="margit-other"></div>

The two windows after the thrust slam and the heavy slashes send their signal again every 1/15 s, and each time the script rolls its 59% again. Standing 7.5 m away in phase 2, the dagger throws all but always come.

**Margit's Shackle.** The game's shared behaviour script plays a long stun (a20010) when the Shackle catches him, at most twice per fight. The phase change switches the reaction off, as with Morgott.

## 🚪 Map events: outside the AI script

- **Stormveil Castle.** The first time, the arena's event script plays a cutscene, then his entrance animation (a20000); on later attempts the fight starts when you enter the arena. His health bar reads "Margit, the Fell Omen". At the phase change the event script sets a flag (10002852) that no event script reads.
- **Capital Outskirts.** He isn't there at first: a Commoner (NpcParam 36608033, 341 HP) waits in his place. When you come into the area or hurt the Commoner, the event script waits 0.5 s. If the Commoner is dead by then, Margit never appears. Otherwise the Commoner plays an animation and an effect for 3 s, Margit is warped to him and takes his place, and 0.4 s later Margit's AI starts.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (SA14, a002_3012) in the heading. %%

### 🖌️ SA1 Slash

### 🖌️ SA2 Slow slash

### 🖌️ SA3 Quick slash

### 🖌️ SA4 Two dagger slashes

### 🖌️ SA5 Slash and leap back

### 🖌️ SA7 Leaping thrust slam

### 🖌️ SA8 Tail swipe

### 🖌️ SA9 Leaping hammer

### 🖌️ SA12 Delayed slash → long lunge

### 🖌️ SA13 Holy hammer

### 🖌️ SA14 Golden sword slash

### 🖌️ SA15 Sword slash

### 🖌️ SA20 Two dagger throws

### 🖌️ SA21 Phase change

### 🖌️ SA40 Walk in

### 🖌️ SA42 Turn around

### 🖌️ SA44 Strafe

### 🖌️ SA47 Side step

### 🖌️ a002_3001 Second slash

### 🖌️ a002_3003 Dagger slash

### 🖌️ a002_3004 Dash

### 🖌️ a002_3005 Follow-up slash

### 🖌️ a002_3007 Stepping slash

### 🖌️ a002_3008 Thrust slam

### 🖌️ a002_3009 Dagger, leap back, throw

### 🖌️ a002_3010 Holy hammer

### 🖌️ a002_3011 Quick slash

### 🖌️ a002_3012 Heavy slash

### 🖌️ a002_3013 Hammer slam

### 🖌️ a002_3014 Two dagger slashes

### 🖌️ a002_3015 Heavy slash

### 🖌️ a002_3016 Dash slash

### 🖌️ a002_3017 Two dagger throws

### 🖌️ a002_3018 Two lunging slashes

### 🖌️ a002_3020 Heavy slash

### 🖌️ a002_3021 Delayed slash → long lunge

### 🖌️ a002_3022 Long lunge

### 🖌️ a002_3027 Leaping hammer

### 🖌️ a002_3029 Leaping thrust slam

### 🖌️ a002_3030 Golden sword slash

### 🖌️ a002_3031 Ground strike

### 🖌️ a002_3033 Sword slash and thrust

### 🖌️ a002_3034 Spinning sword

### 🖌️ a002_3038 Quick dagger slash

### 🖌️ a002_3039 Two quick dagger slashes
