"""MkDocs hook: an icon in front of status effects and damage types in the page text.

Every mention of a status (blood loss, frostbite, poison, scarlet rot, sleep, madness, death blight) gets the game's
icon for it. A damage type gets its icon only where the text is about damage, so "a burst of magic" or "his thrust
slam" stay plain: in a table row whose first cell says "damage from" (the Stats tables), right after "damage from",
and in a list of types followed by "damage" or "attacks". The words are wrapped in ``<span class="er-status
er-blood-loss">``; eldenring.css draws the icons. Headings, links and code are left alone.

``assets/bossai/bossai.js`` does the same for the cards' text, with the same patterns: change both together. Obsidian
shows the words without icons.
"""

from __future__ import annotations

import re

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

SKIP = {"a", "code", "pre", "kbd", "script", "style", "svg", "textarea", "h1", "h2", "h3", "h4", "h5", "h6"}
TAG = re.compile(r"(<[^>]+>)")
TAG_NAME = re.compile(r"<(/?)([a-zA-Z][\w-]*)")
ROW = re.compile(r"<tr>(.*?)</tr>", re.S)
FIRST_CELL = re.compile(r"<t[dh][^>]*>(.*?)</t[dh]>(.*)", re.S)


def _type_span(m: re.Match) -> str:
    kind = "physical" if m[0].lower() == "standard" else m[0].lower()
    return f'<span class="er-damage er-{kind}">{m[0]}</span>'


def _status_span(m: re.Match) -> str:
    kind = (m.lastgroup or "").replace("_", "-")
    return f'<span class="er-status er-{kind}">{m[0]}</span>'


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


def decorate(html: str) -> str:
    def row(m: re.Match) -> str:
        cells = FIRST_CELL.search(m[1])
        if not cells or "damage from" not in TAG.sub("", cells[1]).lower():
            return m[0]
        return m[0].replace(cells[2], _text_only(cells[2], _types), 1)

    html = ROW.sub(row, html)
    return _text_only(html, lambda t: STATUS.sub(_status_span, DAMAGE.sub(lambda m: _types(m[0]), t)))


def on_page_content(html: str, page, config, files) -> str:
    return decorate(html)
