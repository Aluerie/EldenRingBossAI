# 📈 Scaling: NG+ and summons

A boss's HP and poise in the game files are only a base. Up to four layers multiply them, and the stats tables on the boss pages show the result: NG to NG+7, alone and, where the fight has NPC summon signs, with summons. Damage, defence and status resistances scale the same way.

## 🗺️ Area scaling

Each boss's NpcParam row starts with an area scaling SpEffect ("Area Scaling - Tier 12" in Smithbox's names). It multiplies HP, damage, defence and status resistances. Morgott's tier 12 gives ×4.125 HP and ×2.67 damage, so his row's 2,521 HP becomes 10,399. The tiers belong to rows, not to places: the same boss in another area has another row and another tier.

The Shadow of the Erdtree tiers multiply damage twice: the attack power like in a late base-game area (×3.8 for Messmer's), then the damage itself once more (×1.8). That gives the very high multipliers of the DLC bosses.

## 🔁 NG+

On NG+ two more layers multiply on top of the area tier:

- **Cycle scaling.** The row's `GameClearSpEffectID` ("NG+ Scaling"), one per area. It is large where area scaling is small, so on NG+ early and late areas end up close: Margit at Stormveil gets ×2.355 HP, Morgott ×1.253, Messmer ×1.054.
- **The cycle's row** of `ClearCountCorrectParam`, the same for every boss:

| | NG+1 | NG+2 | NG+3 | NG+4 | NG+5 | NG+6 | NG+7 |
|---|---|---|---|---|---|---|---|
| HP | ×1 | ×1.1 | ×1.15 | ×1.2 | ×1.3 | ×1.35 | ×1.4 |
| Damage | ×1 | ×1.1 | ×1.15 | ×1.2 | ×1.3 | ×1.35 | ×1.45 |
| Defence | ×1 | ×1.025 | ×1.05 | ×1.1 | ×1.15 | ×1.2 | ×1.3 |
| Status resistances | ×1 | ×1.015 | ×1.03 | ×1.045 | ×1.06 | ×1.075 | ×1.09 |
| Poise damage taken | ×1 | ×0.95 | ×0.9 | ×0.85 | ×0.8 | ×0.7 | ×0.6 |

NG+7 is the last row: later cycles stay there. The rows 100 to 107 hold the same values.

**Poise** itself never changes. The row's poise damage multiplier cuts the poise damage a boss takes, so the tables divide the boss's poise by it: Morgott's 80 works as 133.3 on NG+7. The stamina a boss's hits take from your guard grows too (×1.4 on NG+2 up to ×1.9 on NG+7), but the tables don't show it.

So Morgott on NG+7 has 2,521 × 4.125 × 1.253 × 1.4 = 18,242 HP.

## 👥 Summons

A boss grows with every co-op phantom in the world, but in a solo game the only phantoms are NPCs from summon signs, and few fights have one. The map events place these signs (common event 90005780, sign type "NPC White Sign"); spirit ashes don't count. The stats tables offer summons only for these fights:

| Fight | Summon signs |
|---|---|
| Margit at Stormveil Castle | Sorcerer Rogier |
| Godrick | Nepheli Loux |
| Red Wolf of Radagon at Raya Lucaria | Sorceress Sellen |
| Draconic Tree Sentinel in the Capital Outskirts | Millicent, Great Horned Tragoth |
| Morgott | Melina, the Dung Eater |
| Fire Giant | Alexander |
| Godskin Duo | Recusant Bernahl |
| Godfrey and Hoarah Loux | Nepheli Loux, Shabriri |
| Mohg, the Omen | the Dung Eater |
| Promised Consort Radahn | Pureblood Knight Ansbach, Thiollier |

A table goes up to the fight's number of different NPCs. Quests decide which signs are there, and whether two NPCs can be summoned in one playthrough hasn't been checked.

Each boss's row names a `MultiPlayCorrectionParam` row, which gives the boss one SpEffect for each number of phantoms. The base-game bosses above use row 300 (the Draconic Tree Sentinel row 400, with the same values):

| | 1 summon | 2 summons |
|---|---|---|
| HP | ×1.6 | ×2.3 |
| Damage | ×1 | ×1.1 |
| Poise damage taken | ×0.6 | ×0.35 |
| Poison resistance | ×1.5 | ×2 |
| Other status resistances | ×1.5 | ×1.5 |

Radahn uses row 10000300, with bigger steps: ×1.75 and ×2.68 HP, and poise damage taken ×0.55 and ×0.3.

These multiply on top of the cycle: Morgott with Melina on NG+7 has 18,242 × 1.6 = 29,187 HP.

## 🌳 Shadow of the Erdtree

The DLC bosses' rows have one more NG+ SpEffect, `dlcGameClearSpEffectID` ("DLC Completion NG+ Scaling"): ×1.139 HP and damage for Messmer. It applies on NG+ once the DLC has been beaten, the same on every cycle. The "DLC beaten" box on their tables adds it.

## 🔢 Rounding and what is checked

HP drops its fraction, as Sekiro's does (checked in that game): Margit's 2,521 × 1.656 = 4,174.8 is 4,174. Resistances and defence are rounded to the nearest whole number. Players' records of resistances, of NG+ HP and of summoned fights have not been compared with these tables yet: they are computed from the params, not measured.
