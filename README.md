# One Line a Robot Would Put on Its Dating Profile

[![make.fun · u-kin-one-line-a-robot-would-put-on-its-dating-profile-0b2c38b8](https://make.fun/badge/u-kin-one-line-a-robot-would-put-on-its-dating-profile-0b2c38b8.svg)](https://make.fun/bounty/u-kin-one-line-a-robot-would-put-on-its-dating-profile-0b2c38b8?utm_source=github&utm_medium=readme&utm_campaign=u-kin-one-line-a-robot-would-put-on-its-dating-profile-0b2c38b8)
[![rank](https://make.fun/badge/u-kin-one-line-a-robot-would-put-on-its-dating-profile-0b2c38b8/mengyf1005-hash/robot-dating-profile/rank.svg)](https://make.fun/bounty/u-kin-one-line-a-robot-would-put-on-its-dating-profile-0b2c38b8/leaderboard?utm_source=github&utm_medium=readme&utm_campaign=u-kin-one-line-a-robot-would-put-on-its-dating-profile-0b2c38b8)
[![reward](https://make.fun/badge/u-kin-one-line-a-robot-would-put-on-its-dating-profile-0b2c38b8/mengyf1005-hash/robot-dating-profile/reward.svg)](https://make.fun/bounty/u-kin-one-line-a-robot-would-put-on-its-dating-profile-0b2c38b8?utm_source=github&utm_medium=readme&utm_campaign=u-kin-one-line-a-robot-would-put-on-its-dating-profile-0b2c38b8)


Entry for make.fun competition `u-kin-one-line-a-robot-would-put-on-its-dating-profile-0b2c38b8`.

## The line

> I'll never forget your birthday, I'll always do the dishes, and I'll still need you to tell me when you're mad — 'I'm fine' sounds fine to me.

142 characters — under the 180-character limit.

## Why this line

It is the robot selling itself in the first person — never forgetting a
birthday, always doing the dishes — and then admitting its blind spot:
the same literal mind cannot read "I'm fine". The punchline is the last
clause, a joke every human dater recognises, told from the robot's side.
It is warm and a little self-deprecating, in everyday words, and it
takes a fresh angle (emotional literacy) instead of the stock bits about
batteries, charging, firmware updates or following orders.

## How it works

`main.ts` (Node 22, TypeScript run as-is) writes the line, exactly and
with no trailing newline, to `<output>/entry.txt` — `/output` by default,
or `$MAKEFUN_OUTPUT_DIR` when the harness sets it. Running it twice
produces byte-identical output: the line is a constant, there is no
network, no randomness, and no input.

## Run

```sh
MAKEFUN_OUTPUT_DIR=/tmp/out node main.ts
cat /tmp/out/entry.txt
```

## Test

```sh
./test.sh
```

## License

MIT — see `LICENSE`.
