# Teacher guide — Module 8: Continuous integration, an introduction (1 period, optional)

**Goal:** students run a check script, read its message and **exit code**, add a check of their own, and can explain how CI runs checks automatically on every push or PR. They also see what a robot cannot check. This module is optional: skip to Module 9 if time is short.

**Timing:** hook 5 · "Understand it" 10 · robot game 5 · lab 20 · Parsons and exit ticket 5.
**Materials:** rule cards and paper "web pages" for the robot game; `practice-repos/g10-school-website` with `check.sh`; Git Bash; optionally, Actions enabled on the team repos.

## Before class

- If your GitHub organisation or Forgejo server has Actions enabled, add this workflow to each team repo so students see a real ✓ or ✗ on their PRs (GitHub: `.github/workflows/check.yml`; Forgejo: `.forgejo/workflows/check.yml`):

  ```yaml
  on: [push, pull_request]
  jobs:
    check:
      runs-on: ubuntu-latest      # Forgejo: the label of your runner
      steps:
        - uses: actions/checkout@v4
        - run: bash check.sh
  ```

- Without CI, everything works by running `bash check.sh` by hand.

## Board drawing (copy this)

```text
 push / PR  ->  robot runs check.sh  ->  exit code 0 -> ✓ pass
                                      ->  exit code 1 -> ✗ fail + message
 robot checks RULES. humans check MEANING (facts, writing, kindness).
```

## Common errors

- **"If the check passes, the page is perfect."** It only checks its rules. The exit ticket checks this.
- **Ignoring the message** and only looking at ✓/✗. Read the line that says which file and which rule.
- **`echo $?` after another command** shows that command's code, not the check's. Run it immediately after `bash check.sh`.
- **A new check that never fails:** test it with a page that breaks the rule before trusting it.
- **Editing the check to make it pass** instead of fixing the page.

## Fallbacks

- **Tier 1:** run the script by hand; that is still the whole idea of CI, without the automation.
- **Tier 0:** the robot game for the whole lab, with a second rule card students write themselves.

## Differentiation

- **Support:** give the alt-text check from the lesson ready to paste; students only test it.
- **Stretch:** the extension quest; read this book's `.github/workflows/ci.yml` (exercise 2); write a check for empty `<h1>`.

## Evidence to collect

- The broken-link message and exit code copied into a notebook (lab step 2).
- A PR that adds the new check, with evidence it was tested on a failing page.

## Answer key

- **Robot game:** a robot cannot notice bad writing, wrong facts or unkind words.
- **Lab 1:** `g10 ok`, and `echo $?` prints `0`.
- **Lab 2:** `ERROR: index.html links to missing aboot.html`, exit code `1`.
- **Lab 4:** the `<title>` rule: `ERROR: <page> has no <title>`.
- **Lab 5:** a page with `<img src="gate.jpg">` prints `ERROR: <page> has an image without alt text`.
- **Parsons:** change → run check → read message → fix → commit.
- **Exit 1:** pass or fail as an exit code (0 = pass) plus messages. **2:** it checks every change automatically and quickly, so humans can focus on meaning. **3:** False: it only checks its rules.
- **Free-resource 2:** this book's CI validates front matter and alignment, checks dataset licences, checks relative links, runs markdownlint (not blocking), builds the site in strict mode, and smoke-tests the practice repos. **3:** e.g. both use YAML workflow files in a folder in the repo, with `on:` triggers, `jobs:` and `steps:`; many GitHub actions run unchanged.

## Extension quest

Inside the loop: `[ "$f" = index.html ] || grep -q 'href="index.html"' "$f" || { echo "ERROR: $f has no link to index.html"; fail=1; }`.
