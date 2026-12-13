from bossai.charts import act, fu, p, q, roll, save, w

D = lambda x: str(round(x * 3.745))
HAM = f"{D(240)} damage and a shockwave ({D(150)}); from phase 2 on {D(280)}, half of it holy, and {D(200)}."
PLANT = f"A spear of light driven into the ground: {D(270)} holy, a burst ({D(240)}), and the spot bursts again 1.6 s later ({D(80)})."
SPEAR = f"A thrown spear of light: {D(270)} holy, a burst where it lands ({D(240)} physical), and the spot bursts again 1.5 s later ({D(270)} holy)."
GRAB = f"The burst of light in his hand deals {D(170)}, the throw {D(510)}."
WAVES = f"{D(300)} damage, half of it holy, then light spreads over the ground ({D(200)})."
SMALL = f"Small spears of light, one and then a spread of up to four, {D(120)} holy each."
acts = {
    "A1": act("Hammer swing", "a3000 → follow-up", f"Walks to 4.5 m. {D(200)} damage. Opens the hammer combo.", "10 s"),
    "A2": act("Quick swing", "a3004 → follow-up", f"Walks to about 2 m. {D(170)} damage.", "10 s"),
    "A3": act("Heavy swing", "a3007 → follow-up", f"Walks to about 4.5 m. {D(230)} damage.", "10 s"),
    "A4": act(
        "Holy slam",
        "a3009 → follow-up",
        f"Walks to about 5 m. {D(300)} damage, half of it holy, and a shockwave of light ({D(200)}).",
        "10 s",
    ),
    "A5": act("Far swing", "a3011 → follow-up", f"Walks to 7.5 m. {D(200)} damage, then the follow-ups of A1.", "10 s"),
    "A8": act(
        "Leaping grab",
        "a3014 → stomp",
        f"Walks to 5 m. {GRAB} 40% of the time a stomp (a3016) follows if you are within 5 m.",
        "10 s",
        ["grab"],
    ),
    "A9": act("Spear throw", "a3015 → follow-up", SPEAR, "10 s"),
    "A10": act(
        "Stomp", "a3016 → follow-up", f"{D(170)} damage; from phase 2 on it reaches farther and deals {D(230)}.", "30 s"
    ),
    "A12": act(
        "Flying slam",
        "a3031 → a3018",
        f"Closer than 4 m he first stamps a blast of light ({D(170)} holy), and the slam only follows if you are within 10 m. The slam deals {D(360)}, its blast {D(260)}. In phase 1 it starts phase 2.",
        "30 s",
    ),
    "A13": act(
        "Slam with waves", "a3019", f"{D(300)} damage, half of it holy, and two waves of light ({D(200)} each).", "10 s"
    ),
    "A14": act(
        "Leaping slam",
        "a3021",
        f"{D(340)} damage. If you are within 8 m one second in, it turns into the early slam (a3032).",
        "10 s",
    ),
    "A15": act("Planted spear", "a3022", f"Walks to 2 m. {PLANT}", "10 s"),
    "A16": act(
        "Three shatters",
        "a20006 → a3037",
        f"Within 5 m he warps away first ({D(130)} holy). Then three blasts, 2.3, 4.1 and 7.9 s in: {D(260)} holy and {D(250)} physical each. In phase 2 it starts phase 3.",
        "80 s",
    ),
    "A17": act("Fast strike", "a3026 → follow-up", f"Walks to 5 m. {D(200)} damage.", "10 s"),
    "A18": act("Small spears", "a3020 → follow-up", SMALL, "10 s, but only after a3024"),
    "A19": act(
        "Flying spears",
        "a3027 → warp",
        f"A cloud of small spears that fly at you and burst, {D(120)} holy each. Only plays if you are to his left.",
        "20 s",
        ["p2"],
    ),
    "A20": act(
        "Ground of light, right", "a3028 → follow-up", WAVES + " Only plays if you are to his right.", "20 s", ["p2"]
    ),
    "A21": act(
        "Ground of light, left", "a3029 → follow-up", WAVES + " Only plays if you are to his left.", "20 s", ["p2"]
    ),
    "A22": act(
        "Spear throw, right", "a3030 → leaping slam", SPEAR + " Only plays if you are to his right.", "20 s", ["p2"]
    ),
    "A23": act(
        "Warp in",
        "a20001 → a20003 / a20004 / a20005",
        f"The warp itself deals {D(130)} holy. He attacks as he appears if you are within 5 m.",
        t=["p2"],
    ),
    "A24": act("Warp away", "a20006 → follow-up", f"The warp deals {D(130)} holy.", t=["p2"]),
    "A30": act("Walk up", "walk", "Walks towards you for 1 s; 2.5 s as the first action of the fight.", mv=1),
    "A31": act(
        "Guarded walk", "walk", "Walks up to you behind his guard for up to 3 s. The only time he guards.", mv=1
    ),
    "A33": act(
        "Strafe, then attack",
        "walk → A9 / A14 / A18 / A3 / A15",
        "Circles you for 0.8–1.5 s. Then by the distance when he started: 10 m+ A9; 5–10 m A14 or A18; closer A3 or A15, 50% each.",
        mv=1,
    ),
    "A34": act("Turn around", "turn", "Turns to face you.", mv=1),
    "a3001": act("Second swing", "a3001", f"{D(200)} damage."),
    "a3002": act("Slam", "a3002", HAM),
    "a3003": act("Delayed slam", "a3003", HAM),
    "a3005": act("Follow-up swing", "a3005", f"{D(200)} damage. In phase 3 he warps in after it 80% of the time."),
    "a3006": act("Holy slam finisher", "a3006", f"{D(300)} damage, half of it holy, and a blast ({D(200)})."),
    "a3008": act(
        "Slam after the heavy swing",
        "a3008",
        f"{D(200)} damage and a shockwave ({D(150)}); from phase 2 on {D(240)}, half of it holy, and {D(200)}.",
    ),
    "a3009": act("Holy slam", "a3009", f"{D(300)} damage, half of it holy, and a shockwave of light ({D(200)})."),
    "a3010": act(
        "Slam with a ground wave",
        "a3010",
        f"{D(300)} damage, half of it holy, then light runs along the ground ({D(200)}).",
    ),
    "a3014": act("Leaping grab", "a3014", GRAB, t=["grab"]),
    "a3015": act("Spear throw", "a3015", SPEAR),
    "a3016": act("Stomp", "a3016", f"{D(170)} damage; from phase 2 on {D(230)} over a larger area."),
    "a3017": act("Grab out of his guard", "a3017", GRAB, t=["grab"]),
    "a3018": act("Flying slam", "a3018", f"{D(360)} damage and a blast ({D(260)}).", t=["p2"]),
    "a3021": act(
        "Leaping slam",
        "a3021",
        f"{D(340)} damage. If you are within 8 m one second in, it turns into the early slam (a3032).",
    ),
    "a3022": act("Planted spear", "a3022", PLANT),
    "a3024": act("Small spears", "a3024", SMALL),
    "a3025": act("More small spears", "a3025", SMALL),
    "a3026": act("Fast strike", "a3026", f"{D(200)} damage."),
    "a3027": act("Flying spears", "a3027", f"A cloud of small spears, {D(120)} holy each.", t=["p2"]),
    "a3028": act("Ground of light, right", "a3028", WAVES, t=["p2"]),
    "a3029": act("Ground of light, left", "a3029", WAVES, t=["p2"]),
    "a3030": act("Spear throw, right", "a3030", SPEAR, t=["p2"]),
    "a3032": act("Early slam", "a3032", f"{D(340)} damage, half a second after the switch."),
    "a3033": act("Grab after a parry", "a3033", GRAB, t=["grab"]),
    "a3034": act("Planted spear after a parry", "a3034", PLANT),
    "a3035": act("Second spear throw", "a3035", "The same spear as a3015, thrown faster."),
    "a3036": act("Planted spear", "a3036", PLANT, t=["p3"]),
    "a20001": act("Warp in", "a20001 → follow-up", f"The warp itself deals {D(130)} holy.", t=["p2"]),
    "a20006": act("Warp away", "a20006 → follow-up", f"The warp deals {D(130)} holy.", t=["p2"]),
    "a20003": act(
        "Swing out of the warp", "a20003", f"{D(200)} damage. Goes on like the second swing (a3001).", t=["p2"]
    ),
    "a20004": act(
        "Slam out of the warp",
        "a20004",
        f"{D(280)} damage, half of it holy, and a shockwave ({D(200)}). Goes on like the slam (a3002).",
        t=["p2"],
    ),
    "a20005": act("Planted spear out of the warp", "a20005", PLANT, t=["p2"]),
}
AIR = "20 s after an A12, 15 s after any of A19–A22"
air = lambda: [w(a, 10, AIR) for a in ("A19", "A20", "A21", "A22")]


