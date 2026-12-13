# Teacher guide — Module 5: Remotes (2 periods)

**Goal:** students see that every clone holds the **whole history**, and that a remote is just another copy they exchange commits with. They can clone, push, pull, and recover from "rejected — fetch first" without help.

**Timing:** Period 1: hook 5 · "Understand it" 15 · acting out with card rows 10 · lab steps 1–3 10. Period 2: lab steps 4–7 35 · Parsons 5 · exit ticket 5.
**Materials:** three rows of commit cards for the acting-out; one repository per pair on the school server (Tier 2) or in a teacher-managed class organisation (Tier 3, learners 13+), with pseudonymous logins; or one USB stick per pair (Tier 1); a poster sheet per pair for the teamwork routine.

## Before class (allow an hour the first time)

- **Create one repo per pair** on the server and **test a clone and a push yourself** from a lab PC with a student login. Most lost time in this module is authentication.
- On every lab PC: `git config --global pull.rebase false`, so `git pull` merges and students do not see the "divergent branches" message.
- **Authentication:** use HTTP(S) with a pseudonymous account on the school server. Leave SSH keys for Grade 10. GitHub needs a personal access token, not a password, for HTTPS pushes: prepare tokens in advance or use the LAN server.
- **Privacy:** students under 13 must not create GitHub accounts. Use the LAN server ([`offline/forgejo-lan/`](https://github.com/rcgiri-physics/git-for-schools/tree/main/offline/forgejo-lan)) or teacher-managed accounts. Never real emails.
- Tier 1: put one starter bundle on each USB stick (`git bundle create share.bundle --all`).

## Board drawing (copy this)

```text
   laptop A                server (origin)               laptop B
 c1-c2-c3-c4   --push-->    c1-c2-c3-c4    --pull-->   c1-c2-c3-c4
                                 ^
               push is refused if the server has a commit you don't have:
               pull first, then push
```

Label `origin` ("the remote I cloned from") and write the routine: **pull · work (add, commit) · push**.

## Common errors

- **"GitHub is Git."** Git is the tool on your computer; GitHub, Forgejo and others are websites that host Git repositories. The exit ticket checks this.
- **"`git commit` sends my work."** No: commit is local; only `push` sends.
- **`rejected … (fetch first)` / `non-fast-forward`:** someone pushed first. `git pull`, resolve any conflict (Module 4), then `git push`.
- **Authentication failed:** wrong login or, on GitHub, a password instead of a token. Check before class.
- **Pushing to the wrong branch name** (`master` vs `main`): read `git status` and `git branch -a`.
- **Cloning inside another repo** (`ward-facts/ward-facts`): `pwd` before `git clone`.

## Fallbacks

- **Tier 1 (no network):** the bundle lab for the whole session. Partner A: `git bundle create share.bundle --all`; partner B: `git clone share.bundle ward-facts`, later `git pull share.bundle main`. Then swap directions.
- **Tier 0:** the acting-out activity with card rows, including the rejected push; then the Parsons sets.
- **Server down on the day:** switch to bundles; the concepts are identical.

## Differentiation

- **Support:** print the routine poster before class and tick each step. Pair students so one partner always reads Git's message aloud.
- **Stretch:** `git fetch` vs `git pull`; `git remote show origin`; the extension quest; Learn Git Branching Remote tab up to `remote6`.

## Evidence to collect

- The server's web page (or the partner's `git log`) shows commits from **both** partners, and at least one merge after a rejected push (lab steps 5–6).
- The teamwork-routine poster (lab step 7). Keep it on the wall for Module 8 and Grade 10.

## Answer key

- **Lab 2:** two lines, `origin <url> (fetch)` and `origin <url> (push)`.
- **Lab 3:** yes, the commit appears on the server page after `git push origin main`.
- **Lab 4:** `git pull` brings partner A's new commit; the graph shows it on top of the shared history (a fast-forward).
- **Lab 5:** the second push is rejected (`Updates were rejected because the remote contains work that you do not have locally`). After `git pull` (a merge commit, no conflict because the files differ) the push succeeds.
- **Lab 6:** same as 5, but the pull stops with a conflict; resolve, `git add`, `git commit`, `git push`.
- **Parsons 1:** pull → edit → add → commit → push. **Parsons 2:** push → rejected → pull → resolve conflict → add → commit → push.
- **Exit 1:** No. **2:** the whole repository with all its history, and it sets up `origin`. **3:** False: GitHub is a website that hosts Git repositories.
- **Free-resource 1:** `o/main` (origin/main) moves only on fetch, pull or push. **3:** `git remote show origin` lists the URLs, the remote's branches, and which local branches push to and pull from which remote branches. **5:** school hosting: works offline, school controls data, no age limits / needs someone to run it, no outside visibility; public service: no setup, portfolio visible / accounts 13+, needs internet, data held abroad.

## Extension quest

`git fetch` then `git log --oneline main..origin/main` lists the commits that are on the remote but not yet merged into your `main`. Empty output means you are up to date.
