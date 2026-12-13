# Teacher guide — Module 6: Commit and team conventions (1 period)

**Goal:** students write full commit messages (summary, blank line, body that explains why, issue reference), can use Conventional Commits where a project asks for them, and agree team rules in a `CONVENTIONS.md`. The aim is readability for future readers, not a rigid standard.

**Timing:** hook 5 · "Understand it" 10 · message makeover 15 · lab 10 · Parsons and exit ticket 5. Lab steps 3–5 can be homework if short.
**Materials:** the 8 bad messages (below) with a one-line description of each change, printed per pair; each student's Grade 10 team repo and a clone of this book's repo.

## Bad messages for the makeover (with the change behind each)

| Bad message | What actually changed | Sample rewrite (Conventional Commits) |
|---|---|---|
| `update` | festival dates for 2083 added to `festival.html` | `docs(festival): add 2083 festival dates` |
| `fix bug` | gallery images had wrong paths | `fix(gallery): correct image paths` |
| `changes` | menu order changed to Home, About, Gallery | `style(menu): order links Home, About, Gallery` |
| `asdf` | added a check for missing alt text | `ci: check every img has alt text` |
| `final version` | release notes for v1.0.0 | `docs: add release notes for v1.0.0` |
| `did stuff for gallery and fixed menu and readme` | three unrelated changes | split into three commits |
| `Fixed the thing Sita said` | broken link to `about.html` (#14) | `fix(menu): repair link to about.html` + body `Closes #14` |
| `WIP` | half-finished contact form | do not commit to a shared branch; or `feat(contact): add form layout (no submit yet)` |

Each full message also gets a body explaining *why*, and a reference (`Closes #N`) where there is an issue.

## Board drawing (copy this)

```text
 fix(menu): repair link to about.html        <- summary: ~50 chars, max 72, imperative
                                             <- blank line
 The About link pointed to abuot.html after  <- body: WHY, and any trade-offs
 the rename in #12, so visitors got a 404.
                                             <- blank line
 Closes #14                                  <- reference
```

## Common errors

- **"Messages are only for me."** They are for every future reader, including teammates, reviewers and tools that build changelogs. The exit ticket checks this.
- **Body explains *what* line by line** (the diff already shows that) instead of *why*.
- **One commit for several unrelated changes.** Split it.
- **Over-formalising:** arguing for 10 minutes about `chore` vs `refactor`. Readability first.
- **The `.gitmessage` template applies only without `-m`.** Students who keep typing `-m` never see it.

## Fallbacks

- **Tier 0:** the makeover on paper, then swap and check; draw the board template in notebooks.
- **No internet:** compare `git log --oneline` of the team repo with this book's repo from a bundle.

## Differentiation

- **Support:** give the summary line; the student writes only the body.
- **Stretch:** Conventional Commits FAQ (exercise 1); the extension quest (changelog tools); `git log --grep` with regular expressions.

## Evidence to collect

- The 8 rewritten messages and the team's `CONVENTIONS.md` (messages, branches, merge vs rebase, review).

## Answer key

- **Lab 2:** short, verb-first summaries make `git log --oneline` readable; compare a team repo with "update/fix" lines.
- **Lab 3:** a commit without `-m` opens the editor with the template's comment lines; lines starting with `#` are removed from the final message.
- **Lab 4:** `git log --grep="fix"` lists commits whose message contains "fix"; `--author` filters by author name or email.
- **Parsons:** summary → blank line → body (why) → issue reference.
- **Exit 1:** about 50, at most 72 characters. **2:** why the change was made (and trade-offs). **3:** False.
- **Free-resource 1:** if a commit fits more than one type, go back and make several commits where possible. **2:** e.g. *Pro Git* wraps the body at about 72 characters and uses the imperative mood ("Fix bug", not "Fixed bug"). **3:** the clearest option says what changed and why, briefly. **4:** evidence: several messages showing the pattern (e.g. `type(scope):` prefixes, or plain imperative summaries).

## Extension quest

Tools such as *conventional-changelog*, *git-cliff* or *release-please* build a changelog from Conventional Commits: `feat` commits go under *Features*, `fix` under *Bug Fixes*, grouped by version tag.
