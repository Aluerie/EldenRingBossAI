/* Boss stats tables.
   A page places <div class="bossai-stats" data-chr="c2130" data-rows="21300014 21300033" data-labels="Stormveil
   Castle|Capital Outskirts"></div> (data-rows: which NpcParam rows, in order, default those with a health bar;
   data-labels: a column heading for each). This script loads assets/bossai/cXXXX.stats.json, written by
   `python -m bossai.stats`, and draws one table: a row for each stat, a column for each fight. Buttons pick the
   playthrough (NG to NG+7); fights with NPC summon signs get summon buttons, and Shadow of the Erdtree bosses a box
   for the NG+ bonus once the DLC has been beaten. */
(() => {
  const BASE = new URL(".", document.currentScript.src).href;
  const esc = s => String(s).replace(/[&<>"']/g, c => ({"&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;"}[c]));
  const num = n => n.toLocaleString("en-US");
  const CYCLES = ["NG", "NG+1", "NG+2", "NG+3", "NG+4", "NG+5", "NG+6", "NG+7"];
  const SUMMONS = ["Alone", "1 summon", "2 summons", "3 summons"];
  const STATUSES = ["Poison", "Scarlet rot", "Blood loss", "Frostbite", "Sleep", "Madness", "Death blight"];
  const PHYSICAL = ["Standard", "Slash", "Strike", "Pierce"];
  const lower = s => s.charAt(0).toLowerCase() + s.slice(1);
  const upper = s => s.charAt(0).toUpperCase() + s.slice(1);
  const pct = x => `${x > 1 ? "+" : "−"}${Math.round(Math.abs(x - 1) * 100)}%`;
  // "a, b and c"
  const and = xs => xs.length > 1 ? `${xs.slice(0, -1).join(", ")} and ${xs[xs.length - 1]}` : xs.join("");
  // The game's icon in front of a status or damage type (eldenring.css; Standard damage has the physical icon).
  const slug = s => s.toLowerCase().replace(/ /g, "-");
  const status = (s, text = s) => `<span class="er-status er-${slug(s)}">${esc(text)}</span>`;
  const damage = (type, text = type) => `<span class="er-damage er-${type === "Standard" ? "physical" : slug(type)}">${esc(text)}</span>`;
  // The first word of a cell keeps its capital, inside its icon span.
  const capital = html => html.replace(/^((?:<[^>]+>)*)(.)/, (_, tags, c) => tags + c.toUpperCase());

  // Damage types grouped by the share they take, a line for each share: "Holy (−40%)<br>Magic and lightning (−20%)".
  // The four physical types together are "physical".
  function cutText(cuts, keep) {
    const by = {};
    for (const [type, x] of Object.entries(cuts)) if (keep(x)) (by[x] ||= []).push(type);
    const parts = Object.entries(by).sort(([a], [b]) => Math.abs(b - 1) - Math.abs(a - 1)).map(([x, types]) => {
      const names = PHYSICAL.every(t => types.includes(t))
        ? [damage("Standard", "physical"), ...types.filter(t => !PHYSICAL.includes(t)).map(t => damage(t, lower(t)))]
        : types.map(t => damage(t, lower(t)));
      return +x === 1 ? and(names) : `${and(names)} (${pct(+x)})`;
    });
    return parts.map(capital).join("<br>");
  }

  function immuneText(immune) {
    const left = STATUSES.filter(s => !immune.includes(s));
    if (!left.length) return "Every status";
    if (left.length === 1 && immune.length > 4) return `Every status but ${status(left[0], lower(left[0]))}`;
    return capital(immune.map(s => status(s, lower(s))).join(", "));
  }

  // The table's rows for the picked playthrough: [label, [cell per fight], is a number row].
  function rows(fights, cycle, summons, dlc) {
    const v = fights.map(f => {
      const table = dlc && f.afterDlc ? f.afterDlc : f.summons;
      return table[Math.min(summons, Object.keys(table).length - 1)];
    });
    const out = [
      ["HP", v.map(x => num(x.hp[cycle])), true],
      ["Poise", v.map(x => x.poise[cycle] === null ? "None to break" : num(x.poise[cycle])), true],
      ["Damage multiplier", v.map(x => `×${+x.damage[cycle].toFixed(3)}`), true],
      ["Defence", v.map(x => num(x.defence[cycle])), true],
      ["Parries before a riposte", fights.map(f => f.parries === null ? "None: no animation has a parry window" : String(f.parries))],
    ];
    if (fights.some(f => f.barriers.length))
      out.push(["Starts with", fights.map(f => f.barriers.map(b => b.rate === 0
        ? `SpEffect ${b.id}, which keeps all damage out; the rows below are without it`
        : `SpEffect ${b.id}: ×${b.rate} damage of every type; the rows below are without it`).join("; ") || "–")]);
    const more = fights.map(f => cutText(f.cuts, x => x > 1));
    const less = fights.map(f => cutText(f.cuts, x => x < 1));
    // Full damage is worth saying only for one or two types among ones that take less: "Takes full damage from fire".
    const full = fights.map((f, i) => {
      const n = Object.values(f.cuts).filter(x => x === 1).length;
      return less[i] && n && n <= 2 ? cutText(f.cuts, x => x === 1) : "";
    });
    if (more.some(Boolean)) out.push(["Takes more damage from", more.map(x => x || "Nothing")]);
    if (less.some(Boolean)) out.push(["Takes less damage from", less.map(x => x || "Nothing")]);
    if (full.some(Boolean)) out.push(["Takes full damage from", full.map(x => x || "–")]);
    // Statuses whose cells match in every fight share a row: "Resistance to poison, scarlet rot".
    const cell = (f, x, s) => {
      if (f.immune.includes(s)) return "Immune";
      const proc = f.procs[s];
      return num(x.resist[s][cycle]) + (proc ? ` (a proc deals ${proc}% of its usual damage)` : "");
    };
    const groups = [];
    for (const s of STATUSES) {
      if (fights.every(f => f.immune.includes(s))) continue;
      const cells = fights.map((f, i) => cell(f, v[i], s));
      const same = groups.find(g => g.cells.join("|") === cells.join("|"));
      if (same) same.names.push(s);
      else groups.push({names: [s], cells});
    }
    for (const g of groups) out.push([`Resistance to ${and(g.names.map(s => status(s, lower(s))))}`, g.cells]);
    if (fights.some(f => f.immune.length)) out.push(["Immune to", fights.map(f => f.immune.length ? immuneText(f.immune) : "Nothing")]);
    if (fights.some(f => f.summonSigns.length))
      out.push(["NPC summon signs", fights.map(f => f.summonSigns.length ? f.summonSigns.map(esc).join("<br>") : "None")]);
    return out;
  }

  function draw(box, fights, labels, state) {
    const head = `<tr><th>Stat</th>${labels.map(l => `<th>${esc(l)}</th>`).join("")}</tr>`;
    const body = rows(fights, state.cycle, state.summons, state.dlc).map(([label, cells, isNum]) => {
      // A text cell like the one to its left says "The same", as the hand-written tables did.
      const shown = cells.map((c, i) => !isNum && i && c === cells[i - 1] && c.length > 12 ? "The same" : c);
      return `<tr><td>${label}</td>${shown.map(c => `<td${isNum ? ' class="bs-num"' : ""}>${c}</td>`).join("")}</tr>`;
    }).join("");
    // No class: Material styles it like the page's own Markdown tables.
    box.querySelector(".bs-tw").innerHTML = `<table>${head}${body}</table>`;
    box.querySelectorAll(".bs-steps button").forEach(b =>
      b.classList.toggle("bs-on", +b.dataset.v === state[b.parentElement.dataset.k]));
  }

  async function render() {
    for (const el of document.querySelectorAll(".bossai-stats[data-chr]")) {
      let fights;
      try {
        const files = await Promise.all(el.dataset.chr.split(/\s+/).map(c => fetch(BASE + c + ".stats.json", {cache: "no-cache"}).then(r => r.json())));
        fights = files.flatMap(d => d.fights);
      } catch (e) {
        el.textContent = "Could not load the stats.";
        continue;
      }
      if (el.dataset.rows) fights = el.dataset.rows.split(/\s+/).map(Number).map(r => fights.find(f => f.row === r)).filter(Boolean);
      else fights = fights.filter(f => f.name);
      const given = el.dataset.labels ? el.dataset.labels.split("|") : [];
      const labels = fights.map((f, i) => given[i] || f.name || f.rowName);
      const most = Math.max(...fights.map(f => Object.keys(f.summons).length - 1));
      const buttons = (k, names, tips = []) => `<div class="bs-steps" role="group" data-k="${k}">${names.map((n, i) => `<button type="button" data-v="${i}"${tips[i] ? ` title="${esc(tips[i])}"` : ""}>${n}</button>`).join("")}</div>`;
      // Hover a summon button for who it can be: "Melina or Dung Eater" for one, "Melina and Dung Eater" for both.
      const npcs = [...new Set(fights.flatMap(f => f.summonSigns))];
      const join = (xs, word) => xs.length > 1 ? `${xs.slice(0, -1).join(", ")} ${word} ${xs[xs.length - 1]}` : xs.join("");
      const tips = ["", npcs.length === 1 ? npcs[0] : join(npcs, "or"), join(npcs, "and"), join(npcs, "and")];
      el.innerHTML = `<div class="bs-ctl">${buttons("cycle", CYCLES)}`
        + (most > 0 ? buttons("summons", SUMMONS.slice(0, most + 1), tips) : "")
        + (fights.some(f => f.afterDlc) ? `<label class="bs-charm"><input type="checkbox"> DLC beaten</label>` : "")
        + `</div><div class="bs-tw"></div>`;
      const state = {cycle: 0, summons: 0, dlc: false};
      el.addEventListener("click", e => {
        const b = e.target.closest(".bs-steps button");
        if (!b) return;
        state[b.parentElement.dataset.k] = +b.dataset.v;
        draw(el, fights, labels, state);
      });
      const dlc = el.querySelector(".bs-charm input");
      if (dlc) dlc.addEventListener("change", () => { state.dlc = dlc.checked; draw(el, fights, labels, state); });
      draw(el, fights, labels, state);
    }
  }

  if (window.document$) window.document$.subscribe(render);
  else document.addEventListener("DOMContentLoaded", render);
})();
