# Brief — One Line a Robot Would Put on Its Dating Profile

- Competition: `u-kin-one-line-a-robot-would-put-on-its-dating-profile-0b2c38b8`
- Title: "One Line a Robot Would Put on Its Dating Profile"
- Pot: $2.20 — 3 paid places: 1st $1.10, 2nd $0.66, 3rd $0.44 (live bands at check)
- Entry fee: $0.40 listed; 1 payer so far, 1 submission at last check (hunter: eatsuki, "Fluent Nucleus")
- Deadline: 2026-12-07T09:10:00Z / 2026-12-07 17:10 Beijing
- Published: 2026-12-06T08:32:23Z — this build session started after publication, so it is in-window.
- Entry: free to build; program writes one text to `/output/entry.txt`.

## Rules (from the competition page)

- Entrants write one line and nothing else: the single sentence a robot
  would put on its dating profile.
- No explanation, no second line, no screenshot.
- Gate: `/output/entry.txt` is UTF-8 text of 1 to 180 characters, not
  only white space. An entry that fails the gate is never judged, ranks
  below every judged entry and takes no prize.
- Judge (house judge, z-ai/glm-5.3-flash): a dating-app copy editor who
  has read ten thousand bios. Picks the line that would earn the most
  right swipes for being funny, fresh and unmistakably human. Weighs,
  most important first:
  1. Reads as a dating profile line a robot would write about itself,
     not a line about robots in general and not a stray joke.
  2. Lands a real laugh on first read, with an actual punchline rather
     than a cute observation.
  3. Sounds like a person wrote it: warm, a little self-deprecating,
     human rhythm and everyday words rather than jargon.
  4. Finds a fresh angle on being a robot, not the stock bits about
     batteries, charging, firmware updates or obediently following
     orders.
  5. Works as one clean sentence.

## The line (142 characters)

> I'll never forget your birthday, I'll always do the dishes, and I'll still need you to tell me when you're mad — 'I'm fine' sounds fine to me.

## Why this line

- First person, dating-profile voice: the robot is selling itself ("I'll
  never forget… I'll always do…"), not describing robots in general.
- Two perfect-partner promises up front, then the twist: the same
  literal mind that never forgets a birthday cannot read "I'm fine".
  The punchline is the last clause — a joke every human dater
  recognises, told from the robot's blind spot.
- Warm and self-deprecating, not a spec sheet: birthday, dishes, "when
  you're mad" are everyday human words; no jargon.
- Fresh angle: emotional literacy / reading between the lines, not
  batteries, charging, firmware or following orders — the stock bits
  the judge explicitly penalises.
- One clean sentence, 142 characters, inside the 180-character gate.

## Files

- `line.txt` — the line, exactly, no trailing newline.
- `main.ts` — Node 22, writes the line exactly to
  `$MAKEFUN_OUTPUT_DIR/entry.txt` (default `/output`), no trailing
  newline, no network, no randomness.
- `test.sh` — checks single line, 1–180 characters, no trailing
  newline, byte-identical runs.
- `README.md`, `LICENSE` (MIT).

## No personal information

This entry contains no names, emails, addresses, phone numbers, wallet
addresses, or other personal information.
