# Teacher guide — Module 1: Issues as a to-do list (1 period)

**Goal:** students write issues that anyone could act on (verb-first title, what and why, done-when), assign each to one person, and close one from a commit. From here on, every piece of team work in Grade 10 starts as an issue.

**Timing:** hook 5 · "Understand it" 10 · kanban wall 15 *or* online lab 20 · exit ticket 5. With a short period, do the wall *or* the online lab, not both.
**Materials:** sticky notes and a wall or board divided into **To do · Doing · Done**; one team repository per team on the class server (Tier 2) or host (Tier 3); printed paper-sort set (below).

## Before class

- Create one repository per team (4 students) with a `README.md`, so issues and boards are available. On Forgejo, check that the Issues and Projects tabs are switched on.
- Accounts: learners 13+ only, teacher-managed and pseudonymous. Tier 0/1 teams use the paper wall for the whole chapter.
- Decide the team project now: the **School Website** runs through Modules 1–9.

## Board drawing (copy this)

```text
 TITLE      Add contact page to the school website      <- verb first, one task
 WHAT/WHY   Parents can't find the phone number...
 DONE WHEN  contact.html exists, linked from the menu,   <- someone else can tick it
            shows phone and address
 LABEL      feature        ASSIGNEE  one person          MILESTONE  v1.0
```

Next to it: `git commit -m "Add contact page (closes #4)"` closes issue 4 when it reaches the default branch.

## Common errors

- **"Issues are only for bugs."** Features, docs, questions and ideas are issues too. The exit ticket checks this.
- **Vague titles** (`fix it`, `website bad`). Ask: could a new team member start work from the title alone?
- **Several tasks in one issue** ("fix the about page and gallery and menu"). Split it; one issue, one task.
- **Assigned to "everyone".** Then nobody owns it. One assignee.
- **`closes #N` in a commit on a branch** does not close the issue until it is merged into the default branch.
- **Kanban overload:** a person has five notes in *Doing*. Enforce the limit of two.

## Fallbacks

- **Tier 0/1 (no server):** the kanban wall is the issue tracker for the whole chapter. Number the notes (#1, #2 …) so commit messages can still say `closes #4`.
- **One computer:** the class writes issues on paper, then one scribe enters the best five on the projector.
- **Short period:** wall or online lab, not both.

## Paper sort (free-resource exercise 4)

| # | Issue | Verdict | Rewrite |
|---|---|---|---|
| 1 | `help` | fix it | `Explain how to add a new page in the README` |
| 2 | `Make site better` | fix it | split into concrete tasks, e.g. `Make the menu readable on phones` |
| 3 | `Add festival dates for 2083 BS to festival.html` | good | — |
| 4 | `ERROR!!!` | fix it | `Gallery images do not load on index.html` (+ steps to reproduce) |
| 5 | `Fix the about page and gallery and menu` | fix it | three issues, one per page |
| 6 | `Replace "Libary" with "Library" on index.html` | good | — |
| 7 | `colours` | fix it | `Use the school colours (blue, white) for the header` |
| 8 | `Add contact page with phone and address` | good | — |
| 9 | `Someone should do the photos` | fix it | `Add five photos of the science fair to the gallery` (+ assignee) |
| 10 | `Footer link to the old website is broken` | good | — |

## Differentiation

- **Support:** give a fill-in-the-blanks issue card: *Title (verb first) / Why / Done when*.
- **Stretch:** the extension quest (issue templates); a milestone with a due date; labels with a colour key.

## Evidence to collect

- Five issues per team (lab step 3), checked with the rubric: clear verb-first title, why, done-check, one task, one assignee.
- One issue closed by a commit message.

## Answer key

- **Lab 2:** `Add contact form to the school website` is the good one: it says what, where, and is one task. `fix it` and `website bad` say neither what nor where.
- **Lab 5:** the issue's author, people assigned to it, and anyone who commented or is watching the repo.
- **Lab 6:** the issue closes when the commit with `closes #N` reaches the default branch.
- **Parsons:** open → discuss → assign → work on a branch → close with a commit message that mentions it.
- **Exit 1:** title, what/why, done-when. **2:** one person who owns the task. **3:** False: features, docs, questions and ideas too.
- **Free-resource 1:** e.g. GitHub's Hello World creates the repo and branch on the website; the class server's Issues tab is in a different place / is switched on per repository. **2:** a clear issue has a specific title, steps or context, and a definition of done. **3:** Codeberg docs have pages on labels and on project boards (Kanban).

## Extension quest

An issue template is a Markdown file with front matter (`name`, `about`) and headings like *What happened / What should happen / Steps*. This repository's templates are in `.github/ISSUE_TEMPLATE/` (for example `bug.md`).
