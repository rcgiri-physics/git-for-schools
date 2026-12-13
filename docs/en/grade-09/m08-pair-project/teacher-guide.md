# Teacher guide — Module 8: Pair project, Ward Facts (3 periods + homework)

**Goal:** pairs use everything from Grade 9 on one small project: a working agreement, branches, merges through a shared remote, an honest conflict, a changelog and a `v1.0` tag. The history itself is the evidence of how they worked.

**Timing:** Period 1: hook and agreement 15 · build 25. Period 2: build and conflict 25 · review 15. Period 3: release 15 · presentations 25 (3 minutes per pair). Homework between periods for the build stage.
**Materials:** one remote repo per pair on the school server (Tier 2) or class organisation (Tier 3), or USB sticks for bundles (Tier 1); the `g09-ward-facts` starter; printed rubric (below); paper for peer-review comments; projector for presentations.

## Before class

- Create the pair repos from the starter and test one clone and push (as in Module 5).
- Print the question ideas from the lesson. Each pair chooses three.
- Put the teamwork-routine posters from Module 5 and the team rules from Module 4 on the wall.

## Board drawing (copy this, as the "expected" graph)

```text
  *   merge  hari/q3   <- main, tag v1.0
  |\
  | * hari: add query
  * | sita: density
  * | sita: schema
  |/
  * add AGREEMENT.md
  * start from starter
```

Pairs draw their own prediction in lab step 1 and compare at the end.

## Common errors

- **One partner does everything.** The agreement should say who owns which files and questions; check `git shortlog -s -n` midway.
- **Working on `main` directly** and never branching. Insist on one branch per partner from the start.
- **The conflict is avoided** rather than resolved. Suggest both partners add a "Results" section to the README.
- **Tag not pushed:** `git push` does not send tags. `git push origin v1.0`.
- **Merging without reading:** the review stage requires the partner to read the diff (`git diff main..<branch>`) before the merge.

## Fallbacks

- **Tier 1 (no network):** each pair passes a bundle on USB at the end of each session: `git bundle create pair.bundle --all`; partner runs `git pull pair.bundle main`. Tags travel in bundles made with `--all`.
- **Few computers:** pairs share one PC and take turns as driver and navigator, each committing under their own pseudonym (`git -c user.name="Student 07" commit …`), so authorship is still visible.
- **Short of time:** drop question 3 and the peer review swap; keep the conflict and the tag.

## Rubric (out of 12)

| Criterion | 0 | 1 | 2 |
|---|---|---|---|
| Commits | < 5 | ≥ 5 | ≥ 8 for the pair, each partner ≥ 3 |
| Branches | none | used | used and merged through the remote |
| Conflict | none | resolved with markers left | resolved cleanly |
| Messages | unclear | say what | say what and why |
| README | missing | answers | answers and how to run |
| Release | none | changelog or tag | changelog entry and pushed `v1.0` tag |

**Fairness:** use `git shortlog -s -n` as a prompt, not a mark. Read the messages and diffs: one partner may legitimately have fewer, larger commits.

## Differentiation

- **Support:** choose the three questions for the pair (1, 3 and 5 are easiest) and give the SQL for one.
- **Stretch:** question 4 (density) with the schema change from Module 7; an annotated tag (exercise 2); a changelog in Keep a Changelog format (exercise 3).

## Evidence to collect

- The repo: `AGREEMENT.md`, the graph (`git log --oneline --graph --all`), a resolved conflict, `CHANGELOG.md`, the `v1.0` tag.
- Two peer-review comments per pair, on paper.
- The predicted graph from lab step 1 next to the final one.

## Answer key (synthetic data)

- **Q1** most households: Test Ward Four (480).
- **Q2** average household size: One ≈ 4.82, Two ≈ 4.68, Three ≈ 4.83, Four ≈ 4.81, Five ≈ 4.57.
- **Q3** average population 1242; above it: Test Ward Two (1450) and Test Ward Four (2310).
- **Q4** depends on the invented areas from Module 7.
- **Q5** 2310 / 6210 ≈ 37.2 %.
- **Parsons:** pull → switch to your branch → work → commit → switch main → pull → merge → push.
- **Exit 3:** `git log` and `git shortlog -s -n` show each commit's author; `git log --author="Student 07"` lists one person's commits.
- **Free-resource 2:** a lightweight tag is just a name on a commit; an annotated tag is a stored object with its own author, date and message (`git show v1.1` shows them).
