from bossai.charts import act, fu, p, q, roll, save, w

M = 3.777 * 1.5
D = lambda x: f"{round(x * M)}"


def two(a, b):
    return f"{D(a)} damage, {D(a + b)} in phase 2"


SW = lambda a, b=80: two(a, b) + "."
WAVE = f" In phase 2 the sword throws a wave of magic ({D(250)})."
FIRE = f" In phase 2 fire bursts where it lands ({D(120)})."
MIS = f"Small magic missiles, three in phase 1 and seven in phase 2, {D(60)} each."
acts = {
    "A1": act("First slash", "a3000 → follow-up", f"Comes to 3.5 m. {SW(120)}", "8 s, hard"),
    "A2": act("Opening slash", "a3006 → follow-up", f"Comes to 4.6 m. {SW(140)}", "12 s, hard"),
    "A3": act(
        "Double cut",
        "a3009 → follow-up",
        f"Comes to 4 m. Two cuts, {D(100)} each, {D(180)} in phase 2.{FIRE}",
        "10 s, hard",
    ),
    "A4": act(
        "Both swords", "a3011 → follow-up", f"Comes to 5 m. {two(220, 160)}.{FIRE}", "12 s, hard, counted from an A5"
    ),
    "A5": act(
        "Leaping slash",
        "a3013 → follow-up",
        f"Comes to 12.4 m, then leaps 13 m. Both swords hit at once: {D(160)} and {D(120)}, in phase 2 {D(240)} and {D(200)}.",
    ),
    "A6": act("Spinning dash", "a3014", f"Both swords at once: {D(220)} and {D(180)} damage.{FIRE}", t=["p2"]),
    "A7": act(
        "Circling slashes, left",
        "a3019 → follow-up",
        f"Steps 10 m around you and cuts twice: {D(150)} and {D(140)}, in phase 2 {D(230)} and {D(220)}.",
        "15 s, hard",
    ),
    "A8": act(
        "Circling slashes, right",
        "a3020 → follow-up",
        f"Steps 11 m around you and cuts twice: {D(160)} and {D(140)}, in phase 2 {D(240)} and {D(220)}.",
        "15 s, hard",
    ),
    "A9": act(
        "Five slashes", "a3021", f"Five slashes, {D(100)}–{D(140)} each; she waits 1.8 s before the last one.", t=["p1"]
    ),
    "A10": act(
        "Swords alight",
        "a3024",
        f"She strikes her swords and starts phase 2: one burns, the other glows with magic. The strike itself deals up to {D(220)}.",
        t=["hp55"],
    ),
    "A11": act(
        "Enchanted opening",
        "a3025 → a3026 / a3027",
        "Readies her swords for 1.5 s. Farther than 6.4 m the magic waves (a3026) follow, closer 75% of the time the fire spin (a3027).",
        "42 s, hard",
        ["p2"],
    ),
    "A20": act(
        "Two great magic swings",
        "a3030",
        f"Two swings of pure magic: {D(340)} and {D(320)} magic damage, 2.6 and 3.9 s in.",
        "60 s, hard",
        ["hp"],
    ),
    "A21": act(
        "Magic missiles", "a3031 → follow-up", f"{MIS} They hang in the air for 3 s before they fly.", "15 s, hard"
    ),
    "A22": act(
        "Magic missiles and dive",
        "a3032 → a3018",
        f"{MIS} Then she dives 14 m into two cuts ({D(160)} and {D(140)}, in phase 2 {D(240)} and {D(220)}).",
        "15 s, hard",
    ),
    "A23": act(
        "Magic wave",
        "a3033",
        f"A wave that grows as it flies ({D(280)} magic). The sword itself deals {D(100)}.",
        "10 s, hard",
    ),
    "A25": act(
        "Quick magic wave", "a3035", f"A smaller wave, out in 0.7 s ({D(230)} magic). The sword itself deals {D(100)}."
    ),
    "A26": act(
        "Twin moons",
        "a3036",
        f"Three shockwaves that spread up to 50 m: {D(150)}, {D(150)} and {D(300)} magic damage.",
        "72 s, hard",
        ["p2", "low"],
    ),
    "A30": act("Run up", "run", "Runs up to 3 m for up to 3 s.", mv=1),
    "A32": act(
        "Strafe",
        "walk",
        "Circles you for 2–4 s. Ends early if you come within 3 m; 8 m when she started farther away than 8.5 m.",
        mv=1,
    ),
    "A33": act(
        "Step in", "a6000", "One quick step of 8.8 m. Ends early if you are right in front of her within 3.8 m.", mv=1
    ),
    "A34": act("Step back", "a6001", "One quick step of 6.8 m.", mv=1),
    "a3000": act("First slash", "a3000 → follow-up", SW(120)),
    "a3001": act("Second slash", "a3001 → follow-up", SW(160)),
    "a3002": act("Crossing slash", "a3002 → follow-up", f"Both swords at once, {D(120)} each, {D(200)} in phase 2."),
    "a3003": act("Slash", "a3003 → follow-up", f"{D(220)} damage.", t=["p2"]),
    "a3004": act("Quick slash", "a3004 → a3005", SW(160)),
    "a3005": act("Wide slash", "a3005 → follow-up", f"Both swords at once, {D(160)} each, {D(240)} in phase 2.{WAVE}"),
    "a3006": act("Opening slash", "a3006 → follow-up", SW(140)),
    "a3007": act("Heavy slash", "a3007 → a3008", SW(180)),
    "a3008": act("Crossing finisher", "a3008", f"Both swords at once, {D(140)} each, {D(220)} in phase 2.{FIRE}"),
    "a3009": act("Double cut", "a3009 → follow-up", f"Two cuts, {D(100)} each, {D(180)} in phase 2.{FIRE}"),
    "a3010": act("Low slash", "a3010", f"{D(100)} damage, {D(200)} in phase 2.{FIRE}"),
    "a3011": act("Both swords", "a3011 → follow-up", f"{two(220, 160)}.{FIRE}"),
    "a3012": act("Both swords, second blow", "a3012", f"{two(240, 160)}.{FIRE}"),
    "a3013": act(
        "Leaping slash",
        "a3013 → follow-up",
        f"Leaps 13 m. {D(160)} and {D(120)} damage at once, in phase 2 {D(240)} and {D(200)}.",
    ),
    "a3015": act(
        "Two fast slashes", "a3015 → follow-up", f"{D(160)} and {D(120)} damage, in phase 2 {D(240)} and {D(200)}."
    ),
    "a3016": act(
        "Slash, wait, slash",
        "a3016 → follow-up",
        f"1.3 s between the two: {D(160)} and {D(140)} damage, in phase 2 {D(240)} and {D(220)}.",
    ),
    "a3017": act("Slash and leap back", "a3017 → magic", f"{SW(140)} She jumps 9 m back.{WAVE}"),
    "a3018": act(
        "Diving slashes",
        "a3018 → follow-up",
        f"Crosses 14 m, then two cuts: {D(160)} and {D(140)}, in phase 2 {D(240)} and {D(220)}.",
    ),
    "a3019": act(
        "Circling slashes, left",
        "a3019 → follow-up",
        f"{D(150)} and {D(140)} damage, in phase 2 {D(230)} and {D(220)}.",
    ),
    "a3020": act(
        "Circling slashes, right",
        "a3020 → follow-up",
        f"{D(160)} and {D(140)} damage, in phase 2 {D(240)} and {D(220)}.",
    ),
    "a3021": act(
        "Five slashes",
        "a3021",
        f"{D(100)}–{D(140)} each, {D(180)}–{D(220)} in phase 2, where the last throws a wave of magic ({D(280)}).",
    ),
    "a3022": act(
        "Long combo",
        "a3022",
        f"Seven cuts over 17 m in 3.9 s: the first {D(360)} with both swords, then {D(180)}–{D(220)} each, and a crossing cut to end.",
        t=["p2"],
    ),
    "a3026": act(
        "Five magic waves",
        "a3026",
        f"Four waves in 2 s, then a late fifth: {D(250)}–{D(280)} magic each. Only the waves hit: the swords are set to hit in phase 1 only.",
        t=["p2"],
    ),
    "a3027": act(
        "Fire spin",
        "a3027",
        f"Three sweeps ({D(180)}, {D(180)}, {D(200)}) that leave a trail of fire: {D(160)} a burst.",
        t=["p2"],
    ),
    "a3030": act("Two great magic swings", "a3030", f"{D(340)} and {D(320)} magic damage.", t=["p2"]),
    "a3031": act("Magic missiles", "a3031 → follow-up", MIS),
    "a3032": act("Magic missiles, again", "a3032 → follow-up", MIS),
    "a3033": act("Magic wave", "a3033", f"{D(280)} magic, and {D(100)} from the sword."),
    "a3034": act("Magic wave after a combo", "a3034", f"{D(280)} magic, and {D(100)} from the sword."),
    "a3035": act("Quick magic wave", "a3035", f"{D(230)} magic, and {D(100)} from the sword."),
    "a3036": act("Twin moons", "a3036", f"Shockwaves of {D(150)}, {D(150)} and {D(300)} magic damage.", t=["p2"]),
    "a6000": act("Step in", "a6000", "One quick step of 8.8 m.", mv=1),
    "a6002": act("Side step, left", "a6002 → follow-up", "7.3 m to her left.", t=["p1"], mv=1),
    "a6003": act("Side step, right", "a6003 → follow-up", "7.3 m to her right.", t=["p1"], mv=1),
    "a20022": act(
        "Side step with a wave, left",
        "a20022",
        f"Steps 7.3 m to her left and throws a wave as she lands ({D(230)} magic; the sword {D(200)}).",
        t=["p2"],
    ),
    "a20023": act(
        "Side step with a wave, right",
        "a20023",
        f"Steps 7.2 m to her right and throws a wave as she lands ({D(230)} magic; the sword {D(200)}).",
        t=["p2"],
    ),
}


