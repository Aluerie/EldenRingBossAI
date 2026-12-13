from bossai.charts import act, fu, p, q, roll, save, w

M = 3.7956
D = lambda x: f"{round(x * M):,}".replace(",", "")
BF = f" In phase 2 rot butterflies burst with it ({D(180)} holy)."
H = lambda p: f" Heals her {p}% per hit."
SL = f"{D(140)} damage each."
acts = {
    "A1": act("Slash", "a3000 → follow-up", f"Comes to 4.5 m. {D(240)} damage."),
    "A2": act("Quick slash", "a3024 → follow-up", f"Comes to 3 m. {D(200)} damage."),
    "A3": act(
        "Heavy double slash",
        "a3011 → a3012",
        f"Comes to 3 m. She waits 2.4 s, then {D(320)} and {D(360)} damage. The second slash comes if you are within 24 m. Heals her 3.2% per hit.",
        "12 s, hard",
    ),
    "A4": act("Dashing slash", "a3008 → follow-up", f"Goes to 7 m, then dashes 12 m. {D(200)} damage.", "8 s, hard"),
    "A7": act(
        "Circle step, left",
        "a3025 → a3028",
        f"Comes to 3 m, then steps 7 m around you to her left, and slashes if you are within 6.3 m. {D(200)} damage.",
        "6 s, hard",
    ),
    "A8": act(
        "Circle step, right",
        "a3026 → a3029",
        f"Comes to 3 m, then steps 9 m around you to her right, and slashes if you are within 6.3 m. {D(200)} damage.",
        "6 s, hard",
    ),
    "A9": act("Four-slash dash", "a3030", f"Comes to 5.3 m, then four slashes over 13 m, {SL}", "6 s, hard"),
    "A10": act(
        "Thrust",
        "a3016",
        f"Runs to 2.4 m. {D(320)} damage.{BF} 49% of the time she breaks off before the hit and dashes in with a3031 instead, if you are 3.4–8.3 m away.",
        "6 s, hard",
        ["p2"],
    ),
    "A11": act(
        "Broken-off thrust",
        "a3016 → a3031 → follow-up",
        f"Comes to 5 m. Starts the thrust, but always cuts it short before it hits and dashes 7 m into a slash. {D(200)} damage.",
        "6 s, hard",
        ["p2"],
    ),
    "A12": act(
        "Flying thrusts",
        "a3017 → a3032",
        f"Runs to 18.5 m. A leap of 16 m ({D(260)}), then a thrust ({D(420)}). 5 m or farther after the first hit, the thrust becomes a 16 m dash.",
        "10 s, hard",
        ["p2"],
    ),
    "A13": act(
        "Clones",
        "a3037",
        f"Four clones attack one after another ({D(260)} and {D(420)} damage each), then she charges herself ({D(420)}). The big hits heal her 10.6% each.",
        "36 s, hard",
        ["p2"],
    ),
    "A14": act(
        "Scarlet Aeonia",
        "a3019",
        f"She rises, dives 18 m ({D(400)} damage), and 1.5 s later the flower blooms ({D(480)}) and rots the ground. Inside the flower she takes 30% less damage.",
        "36 s, hard",
        ["p2"],
    ),
    "A15": act(
        "Grab",
        "a3022 → follow-up",
        f"Comes to 3 m, then lunges 9 m. {D(50)} damage and, if it catches you, {D(610)} and 10.6% of her HP back.",
        "24 s, hard",
        ["grab"],
    ),
    "A16": act(
        "Flurry of slashes",
        "a3038",
        f"Comes to 9.6 m. She hangs in the air for 2 s, then four rushes over about 50 m: ten slashes, {D(140)} each, most with a second hit in a wider area ({D(100)} each).",
        "28 s, hard",
        ["hp"],
    ),
    "A22": act(
        "Strafe",
        "walk",
        "Circles you for 2–3 s. Ends early if you come within 3 m; 8 m when she started farther away than 8.5 m.",
        mv=1,
    ),
    "A23": act(
        "Step in",
        "a6000 → kick / step",
        "One quick step of 7.5 m. With you in front of her within 4.2 m it turns into a kick at once.",
        "5 s, hard",
        mv=1,
    ),
    "a3001": act("Second slash", "a3001 → follow-up", f"{D(230)} damage."),
    "a3002": act("Turning slash", "a3002 → follow-up", f"{D(220)} damage."),
    "a3003": act("Third slash", "a3003 → follow-up", f"{D(220)} damage."),
    "a3004": act("Slash and thrust", "a3004", f"{D(200)} and {D(320)} damage.{BF}"),
    "a3005": act("Delayed slash", "a3005 → follow-up", f"Comes a full second later than a3001. {D(240)} damage."),
    "a3006": act("Long leap", "a3006", f"She crouches for 2 s, then crosses 24 m: {D(290)} and {D(360)} damage.{BF}"),
    "a3008": act("Dashing slash", "a3008 → follow-up", f"Dashes 12 m. {D(200)} damage."),
    "a3009": act("Late slash", "a3009 → follow-up", f"{D(240)} damage. Goes on like the first slash (a3000)."),
    "a3013": act("Lunge", "a3013", f"A charged thrust, 11 m. {D(400)} damage, heals her 6.4%."),
    "a3014": act("Lunge", "a3014 → follow-up", f"A charged thrust, 11 m. {D(400)} damage, heals her 6.4%."),
    "a3015": act("Leap back", "a3015 → follow-up", "Jumps 10.5 m back. No attack.", mv=1),
    "a3016": act("Thrust", "a3016", f"{D(320)} damage.{BF}", t=["p2"]),
    "a3017": act("Flying thrusts", "a3017 → a3032", f"A leap of 16 m ({D(260)}), then a thrust ({D(420)}).", t=["p2"]),
    "a3019": act("Scarlet Aeonia", "a3019", f"The dive deals {D(400)}, the bloom {D(480)}.", t=["p2"]),
    "a3020": act(
        "Kick",
        "a3020 → follow-up",
        f"{D(140)} damage, but more than ten times the stamina damage of a slash to a guard.",
    ),
    "a3021": act("Kick out of a stagger", "a3021", f"{D(140)} damage. Covers 7 m.", t=["p2"]),
    "a3022": act(
        "Grab", "a3022 → follow-up", f"Lunges 9 m. {D(50)} damage and, if it catches you, {D(610)}.", t=["grab"]
    ),
    "a3024": act("Quick slash", "a3024 → follow-up", f"{D(200)} damage."),
    "a3025": act("Circle step, left", "a3025 → a3028", f"Steps around you, then {D(200)} damage."),
    "a3026": act("Circle step, right", "a3026 → a3029", f"Steps around you, then {D(200)} damage."),
    "a3027": act("Slash and leap back", "a3027", f"{D(200)} damage while she jumps 6 m back."),
    "a3030": act("Four-slash dash", "a3030 → follow-up", f"Four slashes over 13 m, {SL}"),
    "a3031": act("Dash out of the thrust", "a3031 → follow-up", f"{D(200)} damage.", t=["p2"]),
    "a3032": act("Dashing thrust", "a3032", f"16 m in half a second. {D(420)} damage, heals her 10.6%.", t=["p2"]),
    "a3033": act(
        "Delayed four-slash dash",
        "a3033",
        f"Three slashes like a3030, then a late fourth. {D(140)} each, the last {D(280)}.",
    ),
    "a3034": act("Four slashes", "a3034 → follow-up", f"Over 8 m, {SL}", t=["p2"]),
    "a3036": act("Slash and step back", "a3036 → follow-up", f"{D(230)} damage, and she ends 1.5 m farther back."),
    "a3037": act(
        "Clones", "a3037", f"Four clones ({D(260)} and {D(420)} damage each), then her own charge ({D(420)}).", t=["p2"]
    ),
    "a3038": act(
        "Flurry of slashes",
        "a3038",
        f"Ten slashes, {D(140)} each, most with a second hit in a wider area ({D(100)} each).",
    ),
    "a3039": act(
        "Short hop back",
        "a3039 → counter",
        "Hops 3.4 m back and can attack again half a second in. Her HP can't end the phase during the hop.",
        mv=1,
    ),
    "a6000": act("Step in", "a6000 → kick / step", "One quick step of 7.5 m.", mv=1),
    "a6002": act("Side step, left", "a6002 → follow-up", "7.7 m to her left.", mv=1),
    "a6003": act("Side step, right", "a6003 → follow-up", "7.7 m to her right.", mv=1),
}


