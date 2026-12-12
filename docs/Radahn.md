---
hide:
  - navigation
  - toc
---

# ☄️ Promised Consort Radahn

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How Radahn picks his next move, read from his decompiled AI script (`522000_battle.lua`) and his animation timelines. One script runs both halves of the fight: **Promised Consort Radahn**, and, once Miquella joins him, **Radahn, Consort of Miquella**.

New to these charts? [[How to Read|📖 How to read them]].

## 🔎 At a glance

The charts below at a glance: every roll's moves, with their share of it. Click a move for its card.

**Picking a new action**

<div class="bossai" data-boss="c5220" data-chart="choice" data-tldr></div>

**Follow-ups of cuts and slams**

<div class="bossai" data-boss="c5220" data-chart="slash" data-tldr></div>

**Follow-ups of everything else**

<div class="bossai" data-boss="c5220" data-chart="other" data-tldr></div>

**Reactions**

<div class="bossai" data-boss="c5220" data-chart="react" data-tldr></div>

## 📊 Stats

On a first playthrough (NG), from the game's params, with the area's multipliers included, and without any Scadutree Blessing.

| Stat | Value |
|---|---|
| HP | 46,134, one bar for both phases |
| Poise | 120 |
| Damage multiplier | ×7.472 (included in every number on this page) |
| Parries before a riposte | 3 |
| Takes less damage from | Standard, slash, strike, magic, fire, lightning (−40%), pierce (−20%); in phase 2 holy too (−40%) |
| Takes full damage from | Holy, in phase 1 |
| Resistance to poison | 734 |
| Resistance to scarlet rot | 326 in phase 1, 734 in phase 2 |
| Resistance to blood loss, frostbite | 734 (a proc deals 65% of its usual damage) |
| Immune to | Sleep, madness, death blight |

## 🩸 Two phases

When his HP falls to 65%, a map event plays the cutscene, puts the phase 2 character in his place with the same HP, and starts **phase 2**.

**In phase 2:**

- Light follows nearly every swing: pillars along the path of the blade, or a burst where it lands, for 747 holy damage.
- New moves join his rolls: the light rush (A12), the light blades (A15, A16), the embrace (A17), and the clones that rush past ahead of him (A18, A19).
- Some of his old sequences get a longer ending: the gravity stab (a3016) and the gravity pull (A13) go on into clones.

Three moves have conditions of their own. Each has a weight of 1,000 next to weights of 20 to 60, so it comes almost at once when it is allowed.

| Move | When |
|---|---|
| **Light explosion** (A14) | Phase 2, you are 4.5 m away or farther. Again after 70 s. |
| **Flying combo** (A20) | HP below 50%, you are 12 m away or farther. Again after 120 s. Closer than 12 m it has an ordinary weight. |
| **Meteor** (A21) | HP 25% or less, at any distance. Again after 150 s. |

## 💞 Miquella's embrace

The embrace (A17, a3020) deals almost no damage. What matters is the mark it leaves:

- **The first time** it catches you, you get a mark 6 s into the grab. The mark has no time limit. It goes away when you rest at a Site of Grace, or when you use Miquella's Great Rune.
- **The second time**, with the mark still on you, you are charmed and die. A map event makes him invincible at that moment, and he plays an ending of his own (a20012) instead of fighting on.

The script limits it as well. He never picks it within 40 s of the last one, and from 4.5 m or farther he picks it only if he has used it before in this fight.

## 🌳 Picking a new action

Checked every time his previous action ends, top to bottom.

<div class="bossai" data-boss="c5220" data-chart="choice"></div>

\* These aren't checks of their own in the script. They are moves in the ordinary rolls, but with a weight of 1,000 next to weights of 10 to 60. When two of them are allowed at once, they share the roll evenly.

The act numbers are the script's own function names (A14 is `Act14`), and the a30xx codes are his animation ids.

## ⚔️ Follow-ups of cuts and slams

Each attack has a point in its animation where the script checks how far away you are and can cut into the next one. He never checks your side here, only the distance, and his reach is long: most of these go on from anywhere within 8–12 m.

<div class="bossai" data-boss="c5220" data-chart="slash"></div>

## 🎯 Follow-ups of everything else

The same checks for his side steps, gravity and light.

<div class="bossai" data-boss="c5220" data-chart="other"></div>

The flying combo, the meteor, the light explosion, the light rush (A12), the long dive (A10) and the lift and slam (A7) have no follow-up. He always goes back to picking a new action after them.

## ⚡ Reactions

<div class="bossai" data-boss="c5220" data-chart="react"></div>

- **When you parry him.** Your first two parries stagger him, and 1.3 s later he answers from the chart above. The third opens him to a riposte.
- **Projectiles.** This check never looks at what he is doing. It can cut into an attack of his own.

## 🚪 Map events: outside the AI script

- **Start.** He opens the fight with a leap (a20010). Until it has played, all his script can do is walk.
- **The clones.** Four copies of him wait hidden in the arena. Signals in his animations tell the map which of them to bring out, and each attacks once.
- **The meteor.** After he flies off (a3021), an event hides him, puts him where you stand and makes him fall there (a3024). The clones fall around him.

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A14, a3012) in the heading. %%

### 🖌️ A1 Opening cuts

### 🖌️ A2 Leaping cut

### 🖌️ A3 Two wide cuts

### 🖌️ A4 Ground slam

### 🖌️ A5 Charging strikes

### 🖌️ A6 Gravity shot

### 🖌️ A7 Lift and slam

### 🖌️ A8 Two heavy cuts

### 🖌️ A9 Ignite the ground

### 🖌️ A10 Long dive

### 🖌️ A11 Backing cut

### 🖌️ A12 Light rush

### 🖌️ A13 Gravity pull and boulders

### 🖌️ A14 Light explosion

### 🖌️ A15 Light blade, first hand

### 🖌️ A16 Light blade, second hand

### 🈲 A17 Miquella's embrace

### 🖌️ A18 Clones, then him, 2.5 s

### 🖌️ A19 Clones, then him, 1.9 s

### 🖌️ A20 Flying combo

### 🖌️ A21 Meteor

### 🖌️ A30 Charmed

### 🖌️ A40 Walk up

### 🖌️ A43 Turn around

### 🖌️ A44 Side step

### 🖌️ a3000 Opening cut

### 🖌️ a3001 Second cut

### 🖌️ a3002 Four-hit spin

### 🖌️ a3003 Double cut

### 🖌️ a3004 Leaping cut

### 🖌️ a3005 Two heavy cuts

### 🖌️ a3006 Slam and earthquake

### 🖌️ a3007 Two wide cuts

### 🖌️ a3008 Crossing slam

### 🖌️ a3009 Ground slam

### 🖌️ a3010 Charging strikes

### 🖌️ a3011 Leap and slam

### 🖌️ a3012 Gravity shot

### 🖌️ a3013 Lift and slam

### 🖌️ a3014 Ignite the ground

### 🖌️ a3015 Long dive

### 🖌️ a3016 Gravity stab

### 🖌️ a3019 Two crossing cuts

### 🈲 a3020 Miquella's embrace

### 🖌️ a3022 Light blade, first hand

### 🖌️ a3023 Light blade, second hand

### 🖌️ a3028 Clones, then an earthquake

### 🖌️ a3030 Clones, then a gravity stab

### 🖌️ a3031 Clones, then him, 2.5 s

### 🖌️ a3032 Clones, then him, 1.9 s

### 🖌️ walk Walk up
