# Teacher guide — Module 6: Releases (1 period)

**Goal:** students mark a finished version with an **annotated tag**, publish a release with notes, and keep a changelog. The image to land: a tag is a **paper clip** that stays on one commit; a branch is a **sticky note** that moves.

**Timing:** hook 5 · "Understand it" 10 · unplugged 5 · lab 20 · Parsons and exit ticket 5.
**Materials:** the class magazine card row from Grade 8 (or any card row), a paper clip labelled *v1.0*, a sticky note *main*; team repos with merged PRs.

## Before class

- Each team's `main` should have a few merged PRs from Modules 3–5.
- Check that students can push tags to the server and see the *Releases* (or *Tags*) page.
- Semantic versioning stays light here (MAJOR.MINOR.PATCH, nothing more); the full rules are in Grade 12 Module 4.

## Board drawing (copy this)

```text
  c1 -- c2 -- c3 -- c4 -- c5
              ^           ^
           (v1.0.0)     [main]   <- main moves on; the tag never does
```

Beside it, the release-notes headings: **Added · Changed · Fixed**, with issue numbers.

## Common errors

- **"The tag moves when I commit."** No, it stays on its commit forever. The exit ticket checks this.
- **Tag not pushed:** `git push` does not send tags. `git push origin v1.0.0`.
- **Lightweight tag by accident** (`git tag v1.0.0` without `-a -m`). It works, but has no author, date or message; use annotated tags for releases.
- **Tagging the wrong commit** (a branch, not `main`). Check `git log --oneline --decorate` first.
- **Release notes that list commits** instead of what changed for users.

## Fallbacks

- **Tier 1 (no server):** tags and changelog only; skip the server release page. Tags travel in `git bundle create … --all`.
- **Tier 0:** the paper-clip activity, then write release notes for the class magazine on paper.
- **Short of time:** skip the server *Release* page; do tags and changelog.

## Differentiation

- **Support:** give a changelog skeleton with `## [Unreleased]` and `## [1.0.0] - <date>` and the three headings.
- **Stretch:** the extension quest (`git describe`); tag an older commit (exercise 1); Learn Git Branching `mixed4`–`mixed5`.

## Evidence to collect

- An annotated tag `v1.0.0` pushed to the server and a release (or tag) page with notes.
- `CHANGELOG.md` merged via a PR, with an empty `## [Unreleased]` section on top.

## Answer key

- **Lab 1:** before tagging, `git tag` prints nothing (or the Grade 9 `v1.0` if the repo was reused).
- **Lab 3:** the tag stays on the old commit; `git log --oneline --decorate` shows `tag: v1.0.0` one commit below `HEAD -> main`.
- **Lab 4:** `git log --oneline v1.0.0..main` lists the commits made after the release; `git diff v1.0.0 main --stat` lists the files they changed.
- **Parsons:** main is ready → tag → push tag → release notes → announce.
- **Exit 1:** one exact commit (a version), permanently. **2:** what changed for users: added, changed, fixed (with issue numbers). **3:** False.
- **Free-resource 1:** `git tag -l "v1.*"` lists matching tags; tag an older commit with `git tag -a v0.9 <commit-id> -m "…"`. **2:** e.g. changelogs are for humans, newest first, one entry per version, dates in YYYY-MM-DD. **3:** level done. **5:** this book's `CHANGELOG.md` uses one heading per version with its date (`## 0.3.0 — 2026-10-12`), with bullet points under each rather than Added/Changed/Fixed.

## Extension quest

`git describe` prints something like `v1.0.0-2-g9d1e4a7`: the nearest tag (`v1.0.0`), the number of commits since it (`2`), and `g` + the short commit id (`9d1e4a7`). On the tagged commit itself it prints just `v1.0.0`.