def R(s, *extra):
    return roll(*[w(x.split(":")[0], int(x.split(":")[1])) for x in s.split()], *extra)


BH = "you aren't behind her"
F1 = lambda n: w("A16", n, "first use: only at 72% HP or less, at ×20 weight")
A13 = lambda n: w("A13", n, "first use: only at 64% HP or less, at ×20 weight")
A14 = lambda n: w("A14", n, "first use: only at 42% HP or less, at ×20 weight")
S = lambda n: w("A22", n, also="×2 for 20 s after an a3027")
choice = {
    "start": "She picks a new action",
    "ladder": [
        q("You knocked down or held, within 5 m?", ("yes", roll(w("A3", 50), w("A15", 50)))),
        q(
            "Phase 1, distance?",
            ("20 m+", R("A4:30 A1:20 A3:15")),
            ("11–20 m", R("A4:20 A3:15 A1:10 A2:10", S(40))),
            ("5.4–11 m", R("A4:20 A23:20 A3:15 A1:8 A2:8", S(50), F1(15))),
            ("2.6–5.4 m", R("A1:20 A3:20 A2:10 A9:10 A15:10", w("A7", 30, BH), w("A8", 30, BH), S(20), F1(15))),
            ("under 2.6 m", R("A2:30 A1:10 A15:5", w("A7", 40, BH), w("A8", 40, BH), F1(5))),
        ),
        q(
            "Phase 2, distance?",
            ("20 m+", R("A12:40 A4:30")),
            ("9.5–20 m", R("A4:30 A12:20 A23:20 A3:15 A1:10 A2:10", A13(10), A14(5), F1(5))),
            ("5.4–9.5 m", R("A4:30 A23:20 A3:15 A1:10 A2:10", A14(20), A13(10), F1(10))),
            (
                "2.6–5.4 m",
                R(
                    "A3:20 A23:20 A1:15 A2:15 A9:10 A11:10 A15:10",
                    w("A7", 30, BH),
                    w("A8", 30, BH),
                    S(10),
                    F1(15),
                    A14(10),
                ),
            ),
            ("under 2.6 m", R("A2:20 A1:10 A10:10 A15:10", w("A7", 40, BH), w("A8", 40, BH), F1(10), A14(5))),
        ),
    ],
}
G53 = "53% if you are guarding"
L5 = "not in the last 5 s"
C12 = "12 s since a flying or dashing thrust"
P2J = lambda n: p("a3037", n, C12)
sc = lambda n=25: (p("a3025", n, L5), p("a3026", n, L5))
slash = fu(
    "A slash reaches its follow-up point",
    q(
        "After a first slash (a3000, a3009)",
        ("under 2 m, phase 1", roll(p("a3001", 40), p("a3005", 34), p("a3027", 26, "20 s since the last one"))),
        ("under 2 m, phase 2", roll(p("a3001", 53), p("a3005", 34), p("a3027", 13, "20 s since the last one"))),
        ("2–3 m", roll(p("a3001", 66), p("a3005", 34))),
        ("3–10 m", roll(p("a3001"))),
    ),
    q(
        "After the quick slash (a3024) or the delayed slash (a3005)",
        ("under 2 m, phase 1", roll(p("a3001", 61), p("a3027", 39, "20 s since the last one"))),
        ("under 2 m, phase 2", roll(p("a3001", 81), p("a3027", 19, "20 s since the last one"))),
        ("2–10 m", roll(p("a3001"))),
    ),
    q(
        "After the second slash (a3001)",
        (
            "under 2.4 m",
            roll(*sc(24), p("a3002", 20), p("a3036", 16), p("a3022", 8), p("a3004", 4), p("a3020", 4, also=G53)),
        ),
        (
            "2.4–4.8 m",
            roll(
                *sc(25),
                p("a3002", 20),
                p("a3004", 8),
                p("a3020", 8, also="32% if you are guarding"),
                p("a3030", 5),
                p("a3036", 4),
                p("a3033", 3),
            ),
        ),
        ("4.8–8.6 m, phase 1", roll(p("a3033", 38), p("a6000", 38), p("a3030", 25))),
        ("4.8–8.6 m, phase 2", roll(p("a3030", 43), p("a6000", 43), p("a3033", 14))),
        ("8.6–12 m, phase 1", roll(p("a6000", 35), p("a3006", 15, also="otherwise she picks a new action"))),
        ("8.6–12 m, phase 2", roll(P2J(40), p("a6000", 30), p("a3006", 10))),
        ("12–17.5 m", roll(p("a3037", 40, "phase 2, " + C12), p("a3006", 20, also="otherwise she picks a new action"))),
    ),
    q(
        "After the turning slash (a3002)",
        (
            "under 2.8 m",
            roll(p("a3003", 50), p("a3027", 25, "20 s since the last one", also="25%: nothing, the script fails*")),
        ),
        ("2.8–5.5 m", roll(p("a3003"))),
        ("5.5–10 m", {"note": "Nothing: the script fails*"}),
    ),
    q(
        "After the third slash (a3003) or four slashes (a3030, a3034)",
        (
            "under 3.4 m",
            roll(
                p("a3025", 31, L5),
                p("a3026", 25, L5),
                p("a3004", 25),
                p("a3036", 12, also="a kick (a3020) joins at 33% if you are guarding"),
                p("a3022", 6),
            ),
        ),
        (
            "3.4–5.2 m",
            roll(p("a3025", 20, L5), p("a3026", 20, L5), p("a3004", 20), p("a3014", 20), p("a3033", 12), p("a3030", 8)),
        ),
        ("5.2–7 m", roll(p("a3014", 45), p("a6000", 36), p("a3004", 18))),
        ("7–12 m", roll(p("a3030", 33), p("a6000", 33), p("a3006", 17), p("a3033", 17))),
        (
            "12–17.5 m",
            roll(
                p("a3037", 40, "phase 2, " + C12),
                p("a3006", 16, also="20% in phase 2; otherwise she picks a new action"),
            ),
        ),
    ),
    q(
        "After the dashing slash (a3008)",
        ("under 2 m", roll(p("a3024", 42), p("a3002", 26), p("a3036", 21), p("a3009", 10))),
        ("2–5 m", roll(p("a3024", 56), p("a3002", 33), p("a3009", 11))),
    ),
    q(
        "After a slash with a step back (a3036)",
        ("under 2.4 m", roll(*sc(29), p("a3002", 24), p("a3022", 10), p("a3004", 5), p("a3020", 5, also=G53))),
        (
            "2.4–4.8 m",
            roll(*sc(24), p("a3002", 19), p("a3004", 8), p("a3014", 8), p("a3020", 8), p("a3030", 5), p("a3033", 3)),
        ),
        ("4.8–9.6 m", roll(p("a3030", 56), p("a3014", 33), p("a3033", 11))),
        ("9.6–12 m, phase 1", roll(p("a6000", 62), p("a3006", 38))),
        ("9.6–12 m, phase 2", roll(P2J(50), p("a6000", 38), p("a3006", 12))),
        ("12–17.5 m", roll(p("a3037", 40, "phase 2, " + C12), p("a3006", 20, also="otherwise she picks a new action"))),
    ),
)
other = fu(
    "Another move reaches its follow-up point",
    q(
        "After a circle step and slash, left (a3028)",
        ("under 2.4 m", roll(p("a3002", 38), p("a3036", 38), p("a3004", 12), p("a3022", 12))),
        ("2.4–4.4 m", roll(p("a3002", 70), p("a3004", 30))),
        ("4.4–8.4 m", roll(p("a3014", 40), p("a3030", 30), p("a6000", 20), p("a3033", 10))),
        (
            "8.4–10.4 m, phase 1",
            roll(
                p("a3014", 33), p("a3030", 22), p("a6000", 22), p("a3033", 11, also="otherwise she picks a new action")
            ),
        ),
        ("8.4–10.4 m, phase 2", roll(p("a3037", 31), p("a3014", 23), p("a3030", 15), p("a6000", 15), p("a3033", 8))),
        ("10.4–17.5 m, phase 2", roll(p("a3037", 50, also="otherwise she picks a new action"))),
    ),
    q(
        "After a circle step and slash, right (a3029)",
        ("under 5.4 m", roll(p("a3001", 40), p("a3003", 40), p("a3027", 20))),
    ),
    q(
        "After a kick (a3020): you knocked down?",
        ("yes, under 2.6 m", roll(p("a3022"))),
        ("yes, 2.6–7 m", roll(p("a3022", 67), p("a3014", 33))),
        ("no, under 2.6 m", roll(p("a3036", 40), p("a3002", 30), p("a3004", 30))),
        ("no, 2.6–4.2 m", roll(p("a3002", 60), p("a3004", 40))),
        ("no, 4.2–7 m", roll(p("a3014", 50), p("a6000", 30), p("a3030", 20))),
        ("7–10 m", roll(p("a3014", 40), p("a3006", 30), p("a6000", 10, also="otherwise she picks a new action"))),
    ),
    q(
        "After a grab that misses (a3022), phase 2",
        ("under 2.4 m", roll(p("a3016", 50, also="otherwise she picks a new action"))),
        (
            "2.4–4.8 m",
            roll(p("a3016", 25), p("a3017", 25, also="otherwise she picks a new action; low HP changes this**")),
        ),
        ("4.8–12.8 m", roll(p("a3017", also="low HP changes this**"))),
    ),
    q(
        "During the step in (a6000)",
        ("≤ 4.2 m, in front (60°)", roll(p("a3020"))),
        ("≤ 4.2 m, elsewhere", roll(p("a3020", also="83% in phase 1"))),
        ("4.2–14 m, phase 1", roll(p("a6000", 33, also="25% within 7.5 m; otherwise she picks a new action"))),
        ("4.2–14 m, phase 2", roll(p("a6000", 50, also="otherwise she picks a new action"))),
    ),
    q(
        "After a side step (a6002, a6003), above 72% HP",
        ("4.2–7.5 m", roll(p("a3008", 50), p("a6000", 50))),
        ("7.5–14 m", roll(p("a6000", 80, also="100% in phase 1"), p("a3037", 20, "phase 2"))),
        ("14–20 m", roll(p("a6000", 50, also="100% in phase 1"), p("a3037", 50, "phase 2"))),
        ("20 m+", roll(p("a6000"))),
    ),
    q(
        "After a side step, at 72% HP or less, a3038 not used yet this fight",
        ("4.2–7.5 m", roll(p("a3008", 50), p("a6000", 50))),
        (
            "7.5–20 m",
            roll(
                p(
                    "a3038",
                    80,
                    also="up to 93%; shared half and half with a3019 at 42% or less, if that wasn't used either",
                ),
                p("a6000", 16),
            ),
        ),
    ),
    q(
        "After a3004, a3012, a lunge (a3013, a3014), a3017, a3021, a3032 or a3034",
        ("≤ 5.4 m, phase 2", roll(p("a3016", 44, "12 s since the last one"))),
    ),
    q(
        "After a lunge (a3014), phase 2, you farther than that",
        ("5.6–8.5 m", roll(p("a3037", 40, also="otherwise she picks a new action"))),
        ("8.5–17.5 m", roll(p("a3037", 60, also="otherwise she picks a new action"))),
    ),
    q(
        "Before the hit of a thrust (a3016), phase 2",
        ("3.4–8.3 m", roll(p("a3031", 49, also="otherwise the thrust goes on"))),
    ),
    q("After the dash out of the thrust (a3031)", ("under 1.8 m", roll(p("a3002"))), ("1.8–6.8 m", roll(p("a3034")))),
    q(
        "Between the two flying thrusts (a3017)",
        ("5 m+", roll(p("a3032"))),
        ("under 5 m", {"note": "The second thrust of a3017 comes instead"}),
    ),
)
react = fu(
    "Something happens to her or to you",
    q(
        "You stagger her, and it isn't the first time in 10 s?",
        (
            "phase 1, under 3 m, you face her",
            roll(p("a3039", 80), p("a3015", 20, also="the whole roll: 59%, up to 100% after 4 s***")),
        ),
        ("phase 1, up to 5.4 m", roll(p("a3015", also="59%, up to 100% after 4 s***"))),
        ("phase 1, farther", roll(p("a6002", 50, also="otherwise nothing, the script fails*"))),
        ("phase 2, ≤ 4.2 m", roll(p("a3021", 39, also="up to 100% after 7.5 s***"))),
    ),
    q(
        "You parry her, 1st or 2nd time, or she hops back (a3039)",
        ("under 2 m", roll(p("a3024", 40), p("a3030", 40), p("a3002", 20))),
        ("2–5 m", roll(p("a3014", 40), p("a3030", 40), p("a3002", 10), p("a3024", 10))),
        ("5–12 m", roll(p("a3014", 40), p("a3030", 40), p("a3033", 20))),
    ),
    q(
        "After a leap back (a3015)",
        ("under 2.4 m", roll(*sc(29), p("a3002", 24), p("a3022", 10), p("a3004", 5), p("a3020", 5, also=G53))),
        ("9.6–12 m, phase 1", roll(p("a3006", 50), p("a3014", 25, also="otherwise she picks a new action"))),
        ("9.6–12 m, phase 2", roll(P2J(57), p("a3006", 14), p("a3014", 14, also="otherwise she picks a new action"))),
        ("12–17.5 m", roll(p("a3037", 40, "phase 2, " + C12), p("a3006", 20, also="otherwise she picks a new action"))),
    ),
    q(
        "She gets up from a knockdown, phase 2",
        ("≤ 4.2 m", roll(p("a3021", 59), p("a3038", 38), p("a3019", 4))),
        ("4.2–12.8 m", roll(p("a3038", 60), p("a3019", 40))),
    ),
    q(
        "You shoot or cast while you face her and she walks or ends an attack",
        ("under 4.2 m", roll(p("a3020"))),
        ("10–20 m, phase 2", roll(p("a6002", 36), p("a6003", 35), p("a3017", 29))),
        ("farther than 4.2 m otherwise", roll(p("a6002", 50), p("a6003", 50))),
    ),
    q(
        "You hit her from 10 m or farther while you face her",
        ("10–20 m, phase 2", roll(p("a3017", 59), p("a6002", 20), p("a6003", 20))),
        ("otherwise", roll(p("a6002", 50), p("a6003", 50))),
    ),
    q(
        "You use an item while she walks or runs",
        ("4–6.4 m", roll(p("a3008", 39, also="79% in phase 2"))),
        ("6.4–10 m", roll(p("a3013", 39, also="79% in phase 2"))),
        ("10–20 m, phase 2", roll(p("a3017", only=C12))),
    ),
    q(
        "You attack within 2.4 m as she ends a long leap, lunge or heavy double slash, phase 1",
        ("29% of the time", roll(p("a3039"))),
    ),
)
save(
    "c2120",
    {
        "boss": "Malenia",
        "chr": "c2120",
        "scripts": {"": "c2120/212000"},
        "tags": {"hp": "HP ≤ 72% the first time"},
        "acts": acts,
        "charts": {"choice": choice, "slash": slash, "other": other, "react": react},
    },
)
