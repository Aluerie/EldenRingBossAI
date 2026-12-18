---
hide:
  - navigation
---

# 📖 How to read the charts

Every boss page has the same parts: the charts at a glance, the boss's stats, then the full charts with a card for each move. This page explains them once.

## 🔎 At a glance

The page's charts, packed small. Each move is a chip with its id (`A14`) and its share of its roll: `24%` means that move comes about one time in four when that roll happens. A `*` marks a move that is only sometimes in the roll (a distance check, a later phase), so its share is the share when every move of the roll is in. Click a chip to jump to its card in the full chart; a "Back to the chart" button then takes you back. Hovering a chip lights up every chip of the same move. Above the chart, the number of different moves in it: the full chart draws some moves in several places.

## 🌳 The full charts

- **Pink hexagons** are checks the AI script makes. Down the left edge, the checks run top to bottom and the first one that matches wins; the arrows to the right are its answers (yes, a distance, a side).
- **A dashed box** is a roll: the boss picks one of its cards at random. By **weight**, a card with a bigger weight comes more often. By **chance**, the script gives a fixed percentage. The card shows its share of the roll, `⚖️ 24%`, next to its animations; hover it for the raw weight. A `*` marks a move that is only sometimes in the roll.
- **Cooldowns.** A move used recently drops to weight 1 for its cooldown: it stays in the roll, but next to weights of 50 or 100 it all but disappears. On a card, ⏳ marks a cooldown; <span class="c-red">🔒</span> marks a *hard* one: the move can't be picked at all until it runs out.

## 🔗 Actions and follow-ups

Elden Ring bosses rarely run fixed combos. **Picking a new action** chooses how an attack sequence starts. Then, at set points in his animations, the script checks where you are and may cut straight into another attack: those are the **follow-ups**. The answers of a follow-up check are tried top to bottom too, and the first that fits wins. When none does, the animation plays out and he picks a new action.

**Set-up follow-ups.** For most bosses a follow-up point works only if an earlier step of the same sequence set it up, and many use it up once it fires. The act that opens with an attack sets up that attack's point, and a follow-up answer usually sets up the points of the attacks it picks. Where it doesn't, the card says so under its text:

- A broken link, "no follow-up here": nothing earlier can have set it up either, so after this answer the attack plays out and he picks a new action.
- A link, "follows up only if set up earlier": it goes on only if an earlier step of the sequence set up its point and that point hasn't fired since. Otherwise the attack plays out.

**An example**, from [[Radagon#🔨 Hammer follow-ups|Radagon's charts]], in phase 1 with you within 3 m the whole time:

1. He picks the heavy swing (A3), which sets up its point.
2. There, 70% of the time a slam with no follow-up of its own (a3008) ends the sequence; 30% of the time come small spears (a3024), and this answer sets up their point.
3. After the spears: a leaping grab (a3014) or a fast strike (a3026), 50% each. This answer sets up the fast strike's point; the grab's has been set up since he picked A3, as after every pick.
4. Say the grab. As it ends, 40% of the time comes a stomp (a3016), set up by this answer.
5. After the stomp: a holy slam (a3009) or the fast strike, 50% each. The fast strike's card says "follows up only if set up earlier" here. Step 3 set up its point and it hasn't fired since, so it goes on: a second swing (a3001) or the grab.
6. That grab ends the sequence: its point already fired in step 4.

Had he picked the fast strike in step 3, its point would have fired there, and the fast strike of step 5 would end the sequence.

**Walks.** "Walks to 4.5 m, for at most 3 s" on a card: before the attack, he walks (or runs) towards you until you are that close, or until the time is up.

**Distances** are measured between the edges of your collision circle and the boss's, as the script does it, not between your centres. For most bosses that hardly matters; for a huge one it adds metres, and a distance below 0 means you are under him.

**Angles** are the full width of a cone: "in front (120°)" means up to 60° to either side of where he faces, and "front half" is 180°.

## 📊 The stats

- **The table** has a column for each fight. Its buttons pick the playthrough, NG to NG+7. Fights with NPC summon signs (Melina for Morgott) get buttons for summons too, and Shadow of the Erdtree bosses a box for the NG+ bonus once the DLC has been beaten. [[Scaling]] explains every multiplier.
- **Damage ×** multiplies the damage of every attack. The damage numbers on the cards are NG's, alone, with it included. The game scales every enemy by its area; for the bosses of Shadow of the Erdtree it does so twice: the attack power like in a late base-game area (about ×3.8), then the damage itself once more (×1.5 to ×1.95). That is why their multipliers are so high.
- **Poise** is how much poise damage breaks the boss's stance. NG+ and summons cut the poise damage the boss takes instead of raising its poise, so the table divides by that cut: what the poise works as.
- **Defence** is the same for every damage type: each boss has 100 in the files, times the multipliers. On top of it, a boss takes more or less damage from some types: the rows below it.
- **Parries before a riposte** counts your parries: the last one opens the boss, the ones before only stagger.
- **Resistances** are how much has to build up for the first proc.
- **Icons.** On the website, statuses carry the game's own icons, and damage types its affinity icons (Standard for physical, Sacred for holy) where the text is about damage, here and on the cards. Strike, slash and pierce have no affinity: theirs are made in the same style. Under the page title, the same icons sum up the table's "Takes more damage from" row; a boss that drops a Great Rune shows it after his name.

## 🃏 The cards

- **The id** in the corner is the script's own name for the move: `A14` is its `Act14`. Follow-ups are named by their animation, `a3012`.
- **Animations** come next, in the order they play: `a20005 → a20007`. Hover an animation id (or tap it) for what the game files call its hits.
- **Range checks** after an animation, like `a20005 ≤6.5 m · front`: the move only goes on past that animation if it hit you, or if you are that close (and in front of him) as it ends.
- **Marks:** a red border and <span class="c-red">Grab</span> for a grab; <span class="c-blue">Phase 2</span> for moves only in that phase; a gold mark for moves that need his HP below a threshold; a teal card for movement with no attack.
- **A funnel icon** at the bottom of a card comes before a condition for the card to be in that roll at all, like "phase 2".
- **Hit strips** under the animations, one line per animation that hits, with a tick every second: each bar is a hitbox while it is out, with the time it comes out under it. A <span class="c-gold">gold</span> bar with a **P** above it can be parried, a <span class="c-red">red</span> bar is a grab or can't be blocked, and a white bar can be blocked but not parried. Icons above a bar: a <span class="c-red">crossed-out shield</span> when it can't be blocked, a hand for a grab, an arrow for a projectile or an explosion. A projectile's bar is the moment it is fired, not when it lands. Hover a mark for the details.
- **↪ follow-ups** jumps to the check at the move's follow-up point, the hexagon that picks what may come next; a "Back to the chart" button then takes you back. A move with several points, like a warp that ends in one of three attacks, gets a line with one button per animation. A card marked "no follow-up here" has none.
- **Move ids in the text**, like (a3024), link to their card: hover one for the move's name.
- **▶ clip** plays a short recording of the move, where one has been cut.
- **Links:** click a card's id to link to that card; the page then opens scrolled to it.
