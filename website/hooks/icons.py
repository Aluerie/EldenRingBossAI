"""MkDocs hook: game icons in the page text, a Great Rune by the title, and a line of icons under it.

- Every mention of a status (blood loss, frostbite, poison, scarlet rot, sleep, madness, death blight) gets the game's
  icon for it. A damage type gets its icon only where the text is about damage, so "a burst of magic" or "his thrust
  slam" stay plain: right after "damage from", and in a list of types followed by "damage" or "attacks". Items in
  ITEMS get theirs too. The words are wrapped in ``<span class="er-status er-blood-loss">``; eldenring.css draws the
  icons. Headings, links and code are left alone.
- A page with ``great_rune: morgott`` in its frontmatter shows that Great Rune after its title.
- Under the title, the damage types the boss takes more and less damage from and the statuses he is immune to, as
  icons, from the first fight of the page's stats box (``cXXXX.stats.json``).

``assets/bossai/bossai.js`` does the same for the cards' text, with the same status and damage patterns: change both
together. ``stats.js`` puts the icons in the stats boxes itself. The icons are made by ``python -m gamedata.icons``.
Obsidian shows the words without icons.
"""

from __future__ import annotations

import json
import logging
import re
from html import escape
from pathlib import Path

log = logging.getLogger("mkdocs.hooks.icons")

STATUSES = {
    "blood-loss": r"blood loss|bleed(?! blade| swing)",  # "bleed blade": Morgott's sword
    "frostbite": r"frostbite",
    "poison": r"poison",
    "scarlet-rot": r"scarlet rot",
    "sleep": r"sleep(?! animation)",  # a Godskin's own nap
    "madness": r"madness",
    "death-blight": r"death blight",
}
STATUS = re.compile(r"\b(?:" + "|".join(f"(?P<{k.replace('-', '_')}>{v})" for k, v in STATUSES.items()) + r")\b", re.I)

TYPE = r"(?:physical|standard|strike|slash|pierce|magic|fire|lightning|holy)"
TYPE_WORD = re.compile(rf"\b{TYPE}\b", re.I)
TYPE_LIST = rf"\b{TYPE}(?:(?:,? and |,? or |, ){TYPE})*\b"
DAMAGE = re.compile(rf"(?<=damage from ){TYPE_LIST}|{TYPE_LIST}(?= (?:damage|attacks)\b)", re.I)

APOSTROPHE = r"(?:'|&#39;|&rsquo;|’)"
ITEMS = {"margits-shackle": rf"Margit{APOSTROPHE}s Shackle"}
ITEM = re.compile("|".join(f"(?P<{k.replace('-', '_')}>{v})" for k, v in ITEMS.items()))

PHYSICAL = ("Standard", "Slash", "Strike", "Pierce")
STATS_DIV = re.compile(r'<div class="bossai-stats"([^>]*)>')
ATTR = re.compile(r'data-([\w-]+)="([^"]*)"')

SKIP = {"a", "code", "pre", "kbd", "script", "style", "svg", "textarea", "h1", "h2", "h3", "h4", "h5", "h6"}
TAG = re.compile(r"(<[^>]+>)")
TAG_NAME = re.compile(r"<(/?)([a-zA-Z][\w-]*)")
H1_END = re.compile(r'(<a class="headerlink"[^>]*>[^<]*</a>)?</h1>')


def _type_span(m: re.Match) -> str:
    kind = "physical" if m[0].lower() == "standard" else m[0].lower()
    return f'<span class="er-damage er-{kind}">{m[0]}</span>'


def _status_span(m: re.Match) -> str:
    return f'<span class="er-status er-{(m.lastgroup or "").replace("_", "-")}">{m[0]}</span>'


def _item_span(m: re.Match) -> str:
    return f'<span class="er-item er-{(m.lastgroup or "").replace("_", "-")}">{m[0]}</span>'


def _text_only(html: str, fn) -> str:
    """Apply fn to the text between tags, outside the SKIP elements."""
    out, depth = [], 0
    for part in TAG.split(html):
        if part.startswith("<"):
            m = TAG_NAME.match(part)
            if m and m[2].lower() in SKIP and not part.endswith("/>"):
                depth += -1 if m[1] else 1
            out.append(part)
        else:
            out.append(fn(part) if depth <= 0 and part.strip() else part)
    return "".join(out)


def _types(text: str) -> str:
    return TYPE_WORD.sub(_type_span, text)


def _words(text: str) -> str:
    return ITEM.sub(_item_span, STATUS.sub(_status_span, DAMAGE.sub(lambda m: _types(m[0]), text)))


def decorate(html: str) -> str:
    return _text_only(html, _words)


def _slug(name: str) -> str:
    return "physical" if name == "Standard" else name.lower().replace(" ", "-")


def glance(html: str, config) -> str:
    """The first fight of the page's stats box as a line of icons, or ""."""
    m = STATS_DIV.search(html)
    if not m:
        return ""
    attrs = dict(ATTR.findall(m[1]))
    folder = Path(config["docs_dir"]) / "assets" / "bossai"
    fights = []
    for chr_id in attrs.get("chr", "").split():
        path = folder / f"{chr_id}.stats.json"
        if path.is_file():
            fights += json.loads(path.read_text("utf-8"))["fights"]
    if attrs.get("rows"):
        rows = [int(r) for r in attrs["rows"].split()]
        fights = sorted((f for f in fights if f["row"] in rows), key=lambda f: rows.index(f["row"]))
    else:
        fights = [f for f in fights if f.get("name")]
    if not fights:
        return ""
    fight = fights[0]
    cuts = dict(fight["cuts"])
    if len({cuts[t] for t in PHYSICAL}) == 1:  # one icon when the four physical types move together
        cuts = {"Physical": cuts[PHYSICAL[0]]} | {t: x for t, x in cuts.items() if t not in PHYSICAL}
    groups = {
        "More damage from": [("damage", t) for t, x in cuts.items() if x > 1 + 1e-6],
        "Less damage from": [("damage", t) for t, x in cuts.items() if x < 1 - 1e-6],
        "Immune to": [("status", s) for s in fight["immune"]],
    }
    parts = [
        f'<span class="er-glance-k">{label}</span>'
        + "".join(f'<span class="er-{kind} er-{_slug(name)}" title="{escape(name)}"></span>' for kind, name in items)
        for label, items in groups.items()
        if items
    ]
    return f'<p class="er-glance">{"".join(parts)}</p>' if parts else ""


def great_rune(html: str, page, config) -> str:
    rune = page.meta.get("great_rune")
    if not rune:
        return html
    file = Path(config["docs_dir"]) / "assets" / "icons" / f"great-rune-{rune}.png"
    if not file.is_file():
        log.warning("%s: no icon for great_rune %r: assets/icons/%s", page.file.src_uri, rune, file.name)
        return html
    url = "../" * page.url.count("/") + f"assets/icons/{file.name}"
    title = escape(f"{rune.capitalize()}'s Great Rune")
    badge = f'<img class="er-rune" src="{url}" alt="{title}" title="{title}">'
    return H1_END.sub(lambda m: f"{badge}{m[1] or ''}</h1>", html, count=1)


def on_page_content(html: str, page, config, files) -> str:
    html = decorate(html)
    line = glance(html, config)
    if line:
        html = H1_END.sub(lambda m: f"{m[0]}{line}", html, count=1)
    return great_rune(html, page, config)
