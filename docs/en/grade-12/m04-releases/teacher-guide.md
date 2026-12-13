# Teacher guide — Module 4: Semantic versioning and releases (2 periods)

**Goal:** students choose the correct next version number (MAJOR.MINOR.PATCH), write a user-facing changelog, tag and publish a release, and explain the promise a version number makes. Most disagreements come from not agreeing what the **public API** is, so make that explicit.

**Timing:** Period 1: hook 5 · "Understand it" 20 · bump-or-not cards 15. Period 2: PRIMM lab 35 · Parsons and exit ticket 5.
**Materials:** the 10 change cards (below) and MAJOR / MINOR / PATCH / none signs per team; each team's capstone repo with CI from Module 3.

## Change cards and answers

| # | Change | Bump |
|---|---|---|
| 1 | rename `--input` to `--file` | MAJOR |
| 2 | add a `--quiet` option | MINOR |
| 3 | fix a wrong average | PATCH |
| 4 | fix a README typo | none |
| 5 | remove a CSV column from the output | MAJOR |
| 6 | add a CSV column at the end | MINOR (unless users read columns by position: discuss) |
| 7 | speed up the script, same output | PATCH |
| 8 | change the default output folder | MAJOR |
| 9 | add a Nepali (or other) translation of messages | MINOR |
| 10 | update CI only | none |

## Board drawing (copy this)

```text
   2 . 4 . 1
   |   |   └ PATCH: bug fix, nothing else changes for users
   |   └──── MINOR: new feature, old uses still work
   └──────── MAJOR: something users rely on changed or was removed
 0.x.y = still unstable: anything may change
```

## Common errors

- **"The version number is just a date."** Under SemVer each part has a meaning (CalVer projects do use dates). The exit ticket checks this.
- **Not defining the public API** (command options? output columns? file names?). Write it down in the README first.
- **Release notes copied from `git log`.** Rewrite them for users: what can they do now, what must they change.
- **Tagging before CI is green,** or tagging a branch that is not `main`.
- **Re-using a version number** after a bad release. Never move a published tag; release a new PATCH.

## Fallbacks

- **Tier 1:** tags, `CHANGELOG.md` and `git describe` work offline; skip publishing on the host.
- **Tier 0:** the change cards, then write the next three version numbers and release notes for an imaginary tool on paper.

## Differentiation

- **Support:** fix the public API for the team (e.g. "the command options and the output CSV columns").
- **Stretch:** the extension quest (release on tag push); SemVer FAQ (exercise 1); pre-release versions (`1.0.0-rc.1`).

## Evidence to collect

- Tags `v0.1.0`, `v0.2.0`, `v0.2.1` on commits reached through PRs with green CI.
- `CHANGELOG.md` in Keep a Changelog format with *Unreleased* on top, and a published release with user-facing notes.

## Answer key

- **Lab 1:** see the card answers above.
- **Lab 4:** `git describe --tags` prints e.g. `v0.2.1-1-g3f2a9c1`: nearest tag, commits since it, `g` + short commit id.
- **Lab 5:** `git log v0.1.0..v0.2.1 --oneline` lists the commits between the releases; the user-facing notes group them as Added / Fixed.
- **Parsons:** renamed a command → MAJOR; new option → MINOR; typo fix → PATCH; README improvement → none.
- **Exit 1:** when a change is incompatible with the public API. **2:** `CHANGELOG.md` in the repository (summarised in release notes). **3:** False under SemVer (CalVer does use dates).
- **Free-resource 1:** fix the problem and release a new minor version that restores compatibility; document the bad version; do not change the released version. **5:** e.g. Python 2 → 3 (print became a function, strings became Unicode).

## Extension quest

A workflow with `on: push: tags: ["v*"]` and a step that creates a release, e.g. `gh release create "$GITHUB_REF_NAME" --generate-notes` with `GH_TOKEN: ${{ github.token }}` and `permissions: contents: write`. This book's own `.github/workflows/book.yml` attaches the PDF to each published release in a similar way.
