# 📝 TODO

## 🎞️ Clips

- [x] An animation logger for Elden Ring: the **Log** checkbox on the `dev` branch of the TarnishedTool fork.
- [ ] Check the log in game: `npc_id` should be `21300534` for Morgott, and his animations should carry their group (`1003008`, not `3008`).
- [ ] Create the EldenRingClips repo with GitHub Pages on, before the first `clips push`.

## 👑 Morgott

- [ ] Find what plays `a20015` (SpEffect 16223 then picks one of four attacks). The shared behaviour script has it, but under conditions not matched to him yet.
- [ ] Check in game: in phase 1, while you are knocked down within 15 m in front of him, his roll should be empty and he should wait.

## 🧠 Bosses

Grouped by session; bosses on one line share a model or a script. `bossai.tools boss <name>` finds the model.

1. - [x] Margit
   - [x] Mohg, Lord of Blood and Mohg, the Omen (c4800)
2. - [x] Godfrey (Golden Shade, c4720); Godfrey, First Elden Lord and Hoarah Loux (c4720, c4721)
3. - [x] Godskin Noble; Godskin Duo (Noble and Apostle)
4. - [x] Royal Knight Loretta and Loretta, Knight of the Haligtree (c3252)
5. - [x] Elden Beast (on the Radagon page); Starscourge Radahn
6. - [x] Godrick the Grafted (c4750); Red Wolf of Radagon; Rennala, Queen of the Full Moon
7. - [x] Draconic Tree Sentinel; Fire Giant; Rykard, Lord of Blasphemy
8. - [x] Dragonlord Placidusax; Lichdragon Fortissax
   - [ ] Regal Ancestor Spirit (c4670, NpcParam 46700065 in Nokron). The map events drive most of him: they spawn up to 28 animal spirits (12090200–12090266), warp him to them and hand him their kind (13613–13616, 13618–13621), which his tables read, and his drain (13624) kills them for 13632–13634 and 13646/13647. Chart those events with his script.
9. - [ ] Beast Clergyman and Maliketh; Commander Niall; Valiant Gargoyles (c4770)
10. - [ ] Sir Gideon Ofnir; Fia's Champions; Mimic Tear. All run the shared `029999_battle.lua` on `c0000`, which reads each NPC's move chances (`GetNPCActProb`) from a param: the extractor needs an option to name their NpcParam rows, and a way to read those chances and their equipment. Mimic Tear copies your equipment, so only how it chooses can be charted.

## 🐎 Loretta

- [ ] Check in game that Royal Knight Loretta changes phase below 50% HP (a3009) like the Haligtree's: her script picks it, and her animations are the same.
- [ ] Check in game that the Haligtree's arrow timer works as read: 20 s after the phase change, then 20 s after each phase 2 arrow (SpEffects 13803 to 13805).

## 🦁 Godfrey

- [ ] Find what SpEffect 51 on you is: Hoarah Loux's follow-ups treat it like being down (90). By its params you take 20% more damage (stateInfo 434).
- [ ] Check in game that the damage pair passes Godfrey's damage on to Hoarah Loux one for one, and how much of the bar is left when Hoarah Loux appears.
- [ ] Check in game whether Hoarah Loux's grabs stay at weight 1 for 20 s after his entrance grab (a20020, played by the event script).

## 👥 Godskin Duo

- [ ] Check in game which Godskin gets a team role in the Duo, and when: with one, the script never starts the fire burst.
- [ ] Check in game that a Godskin brought back by the event script comes back with full HP of his own, and that the bar keeps what it had.

## 🦯 Margit

- [ ] Check in game that a projectile doesn't make him drop a walk and run: his walks lack the marker (SpEffect 16233) the script waits for.

## 🩸 Mohg

- [ ] Check in game what the phase change's three cries do to you. By their params, SpEffects 10660–10662 take 40%, 40% and 50% of your HP and build up 999 blood loss, but their target fields are off (all of them for 10662).
- [ ] Find what state 440 is: SpEffects 10665–10667, the cries' second effect on you, only work under it.

## 🌌 Astel

- [ ] Find what chains `a20005` into `a20006` (Stars of Darkness calling his copies). Neither the AI script nor `c9997.hks` names it.

## 🦋 Malenia

