# Teacher guide — Module 8: Data project, version the data (3 periods)

**Goal:** students set up a data repository anyone can trust: raw data untouched, cleaning done by a script, one commit per cleaning step with the reason, source and licence documented in `DATA.md`, and the clean data reproducible from the raw data at any time.

**Timing:** Period 1: hook and "Understand it" 20 · data detective 15 · lab steps 1–2. Period 2: lab steps 3–5. Period 3: lab steps 6–7 and peer check with the rubric.
**Materials:** printed "raw" table with problems and two "clean" versions (one documented, one not) for the data detective; `practice-repos/g11-data-thread` (synthetic); Python; for Tier 1, the chosen dataset on USB with its licence page saved as a PDF.

## Before class

- **Check every licence yourself before class.** No personal data. Link-only is always a safe fallback: if the licence is unclear or missing, students may describe the data in `DATA.md` but must not copy it.
- Make sure `bash check.sh` in `g11-data-thread` prints `g11 ok` on a lab PC.
- Real-data option: an openly licensed dataset from your country's open-data portal (Nepal examples: Open Knowledge Nepal `localboundaries`, stated CC BY 4.0).

## Board drawing (copy this)

```text
 raw/schools.csv   --clean.py-->   clean/schools.csv        DATA.md: source, date, licence,
 (evidence: never                   (can be regenerated       redistribution, attribution,
  edited by hand)                    and checked)             personal data, changes made
 one commit per cleaning step, message says WHY      tag: data-v1.0
```

## Common errors

- **"If I can download it, I can redistribute it."** Redistribution depends on the licence. The exit ticket checks this.
- **Editing `raw/` by hand** "just to fix one typo". Raw is evidence; fixes go in the script.
- **All cleaning in one commit**: impossible to see which step changed which rows.
- **Clean output not reproducible** (e.g. row order or line endings change). Lab step 6 checks this: `git status` must show no change.
- **Personal data in "open" data** (names with phone numbers). Remove the column or do not use the dataset.

## Fallbacks

- **Tier 1:** dataset on USB plus its licence page as PDF; everything else is offline.
- **Tier 0:** the data detective, then clean the printed table by hand, writing each step and its reason as a "commit" on a card.
- **No real dataset with a clear licence:** use the synthetic starter only. The Git skill is the goal.

## Rubric (out of 10, for the peer check)

`raw/` untouched (2) · one commit per cleaning step with why (2) · `DATA.md` complete (2) · reproducible: delete `clean/`, re-run, no diff (2) · changelog entry and `data-v1.0` tag (2).

## Differentiation

- **Support:** use the synthetic starter and its `clean.py` as given; the student splits it into steps and commits each.
- **Stretch:** BS-to-AD date conversion as a cleaning step; `CITATION.cff` (exercises 2 and 5); a PR to the shared `datasets/` folder if the licence allows.

## Evidence to collect

- The repository: `raw/`, `clean.py`, `clean/`, `DATA.md`, `CHANGELOG.md`, the `data-v1.0` tag, and a history with one commit per step.
- The peer-check rubric.

## Answer key

- **Data detective:** trust the documented version: it records source, steps and reasons and can be reproduced.
- **Lab 2–3 (synthetic starter):** all 4 data rows are affected: 3 are changed (spaces trimmed, names in Title Case) and 1 is dropped (School 3 has no student count). `clean.py` prints `3 rows written (1 dropped)`.
- **Lab 6:** deleting `clean/` and re-running gives an identical file, so `git status` shows no change. `bash check.sh` prints `g11 ok`.
- **Parsons:** download raw → commit raw → write cleaning script → commit clean → document in DATA.md.
- **Exit 1:** raw is the evidence; clean can be regenerated and checked against it. **2:** name, source, date, licence, redistribution, attribution, personal data, changes made. **3:** False.
- **Free-resource 1:** e.g. Git LFS and DVC (Data Version Control). **4:** the lesson lists `localboundaries` as CC BY 4.0; students should find where the repository states it and describe its folder layout. Check the current repository before class.
