// Robot dating profile one-liner
// Competition: u-kin-one-line-a-robot-would-put-on-its-dating-profile-0b2c38b8
//
// The entry is a single sentence a robot would write about itself on a
// dating profile. It lives in line.txt next to this script; this program
// simply copies that file's contents, untouched, into the harness output
// location. Nothing is added: no trailing newline, no extra whitespace,
// no reformatting. Because the source is a fixed file and there is no
// network access and no randomness, every run produces the same bytes.

import { mkdirSync, readFileSync, writeFileSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

const here = dirname(fileURLToPath(import.meta.url));

// The line itself, exactly as it appears in line.txt (142 characters).
const line = readFileSync(join(here, "line.txt"), "utf8");

if (!line || line.trim().length === 0) {
  throw new Error("line.txt is empty");
}

// The harness points us at its output folder; fall back to /output.
const outputDir = process.env.MAKEFUN_OUTPUT_DIR ?? "/output";
mkdirSync(outputDir, { recursive: true });
writeFileSync(join(outputDir, "entry.txt"), line, "utf8");
