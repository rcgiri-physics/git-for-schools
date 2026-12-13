# Teacher guide — Module 3: Triage and picking an issue (1 period)

**Goal:** students judge an issue's size and clarity, pick one they can finish, ask a good question, and claim it properly before starting. Finishing a small useful issue beats starting a big one.

**Timing:** hook 5 · "Understand it" 10 · issue rating 10 · lab 15 · Parsons and exit ticket 5.
**Materials:** 10 prepared issues in the curriculum repo (or printed on cards for Tier 0); a rating sheet per pair (size S/M/L, clarity 1–3, skill needed, predicted time).

## Before class: prepare 10 issues (mix of sizes)

| Size | Examples |
|---|---|
| S | a typo in a lesson; a missing glossary word; a broken relative link; a better local-context example; an exercise answer missing from a teacher guide |
| M | a new Parsons card set for one module |
| L | a new practice repo (to show what *not* to pick first) |

Label them `good-first-issue` / `student-friendly` as appropriate. During the lab, **act as a kind, prompt maintainer**: reply to claims within the lesson.

## Board drawing (copy this)

```text
 good first issue =  small  +  clear (says where)  +  labelled  +  unclaimed  +  project replies
 claim:  "I'd like to work on this. My plan: 1… 2… 3…  Should I …?"   -> wait for "go ahead"
```

## Common errors

- **"Bigger issues are always better."** A finished small one is worth more. The exit ticket checks this.
- **Starting without claiming**, then finding someone else already did it.
- **Claiming several issues at once.** One at a time.
- **Spam for points** at events like Hacktoberfest. Set class rules: quality over quantity, only listed repos.
- **Vague questions** ("how do I do this?"). Ask about one specific thing.

## Fallbacks

- **Tier 0:** printed issue cards; claims on sticky notes; the teacher replies on paper as maintainer.
- **Tier 1:** issues printed from the server earlier; claims written in a shared text file in the class bundle.

## Differentiation

- **Support:** pre-select three S issues for the student to choose from.
- **Stretch:** write a good first issue for the book (exercise 4); the extension quest (triage without solving).

## Evidence to collect

- The rating sheet with predicted times, and each student's claim comment with a 3-step plan (lab steps 4–5).

## Answer key

- **Rating:** the S issues above should be rated S with clarity 2–3; the practice-repo issue L.
- **Lab 3:** on GitHub, search `is:issue is:open label:good-first-issue` or click the label; on Forgejo, filter by label in the issue list.
- **Parsons:** read issue → ask question → comment "I'll work on this" → branch → PR.
- **Exit 1:** small, clear, says where, labelled, unclaimed, and the project replies. **2:** avoids duplicate work and gets feedback on the plan before you start. **3:** False: finishing a small useful one is better.
- **Free-resource 3:** sample class rules: only repos the teacher lists; one real change per PR; never PRs that only add your name or change whitespace.

## Extension quest

Useful triage without solving: confirm the bug still happens, add exact steps to reproduce, link the file and line, or point to a duplicate issue.
