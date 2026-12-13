from bossai.charts import act, fu, p, q, roll, save, w

M = 3.8318235874176025 * 1.95
D = lambda x: f"{round(x * M)}"
L = f" In phase 2 pillars of light follow the blade ({D(100)} holy each)."
L1 = f" In phase 2 a burst of light follows ({D(100)} holy)."
CL = f"{D(50)} holy"
acts = {
    "A1": act(
        "Opening cuts",
        "a3000 → a3001 / a3003",
        f"Comes to 4 m. {D(280)} damage, then within 6 m the second cut (a3001, 60%) or the double cut (a3003, 40%).{L}",
        "12 s",
    ),
    "A2": act("Leaping cut", "a3004 → follow-up", f"Comes to 4.5 m. {D(260)} damage.{L1}", "12 s"),
    "A3": act("Two wide cuts", "a3007 → a3008", f"Comes to 5 m. {D(250)} damage each.{L}", "8 s"),
    "A4": act(
        "Ground slam",
        "a3009 → a3004 → a3005 → a3006",
        f"Comes to 5 m. The slam only hits with its shockwave: {D(180)} damage, {D(180 + 80)} in phase 2.",
        "15 s",
    ),
    "A5": act(
        "Charging strikes",
        "a3010 → a3011",
        f"Comes to 20 m, then covers 20 m. {D(320)} damage twice, and a shockwave ({D(180)}).{L1}",
        "15 s",
    ),
    "A6": act(
        "Gravity shot",
        "a3012 → follow-up",
        f"Comes to 30 m. One big projectile ({D(170)} magic) and five small ones ({D(30)} each).",
        "15 s",
    ),
    "A7": act(
        "Lift and slam",
        "a3013",
        f"Comes to 3 m. {D(200)}, then a second later {D(300)} and {D(350)} at almost the same moment.{L1}",
        "20 s",
    ),
    "A8": act("Two heavy cuts", "a3005 → follow-up", f"{D(210)} damage each.{L}", "10 s"),
    "A9": act(
        "Ignite the ground",
        "a3014",
        f"Both blades at once ({D(200)} each), and 1 s later both again with a burst of fire ({D(220)} fire).",
        "12 s",
    ),
    "A10": act(
        "Long dive",
        "a3015",
        f"He leaps 1 s in and crosses 25 m. {D(440)} damage, half of it magic, and a shockwave ({D(220)} magic).",
        "30 s",
    ),
    "A11": act("Backing cut", "a3018", f"{D(170)} damage, then he slides 3 m back.{L}", "20 s"),
    "A12": act(
        "Light rush",
        "a3025",
        f"Clones of light rush past first, {D(200)} damage each, then he crosses 20 m himself ({D(200)}) and leaves six pillars of light ({D(100)} holy each).",
        "30 s",
        ["p2"],
    ),
    "A13": act(
        "Gravity pull and boulders",
        "a3017 → a3028",
        f"A stab ({D(120)}), a blast around him ({D(260)}), and 3 s later eight boulders ({D(280)} each, half of it magic). In phase 2 a3028 always follows.",
        "50 s, hard",
    ),
    "A14": act("Light explosion", "a3026", f"{D(350)} holy damage close to him, {D(100)} farther out.", "70 s", ["p2"]),
    "A15": act(
        "Light blade, first hand",
        "a3022 → follow-up",
        f"Throws a blade of light. {D(200)} holy damage.",
        "12 s",
        ["p2"],
    ),
    "A16": act(
        "Light blade, second hand",
        "a3023 → follow-up",
        f"Throws a blade of light. {D(200)} holy damage.",
        "20 s",
        ["p2"],
    ),
    "A17": act(
        "Miquella's embrace",
        "a3020",
        f"He flies 12 m and grabs. The grab itself does {D(1)} damage, but it leaves a mark on you. Grabbed again with the mark on, you are charmed and die.",
        "20 s; not within 40 s of the last one",
        ["p2", "grab"],
    ),
    "A18": act(
        "Clones, then him, 2.5 s",
        "a3031 → follow-up",
        f"Four clones rush through one after another ({CL} each), then he crosses 50 m ({D(220)}).{L1}",
        "12 s",
        ["p2"],
    ),
    "A19": act(
        "Clones, then him, 1.9 s",
        "a3032",
        f"Three clones at almost the same moment ({CL} each), then he crosses 48 m ({D(200)}).{L}",
        "12 s",
        ["p2"],
    ),
    "A20": act(
        "Flying combo",
        "a3033 / a3034 → a3035 → a3036",
        f"Dives in (a3034, 25 m, when you are 7 m or farther; a3033, 7 m, when closer), then five more hits ({D(170)} each), and lands with {D(550)} and bursts of light ({D(250)} and {D(300)} holy).",
        "120 s",
        ["p2", "hp"],
    ),
    "A21": act(
        "Meteor",
        "a3021 → a3024",
        f"He flies off for 6 s, then falls where you stand: {D(800)} damage, with explosions of {D(500)} and {D(360)} holy. Four clones fall around him ({D(600)} and {D(280)} holy each).",
        "150 s",
        ["p2", "low"],
    ),
    "A30": act("Charmed", "a20012", "The end of the fight: no attack.", mv=1),
    "A40": act("Walk up", "walk", "Walks toward you for 1–2 s.", mv=1),
    "A43": act("Turn around", "turn", "Turns to face you, for up to 2 s.", mv=1),
    "A44": act(
        "Side step",
        "a6002 / a6003 → follow-up",
        "11 m forward and to the side, past you: to his left when you are on his right, and the other way around.",
        "10 s",
        mv=1,
    ),
    "a3000": act("Opening cut", "a3000", f"{D(280)} damage.{L}"),
    "a3001": act("Second cut", "a3001", f"{D(280)} damage.{L}"),
    "a3002": act("Four-hit spin", "a3002", f"Both blades twice: four hits, {D(180)} each, over 9 m.{L}"),
    "a3003": act("Double cut", "a3003", f"{D(180)} and {D(230)} damage.{L}"),
    "a3004": act("Leaping cut", "a3004", f"{D(260)} damage.{L1}"),
    "a3005": act("Two heavy cuts", "a3005", f"{D(210)} damage each.{L}"),
    "a3006": act(
        "Slam and earthquake",
        "a3006",
        f"Two slams, {D(340)} each, with a shockwave of {D(170)} each. In phase 2 the second sets off {D(250)} holy damage instead.",
    ),
    "a3007": act("Two wide cuts", "a3007", f"{D(250)} damage each.{L}"),
    "a3008": act("Crossing slam", "a3008", f"{D(340)} damage, and a shockwave ({D(220)}).{L}"),
    "a3009": act("Ground slam", "a3009", f"Shockwave: {D(180)} damage, {D(180 + 80)} in phase 2."),
    "a3010": act("Charging strikes", "a3010", f"{D(320)} damage twice, and a shockwave ({D(180)})."),
    "a3011": act("Leap and slam", "a3011", f"Leaps 10 m. {D(320)} damage, and a shockwave ({D(180)}).{L1}"),
    "a3012": act("Gravity shot", "a3012", f"{D(170)} magic damage, and five small ones ({D(30)} each)."),
    "a3013": act("Lift and slam", "a3013", f"{D(200)}, then {D(300)} and {D(350)} damage."),
    "a3014": act(
        "Ignite the ground", "a3014", f"Both blades twice, {D(200)} a hit, the second time with fire ({D(220)})."
    ),
    "a3015": act("Long dive", "a3015", f"{D(440)} damage, half of it magic, and a shockwave ({D(220)} magic)."),
    "a3016": act(
        "Gravity stab",
        "a3016",
        f"{D(410)} damage, a quarter of it magic, then three bursts from the ground ({D(80)} magic each). In phase 2 a3030 follows if you are within 10 m.",
    ),
    "a3019": act("Two crossing cuts", "a3019", f"{D(180)} damage each, over 8 m.{L}"),
    "a3020": act("Miquella's embrace", "a3020", "A grab. The second one that catches you kills.", t=["p2", "grab"]),
    "a3022": act("Light blade, first hand", "a3022", f"{D(200)} holy damage.", t=["p2"]),
    "a3023": act("Light blade, second hand", "a3023", f"{D(200)} holy damage.", t=["p2"]),
    "a3028": act(
        "Clones, then an earthquake",
        "a3028",
        f"Four clones ({CL} each), then he crosses 47 m into two slams ({D(340)} each) with shockwaves ({D(170)} each) and bursts of light.",
        t=["p2"],
    ),
    "a3030": act(
        "Clones, then a gravity stab",
        "a3030",
        f"Four clones ({CL} each), then he crosses 49 m into a stab ({D(410)}) with three bursts ({D(80)} magic each).",
        t=["p2"],
    ),
    "a3031": act(
        "Clones, then him, 2.5 s",
        "a3031 → follow-up",
        f"Four clones ({CL} each), then he crosses 50 m ({D(220)}).",
        t=["p2"],
    ),
    "a3032": act(
        "Clones, then him, 1.9 s", "a3032", f"Three clones ({CL} each), then he crosses 48 m ({D(200)}).", t=["p2"]
    ),
    "walk": act("Walk up", "walk", "Walks toward you for 0.8–2 s, until you are within 10 m.", mv=1),
}


