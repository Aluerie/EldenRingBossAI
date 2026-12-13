from bossai.charts import act, fu, p, q, roll, save, w

# Midra's first health bar is a character of its own: this also writes c5050.json.
from gamedata.params import param

e = param("SpEffectParam")[20007110]
M = e["physicsAttackPowerRate"] * e["physicsAttackRate"]
D = lambda x: f"{round(x * M)}"
MAD = lambda n: f" Builds up {n} madness."
# ---- human form
human = {
    "SA1": act("First swing", "a3000 → follow-up", f"Runs to 2.7 m. {D(160)} damage.", "8 s"),
    "SA2": act("Two swings", "a3002 → follow-up", f"Runs to 2.5 m. {D(180)} damage each.", "8 s"),
    "SA3": act("Three swings", "a3004 → follow-up", f"Runs to 5 m. {D(120)} damage each.", "8 s"),
    "SA4": act("Swing around", "a3007", f"{D(180)} damage.", "8 s"),
    "SA5": act(
        "Scream",
        "a3008",
        f"Runs to 5 m. 2.2 s in, a burst around him for 1.5 s: {D(80)} magic damage.{MAD(40)}",
        "15 s",
    ),
    "SA6": act(
        "Grab",
        "a3009",
        f"Runs to 5 m and lunges. {D(10)} damage and, if it catches you, {D(140)} twice.{MAD(70)}",
        "25 s",
        ["grab"],
    ),
    "SA7": act("Shove", "a3011", f"{D(100)} damage.", "15 s"),
    "SA8": act(
        "Grab first",
        "a3009",
        f"Runs to 7 m and lunges. {D(10)} damage and, if it catches you, {D(140)} twice.{MAD(70)}",
        t=["grab"],
    ),
    "SA43": act("Turn around", "turn", "Turns to face you, for up to 2 s.", mv=1),
    "a000_3001": act("Frenzied swings", "a3001", f"Four swings, {D(120)} damage each."),
    "a000_3003": act("Two more swings", "a3003", f"{D(120)} damage each."),
    "a000_3005": act("Two more swings", "a3005", f"{D(120)} damage each."),
    "a000_3007": act("Swing around", "a3007", f"{D(180)} damage."),
    "a000_3010": act("Second swing", "a3010", f"{D(180)} damage."),
}


def R(s, *extra):
    return roll(*[w(x.split(":")[0], int(x.split(":")[1])) for x in s.split()], *extra)


NEW = "otherwise he picks a new action"
hchoice = {
    "start": "Midra picks a new action",
    "ladder": [
        q("No grab (a3009) in the last 70 s, or none yet?", ("yes", roll(p("SA8")))),
        q(
            "You are in the quarter behind him?",
            ("within 4 m", R("SA4:70 SA1:20 SA5:10")),
            ("farther", roll(p("SA43"))),
        ),
        q(
            "Distance?",
            ("15 m+", R("SA3:50 SA6:50")),
            ("7–15 m", R("SA3:60 SA1:20 SA2:20")),
            ("2–7 m", R("SA3:30 SA1:20 SA2:20 SA6:20")),
            ("under 2 m", R("SA7:40 SA1:20 SA2:20 SA5:20")),
        ),
    ],
}
hfollow = fu(
    "A swing reaches its follow-up point, with you within 5 m",
    q("After the swing (SA1)", ("", roll(p("a000_3001", 50), p("a000_3010", 50)))),
    q("After the two swings (SA2)", ("", roll(p("a000_3003", 50, also=NEW)))),
    q(
        "After the three swings (SA3)",
        ("you in his front half", roll(p("a000_3005", 50, also=NEW))),
        ("behind that", roll(p("a000_3007", 50, also=NEW))),
    ),
)
save(
    "c5050",
    {
        "boss": "Midra",
        "chr": "c5050",
        "scripts": {"": "c5050/505000", "S": "c5050/505000"},
        "acts": human,
        "charts": {"human": hchoice, "hfollow": hfollow},
    },
)

