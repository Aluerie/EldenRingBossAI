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

## 📊 Stats

- [ ] A stats box like Sekiro's, with NG+ scaling, instead of the hand-written table.
