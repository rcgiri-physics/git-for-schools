# Teacher guide — Module 9: Team project, School Website (3 periods over ~3 weeks)

**Goal:** a team of four runs a small real project with everything from Grade 10: a charter, issues and a board, branches and PRs with a review for every change, a release, a published site and a retrospective. Each member must be **visible** in the history.

**Timing:** Period 1 (week 1): charter and ≥ 10 issues, skeleton pages. Period 2 (week 2): weekly demo and review clinic. Period 3 (week 3): release `v1.0.0`, publish, retrospective, vivas (3 minutes each). Teams need lab access **between** periods: book it in advance.
**Materials:** a team repo per team on the class server with the `g10-school-website` starter; the board (host project board or a wall); printed rubric and viva questions (below); projector for demos.

## Before class

- Create team repos, protect `main`, and (if available) enable the CI workflow from Module 8.
- Book lab time between the three periods.
- Agree the privacy rule with the class: no student names, photos, marks or phone numbers on the site.

## Board drawing (copy this)

```text
 issue -> branch -> commits -> PR -> CI ✓ -> review -> merge -> (weekly) demo -> (end) release
   ^                                                                      |
   +-------------------- new issues from feedback ------------------------+
```

## Common errors

- **Roles treated as jobs** ("I'm the tester, so I don't write code"). Roles are hats: everyone writes code and reviews.
- **Direct pushes to `main`.** Protect `main`; every change goes through a PR with one approval from someone else.
- **Three "About" pages again:** issues without assignees. Every issue gets one owner on the board.
- **Last-day integration:** branches that live for two weeks conflict badly. Pull `main` at the start of every session; small PRs.
- **Retrospective that blames people.** The three questions are about the process.

## Fallbacks

- **Tier 1:** one shared USB "server" bundle per team, and a teacher-run integration session each week where the teacher merges bundles on their laptop.
- **Few computers:** pairs inside the team share a PC; each still commits under their own pseudonym.
- **No Pages host:** publish on the LAN server for the exhibition (Module 7).
- **Alternative project:** a small Python app (quiz, unit converter) with the same process. Django is optional enrichment only.

## Rubric (out of 15)

| Criterion | Points |
|---|---|
| Individual contribution visible in history (≥ 5 commits each) | 3 |
| ≥ 2 PRs reviewed per student, with useful comments | 3 |
| Issues linked to PRs (`Closes #N`), board kept up to date | 2 |
| `v1.0.0` tagged, release notes, site published | 3 |
| `RETRO.md` answers the three questions honestly | 1 |
| Viva on one design decision | 3 |

**Fairness:** read messages and reviews, not only counts. Students with fewer but larger, well-reviewed commits can still score well.

## Viva questions

- "Show me a PR you reviewed. What did you ask for and why?"
- "Why is this branch named like this?"
- "What would you do if your PR had a conflict now?"
- "Show me where in the history I can see your work."

## Differentiation

- **Support:** give the team a starter list of 10 issues to adapt; assign roles for week 1.
- **Stretch:** CI on PRs, a `404.html`, a changelog in Keep a Changelog format, the Django enrichment.

## Evidence to collect

- `CHARTER.md`, the board, the graph, ≥ 10 issues, PRs with reviews, the `v1.0.0` tag and release notes, the live URL, `RETRO.md`.
- `git shortlog -s -n` per team (as a prompt, not a mark), and viva notes.

## Answer key

- **Parsons:** issue → branch → commits → PR → review → merge → demo.
- **Exit 2:** commits per person (`git shortlog -s -n`), PRs opened and reviewed, issues closed, review comments written.
- **Exit 3:** names of reviewers should be visible on each merged PR.
- **Free-resource 1:** usually the feature-branch workflow (one shared repo, a branch per issue, PRs) or forking if each member had a fork. **3:** `git shortlog v1.0.0..main` lists commits since the release, grouped by author.
