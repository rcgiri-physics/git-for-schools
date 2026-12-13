# Teacher guide — Module 2: Fork vs clone vs branch (1 period)

**Goal:** students can say which of the three they need in a given situation and keep a fork up to date with `upstream`. The most common lasting confusion is `origin` vs `upstream`, so the ladder drawing stays on the board.

**Timing:** hook 5 · "Understand it" 10 · owners-and-visitors role-play 10 · lab 15 · exit ticket 5. Lab step 6 (drawing) can be homework.
**Materials:** a poster for the "original" repo, photocopies of it, sticky notes; the teacher's `school-website-template` repo on the class server; pseudonymous student accounts.

## Before class

- Create `school-website-template` on the server (copy `practice-repos/g10-school-website/`). Students must **not** have write access to it.
- Prepare one extra commit to push to the template during lab step 5 (e.g. add the school motto to `index.html`).
- On a LAN Forgejo, create pseudonymous accounts in advance; learners 13+ only on public hosts.

## Board drawing (the ladder, copy this)

```text
   original (teacher)   <-- pull request --   fork (yours, on server)
        |                                          ^        |
   fetch upstream                              push |        | clone
        |                                          |        v
        +-----------------------------------> local (your PC: branches live here)
   upstream = original        origin = your fork
```

## Common errors

- **`origin` vs `upstream`:** origin is the copy you cloned from (your fork); upstream is the original you forked from.
- **"A fork is the same as a branch."** A fork is a whole repository on the server; a branch is a label inside one. The exit ticket checks this.
- **Cloning the original instead of the fork:** push is then refused. Check `git remote -v`.
- **Forgetting `-u`** on the first push: later `git push` asks for an upstream. Use `git push -u origin <branch>` once.
- **Fork gets stale:** students never fetch upstream. Teach `git fetch upstream && git merge upstream/main` as a routine.

## Fallbacks

- **Tier 1 (no server):** forks need a server. Teach the role-play, then simulate `upstream` with a second local repo: `git clone teacher-copy my-copy`, `cd my-copy`, `git remote add upstream ../teacher-copy`.
- **Tier 0:** the role-play with posters and photocopies, plus the drawing in lab step 6.

## Differentiation

- **Support:** a printed card with the three definitions and one situation each.
- **Stretch:** the extension quest (`push -u`, tracking branches); `git remote rename`; Learn Git Branching `remote2`–`remote3`.

## Evidence to collect

- `git remote -v` showing both `origin` (fork) and `upstream` (original).
- The three-copies drawing with all five arrows labelled.

## Answer key

- **Lab 1:** (a) as owner of your team repo: clone and branch, no fork; (b) as a visitor to the teacher's repo: fork, then clone your fork and branch.
- **Lab 3:** `git remote -v` first shows only `origin` (your fork); after `git remote add upstream <url>`, also `upstream`.
- **Lab 5:** `git log --oneline main..upstream/main` lists the teacher's new commit. `git merge upstream/main` then `git push`.
- **Parsons:** fork → clone → branch → commit → push to fork.
- **Exit 1:** when you want to contribute to a repo you cannot write to (or keep your own long-term copy on the server). **2:** the remote name for the original project you forked from. **3:** False: a fork is a whole server-side repository; a branch is a label inside one.
- **Free-resource 1:** fork, clone, create a topic branch, commit, push to your fork, open a pull request, discuss and update, owner merges. **2:** the integration-manager workflow (contributors push to their own copies; the teacher/maintainer pulls in), or centralized for a single team repo. **3:** levels done. **4:** drawing of the forking workflow.

## Extension quest

`git push -u` records `origin/feature/about-page` as the branch's upstream. Afterwards `git status` says *Your branch is up to date with (or ahead of / behind) 'origin/feature/about-page'*, and plain `git push` and `git pull` work without naming the remote.
