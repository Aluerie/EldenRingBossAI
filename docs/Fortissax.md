---
hide:
  - navigation
  - toc
---

# 🐲 Lichdragon Fortissax

<p class="bossai-hint">The flowcharts are drawn on the website; here you can write your notes at the bottom.</p>

How Lichdragon Fortissax picks his next move, read from his decompiled AI script (`451000_battle.lua`), his animation timelines and the map's event script. He is one character (NpcParam 45110066) in the Deeproot Depths' dream, with one health bar. His script is the ancient dragons' (`GuardianDescendant`): the SpEffects on his NpcParam row pick his parts of it.

- **His opening** is always death lightning (A20). It wreathes his arms in red lightning for the rest of the fight.
- **Below 60% HP** the two lightning stakes (A11) and the glaive of death lightning (A27) come in, and his follow-ups gain flying slams.

New to these charts? [[How to Read|📖 How to read them]].

## 🔎 At a glance

The charts below at a glance: every roll's moves, with their share of it. Click a move for its card.

**Picking a new action**

<div class="bossai" data-boss="c4511" data-chart="choice" data-tldr></div>

**Follow-ups: the checks first**

<div class="bossai" data-boss="c4511" data-chart="pre" data-tldr></div>

**Follow-ups: each attack's own**

<div class="bossai" data-boss="c4511" data-chart="follow" data-tldr></div>

## 📊 Stats

On a first playthrough (NG), from the game's params, with the area's multipliers included.

| Stat | Value |
|---|---|
| HP | 12,903 |
| Poise | 140, and he takes only 20% of the poise damage (SpEffect 14857) |
| Damage multiplier | ×2.67 |
| Parries before a riposte | None: no animation of his has a parry window |
| Takes less damage from | Lightning and holy (−80%)<br>Magic and fire (−40%)<br>Standard, slash and strike (−35%)<br>Pierce (−10%) |
| Resistance to poison, scarlet rot, blood loss, frostbite | 252 |
| Immune to | Sleep, madness, death blight |

**After the death lightning.** It puts SpEffect 14897 on him, which by its params never wears off: from then on he takes 50% more damage of every kind, and twice the poise damage.

**His size.** His collision radius (NpcParam `hitRadius`) is 7 m. The script measures distances edge to edge, so a distance below 0 means you are under him. His follow-up checks add his radius back; the charts give their distances as edge to edge too.

## 🌳 Picking a new action

Checked every time his previous action ends, top to bottom.

<div class="bossai" data-boss="c4511" data-chart="choice"></div>

\* Four moves have weights far above the rest (10 to 50), so whenever one is in the roll he nearly always picks it:

- **The two lightning stakes** (A11), 999,999: below 60% HP, with you within 20 m in his front half. After its second stake, SpEffect 18938 keeps it out for 85 s.
- **The lightning stake** (A8), 10,000: within 20 m in his front half. After any lightning stake (A8, the follow-up a3016, or the slam combo A22), SpEffect 18937 keeps it out for 55 s.
- **The glaive of death lightning** (A27) and **death lightning** (A28), 1,000 each: the glaive below 60% HP with you within 35 m in front (90°); death lightning everywhere. Their hard cooldowns, 40 s and 60 s, are what keeps them from coming every time.

So within 20 m in front of him, a lightning stake nearly always comes as soon as its 55 s are up, and death lightning comes about once a minute wherever you are.

**Kept out for a while.** Fire moves (A4, A14, A15, a3010) put SpEffect 18936 on him for 35 s: no fire breath (A4) or fire breath ahead (A14) then. Flying slams (A5, A15, A22, A23, a3012, a3013) put SpEffect 18935 on him for 30 s: no flying slam (A5), slam combo (A22) or flying slam from afar (A23) then.

**Sides.** "His right half" and "his left half" split the circle down his length; the swipe to the left (A17) comes when you are on his left half, the swipe to the right (A16) otherwise.

## 🔗 Follow-ups

Each arm attack and bite has a point in its animation where the script checks where you are and can cut into the next attack. Three checks come first, and they share one roll of the dice:

<div class="bossai" data-boss="c4511" data-chart="pre"></div>

† "Close" is within 12 m in front (120°), within 4 m in his front half, or within 3 m on any side. These checks come after two swipes (A1), any swipe (A2, A24, a3002, a3032, a3034), the swipes to the right and left (A16, A17) and the bite (A6). After two bites (A7) and the swipe and bolt (A26) they only come below 60% HP.

‡ The shares: one roll from 1 to 100 serves all three. The fire breath takes the top 40 when it can come; the flying slam the next 10 (or the top 50 if the fire breath couldn't come); the slam combo what is left down to 40, so 10% to 60%.

When none of them comes, the attack's own checks follow, top to bottom:

<div class="bossai" data-boss="c4511" data-chart="follow"></div>

"Nothing" means the check found no answer: the animation plays out and he picks a new action. A swipe (a3003) and the wing flaps (A3) send signals the script reads but answers with nothing.

## ⚡ Death lightning

The death lightning (A20, A28) puts an aura on him (SpEffect 14896) that by its params never wears off. Every 0.1 s it pulses (SpEffect 18940) and marks you (14898) when you are close. While you are marked and within 15 m of him, the map event waits 0 to 3 s and shoots a bolt from him at you (behaviour 1131), then waits 2 to 5 s before it can shoot again.

## 🎯 Reactions

He has none: the script answers no projectile, item or hit of yours.

## 🚪 Map events: outside the AI script

- **The start.** A cutscene plays as you enter the dream. His AI starts, and his health bar appears, once it ends.
- **The aura's bolts.** See "Death lightning".

## 📝 My notes

%% Write under a move's heading: text, lists, images. On the website it shows inside that move's card in the charts, and this section is hidden. Keep the move id (A10, a3002) in the heading. %%

### 🖌️ A20 Death lightning, to open

### 🖌️ A1 Two swipes

### 🖌️ A2 Swipe from under him

### 🖌️ A3 Wing flaps

### 🖌️ A4 Fire breath

### 🖌️ A5 Flying slam

### 🖌️ A6 Bite

### 🖌️ A7 Two bites

### 🖌️ A8 Lightning stake

### 🖌️ A11 Two lightning stakes

### 🖌️ A14 Fire breath ahead

### 🖌️ A15 Fire from above

### 🖌️ A16 Swipe to the right

### 🖌️ A17 Swipe to the left

### 🖌️ A21 Tail sweep

### 🖌️ A22 Flying slam and a stake or fire

### 🖌️ A23 Flying slam from afar

### 🖌️ A24 Swipe

### 🖌️ A25 Heavy swipe

### 🖌️ A26 Swipe and bolt

### 🖌️ A27 Glaive of death lightning

### 🖌️ A28 Death lightning

### 🖌️ A42 Walk in

### 🖌️ A44 Turn

### 🖌️ A45 Circle left

### 🖌️ A46 Circle right

### 🖌️ a3001 Heavy swipe

### 🖌️ a3002 Swipe

### 🖌️ a3003 Swipe

### 🖌️ a3004 Swipe and bolt

### 🖌️ a3010 Fire breath

### 🖌️ a3012 Flying slam

### 🖌️ a3013 Flying slam

### 🖌️ a3015 Two bites

### 🖌️ a3016 Lightning stake

### 🖌️ a3025 Lightning stake ahead

### 🖌️ a3026 Lightning stake to the left

### 🖌️ a3027 Lightning stake to the right

### 🖌️ a3031 Swipe to the right

### 🖌️ a3032 Swipe

### 🖌️ a3033 Swipe to the left

### 🖌️ a3034 Swipe