- [ ] Check in game what she does right after the bloom that opens phase 2. The event asks for a new pick while SpEffect 18404 is on, which should make it the flying thrusts (A12).
- [ ] Check in game whether a four-slash dash picked as A9 has a follow-up: the act switches on SpEffect 16030, not the 18130 the animation sends.

## 🌙 Rellana

- [ ] Check in game that she doesn't start phase 2 while you stay 11–20 m away.

## ☄️ Radahn

- [ ] Check in game whether a3002 can cut into two heavy cuts (a3005) after a leaping cut (A2). A leftover signal of an earlier A1 should allow it.
- [ ] Check in game that the mark of the embrace outlives a death.

## 🔥 Midra

- [ ] Check in game whether one parry is enough for a riposte on the first health bar.

## 🐍 Messmer

- [ ] Find where the marked part of the arena is, the one that keeps the serpent away.
- [ ] Check in game that he never reacts to projectiles.

## 🌌 Elden Beast

- [ ] Check in game whether the Elden Beast ever plays the sword beam with four copies (a6011, a3023) in its last stage. By the script it can't: every interrupt that runs the check clears it again.

## 🌠 Starscourge Radahn

- [ ] Check in game that the gravity stomp (a3029) comes at 80% HP and the falling star at 50%.
- [ ] Find what a3039 (the gravity hold) looks like: it has no hits, and three follow-up points.
- [ ] Check in game that SpEffects 13902 and 13903/13904 stay on him together: the script needs both for phase 2 and 3.

## 🪓 Godrick

- [ ] Check in game that the knockdown reaction never fires: the script waits for type 90 but only watches for type 83 (falling from a horse).
- [ ] Check in game that Godefroy never grafts the dragon head: his row lacks SpEffect 14780.

## 🌕 Rennala

- [ ] Check in game when she stands up from the floor: the map event needs a singing scholar while 14358 is on.
- [ ] Check in game that the rising burst (a3011) brings the barrier back at once (14387 turning into 14361).

## 🐺 Red Wolf of Radagon

- [ ] Find what a3010 looks like: no hits, no movement, and the follow-up the script waits for after it never comes.
- [ ] Check in game that he never howls (a3018): nothing gives him 16904, 16940 or 16941.
- [ ] Check in game whether a3005 and a3023 send their follow-up (5029) when the sword combo stops there.

## 🛡️ Draconic Tree Sentinel

- [ ] Find what a20000 to a20003 look like: a hit while 13703 is on (after a parry or a poise break) plays them, by the side it comes from.

## ⛰️ Fire Giant

- [ ] Check in game whether the flare-up (A9) within 20 m ever reaches a3020: the body roll's 5032 clears it from the queue.
- [ ] Check in game how much of the bar is left when phase 2 starts, and what SpEffect 12780 does to phase 2's HP.

## 💀 Rykard

- [ ] Check in game that the great skull (a001_3033) cuts into his strikes at their 5032 once 11941 is on.
- [ ] Find what a4100 and a4101 are: while their 11955 is on, the serpent at 1% HP doesn't go down.
- [ ] Find what behaviours 1070 and 1071 do: SpEffects 11943 and 11948 trigger them from the serpent's body every 1 s and 2 s.

## ⏱️ Engine

- [ ] Check in game what happens when an approach runs out of time before he is in range: does he still attack, or pick again? `Approach_Act_Flex` gives it a time limit (2 s for Margit's walk), no boss script calls `SetLifeEndSuccess(true)`, and by ERAiAPI a goal fails when its time runs out. Margit is an easy test: walk away from him in phase 1.

## 🐉 Placidusax

- [ ] Check in game where the warps put him: the script picks a side of you with 25 m of ground (`GetExistMeshOnLineDistEx`), but which side `ToB`, `ToBL` and the rest name is a guess.
- [ ] Check in game that the attacks out of a warp play their `a001_` versions: nothing in the script switches the group on, only the vanish animations' SpEffect 5401.

## 🐲 Fortissax

- [ ] Check in game whether SpEffects 14896 (the aura) and 14897 (50% more damage taken, twice the poise damage) stay on him for good after his opening (A20), as their params say.

## 📊 Stats

- [ ] A stats box like Sekiro's, with NG+ scaling, instead of the hand-written table.
