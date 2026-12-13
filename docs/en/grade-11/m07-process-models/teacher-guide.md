# Teacher guide — Module 7: Process models in Git (2 periods)

**Goal:** students can describe waterfall, iterative and agile models (Scrum, XP) and point to where each idea lives in a Git repository: backlog → issues, sprint → milestone, increment → tag, review → PR, CI → automatic checks. They already lived one in the Grade 10 team project.

**Timing:** Period 1: hook 5 · "Understand it" 25 · two timelines 10. Period 2: PRIMM lab 35 · Parsons and exit ticket 5.
**Materials:** chart paper and markers (two timelines per group); this book's repository history (or the Grade 10 team repos); the mapping table from the lesson.

## Placement

In the Nepal example, the Grade 12 syllabus has a unit on the software development process (waterfall, agile with Scrum and XP, requirements, Gantt charts, testing). This module is a Git-flavoured preview and may move to Grade 12. Keep it conceptual; students can use the mapping table as concrete examples in written exam answers.

## Board drawing (copy this)

```text
 WATERFALL  |requirements|design|build|test|release|     first working thing: week 8
                                     ^ week 5: head teacher changes the menu -> expensive
 AGILE      |sprint 1 *|sprint 2 *|sprint 3 *|sprint 4 *|  * = demo + small release (tag)
                                     ^ week 5: becomes an issue in sprint 3 -> cheap
```

## Common errors

- **"Agile means no planning."** Planning happens every sprint. The exit ticket checks this.
- **"Waterfall is always wrong."** It suits fixed, well-understood requirements (e.g. regulated systems).
- **Confusing a sprint with a branch.** A sprint is a time box (a milestone); many branches live and die inside it.
- **Mapping one artefact to one model only.** Issues and PRs appear in almost every model; what differs is how often things are released and reviewed.

## Fallbacks

- **Tier 0:** two timelines, then the paper Scrum cycle (exercise 4) and the Parsons matching.
- **No server:** lab steps 1–3 work on a local clone or bundle; step 4 (milestones) can be done on paper.

## Differentiation

- **Support:** give a half-filled comparison table (lab step 5) with one example per row.
- **Stretch:** the extension quest (pair-programming trailers, an XP practice); exercise 2 (long-running vs topic branches).

## Evidence to collect

- The two-timelines chart with the answers to "which copes better?" and "when does the head teacher first see something working?".
- The one-page comparison table with examples from the Grade 10 project (lab step 5).

## Answer key

- **Two timelines:** agile copes better: the change becomes an issue in the next sprint. In waterfall the head teacher first sees a working site at release (week 8); in agile at the first demo (week 2).
- **Lab 1:** this book's repository looks iterative: a series of editions (0.1, 0.2, 0.3), each a larger PR merged and released.
- **Lab 2:** agile/iterative with topic branches shows more branches and merges; waterfall-style history tends to be long-lived branches merged rarely.
- **Lab 3:** issues = backlog, `v1.0.0` tag = increment, weekly demo = sprint review, `RETRO.md` = retrospective.
- **Parsons:** backlog → issues; increment → tag; review → PR; sprint → milestone; CI → automatic checks.
- **Exit 1:** iterative/agile. **2:** a release tag (with its merged PRs). **3:** False: planning happens every sprint.
- **Free-resource 1:** centralized ↔ waterfall-style single line; feature branch ↔ agile/Scrum; Gitflow ↔ scheduled releases; forking ↔ open source. **2:** long-running branches suit staged, scheduled releases; topic branches suit short iterations.

## Extension quest

A trailer on the last lines of the message: `Co-authored-by: Student 12 <s12@example.invalid>`. GitHub shows both avatars and names on the commit (Forgejo shows the trailer in the message). Use pseudonymous emails.
