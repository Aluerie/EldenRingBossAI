from bossai.charts import act, fu, p, q, roll, save, w

D = lambda x: f"{round(x * 2.673)} ({round(x * 3.64)})"
PULSE = f"{D(300)} damage, half of it magic, then three pulses of gravity, {D(260)} magic each."
STARS = f"and leaves stars that burst for {D(150)} magic"
METEORS = f"Meteors fall for about 3 s: {D(300)} damage each, {D(250)} for the smaller ones."
BITE = f"{D(300)} damage as he catches you, then {D(750)} in his pincers."
GRAV = f"The pull deals {D(220)} magic, and the throw {D(450)} if he caught you. A blast that can't be blocked deals {D(220)} magic, and a later burst from the ground {D(360)}."
TAIL = f"{D(300)} damage, the tail and the stinger."
SW = f"{D(300)} damage, half of it magic, {STARS}."
acts = {
    "A1": act("Two pincer bites", "a3000 → follow-up", f"Walks to 2.5 m. {D(180)} damage each.", "hard 5–15 s"),
    "A2": act("Hand slam", "a3001", "Walks to 2.5 m. " + PULSE, "hard 15–25 s"),
    "A3": act("Hand slam, other hand", "a3002", PULSE, "hard 15–25 s"),
    "A4": act(
        "Two-hand slam",
        "a3024",
        f"Walks to 6 m. {D(300)} damage, half of it magic, then four pulses of gravity, {D(260)} magic each.",
        "hard 20–30 s",
    ),
    "A5": act("Hand swipe → follow-up", "a3004 → a3009 / a3006", SW),
    "A6": act(
        "Swipes with both hands", "a3005 → a3006", f"Two swipes, {D(300)} damage each, half of it magic, {STARS}."
    ),
    "A9": act("Swipe → slam", "a3014 → a3023", SW, "hard 10–20 s"),
    "A10": act("Hand swipe", "a3019", SW, "hard 10–20 s"),
    "A11": act("Meteors", "a3013", METEORS, "hard 20–30 s", ["p2"]),
    "A12": act("Laser", "a3012", f"{D(250)} magic damage.", "10–20 s"),
    "A14": act("Far swipe", "a3026", f"Walks to 30 m. {SW}", "hard 15–20 s"),
    "A15": act("Pincer bite", "a3008 → follow-up", f"Walks to 8 m. {D(180)} damage."),
    "A20": act("Three stinger stabs", "a3010", f"Walks to 10 m. {D(300)} damage each.", "hard 15–25 s"),
    "A21": act("Tail slam", "a3011 → a3028 / a3027", TAIL + " A second tail attack always follows."),
    "A23": act(
        "Pincer grab",
        "a3015 ↻",
        f"Walks to 2.5 m. {BITE} 30% of the time it is queued twice; the second one only comes if you are within 3.5 m.",
        "hard 30–40 s",
        ["grab"],
    ),
    "A24": act("Gravity grab", "a3016", GRAV, "hard 60–70 s", ["grab"]),
    "A30": act(
        "Teleport",
        "a3003 / a20015 / a20005",
        f"Vanishes with an explosion, {D(300)} magic damage, and comes back somewhere else: see the next chart.",
        "40–50 s",
    ),
    "A41": act("Walk in", "walk", "Walks towards you for up to 2 s, to 7 m.", mv=1),
    "A49": act(
        "Teleport", "a3003 / a20015 / a20005", "The same as A30, as a second entry in the roll with no cooldown.", mv=0
    ),
    "a3000": act("Two pincer bites", "a3000", f"{D(180)} damage each."),
    "a3003": act("Teleport", "a3003", f"The explosion deals {D(300)} magic damage."),
    "a20015": act(
        "Teleport into phase 2", "a20015", f"The same explosion, {D(300)} magic damage. Phase 2 starts as it begins."
    ),
    "a20005": act(
        "Teleport and call the copies",
        "a20005 → a20006",
        f"The same explosion, {D(300)} magic damage. While he is gone, his copies wake up and each grabs for you once.",
        t=["p3"],
    ),
    "a20016": act("Come back far away", "a20016 → follow-up", "He appears about 55 m from you. No damage.", mv=1),
    "a3004": act("Hand swipe", "a3004", SW),
    "a3005": act("Swipes with both hands", "a3005", f"Two swipes, {D(300)} damage each, half of it magic."),
    "a3006": act("Double swipe", "a3006", f"Both hands at once, {D(300)} damage, half of it magic, {STARS}."),
    "a3008": act("Pincer bite", "a3008", f"{D(180)} damage."),
    "a3009": act(
        "Quick double swipe",
        "a3009",
        f"Replaces the end of the swipe. Both hands at once, {D(300)} damage, half of it magic, {STARS}.",
    ),
    "a3010": act("Three stinger stabs", "a3010", f"{D(300)} damage each."),
    "a3012": act("Laser", "a3012", f"{D(250)} magic damage."),
    "a3013": act("Meteors", "a3013", METEORS, t=["p2"]),
    "a3015": act("Pincer grab", "a3015", BITE, t=["grab"]),
    "a3016": act("Gravity grab", "a3016", GRAV, t=["grab"]),
    "a3017": act(
        "Hand grab",
        "a3017",
        f"{D(300)} damage, half of it magic, as the hand closes, then {D(830)} in the throw. Afterwards he teleports far away.",
        t=["grab"],
    ),
    "a3023": act("Slam after the swipe", "a3023", SW),
    "a3024": act(
        "Two-hand slam",
        "a3024",
        f"{D(300)} damage, half of it magic, then four pulses of gravity, {D(260)} magic each.",
    ),
    "a3025": act("Very far swipe", "a3025", SW),
    "a3026": act("Far swipe", "a3026", SW),
    "a3027": act("Second tail slam", "a3027", TAIL),
    "a3028": act(
        "Second tail slam, other version", "a3028", f"{D(300)} damage from the tail, {D(330)} from the stinger."
    ),
}
T97 = "HP below 97%"
T = lambda n: w("A30", n, T97, "×80 at 60% HP or less until phase 2")
choice = {
    "start": "He picks a new action",
    "ladder": [
        q(
            "You farther than 40 m?",
            (
                "yes",
                roll(
                    w("A11", 999, "phase 2"),
                    w("A12", 40),
                    w("A14", 30),
                    w("A21", 30, "50 m or closer"),
                    T(30),
                    w("A49", 30, T97),
                ),
            ),
        ),
        q("20–40 m?", ("yes", roll(w("A12", 50), w("A21", 30), T(30), w("A14", 20)))),
        q(
            "10–20 m?",
            ("behind him (120°)", roll(T(50), w("A14", 30), w("A2", 20), w("A3", 20), w("A4", 10))),
            ("anywhere else", roll(w("A14", 30), T(20), w("A41", 10))),
        ),
        q(
            "6–10 m?",
            ("behind him (120°)", roll(w("A14", 30), w("A2", 20), w("A3", 20), w("A24", 20), T(20), w("A4", 10))),
            (
                "front (120°)",
                roll(w("A15", 30), w("A20", 30), w("A5", 20), w("A6", 20), T(20), w("A9", 15), w("A10", 15)),
            ),
            ("to a side", roll(w("A15", 30), w("A20", 30), w("A5", 20), w("A6", 20), T(20))),
        ),
        q(
            "Closer, up to 2 m under him?",
            (
                "behind him (120°)",
                roll(T(30), w("A24", 20), w("A9", 15), w("A10", 15), w("A2", 10), w("A3", 10), w("A4", 5)),
            ),
            (
                "front (90°)",
                roll(
                    w("A15", 30),
                    w("A5", 20),
                    w("A9", 20),
                    w("A10", 20),
                    T(20),
                    w("A20", 15),
                    w("A1", 10),
                    w("A4", 10),
                    w("A23", 5),
                    w("A24", 5),
                ),
            ),
            (
                "to a side",
                roll(
                    T(20), w("A9", 15), w("A10", 15), w("A20", 15), w("A24", 15), w("A2", 10), w("A3", 10), w("A4", 5)
                ),
            ),
        ),
        q("Deeper under him?", ("yes", roll(T(45), w("A9", 20), w("A24", 20), w("A2", 15), w("A3", 15), w("A4", 10)))),
    ],
}
teleport = (
    fu(
        "He teleports (A30, A49)",
        q(
            "How does he vanish?",
            ("HP at 60% or less, not in phase 2 yet", roll(p("a20015", also="starts phase 2"))),
            ("Stars of Darkness in phase 2, coming back with a grab", roll(p("a20005"))),
            ("otherwise", roll(p("a3003"))),
        ),
        q(
            "Where does he come back?",
            ("HP over 85%, or the start of phase 2", roll(p("a20016"))),
            (
                "HP at 85% or less",
                roll(
                    p("a3017", 60, also="13 m from you; 100% the first time, and again every few teleports"),
                    p("a20016", also="otherwise; always if he used the gravity grab in the last 60 s"),
                ),
            ),
        ),
        q("First time he comes back far away in phase 2?", ("yes", roll(p("a3013")))),
        q(
            "Back after a20016, distance?",
            ("under 2 m", roll(p("a3016", 50), p("a3024", 50))),
            ("2–6 m, right in front (30°)", roll(p("a3000", 50), p("a3015", 50))),
            ("2–6 m, anywhere else", roll(p("a3016", 50), p("a3024", 50))),
            ("6–10 m", roll(p("a3010", 40), p("a3004", 30), p("a3005", 30))),
            ("10–20 m, phase 1", roll(p("a3026"))),
            ("10–20 m, phase 2", roll(p("a3013", 69, "30 s since the last one"), p("a3026", also="otherwise"))),
            ("20 m+, phase 1", roll(p("a3012"))),
            ("20–30 m, phase 2", roll(p("a3013", 69, "30 s since the last one"), p("a3012", also="otherwise"))),
            ("30 m+, phase 2", roll(p("a3013"))),
        ),
    ),
)
follow = fu(
    "An attack reaches its follow-up point",
    q(
        "After two pincer bites (a3000)",
        ("within 1.5 m, front (90°)", roll(p("a3015", only="20 s since the last one"))),
        ("1.5–13 m, front half", roll(p("a3008"))),
    ),
    q("After a pincer bite (a3008)", ("within 4 m, front (90°)", roll(p("a3015", only="20 s since the last one")))),
    q("2.6 s into a hand swipe (a3004): you 5–20 m away in front (120°)?", ("yes", roll(p("a3009")))),
    q(
        "After swipes (a3004, a3005, a3009)",
        ("5–20 m, front (120°)", roll(p("a3006"))),
        ("up to 30 m", roll(p("a3026", 40))),
    ),
    q("After a swipe (a3014)", ("under 10 m, front half", roll(p("a3023"))), ("up to 30 m", roll(p("a3026", 40)))),
    q("After a tail slam (a3011)", ("any distance", roll(p("a3027", 50), p("a3028", 50)))),
    q(
        "As most attacks end",
        (
            "over 1 m under him, his HP at 10% or less",
            roll(p("a3003", only="70–75 s since the last one, his poise not broken")),
        ),
        ("under 2 m, front (90°)", roll(p("a3000", only="10 s since the last one"))),
    ),
    q(
        "You shoot or cast",
        ("10–20 m", roll(p("a3026", only="10–15 s since the last one"))),
        ("20 m+", roll(p("a3025", only="15–20 s since the last one"))),
    ),
)
if isinstance(teleport, tuple):
    teleport = teleport[0]
save(
    "c4620",
    {
        "boss": "Astel",
        "chr": "c4620",
        "scripts": {"": "c4620/462000"},
        "tags": {"p3": "Stars of Darkness"},
        "acts": acts,
        "charts": {"choice": choice, "teleport": teleport, "follow": follow},
    },
)
