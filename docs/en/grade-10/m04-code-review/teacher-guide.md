# Teacher guide — Module 4: Code review with a checklist (2 periods)

**Goal:** students review a PR systematically with a checklist and write comments that are **specific, kind and actionable**, and authors answer feedback without taking it personally. Reviewing teaches more than writing, so the quality of review comments is what you grade.

**Timing:** Period 1: hook 5 · "Understand it" 15 · rewrite the comments 15 · "See it" 5. Period 2: PRIMM lab 35 · Parsons 5 · exit ticket 5.
**Materials:** 10 unhelpful-comment cards per pair (below); a printed diff with 5 planted problems (below) for Tier 0 and exercise 4; open PRs from Module 3 to swap between pairs; the review checklist from the lesson, printed.

## Before class

- Make sure every pair has an open PR (from Module 3) that another pair can review, or prepare printed diffs.
- Print the planted-problem diff (below).
- Remind yourself: AI-generated code gets the same review as any other code. Say so in class.

## Unhelpful comment cards

`ugly` · `wrong` · `no` · `why??` · `this is stupid` · `fix` · `LGTM` (on a huge PR) · `you did it again` · `I would never do it like this` · `?`

Sample rewrites: `ugly` → "Could we use the school colour (#1a4d8f) for this heading, like the other pages?" · `wrong` → "Line 12 links to `abuot.html`; should it be `about.html`?" · `why??` → "Why did you move the menu below the photo? I think visitors might miss it." · `LGTM` on a huge PR → "This is a lot to review at once. Could you split the gallery and the menu into two PRs?"

## Printed review: planted problems (exercise 4)

1. broken link `href="galery.html"`; 2. a 10-digit phone number of a "student" (private data); 3. typo "Libary"; 4. `<img src="gate.jpg">` with no `alt` text; 5. commit message `stuff`.

## Board drawing (copy this)

```text
 GOOD COMMENT =  specific   (which line, what exactly)
              +  kind       (about the work, not the person)
              +  actionable (what could be done)
 + label it:   praise / question / suggestion / must-fix
```

## Common errors

- **"Reviewing is only for experts."** Anyone can spot unclear text, broken links, missing checks and private data. The exit ticket checks this.
- **Rubber-stamping** (`LGTM` without reading). Require the filled checklist before *Approve*.
- **Comments about the person** ("you always…"). Rewrite as comments about the code.
- **Authors arguing in every reply.** Teach: thank, then either fix or explain why not, once.
- **Reviewing without running it.** Check out the branch and open the page or run `bash check.sh`.

## Fallbacks

- **Tier 0:** printed diffs and sticky-note comments for the whole lab; exercise 4 as the practical.
- **Tier 1 (no server):** review `.patch` files from Module 3 on screen or on paper.
- **No internet:** exercises 1–3 need internet; use 4.

## Mini-rubric for review comments (6 points)

Specific (2) · kind (2) · actionable (2). Grade the best two improvement comments per student.

## Differentiation

- **Support:** sentence starters: *"On line … I noticed …"*, *"Could we …?"*, *"I liked … because …"*.
- **Stretch:** the extension quest (suggested changes); classify the comments in a real open-source PR (exercise 3).

## Evidence to collect

- Each student's review: checklist filled, 2 praise + 2 improvement comments on specific lines, a summary and a decision (approve / request changes).
- The team's `REVIEW.md` (lab step 6).

## Answer key

- **Lab 1:** any reasoned prediction; usually links, file paths or anything with personal data.
- **Lab 5:** a newcomer should be able to follow the why from the description and the threads; if not, the PR description needs more.
- **Parsons:** match each unhelpful comment to a kind, specific rewrite (samples above).
- **Exit 1:** specific, kind, actionable (about the work). **2:** the checklist: does what the issue asks, small, clear, runs and checks pass, nothing private. **3:** False.
- **Free-resource 2:** e.g. keep it public, be patient, ask clarifying questions, assume good intent. **3:** a table classifying at least five comments. **4:** the five planted problems above.

## Extension quest

On GitHub, the ± ("Add a suggestion") button in a line comment inserts a `suggestion` block; the author clicks *Commit suggestion* to apply it. Forgejo has no one-click suggestions; paste the exact replacement in a code block instead.
