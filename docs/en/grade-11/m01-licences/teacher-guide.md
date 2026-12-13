# Teacher guide — Module 1: Licences and credit (2 periods)

**Goal:** students can say what common open licences allow and require, write a correct attribution (TASL: title, author, source, licence), choose a licence for their own project, and spot licences that cannot be mixed. "On the internet" never means "free to use".

**Timing:** Period 1: hook 5 · "Understand it" 20 · licence card sort 15. Period 2: PRIMM lab 30 · Parsons 5 · exit ticket 5.
**Materials:** licence cards (`CC0`, `MIT`, `CC BY 4.0`, `CC BY-SA 4.0`, `CC BY-NC-SA`, `GPL-3.0`, "all rights reserved") and permission cards (copy, change, sell, must credit, must share alike, must keep notice), one set per pair; this repository's `LICENSE`, `LICENSE-CONTENT.md` and `ATTRIBUTION.md` (on screen or printed).

## Before class

- This is general information, **not legal advice**. Avoid giving legal opinions; point to the official summaries at creativecommons.org and opensource.org.
- Print the card sets. Prepare three items for lab step 2 (a CC BY photo, an MIT library, a CC BY-SA poem) with their real title, author and source.

## Board drawing (copy this)

```text
 TASL = Title, Author, Source (link), Licence (link)   + "changed: …" if you changed it

 "Rara Lake at dawn" by A. Photographer (link) is licensed under CC BY 4.0 (link).
          Title             Author      Source              Licence
```

## Common errors

- **"If it is on the internet, it is free to use."** Without a licence, all rights are reserved. The exit ticket checks this.
- **Crediting only the author** ("photo: Ram"). Use all four parts of TASL.
- **Mixing NC or SA material into a CC BY project.** Conflicting terms: link to it instead of copying it.
- **Thinking "non-commercial" means "for a good cause".** Selling a booklet at the school fair is commercial use.
- **Removing the MIT notice** when copying code. The notice must stay.
- **Choosing a licence by name recognition.** Code: MIT or GPL; data and writing: CC BY or CC BY-SA.

## Fallbacks

- **No computers (Tier 0):** card sort and scenarios, then lab steps 1–3 with printed licence files and the printed resource library.
- **No internet:** skip lab step 4 (choosealicense.com) and exercises 2–5, or print the MIT, Apache-2.0 and GPL-3.0 summaries in advance.

## Differentiation

- **Support:** a TASL template with four blanks; give the licence cards with the permissions already listed on the back for checking.
- **Stretch:** SPDX identifiers (exercise 4), REUSE (exercise 5), and why GPL code cannot go into an MIT-only project.

## Evidence to collect

- The attribution written in lab step 1 and the three TASL lines from lab step 2.
- The commit that adds a `LICENSE` to the student's own project, with a message explaining the choice.

## Answer key

- **Card sort:** CC0: copy, change, sell. MIT: copy, change, sell, keep notice. CC BY: copy, change, sell, credit. CC BY-SA: copy, change, sell, credit, share alike. CC BY-NC-SA: copy, change, credit, share alike, **not** sell. GPL-3.0: copy, change, sell, keep notice, share source alike. All rights reserved: nothing without asking.
- **Scenarios:** (1) yes, with TASL credit; (2) no: selling is commercial; (3) yes, keep the MIT notice.
- **Lab 1:** an attribution following `ATTRIBUTION.md`: the module title, "Git for Schools" and its authors, a link to the repository, "CC BY 4.0" with a link, and "changed: …" if you adapted it.
- **Lab 2:** for CC BY-SA, add that your adapted version is also shared under CC BY-SA (share alike).
- **Lab 3:** CC BY-NC-SA would add "non-commercial" and "share alike" to a CC BY book, terms the book's own licence does not allow. Link-only examples in the library: *Pro Git* and Missing Semester (CC BY-NC-SA), *Teaching Tech Together* (CC BY-NC).
- **Lab 4:** MIT and Apache-2.0 are permissive (Apache adds an explicit patent grant); GPL-3.0 requires sharing changed source under the GPL.
- **Parsons:** CC0: nothing · MIT: keep notice · CC BY: credit · CC BY-SA: credit + share alike · CC BY-NC: credit + no commercial use.
- **Exit 1:** credit (TASL), link the licence, say if you changed it. **2:** adaptations must use the same (or a compatible) licence. **3:** False.
- **Free-resource 3:** "no additional restrictions": you may not add legal terms or technical measures that stop others doing what the licence allows. **4:** `CC0-1.0`, `MIT`, `CC-BY-4.0`, `CC-BY-SA-4.0`, `CC-BY-NC-SA-4.0`, `GPL-3.0-only` / `GPL-3.0-or-later`, `Apache-2.0`. **5:** REUSE puts a licence and copyright line on every file, so mixed licences are clear file by file.

## Extension quest

Answers depend on the portal; students should name the licence, link it, and write a TASL line for one dataset. If no licence is stated, the answer is "ask the publisher first".
