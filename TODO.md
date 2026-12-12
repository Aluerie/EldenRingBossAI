# 📝 TODO

## 🎞️ Clips

- [x] An animation logger for Elden Ring: the **Log** checkbox on the `dev` branch of the TarnishedTool fork.
- [ ] Check the log in game: `npc_id` should be `21300534` for Morgott, and his animations should carry their group (`1003008`, not `3008`).
- [ ] Create the EldenRingClips repo with GitHub Pages on, before the first `clips push`.

## 👑 Morgott

- [ ] Find what plays `a20015` (SpEffect 16223 then picks one of four attacks). The shared behaviour script has it, but under conditions not matched to him yet.
- [ ] Check in game: in phase 1, while you are knocked down within 15 m in front of him, his roll should be empty and he should wait.

## 🧠 Bosses

- [ ] Margit: same model, script `213000_battle.lua` (already extracted), animation group `a002_`. His cards would be `SA…`, or a chart file of his own.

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

## 📊 Stats

- [ ] A stats box like Sekiro's, with NG+ scaling, instead of the hand-written table.