def R(s, extra=()):
    items = [w(x.split(":")[0], int(x.split(":")[1])) for x in s.split()]
    return roll(*items, *extra)


choice = {
    "start": "He picks a new action",
    "ladder": [
        q(
            "You getting up, or in a knockdown or a throw?",
            ("yes", roll(p("A30", also="also cuts off a combo he is in"))),
        ),
        q("First action of the fight?", ("yes", roll(p("A30")))),
        q("Phase 1, his HP at 70% or less?", ("yes", roll(p("A12", also="starts phase 2")))),
        q("Phase 2, his HP at 40% or less?", ("yes", roll(p("A16", also="starts phase 3")))),
        q(
            "You behind him (90°)?",
            ("5 m+", roll(p("A34"))),
            (
                "under 5 m",
                roll(
                    w("A3", 40, also="30 in phase 3"),
                    w("A1", 30),
                    w("A23", 30, "phase 2 or 3"),
                    w("A2", 20, also="10 in phase 3"),
                    w("A24", 10, "phase 2 or 3"),
                    w("A34", 10, also="30 in phase 3"),
                ),
            ),
        ),
        q(
            "Phase 1, distance?",
            ("8 m+", R("A9:30 A14:30 A5:20 A18:20 A33:20")),
            ("5–8 m", R("A5:30 A17:30 A18:20 A33:20 A3:10 A8:10")),
            ("3–5 m", R("A1:30 A3:20 A4:20 A30:20 A10:10 A17:10")),
            ("under 3 m", R("A1:20 A2:20 A10:20 A13:20 A30:20 A3:10 A4:10")),
        ),
        q(
            "Phase 2, distance?",
            ("8 m+", R("A5:20 A9:20 A14:20 A18:20 A23:20 A33:20", air())),
            ("5–8 m", R("A5:30 A17:30 A18:20 A23:20 A33:20 A3:10 A8:10", air())),
            ("3–5 m", R("A1:30 A3:20 A4:20 A13:20 A23:20 A24:20 A30:20 A10:10 A17:10", air())),
            ("under 3 m", R("A1:20 A2:20 A10:20 A13:20 A23:20 A24:20 A30:20 A3:10 A4:10", air())),
        ),
        q(
            "Phase 3, distance?",
            ("8 m+", R("A12:20 A16:20 A18:20 A23:20 A5:10 A9:10 A14:10", air())),
            ("3–8 m", R("A5:20 A12:20 A13:20 A16:20 A23:20 A24:20 A1:15 A2:10 A3:10 A8:10 A15:10 A18:10", air())),
            ("under 3 m", R("A1:20 A3:20 A24:20 A2:10 A4:10 A8:10 A10:10 A12:10 A13:10 A15:10", air())),
        ),
    ],
}
hammer = fu(
    "A hammer attack reaches its follow-up point",
    q(
        "After a first swing (a3000, a3011)",
        ("3–10 m, phase 1", roll(p("a3003"))),
        ("3–10 m, phase 2 or 3", roll(p("a3003", 50), p("a20001", 31), p("a20006", 19))),
        ("≤ 3 m, phase 1 or 2", roll(p("a3001", 70), p("a3003", 30))),
        ("≤ 3 m, phase 3", roll(p("a3001", 40), p("a20001", 25), p("a20006", 20), p("a3003", 15))),
    ),
    q(
        "After a second swing (a3001, a20003)*",
        ("3–10 m", roll(p("a3002", 70), p("a3026", 30))),
        ("≤ 3 m", roll(p("a3002", 70), p("a3016", 30))),
    ),
    q("After a slam (a3002, a20004)*", ("≤ 7 m", roll(p("a3003", 50, also="otherwise he picks a new action")))),
    q(
        "After the quick swing (a3004)",
        ("4–10 m", roll(p("a3006", 60), p("a3005", 40))),
        ("≤ 4 m", roll(p("a3005", 70), p("a3006", 30))),
    ),
    q(
        "After the heavy swing (a3007) or the ground of light, right (a3028)",
        ("3–10 m", roll(p("a3021", 60), p("a3024", 40))),
        ("≤ 3 m", roll(p("a3008", 70), p("a3024", 30))),
    ),
    q("After a big slam (a3009, a3021, a3029, a3032)*", ("≤ 7 m", roll(p("a3010", 70), p("a3003", 30)))),
    q(
        "1 s into a leaping slam (a3021): you within 8 m?",
        ("yes", roll(p("a3032"))),
        ("no", {"note": "The leap goes the whole way"}),
    ),
    q(
        "After a stomp (a3016)*",
        ("3–10 m, phase 1", roll(p("a3021"))),
        ("3–10 m, phase 2 or 3", roll(p("a3021", 74), p("a20001", 26))),
        ("≤ 3 m, phase 1", roll(p("a3009", 50), p("a3026", 50))),
        ("≤ 3 m, phase 2 or 3", roll(p("a3009", 40), p("a3026", 34), p("a20001", 26))),
    ),
    q("After a fast strike (a3026)*", ("≤ 5 m", roll(p("a3001", 60), p("a3014", 40)))),
)
holy = fu(
    "A spear, warp or grab reaches its follow-up point",
    q(
        "After a spear throw (a3015)*",
        ("15 m+", roll(p("a3035"))),
        ("3–15 m, phase 1", roll(p("a3021"))),
        ("3–15 m, phase 2 or 3", roll(p("a3035", 40), p("a20001", 31), p("a3021", 29))),
    ),
    q(
        "After the second spear throw (a3035), phase 3",
        ("≤ 5 m", roll(p("a3036", 70), p("a20001", 30))),
        ("farther", roll(p("a20001"))),
    ),
    q(
        "After small spears (a3020, a3024)",
        ("5 m+", roll(p("a3015", 60), p("a3025", 40))),
        ("under 5 m", roll(p("a3014", 50), p("a3026", 50))),
    ),
    q(
        "After more small spears (a3025)",
        ("5 m+, phase 1", roll(p("a3021"))),
        (
            "5 m+, phase 2 or 3",
            roll(
                p("a20001", 30),
                p("a3021", 20),
                p("a3018", 10),
                p("a3027", 10),
                p("a3028", 10),
                p("a3029", 10),
                p("a3030", 10),
            ),
        ),
        ("under 5 m", roll(p("a3021", 50), p("a3026", 50))),
    ),
    q("After the flying spears (a3027)", ("3 m+", roll(p("a20001")))),
    q("After the spear throw to his right (a3030)", ("3 m+", roll(p("a3021")))),
    q(
        "After a planted spear (a3022, a3034, a3036, a20005) or the follow-up swing (a3005), phase 3",
        ("any distance", roll(p("a20001", 80, also="otherwise he picks a new action"))),
    ),
    q(
        "After a warp in (a20001)",
        ("≤ 5 m", roll(p("a20003", 40), p("a20004", 30), p("a20005", 30))),
        ("farther", {"note": "He picks a new action"}),
    ),
    q(
        "After a warp away (a20006)",
        ("5 m+", roll(p("a3015", 40), p("a3021", 40), p("a3025", 20))),
        ("under 5 m", roll(p("a3014", 50), p("a3026", 50))),
    ),
    q("As a grab ends (a3014, a3017)", ("≤ 5 m", roll(p("a3016", 40, also="otherwise he picks a new action")))),
)
react = fu(
    "Something happens to him or to you",
    q(
        "You parry him, 1st or 2nd time?",
        ("yes", roll(p("a3033", 41), p("a3034", 40, also="19%: neither, he picks a new action"))),
    ),
    q("You shoot or cast from 3.5 m or farther?", ("80% of the time", roll(p("A31")))),
    q(
        "He blocks your attack (only during A31)",
        ("≤ 8 m", roll(p("a3017", 70), p("a3025", 30))),
        ("farther", roll(p("a3015", 60), p("a3025", 40))),
    ),
    q(
        "Your guard breaks during the ground wave slam (a3010), you within 4 m?",
        ("yes", roll(p("a3022", only="15 s since the last one"))),
    ),
)
save(
    "c2190",
    {
        "boss": "Radagon of the Golden Order",
        "chr": "c2190",
        "scripts": {"": "c2190/219000"},
        "tags": {"p2": "Phase 2+"},
        "acts": acts,
        "charts": {"choice": choice, "hammer": hammer, "holy": holy, "react": react},
    },
)
