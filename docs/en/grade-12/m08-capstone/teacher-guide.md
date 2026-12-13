# Teacher guide — Module 8: Capstone (8 periods across 6+ weeks)

**Goal:** a team of 3–4 runs a professional-style project from charter to its `v1.0.0` release for a real or teacher-invented client, and each member can explain and defend its design and process in a viva. Everything since Grade 8 comes together; the history is the evidence.

**Timing (8 periods, teams work between them):** 1 kick-off (charter, planning, ≥ 20 issues) · 2 skeleton, CI, branch protection · 3 review clinic · 4 `v0.1.0` release and demo · 5 security review and bug bash · 6 review clinic · 7 `v1.0.0` demo · 8 vivas and retrospective. Book lab time between periods.
**Materials:** a team repo per team on the class server with CI and protected `main`, started from `practice-repos/g12-capstone-starter`; rubric and viva prompts (below); projector for demos.

## Clients and privacy

- **Written consent** from any real client (a local organisation); no personal data; the school owns the decision to publish. A teacher-invented client is fine.
- In the Nepal example, the national software-project unit allows at most four members per team; keep teams at 3–4.

## Board drawing (copy this)

```text
 week 1 plan  | 2 skeleton+CI | 3-4 features, v0.1.0 | 5 security, bug bash | 6 v1.0.0, demo, viva, retro
 every week:  issues -> branch -> PR -> review -> CI ✓ -> merge -> demo
```

## Common errors

- **Planning without issues:** the plan lives in a document nobody updates. Every task is an issue with an owner and a milestone.
- **One member as the "Git person"** who merges everything. Rotate reviewer and release roles; everyone must be visible in the history.
- **CI added in week 5:** too late to help. Week 2, together with branch protection.
- **No regression found by bisect** because the team never wrote a test. A bug in week 5 is the moment to write one.
- **Releasing `v1.0.0` without a changelog** or user-facing notes.

## Fallbacks

- **Tier 1:** a teacher laptop as the "server", bundles on USB at the end of each session, CI run by hand in a fresh clone (Module 3).
- **No client:** a teacher-invented brief, e.g. "a validated data repository of the school library's book list (synthetic)".
- **Short of periods:** merge the two review clinics; keep the security review, demos and vivas.

## Rubric (100)

Repository quality 25 · CI and tests 15 · review quality 15 · release practice 10 · security 10 · documentation 10 · viva 15.

## Viva prompts

- "Show me the PR you are proudest of."
- "What did a reviewer change in your work?"
- "Walk me through how you would find the commit that broke X."
- "Why did your team choose this branching strategy?"

## Differentiation

- **Support:** a smaller scope (data repository with validation and one release); a fixed role per week.
- **Stretch:** signed tags, a release workflow on tag push (Module 4 extension), OpenSSF Scorecard checks (exercise 3), `CITATION.cff`.

## Evidence to collect

- The repository: planning documents, ≥ 20 issues, PRs with reviews, CI history, `v0.1.0` and `v1.0.0` with changelog and notes, `SECURITY.md`, the retrospective.
- Viva notes for each member.

## Answer key

- **Parsons:** plan issues → branch → PR → review → CI → merge → demo.
- **Exit 2:** commits per person (`git shortlog -s -n`), PRs opened and reviewed, issues closed, review comments: every member should appear.
- **Free-resource 1:** a score sheet with evidence for each rule. **2:** commonly missing: `CODE_OF_CONDUCT.md`, `CONTRIBUTING.md`, a licence, issue templates. **4:** a valid `CITATION.cff` (check required fields: `cff-version`, `message`, `title`, `authors`).
