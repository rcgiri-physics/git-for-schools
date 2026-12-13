# Teacher guide — Module 2: Branching strategies (2 periods)

**Goal:** students describe the main team branching strategies (feature branches / GitHub flow, trunk-based, Gitflow, release branches), match them to project types, and write their capstone's strategy with reasons. There is no single correct answer: **grade the reasoning**.

**Timing:** Period 1: hook 5 · "Understand it" 20 · strategy posters 15. Period 2: PRIMM lab 35 · Parsons and exit ticket 5.
**Materials:** chart paper and markers (one strategy per team of three); `practice-repos/g12-capstone-starter`; maintainer or admin rights on the class server for branch protection.

## Before class

- Branch protection needs maintainer or admin rights. If students cannot set it, set it up yourself on one repo per team (require PR + 1 approval + CI) and let them test it.
- Prepare the three project descriptions for lab step 1 on a slide or handout.

## Board drawing (copy this)

```text
 feature branches:  main ──●────●────●──   short branches, one per PR, main always releasable
 trunk-based:       main ──●─●─●─●─●─●──   tiny changes merged daily, feature flags hide unfinished work
 Gitflow:           develop + feature/* + release/* + hotfix/* + main (tags)
 release branches:  main ──●────●──
                       └ release/1.x ──●── (fixes cherry-picked back)
```

## Common errors

- **"Gitflow is always the professional choice."** It suits planned, versioned releases; elsewhere it adds overhead. The exit ticket checks this.
- **Long-lived feature branches** in a trunk-based team: then it is not trunk-based.
- **Hotfix made only on the release branch** and forgotten on `main`: the bug comes back in the next release. Cherry-pick or merge it forward.
- **Strategy chosen by fashion,** not by team size, release rhythm and support needs.

## Fallbacks

- **Tier 0:** posters and presentations, the three project descriptions on paper, and the Parsons matching.
- **No server (Tier 1):** simulate the strategy locally; skip branch protection (lab step 4) and describe the rules in `CONTRIBUTING.md` instead.

## Differentiation

- **Support:** give a fill-in graph template for the poster (4 weeks, two features, one release, one urgent fix).
- **Stretch:** the extension quest (data portal); exercise 3 (cherry-pick for back-porting).

## Evidence to collect

- The poster with answers to the three class questions.
- The capstone's `CONTRIBUTING.md` section: the four questions answered with reasons, plus the protection rules.

## Answer key (suggested; reasoning matters more)

- **Lab 1:** (a) school website, weekly, 4 students: feature branches / GitHub flow. (b) monthly app-store releases: feature branches with release tags, or Gitflow. (c) library with v1 fixes while v2 is built: release branches with cherry-picked fixes.
- **Lab 3:** `git log --merges --oneline | wc -l` counts merge commits; trunk-based simulations show few merges, Gitflow many.
- **Lab 4:** the direct push is rejected (e.g. *protected branch*), so changes must go through a PR.
- **Parsons:** daily merges → trunk-based; release/hotfix branches → Gitflow; one branch per PR, main always releasable → feature branches; support old versions → release branches.
- **Exit 1:** feature branches (GitHub flow) or trunk-based, with reasons. **2:** a switch in the code that turns a feature on or off, so unfinished work can be merged safely. **3:** False.
- **Free-resource 1:** e.g. many long-lived branches to keep in sync; slower integration and more merge conflicts. **5:** the book uses feature branches with PRs into `main`, release tags (v0.1.0 … v0.3.0), and CODEOWNERS for review.

## Extension quest

A reasonable answer: feature branches per district office with PRs into `main`; protected `main` requiring CI (data validation) and one approval from a data steward; release tags per data version; CODEOWNERS so each district's folder needs its own office's approval.
