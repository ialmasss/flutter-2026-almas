# NOTES.md — Practice 15

What is already done for you in this folder:
- `warmups/` — the three warm-ups as one Flutter project, with tests (`flutter test` → 9 passing).
- `INTERVIEW.md` — 20 three-sentence answers tied to files in this repo + three stories (drafts).
- `README_LAB2.md` — the starter README filled in for the users app (copy it into the Lab 2 repo).
- `docs/cv.md` — CV draft; export to `docs/cv.pdf`.

Everything below needs **you** (a timer, your phone, your GitHub, other people).

## Level 1 — ninety seconds on GitHub

Checklist:
- [ ] Profile: real name, photo, one line "Flutter developer · KBTU · 2026"
- [ ] Pinned: Lab 2 + one cleaned practice repository
- [ ] Lab 2 repo: descriptive name, one-sentence description, topics `flutter` `dart` `provider`, public
- [ ] README from `README_LAB2.md` with `docs/list.png` and `docs/offline.png`
- [ ] No `build/`, `key.properties`, `*.jks` in history:
      `git log --all --diff-filter=A --name-only | grep -e jks -e key.properties` → prints nothing
- [ ] GitHub Release v1.0.1 with the arm64 APK, version from pubspec in the title

**Contribution graph:** [what the last two months look like]. If it is one green square at the end:
a reviewer concludes the work was done in one night or copied — commit this practice as you go.

**My profile, 90 s in a private window**
- Saw: _____
- Did not see: _____

**Classmate's profile ([name]), 90 s** — what I would ask them first (three sentences):
_____

## Level 2 — CV: "what would you ask me first?"
- Person who hires developers ([role]): _____
- Person who does not: _____
- CV: `docs/cv.pdf` / private link: _____

## Level 3 — pair practice and recording
- Ten rounds each, stars put in `INTERVIEW.md` on questions: _____
- Recording: see the "Recording notes" section in `INTERVIEW.md`.

## Level 4 — warm-ups (20 minutes each, timer on, from an empty `flutter create`)
Reference solutions are in `warmups/lib/warmup1..3/`. Do each one yourself with the timer first,
then commit whatever state it is in at minute 20 (e.g. `warmups/attempts/warmup2_try1/`).

Run the reference versions:
```
cd practice15/warmups
flutter run -t lib/warmup1/main.dart   # counter + two screens
flutter run -t lib/warmup2/main.dart   # loading / error+Retry / empty / data (menu ⋮ switches)
flutter run -t lib/warmup3/main.dart   # form + validators
flutter test
```

| Warm-up | How far in 20 min | Where I stalled | What I said at minute 18 |
|---|---|---|---|
| 1 counter | | | |
| 2 list, try 1 ([date]) | | | |
| 2 list, try 2 ([date], 2 days later) | | | |
| 3 form | | | |

**Warm-up 2 difference:** try 1 = __ min, try 2 = __ min → __ min faster.

## Level 5 — stories
Written in `INTERVIEW.md`. Told to the group: [which one], [time] s.
