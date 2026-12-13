from bossai.charts import act, fu, p, q, roll, save, w

M = 3.8136470317840576 * 1.8
D = lambda x: f"{round(x * M)}"
F2 = D(200)
ARC = f"A fan of six fireballs ({F2} each) with a sweep of the blade, then a strike ({D(300)})"
SER = "He turns into the Base Serpent"
acts = {
    "A1": act("Two thrusts", "a3000 → follow-up", f"{D(150)} damage each, over 5 m.", "8 s, hard"),
    "A2": act("Two fast strikes", "a3005 → follow-up", f"{D(150)} damage each.", "8 s, hard"),
    "A3": act(
        "Two burning strikes",
        "a3009 → a3007 → follow-up",
        f"{D(300)} damage each, and each throws a fireball ({F2}). The second comes if you are within 15 m.",
        "8 s, hard",
    ),
    "A4": act(
        "Fan of fire and leap back",
        "a3010 → follow-up",
        f"{ARC}, with a fireball ({F2}), while he backs off 6 m.",
        "8 s, hard",
    ),
    "A5": act(
        "Burning charge", "a3011 → a3006 / a3020", f"Crosses 14 m. {D(250)} and {D(300)} damage.", "10 s, hard", ["hp"]
    ),
    "A6": act(
        "Side step and strike",
        "a3012 → a3004 → follow-up",
        f"Steps 8 m to his left and strikes ({D(200)}). Then, within 10 m: a fan of fire and a strike (a3004).",
        "8 s, hard",
    ),
    "A7": act("Fireball", "a3013", f"{F2} fire damage.", "8 s, hard"),
    "A8": act(
        "Dash strike",
        "a3014 → a3004 → follow-up",
        f"Dashes 13 m. {D(200)} damage. Then, within 10 m: a fan of fire and a strike (a3004).",
        "8 s, hard",
    ),
    "A9": act("Fan of fire and strike", "a3016 → follow-up", f"{ARC}.", "8 s, hard"),
    "A10": act(
        "Fan of fire behind him",
        "a3017 → follow-up",
        f"Eight fireballs ({F2} each) with a sweep of the blade, then a strike ({D(300)}), while he backs off 6 m.",
        "8 s, hard",
    ),
    "A11": act(
        "Long burning combo",
        "a3018",
        f"Nine hits over 43 m in 6.6 s: {D(300)} with a fireball ({F2}), five fast ones ({D(130)} each), two of {D(200)}, and a last one of {D(300)} that a guard doesn't stop.",
        "45 s, hard",
        ["hp"],
    ),
    "A12": act("Leap and fire blast", "a3021", f"Leaps 15 m. {D(300)} damage, a third of it fire.", "30 s, hard"),
    "A13": act(
        "Grab",
        "a3022",
        f"Lunges 12 m. If it catches you: {D(1030)} damage in all, over 14 hits.",
        "45 s, hard",
        ["grab"],
    ),
    "A14": act(
        "Meteor",
        "a3036",
        f"He rises and comes down 30 m away: {D(200)} damage, and 0.9 s later a blast of {D(300)} fire.",
        "60 s, hard",
    ),
    "A16": act("Jab and leap", "a3032 → a3033", f"{D(100)}, then {D(250)} damage as he leaps 11 m.", "8 s"),
    "A17": act("Two lunges", "a3030 → a3031", f"{D(300)} damage each, over 14 m.", "8 s, hard"),
    "A18": act("Lunging strike", "a3025", f"{D(300)} damage, over 7 m."),
    "A19": act("Quick strike", "a3026", f"{D(300)} damage.", t=["p2"]),
    "A20": act(
        "Serpent: three bites",
        "a20000",
        f"{SER}: {D(200)}, {D(250)} and {D(350)} damage, the last one 26 m on. He comes back 6.5 s later.",
        "30 s, hard",
        ["p2"],
    ),
    "A21": act(
        "Serpent: one sweep",
        "a20001 → follow-up",
        f"{SER} for one hit ({D(200)}), and attacks as he comes back.",
        "10 s, hard",
        ["p2"],
    ),
    "A22": act(
        "Serpent: up from below you",
        "a20002",
        f"{SER}, who comes up where you stand: three hits of {D(300)}. A guard doesn't stop the first.",
        "30 s, hard",
        ["p2"],
    ),
    "A23": act(
        "Serpent: burning dive",
        "a20003",
        f"{SER}: after 3 s he dives 19 m ({D(200)}) and bursts ({D(500)}, more than half of it fire).",
        "30 s, hard",
        ["p2"],
    ),
    "A24": act(
        "Serpent: four hits",
        "a20004",
        f"{SER}: {D(200)} twice, then {D(350)} and {D(250)} almost at once.",
        "30 s, hard",
        ["p2"],
    ),
    "A32": act("One snake", "a20022", f"Sends out a snake: {D(200)} damage.", "10 s, hard", ["p2"]),
    "A33": act(
        "Five snakes",
        "a20023 → a20033 → follow-up",
        f"Slams the ground ({D(400)}), and five snakes strike from around him, {D(200)} a bite.",
        "50 s, hard",
        ["p2", "low"],
    ),
    "A34": act(
        "Backing strike and lunge",
        "a3034 → follow-up",
        f"Draws back for 1.8 s, then {D(300)} damage over 15 m.",
        "10 s, hard",
        ["p2"],
    ),
    "A35": act(
        "Strike and retreat, then the serpent",
        "a3035 → a3038",
        f"Lunges 5 m ({D(300)}), slides 15 m back, and follows with the serpent's burning dive.",
        "10 s, hard",
        ["p2"],
    ),
    "A36": act("Strike and retreat", "a3035 → a3039", f"Lunges 5 m ({D(300)}), then slides back.", t=["p2"]),
    "A37": act(
        "Five snakes, on the spot",
        "a20024 → a20034 → follow-up",
        "Walks to 10 m. The same as A33.",
        "15 s, hard",
        ["p2", "low"],
    ),
    "A40": act("Turn around", "turn", "Turns to face you, for up to 2 s.", mv=1),
    "A41": act(
        "Side step", "a6002 / a6003", "9 m: to his left when you are on his right, and the other way around.", mv=1
    ),
    "A42": act("Walk up", "walk", "Walks toward you for 1.8 s.", mv=1),
    "A44": act(
        "Strafe",
        "walk",
        "Circles you for 2–3 s. Ends early if you come within 4 m; 8 m when he started farther away than 8.5 m.",
        mv=1,
    ),
    "A45": act("Run up", "run", "Runs toward you for up to 1.8 s, until 6 m.", mv=1),
    "a3001": act("Two burning thrusts", "a3001 → a3023", f"{D(200)} damage each. Within 10 m a3023 follows."),
    "a3002": act("Lunging strike", "a3002", f"{D(300)} damage, over 7 m."),
    "a3003": act("Quick strike", "a3003", f"{D(300)} damage."),
    "a3004": act("Fan of fire and strike", "a3004 → follow-up", f"{ARC}."),
    "a3006": act(
        "Burning lunge and blast", "a3006", f"{D(150)}, then he crosses 16 m: {D(350)} and a blast of {D(300)} fire."
    ),
    "a3007": act("Burning strike", "a3007 → follow-up", f"{D(300)} damage, and a fireball ({F2})."),
    "a3008": act("Burning strike", "a3008 → a3007", f"{D(300)} damage, and a fireball ({F2})."),
    "a3011": act("Burning charge", "a3011 → a3006 / a3020", f"Crosses 14 m. {D(250)} and {D(300)} damage."),
    "a3013": act("Fireball", "a3013", f"{F2} fire damage.", t=["p1"]),
    "a3014": act(
        "Dash strike", "a3014 → a3004 → follow-up", f"Dashes 13 m. {D(200)} damage, then a3004 within 10 m.", t=["p2"]
    ),
    "a3015": act(
        "Side step and strike", "a3015 → follow-up", f"Steps 8 m to his left and strikes ({D(200)}).", t=["p1"]
    ),
    "a3019": act(
        "Burning strike, backing off",
        "a3019 → a3006 / a3020",
        f"{D(300)} damage and a fireball ({F2}), while he slides 5 m back.",
    ),
    "a3020": act(
        "Burning strike and blast", "a3020", f"{D(150)}, then on the spot {D(350)} and a blast of {D(300)} fire."
    ),
    "a3021": act("Leap and fire blast", "a3021", f"Leaps 15 m. {D(300)} damage.", t=["p1"]),
    "a3023": act("Burning lunge", "a3023 → follow-up in phase 2", f"{D(350)} damage, over 7 m."),
    "a3024": act("Quick burning strike", "a3024 → follow-up in phase 2", f"{D(300)} damage, and a fireball ({F2})."),
    "a3029": act("Two fast strikes", "a3029 → follow-up", f"{D(150)} damage each.", t=["p2"]),
    "a3036": act("Meteor", "a3036", f"Comes down 30 m away: {D(200)} damage, and a blast of {D(300)} fire.", t=["p1"]),
    "a3037": act(
        "Two thrusts and a finisher",
        "a3037",
        f"Crosses 15 m. {D(200)} twice, then {D(300)} that a guard doesn't stop.",
        t=["p2"],
    ),
    "a3038": act(
        "Into the burning dive", "a3038", f"{SER} for the burning dive: {D(200)} and {D(500)} damage.", t=["p2"]
    ),
    "a3039": act("Slide back", "a3039", "Slides 2.4 m back. No attack.", t=["p2"], mv=1),
    "a20003": act(
        "Serpent: burning dive", "a20003", f"{SER} for the burning dive: {D(200)} and {D(500)} damage.", t=["p2"]
    ),
    "a20022": act("One snake", "a20022", f"{D(200)} damage.", t=["p2"]),
    "a20036": act(
        "Backing strike and lunge",
        "a20036 / a20038",
        f"Draws back for 1.8 s, then {D(300)} damage over 15 m.",
        t=["p2"],
    ),
    "a20037": act(
        "Strike and retreat", "a20037 / a20039 → a3039", f"Lunges 5 m ({D(300)}), then slides back.", t=["p2"]
    ),
    "a20040": act(
        "Two sweeping strikes", "a20040 → a20041", f"{D(300)} with a fireball ({F2}), then {D(350)}.", t=["p1"]
    ),
    "a20042": act(
        "Serpent: one sweep",
        "a20042 → follow-up",
        f"{SER} for one hit ({D(200)}), and attacks as he comes back.",
        t=["p2"],
    ),
    "a20043": act("Two burning thrusts", "a20043 → a3006 / a3020", f"{D(200)} damage each, over 15 m."),
}
FRONT = "you are within 60° in front of him"


