/* Boss stats tables.
   A page places <div class="bossai-stats" data-chr="c2130" data-rows="21300014 21300033" data-labels="Stormveil
   Castle|Capital Outskirts"></div> (data-rows: which NpcParam rows, in order, default those with a health bar;
   data-labels: a heading for each). This script loads assets/bossai/cXXXX.stats.json, written by
   `python -m bossai.stats`, and draws one box per fight: HP, poise, damage, defence and status resistances from NG to
   NG+7, alone or with 1 to 3 summons, and for DLC bosses with or without the DLC beaten. */
(() => {
  const BASE = new URL(".", document.currentScript.src).href;
  const esc = s => String(s).replace(/[&<>"']/g, c => ({"&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;"}[c]));
  const num = n => n.toLocaleString("en-US");
  const CYCLES = ["NG", "NG+1", "NG+2", "NG+3", "NG+4", "NG+5", "NG+6", "NG+7"];
  const SUMMONS = ["Alone", "1 summon", "2 summons", "3 summons"];
  const STATUSES = ["Poison", "Scarlet rot", "Blood loss", "Frostbite", "Sleep", "Madness", "Death blight"];
  const lower = s => s.charAt(0).toLowerCase() + s.slice(1);
  const list = xs => xs.map((x, i) => i ? lower(x) : x).join(", ");
  const pct = x => `${x > 1 ? "+" : "−"}${Math.round(Math.abs(x - 1) * 100)}%`;

  function table(v, f) {
    const rows = [
      ["HP", v.hp.map(num)],
      ["Poise", v.poise.map(p => p === null ? "–" : Number.isInteger(p) ? num(p) : p.toFixed(1))],
      ["Damage ×", v.damage.map(x => x.toFixed(2))],
      ["Defence", v.defence.map(num)],
    ];
    // Statuses with the same resistance share a row: "Poison, scarlet rot, blood loss".
    const groups = [];
    for (const s of STATUSES) {
      if (f.immune.includes(s)) continue;
      const same = groups.find(g => g.values.join() === v.resist[s].join());
      if (same) same.names.push(s);
      else groups.push({names: [s], values: v.resist[s]});
    }
    for (const g of groups) rows.push([`Resistance: ${list(g.names)}`, g.values.map(num), "bs-status"]);
    const head = `<tr><th></th>${CYCLES.map(c => `<th>${c}</th>`).join("")}</tr>`;
    const body = rows.map(([label, cells, cls]) => `<tr${cls ? ` class="${cls}"` : ""}><th>${esc(label)}</th>${cells.map(x => `<td>${x}</td>`).join("")}</tr>`).join("");
    return `<table class="bs-table">${head}${body}</table>`;
  }

  // What stays the same on every cycle: damage taken by type, immunities, parries, weaker procs.
  function notes(f) {
    const out = [];
    // A starting SpEffect cutting every damage type alike (Rennala's barrier): the fight takes it away.
    for (const b of f.barriers)
      out.push(b.rate === 0 ? `<b>Starts with SpEffect ${b.id}</b>, which keeps all damage out; the rest is without it`
        : `<b>Starts with SpEffect ${b.id}</b>: ×${b.rate} damage of every type; the rest is without it`);
    const by = {};
    for (const [type, x] of Object.entries(f.cuts)) if (Math.abs(x - 1) > 1e-6) (by[x] ||= []).push(type);
    const part = xs => Object.entries(by).filter(([x]) => xs(+x)).sort(([a], [b]) => Math.abs(b - 1) - Math.abs(a - 1))
      .map(([x, types]) => `${types.map(lower).join(", ")} (${pct(+x)})`).join(", ").replace(/^./, c => c.toUpperCase());
    const more = part(x => x > 1), less = part(x => x < 1);
    if (more) out.push(`<b>Takes more damage from</b> ${more}`);
    if (less) out.push(`<b>Takes less damage from</b> ${less}`);
    if (f.immune.length) {
      const left = STATUSES.filter(s => !f.immune.includes(s));
      const text = !left.length ? "every status" : left.length === 1 && f.immune.length > 4 ? `every status but ${lower(left[0])}` : list(f.immune);
      out.push(`<b>Immune to</b> ${text}`);
    }
    if (f.summons["0"].poise[0] === null) out.push("<b>Poise</b> none to break");
    out.push(f.parries === null ? "<b>Parries</b> none: no animation has a parry window" : `<b>Parries before a riposte</b> ${f.parries}`);
    for (const [status, x] of Object.entries(f.procs))
      if (!f.immune.includes(status)) out.push(`<b>${esc(status)}</b> deals ${x}% of its usual damage`);
    return `<div class="bs-res">${out.join(" · ")}</div>`;
  }

  function fight(f, label) {
    const counts = Object.keys(f.summons).map(Number);
    const buttons = counts.length > 1
      ? `<div class="bs-steps" role="group" aria-label="Summons">${counts.map(n => `<button type="button" data-n="${n}"${n ? "" : ' class="bs-on"'}>${SUMMONS[n]}</button>`).join("")}</div>`
      : "";
    const dlc = f.afterDlc
      ? `<label class="bs-charm" title="Smithbox describes this SpEffect as applied on NG+ once the DLC has been beaten"><input type="checkbox"> DLC beaten</label>`
      : "";
    const area = f.areaScaling.replace(/^(SOTE - )?Area Scaling[:\s-]*/, "");
    return `<div class="bs-fight"><div class="bs-head"><b>${esc(label)}</b>`
      + (area ? `<span title="The area scaling its NpcParam row uses: not always where the fight is">scales as ${esc(area)}</span>` : "")
      + `</div><div class="bs-ctl">${buttons}${dlc}</div><div class="bs-tw bs-main"></div>${notes(f)}</div>`;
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
      const labels = el.dataset.labels ? el.dataset.labels.split("|") : [];
      el.innerHTML = fights.map((f, i) => fight(f, labels[i] || f.name || f.rowName)).join("");
      el.querySelectorAll(".bs-fight").forEach((box, i) => {
        const f = fights[i];
        let summons = 0;
        const dlc = box.querySelector(".bs-charm input");
        const redraw = () => {
          const v = (dlc && dlc.checked ? f.afterDlc : f.summons)[summons];
          box.querySelector(".bs-main").innerHTML = table(v, f);
          box.querySelectorAll(".bs-steps button").forEach(b => b.classList.toggle("bs-on", +b.dataset.n === summons));
        };
        box.addEventListener("click", e => {
          const b = e.target.closest(".bs-steps button");
          if (b) { summons = +b.dataset.n; redraw(); }
        });
        if (dlc) dlc.addEventListener("change", redraw);
        redraw();
      });
    }
  }

  if (window.document$) window.document$.subscribe(render);
  else document.addEventListener("DOMContentLoaded", render);
})();
