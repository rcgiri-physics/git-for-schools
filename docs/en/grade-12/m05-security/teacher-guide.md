# Teacher guide — Module 5: Security, secrets and supply chain (2 periods)

**Goal:** students keep secrets and private data out of repositories, find a leaked secret in history, respond to a leak in the right order (revoke first), and can explain signed commits and supply-chain basics. Deleting a file does not remove it from history.

**Timing:** Period 1: hook 5 · "Understand it" 25 · "where is the secret?" 10. Period 2: "See it" 5 · PRIMM lab 30 · Parsons and exit ticket 5.
**Materials:** printed "repository snapshots" (history with diffs, a `.gitignore`, a CI log, a README screenshot) with four planted leaks; a **throwaway** practice repo per pair; optionally `gitleaks` installed on lab PCs.

## Safety rules (say them at the start)

- **Fake secrets only.** Never ask students to use real credentials, real tokens or real student data.
- **History rewriting** (`git filter-repo`) is a teacher demonstration only, on a throwaway repo.
- Connect to the school's own data-protection rules for student records.

## Before class

- **gitleaks:** command names changed between versions (`gitleaks detect` vs `gitleaks git`). Check `gitleaks --help` on the lab build.
- gitleaks' generic rules look for long, random-looking values. A short value like `FAKE-123` will probably **not** be flagged. That is a useful lesson in itself (scanners miss things); for a value the scanner does catch, generate a fake with `openssl rand -hex 20` and label it clearly as fake.
- Prepare the four planted leaks: a key in an old diff, a phone number in test data, a token printed in a CI log, a password in a README example.

## Board drawing (copy this)

```text
 leak response, in this order:
  1 REVOKE the key     (it is already copied; deleting it from the repo does not help)
  2 ROTATE: make a new one, store it outside the repo (.env, CI secrets)
  3 REMOVE it from the code
  4 CHECK if it was used
  5 CLEAN history if needed (maintainer, coordinate with everyone who cloned)
  6 TELL the team
```

## Common errors

- **"Private repos mean secrets are safe."** Everyone with access, every clone, every backup and every CI log has them. The exit ticket checks this.
- **Deleting the file and committing** as the fix. The secret is still in earlier commits: `git show <old-id>:config.py`.
- **Cleaning history first, revoking later.** Bots copy public keys within minutes: revoke first.
- **Committing `.env`** because `.gitignore` was added later. `git rm --cached .env`.
- **Printing secrets in CI logs** (`echo $API_KEY`) for debugging.

## Fallbacks

- **Tier 0:** the "where is the secret?" activity with printouts, then write the incident checklist on paper.
- **Tier 1 without gitleaks:** `git log -p -S FAKE-123` and `git grep` are the scanner.
- **No internet:** skip lab step 5 (verified commits on the host) or show a screenshot prepared in advance.

## Differentiation

- **Support:** give the incident checklist with the steps out of order to sort.
- **Stretch:** a pre-commit hook that blocks `.env` (exercise 5); signing a tag vs a commit (exercise 3); the extension quest (teacher demo of `filter-repo`).

## Evidence to collect

- The pair's practice repo log showing the fake key, its removal, and the safe version (`.env` ignored, `.env.example` committed).
- `SECURITY.md` in the capstone with the incident checklist.

## Answer key

- **Snapshots:** four leaks: the key in the old diff, the phone number in test data, the token in the CI log, the password in the README example.
- **Lab 1:** `git log -p -S FAKE-123` shows the commit that added the key.
- **Lab 2:** no: `git show <old-id>:config.py` still prints `API_KEY = "FAKE-123"`.
- **Lab 3:** a minimal `app.py`: `import os; print("key starts with", os.environ["API_KEY"][:4])`; with `API_KEY=FAKE-456 python app.py` it prints `key starts with FAKE`. `.env` is ignored; `.env.example` holds `API_KEY=` with no value.
- **Lab 4:** depends on the value (see "Before class"): a long random fake is found with the file, line and commit; `FAKE-123` probably is not.
- **Lab 5:** *Verified* means the commit was signed with a key the host links to that account.
- **Parsons:** revoke the key → create a new one → remove from the code → rewrite history if needed → tell the team.
- **Exit 1:** No: it stays in earlier commits and in every clone. **2:** `.env`, keys, local databases, generated files: anything secret or regenerable. **3:** False.
- **Free-resource 2:** add gitleaks' hook to `.pre-commit-config.yaml` (`repo: https://github.com/gitleaks/gitleaks`, `hooks: - id: gitleaks`, with a pinned `rev`). **3:** a signed tag vouches for a release point; signed commits vouch for each commit's author. **5:** e.g. a local hook with `files: '(^|/)\.env$'` that always fails, or `forbid-new-submodules`-style hooks from `pre-commit-hooks`.

## Extension quest

`git filter-repo --replace-text expressions.txt` rewrites every commit, replacing matching text (e.g. a key) with `***REMOVED***`. All commit ids change, so everyone with a clone must re-clone or rebase; otherwise an old clone can push the secret back.