def R(s, *extra):
    return roll(
        *[w(x.split(":")[0], int(x.split(":")[1]), FRONT if x.startswith("A44") else None) for x in s.split()], *extra
    )


H9 = "HP 90% or less"
H4 = "HP 40% or less"
A5 = lambda n: w("A5", n, H9)
A11 = lambda n: w("A11", n, H9)
A33 = lambda n: w("A33", n, H4)
NEW = "otherwise he picks a new action"
choice = {
    "start": "He picks a new action",
    "ladder": [
        q(
            "Phase 1, you are getting up, knocked down or in a throw?",
            ("yes", roll(p("A44", only=FRONT, also="otherwise he has nothing to pick"))),
        ),
        q("His first pick of the phase?", ("yes", roll(p("A42")))),
        q(
            "You are behind him (the back 120°)?",
            ("6 m+, phase 1", R("A41:10 A40:1", A5(10))),
            ("6 m+, phase 2", R("A34:10 A41:10 A40:1", A5(10))),
            ("4–6 m, phase 1", R("A17:20 A10:10 A41:10")),
            ("under 4 m, phase 1", R("A10:20 A17:10 A41:10")),
            ("under 6 m, phase 2", R("A34:20 A41:10 A10:5 A17:1")),
        ),
        q(
            "HP 90% or less, A11 not used in this phase yet, you 2–8 m away?",
            ("yes", roll(p("A11", also="nearly always*"))),
        ),
        q(
            "HP 40% or less, you both stand in the marked area, you closer than 6 m, no A37 in the last 15 s?",
            ("yes", roll(p("A37", also="weight 200 or 300, next to 1–20 for the rest of the roll"))),
        ),
        q("HP 40% or less, A33 not used yet, you closer than 6 m?", ("yes", roll(p("A33", also="nearly always*")))),
        q(
            "Phase 1, distance?",
            ("25 m+", R("A14:50 A45:50")),
            ("15–25 m", R("A12:10 A14:10 A45:5", A5(20))),
            ("10–15 m", R("A7:10 A8:10 A12:10 A13:10 A42:10", A5(20))),
            ("8–10 m", R("A7:20 A8:20 A12:20 A3:10 A13:10 A42:10 A44:10", A5(20))),
            ("6–8 m", R("A3:20 A7:20 A17:20 A44:20 A13:10 A18:10", A5(20), A11(30))),
            ("4–6 m", R("A17:20 A44:20 A1:10 A3:10 A7:10 A9:10 A13:10", A5(20), A11(30))),
            ("2–4 m", R("A2:20 A16:20 A41:20 A1:10 A6:10 A9:10 A17:10", A5(5), A11(30))),
            ("under 2 m", R("A6:20 A16:20 A41:20 A4:10 A9:10")),
        ),
        q(
            "Phase 2, distance?",
            ("25 m+", R("A14:50 A22:50 A45:10")),
            ("15–25 m", R("A22:50 A23:20 A32:20 A12:10 A5:5 A45:5")),
            ("10–15 m", R("A22:50 A32:20 A8:10 A13:10 A23:10 A5:5 A34:5 A45:5")),
            ("8–10 m", R("A22:50 A32:20 A8:10 A13:10 A3:5 A5:5 A45:5 A34:1")),
            ("6–8 m", R("A22:50 A24:20 A32:20 A34:20 A11:10 A13:10 A36:10 A5:5 A3:1 A17:1")),
            ("4–6 m", R("A22:50 A24:20 A34:20 A35:20 A36:20 A11:10 A13:10 A9:5 A3:1 A17:1", A33(20))),
            ("2–4 m", R("A20:40 A24:40 A34:20 A11:10 A21:10 A6:5 A9:5 A2:1 A4:1 A16:1 A41:1", A33(30))),
            ("under 2 m", R("A20:20 A34:20 A6:10 A21:10 A9:5 A4:1 A16:1 A19:1", A33(30))),
        ),
    ],
}
strike = fu(
    "A strike or a fire attack reaches its follow-up point",
    q(
        "After two thrusts (A1)",
        ("3–5 m, in front (120°)", roll(p("a3002"))),
        ("under 3 m, or at his side or back within 5 m", roll(p("a3003"))),
    ),
    q(
        "After a fan of fire (a3004, A9, A10), phase 1",
        ("3 m+, in front (120°)", roll(p("a3001", 60), p("a20040", 40))),
        (
            "closer, or at his side or back",
            roll(p("a3015", 60, also="a3024 instead within 10 s of A6"), p("a20040", 40)),
        ),
    ),
    q(
        "After a fan of fire (a3004, A9, A10), phase 2",
        ("3 m+, in front (120°)", roll(p("a3023"))),
        ("closer, or at his side or back", roll(p("a3024"))),
    ),
    q(
        "After the side step and strike (a3015), phase 1",
        ("3 m+, in front (120°)", roll(p("a3023"))),
        ("closer, or at his side or back", roll(p("a3024"))),
    ),
    q(
        "The second half of a pair",
        ("a3001 with a3023, under 10 m", roll(p("a3023"))),
        ("a3008 with a3007, under 10 m", roll(p("a3007"))),
        ("A6 or a dash strike with a3004, under 10 m", roll(p("a3004"))),
    ),
    q(
        "After a3023 or a3024 out of a fan of fire, phase 2",
        ("under 4 m", roll(p("a20036"))),
        ("4 m+", roll(p("a20037"))),
    ),
    q(
        "After two fast strikes (A2, a3029)",
        ("under 1.5 m", roll(p("a3019", 60), p("a20043", 40))),
        ("1.5 m+", roll(p("a3008", 60, also="then a3007, within 10 m"), p("a20043", 40))),
    ),
    q("After a burning strike (a3007)", ("under 2 m", roll(p("a3019"))), ("2 m+", roll(p("a3006")))),
    q("After a burning charge (a3011), a3019 or a20043", ("under 1 m", roll(p("a3020"))), ("1 m+", roll(p("a3006")))),
    q(
        "After the leap back (A4)",
        ("under 6.5 m", {"note": "He picks a new action"}),
        ("6.5 m+, phase 1", roll(p("a3036", also="if there was no meteor in the last 45 s"))),
        ("6.5 m+, phase 1, after a meteor", roll(p("a3011", 40), p("a3013", 30), p("a3021", 30))),
        ("6.5 m+, phase 2", roll(p("a20022"))),
    ),
)
serpent = fu(
    "Phase 2: a move that leads into the serpent or comes out of it",
    q(
        "The serpent's one sweep (a20001, a20042) ends and he comes back",
        ("under 4 m", roll(p("a3029"))),
        ("4 m+", roll(p("a3011", 60), p("a3014", 40))),
    ),
    q(
        "After a jab and leap (A16) or a backing strike and lunge (A34), and no sweep in the last 20 s",
        ("he is outside the marked area", roll(p("a20042"))),
        ("inside it", {"note": "He picks a new action"}),
    ),
    q(
        "After a strike and retreat (a3035)",
        ("from A36", roll(p("a3039"))),
        ("from A35, outside the marked area, no burning dive in the last 60 s", roll(p("a3038"))),
    ),
    q(
        "After five snakes (A33, A37)",
        ("outside the marked area, no burning dive in the last 60 s", roll(p("a20003"))),
        ("otherwise", roll(p("a3037"))),
    ),
)
save(
    "c5130",
    {
        "boss": "Messmer the Impaler",
        "chr": "c5130",
        "scripts": {"": "c5130/513000"},
        "tags": {"p1": "Phase 1", "hp": "HP ≤ 90%", "low": "HP ≤ 40%"},
        "acts": acts,
        "charts": {"choice": choice, "strike": strike, "serpent": serpent},
    },
)