def R(s, *extra):
    return roll(*[w(x.split(":")[0], int(x.split(":")[1])) for x in s.split()], *extra)


HP50 = "HP below 50%, not used in the last 120 s"
A20 = lambda n: w("A20", n, HP50)
A17 = lambda n: w("A17", n, "he has used it before, 40 s ago or more")
choice = {
    "start": "He picks a new action",
    "ladder": [
        q("You are charmed (grabbed twice by A17)?", ("yes", roll(p("A30")))),
        q("Phase 2, HP 25% or less, a3021 not used in the last 150 s?", ("yes", roll(p("A21", also="nearly always*")))),
        q(
            "You are in the quarter behind him?",
            ("within 4 m", R("A44:20 A1:10 A2:10 A4:10 A11:10 A13:10")),
            ("farther", roll(p("A43"))),
        ),
        q(
            "Phase 2, you 4.5 m or farther, a3026 not used in the last 70 s?",
            ("yes", roll(p("A14", also="nearly always*"))),
        ),
        q(
            "HP below 50%, you 12 m or farther, no flying combo in the last 120 s?",
            ("yes", roll(p("A20", also="nearly always*"))),
        ),
        q(
            "Phase 1, distance?",
            ("18 m+", R("A10:60 A5:20 A6:20 A40:20")),
            ("12–18 m", R("A10:40 A5:30 A6:20 A40:20")),
            ("8.5–12 m", R("A2:40 A1:20 A6:20 A8:20")),
            ("4.5–8.5 m", R("A2:40 A1:20 A3:20 A4:20 A6:20 A8:20 A13:20")),
            ("under 4.5 m", R("A1:30 A2:30 A11:30 A3:20 A4:20 A9:20 A13:20 A7:10 A44:10")),
        ),
        q(
            "Phase 2, distance?",
            ("18 m+", R("A10:60 A15:50 A16:50 A18:30 A19:30 A5:20 A6:20 A40:20", A17(50))),
            ("12–18 m", R("A15:50 A16:50 A10:40 A18:40 A19:40 A5:30 A6:20 A40:20", A17(50))),
            ("8.5–12 m", R("A2:40 A15:40 A16:40 A18:40 A19:40 A1:20 A6:20 A8:20", A17(30), A20(30))),
            ("4.5–8.5 m", R("A2:40 A12:30 A1:20 A3:20 A4:20 A6:20 A8:20 A13:20 A16:20", A17(30), A20(30))),
            (
                "under 4.5 m",
                R(
                    "A1:30 A2:30 A11:30 A3:20 A4:20 A9:20 A12:20 A13:20 A7:10 A44:10",
                    w("A17", 70, "not in the last 40 s"),
                    A20(20),
                ),
            ),
        ),
    ],
}
NEW = "otherwise he picks a new action"
slash = fu(
    "A cut or a slam reaches its follow-up point",
    q(
        "After the second cut (a3001) or two heavy cuts (A8)",
        ("under 8 m", roll(p("a3002", 60), p("a3002", 40, also="then the double cut (a3003) too"))),
    ),
    q(
        "After the leaping cut (A2)",
        ("under 8 m", roll(p("a3019", 60), p("a3005", 40, also="then slam and earthquake (a3006) too"))),
    ),
    q("After two wide cuts (A3)", ("under 12 m", roll(p("a3008")))),
    q(
        "After the ground slam (A4)",
        ("under 10 m", roll(p("a3004", also="then a3005 and a3006 too, while you stay within 10 m"))),
    ),
    q("After the charging strikes (A5)", ("under 12 m", roll(p("a3011", 40, also=NEW)))),
    q(
        "The second half of a pair",
        ("a3002 with a3003, under 6 m", roll(p("a3003"))),
        ("a3005 with a3006, under 10 m", roll(p("a3006"))),
    ),
)
other = fu(
    "Another move reaches its follow-up point",
    q(
        "After a side step to his left (a6002)",
        ("under 6 m, phase 1", roll(p("a3007", 60), p("a3009", 40))),
        ("6 m+, phase 1", roll(p("a3011", 70), p("a3012", 30))),
        ("under 4 m, phase 2", roll(p("a3007", 60), p("a3009", 40))),
        ("4–8 m, phase 2", roll(p("a3011"))),
        ("8 m+, phase 2", roll(p("a3022", 70), p("a3032", 30))),
    ),
    q(
        "After a side step to his right (a6003)",
        ("under 6 m", roll(p("a3000", also="then the second cut (a3001) and its follow-up"))),
        ("6 m+, phase 1", roll(p("a3011", 70), p("a3012", 30))),
        ("6 m+, phase 2", roll(p("a3031"))),
    ),
    q(
        "After the gravity shot (a3012)",
        ("under 6 m", roll(p("a3016", 80, also="then a3030 in phase 2, within 10 m"), p("a3013", 20))),
    ),
    q("After gravity pull and boulders (A13)", ("phase 2, any distance", roll(p("a3028")))),
    q(
        "After a light blade with the first hand (a3022)",
        ("under 8 m", roll(p("a3000", also="then the double cut (a3003) too"))),
        ("8 m+", roll(p("a3032", 70), p("a3031", 30))),
    ),
    q(
        "After a light blade with the second hand (a3023)",
        ("under 13 m", roll(p("a3020", 70), p("a3004", 15, also="then a3019"), p("a3007", 15, also="then a3008"))),
    ),
    q(
        "The second half of a pair, under 10 m",
        ("a3016 in phase 2", roll(p("a3030"))),
        ("a3000 after a side step", roll(p("a3001"))),
    ),
    q(
        "After clones, then him (a3031)",
        ("under 8 m", roll(p("a3019", 60), p("a3005", 40, also="then slam and earthquake (a3006) too"))),
    ),
)
react = fu(
    "Something happens",
    q(
        "You parry him",
        (
            "his first-parry stagger (a20000), phase 1",
            roll(p("a3000", 60, also="then the double cut (a3003) too"), p("a3009", 40)),
        ),
        (
            "a20000, phase 2",
            roll(p("a3009", 40), p("a3000", 30, also="then the double cut (a3003) too"), p("a3020", 30)),
        ),
        ("the second stagger (a20001), phase 1", roll(p("a3014", 60), p("a3013", 40))),
        ("a20001, phase 2", roll(p("a3013", 40), p("a3014", 30), p("a3020", 30))),
    ),
    q(
        "You shoot or cast",
        ("under 8 m", roll(p("a3009", 30, also="70%: no reaction"))),
        ("8–15 m, phase 1", roll(p("walk", 70), p("a3010", 18), p("a3012", 12))),
        ("8–15 m, phase 2", roll(p("walk", 70), p("a3022", 7.5), p("a3023", 7.5), p("a3031", 7.5), p("a3032", 7.5))),
        ("15 m+, phase 1", roll(p("a3012", 42), p("walk", 30), p("a3015", 28))),
        ("15 m+, phase 2", roll(p("walk", 30), p("a3022", 17.5), p("a3023", 17.5), p("a3031", 17.5), p("a3032", 17.5))),
    ),
)
save(
    "c5220",
    {
        "boss": "Promised Consort Radahn",
        "chr": "c5220",
        "scripts": {"": "c5220/522000"},
        "tags": {"hp": "HP < 50%", "low": "HP ≤ 25%"},
        "acts": acts,
        "charts": {"choice": choice, "slash": slash, "other": other, "react": react},
    },
)
