# Changelog

## Unreleased
- `tools/gfs`: an offline lab checker. `gfs check <exercise>` gives students ✓/✗ feedback with hints on their own repository for 13 labs across Grades 8–12; tested in CI by `tools/test_gfs.sh`.
- Printable classroom posters (`teachers/posters.md`): the commit cycle, the three places, merge conflicts in five steps, and the team routine.
- Markdown lint now blocks CI, with rules in `.markdownlint-cli2.yaml`. Existing pages were fixed (mostly blank lines around headings, lists and code blocks); a few lists that rendered as plain text now render as lists.
- Teacher guides for every Grade 9–12 module (34 new `teacher-guide.md` files, Grade 8 format); the book grows to ~330 pages.
- Grade 9 Module 6, lab step 2: import `facts.py` so `__pycache__/` actually appears.
- The PDF book is no longer committed to git. CI builds it (`.github/workflows/book.yml`) and attaches it to every GitHub release; the README and site link to the latest release's PDF.
- `tools/build_book.py` adds `--no-sandbox` when run as root (Docker/CI containers).
- ROADMAP rewritten for where the project is now (edition 0.3, pilot next); `book/STATUS.md` removed (the book plan is complete).
- `mkdocs.yml` now sets `strict: true`, so local builds match CI.

## 0.3.0 — 2026-10-12
- **Renamed to "Git for Schools"** and rewritten for a global audience; Nepal remains the origin story, an optional translation and an example curriculum mapping. Repo/site URLs now use `git-for-schools`.
- Country-specific examples in lessons generalized ("your country's open-data portal", "the students' home language"), with Nepal kept as a worked example.
- New README for first-time visitors; AI-assistance disclosure added to the README and the book preface.
- Originality check (`research/originality-check.md`): no copied text found against Pro Git, Git docs or GitHub Docs.
- PDF renamed to `book/dist/git-for-schools-book.pdf` and rebuilt.

## 0.2.0 — 2026-10-11
- **All 41 lessons rewritten in a "book" structure** (≈ 10k → 60k words): At a glance, Understand it, worked examples with real Git output, common mistakes, free-resource exercises, key points, new words and full teacher notes/answer keys. Grade 8 teacher guides expanded.
- New book chapters in `docs/en/book/`: preface, Part I *Teaching version control as a foundation*, Part VII *After Grade 12* (competency checklist, practical test, 4-week bridge course), Part VIII *Version control in any project*, Part IX *Books and further reading*, free-resource library (licences checked), cheat sheet, troubleshooting guide.
- Glossary expanded to ~130 terms; module template updated.
- Printable PDF book: `tools/build_book.py`, `book/book.yml`, `book/print.css` → `book/dist/git-for-nepal-book.pdf`.
- All external links checked on 2026-10-11.

## 0.1.0 — 2026-10-07
- Repo scaffold, licences, governance, CI gates.
- Grade 8 chapter ("Time Machine for My Work"), 7 modules.
- Grades 9–12 chapter outlines and core lessons (unpiloted).
- Teacher training outline, CDC policy brief draft (not sent), alignment files.
- Verified against CDC's Grade 11–12 curriculum and Class 10 textbook; Python/MySQL placement warnings added to Grade 9.
- Item banks for Grades 8–12, bilingual (en/ne) site build, learnGitBranching build script, practice-repo bundle script.
