# Teacher guide — Module 3: Continuous integration (3 periods)

**Goal:** students write a CI workflow, read its logs, reproduce and fix a failing run, and make green CI a rule for merging into `main`. They should also be able to say what CI cannot prove.

**Timing:** Period 1: hook 5 · "Understand it" 20 · pipeline relay 15. Period 2: "See it" 5 · lab steps 1–3 35. Period 3: lab steps 4–6 35 · Parsons and exit ticket 5.
**Materials:** cards for the relay (push card, three paper projects, one with a hidden broken link); each team's capstone repo started from `practice-repos/g12-capstone-starter`; Actions enabled (GitHub) or a registered runner (Forgejo).

## Before class (allow time the first time)

- **Forgejo:** Actions needs a runner (`forgejo-runner`) registered on the LAN server. Test one workflow before class: `offline/forgejo-lan/` has not been tested on real school hardware, so budget time.
- **GitHub:** Actions minutes are free for public repositories; private repositories have a monthly quota. Check the current limits for your organisation.
- **Pin action versions** (`actions/checkout@v4`, not `@main`).
- Note for lab step 6: the starter's `data/sample.csv` has only 3 data rows, so a check for "at least 10 rows" fails at first. That is intended: students add rows, or set the minimum to what the data should have.

## Board drawing (copy this)

```text
 push / PR -> trigger (on:) -> runner: clean machine -> checkout -> steps -> ✓ / ✗ on the PR
                                                                     |
                                       branch protection: ✗ blocks the merge into main
```

## Common errors

- **"Green CI means no bugs."** CI only proves the checks you wrote passed. The exit ticket checks this.
- **YAML indentation** errors: the workflow does not even start. Use two spaces, no tabs; read the error on the Actions page.
- **Forgetting `actions/checkout`:** the checks run on an empty folder (the relay shows why).
- **"It works on my machine":** CI starts clean. Reproduce failures in a fresh clone.
- **Fixing CI by deleting the failing check.** Fix the code or data instead.
- **Workflow file in the wrong folder:** `.github/workflows/` (GitHub) or `.forgejo/workflows/` (Forgejo).

## Fallbacks

- **Tier 1:** run the same steps by hand in a fresh clone: `git clone . /tmp/ci-test && cd /tmp/ci-test && bash check.sh`. This imitates the clean machine.
- **Tier 0:** the pipeline relay with paper projects, then write the workflow on paper and "run" it as a class.
- **Runner not working on the day:** Tier 1 by hand, and show this book's own Actions page as an example.

## Differentiation

- **Support:** give the minimal workflow (as in Grade 10 Module 8) and let the student only change the step.
- **Stretch:** a second job; `pre-commit` (exercise 4); the extension quest (`workflow_dispatch`, `schedule`).

## Evidence to collect

- A red run on a PR, the log line that explains it, the fix, and a green run.
- Branch protection on `main` requiring CI, and the data-validation step (lab step 6).

## Answer key

- **Relay:** without checkout, the checks run on nothing (or on an empty folder).
- **Lab 1:** this repo's `ci.yml` runs on every PR and push to `main`: checkout, set up Python, install requirements, front-matter check, dataset licence gate, relative link check, markdownlint (not blocking), strict site build, practice-repo smoke test. Any failing step except markdownlint makes it red.
- **Lab 3:** the run fails with `bad row: 7,bad row without a value` (2 fields instead of 3). `bash check.sh` locally shows the same.
- **Lab 6:** e.g. `[ "$(tail -n +2 data/sample.csv | wc -l)" -ge 10 ] || { echo "too few rows"; exit 1; }` (fails on the starter until rows are added; see above).
- **Parsons:** push → workflow triggers → steps run → pass/fail shown on PR → merge allowed or blocked.
- **Exit 1:** events such as push, pull_request, schedule and manual dispatch. **2:** so only reviewed changes with green checks reach it. **3:** False.
- **Free-resource 2:** `on` = events that start the workflow; `jobs` = groups of steps that run on one machine; `runs-on` = the kind of machine; `steps` = commands or actions in order. **3:** a runner is a program on a machine that picks up and runs jobs; it is registered with a token from the server's settings. **4:** pre-commit catches problems before they are committed, on your PC; CI checks everyone's changes on a clean machine and can block merges. **5:** it copies each practice repo to a clean folder and runs its `check.sh`, so a broken starter is caught before it reaches a classroom.

## Extension quest

Add `workflow_dispatch:` under `on:` for a manual run button, and `schedule: - cron: "0 6 * * 1"` for a weekly run (Mondays 06:00 UTC) of an external link check.