# ---- Lord of Frenzied Flame
SW = lambda a: f"{D(a + 50)} damage"
F = D(170)
acts = {
    "A1": act("Slash", "a3000 → follow-up", f"Walks to 5.5 m. {SW(190)}.", "8 s"),
    "A2": act(
        "Late slash",
        "a3002 → follow-up",
        f"Walks to 5.6 m. He holds the blade back: the hit comes 1.9 s in. {SW(260)}.",
        "8 s",
    ),
    "A3": act(
        "Two advancing slashes", "a3005 → a3006", f"Walks to 7.6 m, then covers 12 m. {D(240)} and {SW(250)}.", "8 s"
    ),
    "A4": act("Two quick slashes", "a3007 → follow-up", f"Walks to 4.7 m. {SW(160)} each.", "8 s"),
    "A6": act(
        "Fire dance",
        "a3010",
        f"Five slashes over 7 s, {D(270)} damage each, and each leaves a trail of fire ({F}).",
        "70 s",
        ["p2", "low"],
    ),
    "A7": act(
        "Burning slash",
        "a3011 → a3008",
        f"Walks to 8.5 m. {D(390)} damage, and a wave of fire along the ground ({D(200)}).",
        "8 s",
        ["p2"],
    ),
    "A8": act(
        "Grab",
        "a3012 → a3013",
        f"Walks to 8 m, then lunges 15 m. {D(110)} damage and, if it catches you, {D(450)}.",
        "20 s",
        ["p2", "grab"],
    ),
    "A9": act("Burst of fire", "a3014", f"Three short streams of fire at once, {F} each.", "15 s"),
    "A10": act(
        "Great flame",
        "a3018",
        f"One flame that swells and bursts 1.8 s later, 6.5 m wide: {D(300)} fire damage.",
        "20 s",
        ["p2"],
    ),
    "A11": act(
        "Two sweeps of fire",
        "a3016 → follow-up",
        f"Seven streams from side to side, then seven back, {F} each.",
        "15 s",
    ),
    "A13": act(
        "Beam",
        "a3019",
        f"A beam 20 m long for 1.8 s: {D(300)} fire damage, again and again while it touches you.",
        "15 s",
        ["p2"],
    ),
    "A14": act(
        "Frenzied explosion",
        "a3020",
        f"He crosses 20 m, and 5 s in sets off an explosion that reaches 11.5 m: {D(400)} fire damage, and a guard doesn't stop it.",
        "110 s",
        ["hp"],
    ),
    "A15": act(
        "Short slash",
        "a3003 → a3004",
        f"Walks to 8 m. {SW(160)}. The burst of light (a3004) follows 60% of the time, if you are within 5 m and in front of him.",
        "15 s",
    ),
    "A16": act(
        "Flying slash",
        "a3024 → follow-up",
        f"Leaps 12 m. {SW(230)}. Right after a burning or a fiery slash the blade trails fire too ({D(240)}).",
        "10 s",
    ),
    "A17": act("Fiery slash", "a3025 → a3024", f"{SW(190)}, and a wave of fire ({D(240)}).", "15 s", ["p2"]),
    "A18": act(
        "Rushing slashes",
        "a3021 / a3022 → a3023",
        f"Two slashes ({SW(170)} each), over 7 m, or 17 m when you are 7.5 m or farther. If you are then within 10 m, three more over 9 m ({D(220)}, {D(220)}, {D(240)}).",
        "15 s",
    ),
    "A20": act("Jab", "a3026", f"{SW(120)}. Half of the time a second one follows, if you are within 2.5 m.", "20 s"),
    "A21": act("Jab and back off", "a3027", f"{SW(120)}, and he slides 2.5 m back.", "15 s"),
    "A22": act("Six streams of fire", "a3028", f"One after another within half a second, {F} each.", "15 s"),
    "A40": act("Walk up", "walk", "Walks toward you for 1–2 s.", mv=1),
    "A43": act("Turn around", "turn", "Turns to face you, for up to 2 s.", mv=1),
    "a3000": act("Slash", "a3000 → follow-up", f"{SW(190)}."),
    "a3001": act("Two more slashes", "a3001", f"{D(240)} and {SW(270)}."),
    "a3002": act("Late slash", "a3002", f"{SW(260)}."),
    "a3003": act("Short slash", "a3003 → a3004", f"{SW(160)}."),
    "a3004": act("Burst of light", "a3004", f"{D(200)} holy damage, in a burst of 2 m."),
    "a3006": act("Lunging slash", "a3006", f"Covers 7 m. {SW(230)}."),
    "a3007": act("Two quick slashes", "a3007 → follow-up", f"{SW(160)} each."),
    "a3008": act(
        "Dash through fire",
        "a3008",
        f"Dashes 8 m and leaves five patches of fire ({F} each). The slash: {SW(230)}. Right after a burning slash there are two more patches and a wave of fire ({D(240)}).",
    ),
    "a3012": act(
        "Grab", "a3012 → a3013", f"Lunges 15 m. {D(110)} damage and, if it catches you, {D(450)}.", t=["grab"]
    ),
    "a3013": act("Burst after a missed grab", "a3013", f"{D(200)} holy damage, in a burst of 4.5 m.", t=[]),
    "a3014": act("Burst of fire", "a3014", f"Three streams of fire, {F} each."),
    "a3015": act("Stop short", "a3015", "Ends the sweep with a step. No attack.", t=["p1"], mv=1),
    "a3016": act("Two sweeps of fire", "a3016 → follow-up", f"Fourteen streams, {F} each."),
    "a3017": act("Slash out of the fire", "a3017", f"Covers 4 m. {SW(190)}."),
    "a3019": act("Beam", "a3019", f"{D(300)} fire damage, again and again.", t=["p2"]),
    "a3024": act(
        "Flying slash", "a3024", f"Leaps 12 m. {SW(230)}, and after a fiery slash a trail of fire ({D(240)})."
    ),
}
A6 = w("A6", 80, "HP below 60%, not used in the last 70 s")
A20 = w("A20", 30, "you closer than 1.5 m")
choice = {
    "start": "Midra, Lord of Frenzied Flame, picks a new action",
    "ladder": [
        q(
            "HP 70% or less, a3020 not used in the last 110 s?",
            ("yes", roll(p("A14", also="the first one starts phase 2; nearly always*"))),
        ),
        q(
            "You are in the quarter behind him?",
            ("within 4 m", R("A1:30 A16:30 A2:20", w("A21", 40, "you closer than 1.5 m"))),
            ("farther", roll(p("A43"))),
        ),
        q(
            "Phase 1, distance?",
            ("10 m+", R("A16:40 A11:30 A40:20")),
            ("4.5–10 m", R("A3:30 A22:30 A11:20 A15:20 A16:20 A18:20 A40:20")),
            ("2.5–4.5 m", R("A9:30 A18:30 A1:20 A16:20 A2:10 A4:10")),
            ("under 2.5 m", R("A1:20 A9:20 A2:10 A4:10", A20)),
        ),
        q(
            "Phase 2, distance?",
            ("10 m+", R("A16:40 A11:30 A13:30 A40:20")),
            ("4.5–10 m", R("A17:40 A3:30 A7:30 A8:30 A13:30 A22:30 A11:20 A15:20 A16:20 A18:20 A40:20")),
            ("2.5–4.5 m", R("A10:40 A17:40 A7:30 A9:30 A18:30 A1:20 A8:20 A13:20 A16:20 A2:10 A4:10", A6)),
            ("under 2.5 m", R("A1:20 A8:20 A9:20 A17:20 A2:10 A4:10 A10:10", A20, A6)),
        ),
    ],
}
slash = fu(
    "A slash reaches its follow-up point",
    q(
        "After the slash (a3000)",
        ("under 3.5 m", roll(p("a3001"))),
        ("3.5–9 m", roll(p("a3008", also="then a3003 and a3004 too, while you stay within 10 m"))),
    ),
    q(
        "After the late slash (A2)",
        ("under 5 m", roll(p("a3003", 70), p("a3014", 30))),
        (
            "under 2.7 m, within 70 s of a fire dance",
            roll(p("a3003", 60), p("a3014", 40, also="then a3006, within 7 m")),
        ),
        ("2.7–5 m, within 70 s of a fire dance", roll(p("a3016"))),
    ),
    q("After the short slash (a3003)", ("under 5 m, in front (160°)", roll(p("a3004")))),
    q("After two advancing slashes (A3)", ("under 5 m", roll(p("a3006")))),
    q("After two quick slashes (a3007)", ("under 5 m", roll(p("a3008", 70), p("a3001", 30)))),
    q("After the flying slash (A16), phase 2", ("under 5 m", roll(p("a3006")))),
)
flame = fu(
    "A fire move or the grab reaches its follow-up point",
    q("After the burning slash (A7)", ("any distance", roll(p("a3008", 70, also=NEW)))),
    q("After the fiery slash (A17)", ("any distance", roll(p("a3024", 71, also=NEW)))),
    q(
        "After the sweeps of fire (a3016), from the end of the first sweep on",
        ("under 7 m, phase 1", roll(p("a3017"))),
        ("under 7 m, phase 2", roll(p("a3017", also="then the late slash (a3002) too"))),
        ("7 m+, phase 1", roll(p("a3015"))),
    ),
    q("The second half of a pair", ("a3017 in phase 2, under 10 m", roll(p("a3002")))),
    q("The grab (a3012) missed", ("under 5 m", roll(p("a3013")))),
)
react = fu(
    "Something happens",
    q(
        "You parry him",
        (
            "under 4 m",
            roll(
                p("a3014", 40),
                p("a3003", 30, also="then a3004, as usual"),
                p("a3012", 30, also="the grab, in phase 1 too"),
            ),
        ),
    ),
    q("You start an attack while he walks forward", ("under 5 m", roll(p("a3000", 50), p("a3007", 50)))),
    q(
        "You shoot or cast",
        ("under 5 m, while he walks forward", roll(p("a3014", also="then a3006, within 7 m"))),
        ("12 m+, phase 1", roll(p("a3024", 19.5), p("a3016", 10.5, also="70%: no reaction"))),
        ("12 m+, phase 2", roll(p("a3024", 12), p("a3016", 10.5), p("a3019", 7.5, also="70%: no reaction"))),
    ),
)
save(
    "c5051",
    {
        "boss": "Midra, Lord of Frenzied Flame",
        "chr": "c5051",
        "scripts": {"": "c5051/505100"},
        "tags": {"p1": "Phase 1", "hp": "HP ≤ 70%", "low": "HP < 60%"},
        "acts": acts,
        "charts": {"choice": choice, "slash": slash, "flame": flame, "react": react},
    },
)
