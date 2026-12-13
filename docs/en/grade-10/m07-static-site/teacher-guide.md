# Teacher guide — Module 7: Publish a static website (2 periods)

**Goal:** students edit HTML/CSS in a repository, preview it, get it reviewed through a PR, and publish it for free from the repository. The idea to land: for a **static** site the repository itself can be the website.

**Timing:** Period 1: hook 5 · "Understand it" 15 · unplugged journey 10 · lab steps 1–2 10. Period 2: lab steps 3–6 35 · Parsons 5 · exit ticket 5.
**Materials:** printed pages for the unplugged journey; `practice-repos/g10-school-website` in each team repo; a browser on every PC; for Tier 2, a server PC on the LAN with Python; for Tier 3, Pages enabled on the host.

## Before class

- **Check the host's current Pages docs.** Settings move: GitHub Pages is under *Settings → Pages*; Codeberg Pages uses a `pages` repository or branch. Try it once yourself.
- Tier 2: find the server PC's IP address and test `python -m http.server 8000` from another PC (the firewall may block it).
- Decide which open-data table students may use in lab step 6, or provide 5 rows with the source and licence.

## Board drawing (copy this)

```text
 edit -> commit -> push -> PR -> check.sh -> review -> merge -> Pages publishes -> visitor
                                   ^            ^
                        where can a mistake be caught?  (check, review, preview)
```

## Common errors

- **"A website needs a database."** Static sites are only files sent unchanged. The exit ticket checks this.
- **Link added to one page only** in lab step 3. The menu must be on **every** page; `bash check.sh` catches missing targets, not missing menu items.
- **Case and spaces in file names** (`About.html` vs `about.html`) work on Windows but break on the Pages host. Lower case, no spaces.
- **Pages shows a 404** right after enabling: wait a minute, check the branch and folder setting.
- **Publishing private data:** never student names, photos or phone numbers. Credit images and text (CC BY).

## Fallbacks

- **Tier 2 (LAN):** the server PC is the "live" site for the exhibition: `python -m http.server 8000` in the site folder; classmates open `http://<IP>:8000`. Forgejo can also serve the files.
- **Tier 1:** open the files directly in the browser; skip lab step 5.
- **Tier 0:** the unplugged journey and a paper mock-up of the About page with its menu.

## Differentiation

- **Support:** give a ready `about.html` with the menu, so the student only edits text and links.
- **Stretch:** the extension quest (`404.html`, phone-friendly menu); rewrite the About page in Markdown (exercise 3).

## Evidence to collect

- A merged PR that adds `about.html` linked from every page, with `check.sh` passing.
- The live URL (Tier 3), the LAN address (Tier 2), or a screenshot (Tier 1).
- The open-data page with its source credited at the bottom.

## Answer key

- **Lab 2:** the colour change touches only `style.css`.
- **Lab 3:** `bash check.sh` prints `g10 ok` when every internal link points to an existing file and every page has a `<title>`.
- **Lab 5:** usually under a few minutes on GitHub Pages; the time depends on the host.
- **Parsons:** edit HTML → open in browser → commit → push → publish.
- **Exit 1:** it is only files sent unchanged; no program runs per visitor. **2:** on the school LAN (`python -m http.server`, or the Forgejo server). **3:** False: static sites need no database.
- **Free-resource 1:** a published URL. **2:** the steps from Codeberg's Pages docs. **3:** `about.md` in Markdown. **4:** MkDocs takes the page title from the first `#` heading in the file (or from the `title` in front matter or the `nav`). **5:** a published URL.

## Extension quest

A `404.html` with a link back to `index.html`. Phone-friendly menu, e.g. `@media (max-width: 600px) { nav a { display: block; padding: 0.5em 0; } }`.