def R(s, *extra):
    return roll(*[w(x.split(":")[0], int(x.split(":")[1])) for x in s.split()], *extra)


ONCE = "after its first use"
A20 = lambda n: w("A20", n, ONCE)
A26 = lambda n: w("A26", n, ONCE)
choice = {
    "start": "She picks a new action",
    "ladder": [
        q(
            "Phase 2, HP below 24%, a3036 not used yet, you 2.6 m or farther?",
            ("yes", roll(p("A26", also="nearly always*"))),
        ),
        q("HP below 72%, a3030 not used yet, you 2.6–20 m away?", ("yes", roll(p("A20", also="nearly always*")))),
        q(
            "Phase 1, HP below 55%, you closer than 11 m or 20 m+?",
            ("yes", roll(p("A10", also="starts phase 2; nearly always*"))),
        ),
        q("Phase 2, a3025 not used yet, you closer than 20 m?", ("yes", roll(p("A11", also="nearly always*")))),
        q(
            "Phase 1, distance?",
            ("20 m+", R("A30:30 A21:20 A5:10 A1:5 A2:5 A3:5 A4:5 A22:5 A23:5")),
            ("11–20 m", R("A21:20 A22:20 A32:20 A5:15 A1:10 A2:10 A3:10 A23:10 A30:10 A25:5", A20(1))),
            ("5.4–11 m", R("A32:40 A9:20 A33:20 A21:15 A22:15 A1:5 A2:5 A3:5 A5:5 A23:5", A20(5))),
            ("2.6–5.4 m", R("A7:25 A8:25 A1:20 A2:15 A3:15 A9:10 A21:10 A22:8", A20(5))),
            ("under 2.6 m", R("A1:30 A7:30 A8:30 A3:20 A34:10 A4:5")),
        ),
        q(
            "Phase 2, distance?",
            ("20 m+", R("A5:20 A21:20 A30:20 A33:20", A26(10))),
            ("11–20 m", R("A5:20 A11:10 A21:10 A22:10 A23:10 A1:5 A2:5 A3:5 A25:5 A33:5", A26(15), A20(1))),
            ("5.4–11 m", R("A21:20 A22:20 A33:20 A11:10 A1:5 A2:5 A3:5 A23:5", A26(10), A20(5))),
            ("2.6–5.4 m", R("A1:20 A2:20 A3:20 A7:20 A8:20 A6:10 A11:10 A21:10 A22:8", A26(3), A20(5))),
            ("under 2.6 m", R("A7:40 A8:40 A1:30 A3:20 A2:10 A34:10 A11:1")),
        ),
    ],
}
NEW = "otherwise she picks a new action"
slash = fu(
    "A slash reaches its follow-up point",
    q(
        "After the first slash (a3000) or circling slashes, right (a3020)",
        ("under 2 m", roll(p("a3001", 60), p("a3015", 40))),
        ("2–5.4 m", roll(p("a3001", 80), p("a3015", 20))),
        ("5.4–9.8 m", roll(p("a3001", 80, also=NEW))),
    ),
    q(
        "After the second slash (a3001)",
        ("under 2 m", roll(p("a3016", 67), p("a3002", 33))),
        ("2–5.4 m", roll(p("a3002", 80), p("a3016", 20))),
    ),
    q("After the crossing slash (a3002), phase 2", ("under 4.8 m", roll(p("a3003", 50, also=NEW)))),
    q(
        "After a3003 or circling slashes, left (a3019)",
        (
            "under 3 m",
            roll(
                p("a3017", 75, also="69% after a3019 in phase 2"),
                p("a3004", 25),
                p("a3022", 8, "after a3019 in phase 2"),
            ),
        ),
        (
            "3–5.2 m",
            roll(
                p("a3004", 75, also="50% after a3019 in phase 2"),
                p("a3017", 25, also="17% after a3019 in phase 2"),
                p("a3022", 33, "after a3019 in phase 2"),
            ),
        ),
        ("5.2–9.6 m, after a3019 in phase 2", roll(p("a3022", 50, also=NEW))),
    ),
    q("After the quick slash (a3004)", ("under 5.2 m", roll(p("a3005")))),
    q(
        "After the wide slash (a3005)",
        ("3.6–5.2 m", roll(p("a3034", 10, also=NEW))),
        ("5.2 m+", roll(p("a3034", 75, also=NEW))),
    ),
    q(
        "After the opening slash (a3006)",
        ("under 2 m, phase 1", roll(p("a3007", 67), p("a3004", 33))),
        ("under 2 m, phase 2", roll(p("a3007", 57), p("a3004", 29), p("a3022", 14))),
        ("2–5.2 m, phase 1", roll(p("a3004", 67), p("a3007", 33))),
        ("2–5.2 m, phase 2", roll(p("a3004", 40), p("a3022", 40), p("a3007", 20))),
        ("5.2–9.6 m, phase 2", roll(p("a3022", 50, also=NEW))),
    ),
    q("After the heavy slash (a3007)", ("under 5.2 m", roll(p("a3008")))),
    q(
        "After the double cut (a3009)",
        ("under 2 m", roll(p("a3019", 40), p("a3020", 40, also=NEW))),
        ("2–5.2 m", roll(p("a3019", 33), p("a3020", 33, also=NEW))),
    ),
    q("After both swords (a3011)", ("under 5.2 m", roll(p("a3012"))), ("5.2–20 m", roll(p("a3034", 75, also=NEW)))),
    q("After the leaping slash (a3013)", ("under 5.2 m", roll(p("a3002")))),
    q(
        "After two fast slashes (a3015)",
        ("under 2 m", roll(p("a3011", 67), p("a3010", 33))),
        ("2–5.2 m", roll(p("a3010", 67), p("a3011", 33))),
    ),
    q(
        "After a3016",
        ("under 2 m, phase 1", roll(p("a3007", 50), p("a3004", 25), p("a3015", 25))),
        ("under 2 m, phase 2", roll(p("a3007", 40), p("a3004", 20), p("a3015", 20), p("a3022", 20))),
        ("2–5.2 m, phase 1", roll(p("a3004", 50), p("a3007", 25), p("a3015", 25))),
        ("2–5.2 m, phase 2", roll(p("a3004", 40), p("a3007", 20), p("a3015", 20), p("a3022", 20))),
        ("5.2–9.6 m, phase 2", roll(p("a3022", 50, also=NEW))),
    ),
    q("After the diving slashes (a3018)", ("under 3 m", roll(p("a3001"))), ("3–5.2 m", roll(p("a3001", 67, also=NEW)))),
)
W15 = "15 s since the last one"
magic = fu(
    "A magic move or a retreat reaches its follow-up point",
    q(
        "After a slash with a leap back (a3017), any distance",
        (
            "phase 1",
            roll(p("a3031", 44, W15), p("a3032", 22, W15), p("a3033", 22, "10 s since the last one", also=NEW)),
        ),
        (
            "phase 2",
            roll(
                p("a3031", 36, W15),
                p("a3030", 18),
                p("a3032", 18, W15),
                p("a3036", 18, "47 s since the last one", also=NEW),
            ),
        ),
    ),
    q(
        "After the enchanted opening (a3025)",
        ("under 6.4 m", roll(p("a3027", 75), p("a3026", 25))),
        ("farther", roll(p("a3026"))),
    ),
    q("After magic missiles (a3031)", ("7.8–14.8 m", roll(p("a3018", 33, also=NEW)))),
    q("After magic missiles out of a reaction (a3032)", ("7.8–14.8 m", roll(p("a3018", 67, also=NEW)))),
    q(
        "After a side step (a6002, a6003)",
        ("under 2 m", roll(p("a3000", 40), p("a3009", 40, also=NEW))),
        ("2–5.4 m", roll(p("a3006", 40), p("a3000", 20), p("a3009", 20, also=NEW))),
        ("5.4–7.4 m", roll(p("a3013", 33), p("a3021", 17, also=NEW))),
        ("7.4–12 m", roll(p("a6000", 52), p("a3013", 34, also=NEW))),
        ("12–16.8 m", roll(p("a6000", 65), p("a3035", 22), p("a3033", 13))),
        ("16.8 m+", roll(p("a6000"))),
    ),
)
EV1 = (
    p("a6002", 32),
    p("a6003", 32),
    p("a3035", 11),
    p("a3033", 5, "10 s since the last one"),
    p("a6000", 5),
    p("a3031", 4, W15),
    p("a3032", 4, W15),
)
EV2 = (
    p("a20022", 31),
    p("a20023", 31),
    p("a6000", 10),
    p("a3031", 8, W15),
    p("a3032", 8, W15),
    p("a3035", 5),
    p("a3033", 3, "10 s since the last one"),
    p("a3036", 11, "a3036 used before, not in the last 47 s"),
)
react = fu(
    "She is walking, running or stepping in",
    q(
        "You shoot or cast while you face her",
        ("under 3.2 m", roll(p("a3019", 15), p("a3020", 15, also="70%: no reaction"))),
        ("3.2–5.4 m", {"note": "No reaction"}),
        (
            "5.4–9.6 m, phase 1",
            roll(p("a6002", 29), p("a6003", 29), p("a3035", 6), p("a6000", 6, also="29%: no reaction")),
        ),
        ("5.4–9.6 m, phase 2", roll(p("a20022", 20), p("a20023", 20), p("a6000", 20, also="40%: no reaction"))),
        ("9.6–35 m, phase 1", roll(*EV1)),
        ("9.6–35 m, phase 2", roll(*EV2)),
        ("35 m+, phase 1", roll(p("a6002", 38), p("a6003", 38), p("a6000", 19))),
        ("35 m+, phase 2", roll(p("a20022", 40), p("a20023", 40), p("a6000", 13))),
    ),
    q("You hit her from 10 m or farther while you face her", ("phase 1", roll(*EV1)), ("phase 2", roll(*EV2))),
    q(
        "You use an item while she walks or runs",
        ("6.4–12 m", roll(p("a3035", 39, also="79% in phase 2"))),
        ("12–20 m, phase 2", roll(p("a3033"))),
    ),
)
save(
    "c5300",
    {
        "boss": "Rellana, Twin Moon Knight",
        "chr": "c5300",
        "scripts": {"": "c5300/530000"},
        "tags": {"p1": "Phase 1", "hp": "HP < 72%", "hp55": "HP < 55%", "low": "HP < 24%"},
        "acts": acts,
        "charts": {"choice": choice, "slash": slash, "magic": magic, "react": react},
    },
)
