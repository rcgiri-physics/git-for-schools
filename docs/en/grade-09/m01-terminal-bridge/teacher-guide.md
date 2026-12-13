# Teacher guide — Module 1: Terminal basics bridge (1 period)

**Goal:** students stop fearing the terminal and can answer "where am I?" at any moment. Every later Grade 9–12 command assumes they can move around a folder tree by typing.

**Timing:** hook 5 · "Understand it" + "See it" demo 10 · human terminal 15 · PRIMM lab steps 1–4 10 · exit ticket 5. Lab steps 5–6 and the Parsons task can be homework or the start of Module 2.
**Materials:** chalk or masking tape for the floor map; paper slips for commands; lab PCs with **Git Bash** (Windows) or a terminal (Linux/macOS), pinned to the taskbar before class; projector for the demo.

## Before class

- Open Git Bash on one PC and check that `pwd`, `ls`, `cd` and `mkdir -p` work. On Windows labs, make sure students will **not** land in `cmd` or PowerShell.
- Decide where students will work (for example `~/school/class9`). If PCs are shared between classes, ask each pair to use a folder named after their pair code, not their names.
- Draw the floor map: squares for `home`, `school`, `class9`, `ward-facts`, plus a side square `Downloads`.

## Board drawing (copy this)

```text
home (~)
├── school
│   └── class9
│       └── ward-facts      <- you are here?  check with pwd
└── Downloads
```

Point at `..` ("one step up the tree") and `~` ("home"). Write `pwd` / `ls` / `cd` / `mkdir` beside the drawing and leave it up for the whole period.

## Common errors

- **"The terminal is dangerous / it deletes things."** It only does what you type, and every command today only looks or creates. Say this out loud at the start.
- **Typing in the wrong window** (`cmd` or PowerShell instead of Git Bash): `ls` "doesn't work". Check the window title.
- **Spaces in names:** `cd my folder` is read as two words. Insist on lower-case names with hyphens.
- **Case:** `Ward-Facts` and `ward-facts` are different on Linux. Lower case everywhere.
- **Getting lost:** teach the reset early: `cd` alone goes home, then `pwd`.
- **Confusing relative and absolute paths:** ask "does your path start with `/` or `~`? Then it works from anywhere."

## Fallbacks

- **No computers (Tier 0):** run the human-terminal game for the whole period, including the shortest-path challenge and the speed challenge (free-resource exercise 5) on paper.
- **One computer:** the teacher types what pairs call out; every pair writes the command first on a slip, then the class predicts the output before Enter.
- **Short of time:** run the human terminal with only one pair at the front while the class writes the commands.

## Safety

Do not teach `rm -r` in this lesson. If a student asks how to delete, show `rmdir` on an empty folder only.

## Differentiation

- **Support:** give a printed card with the five commands and one example each; pair a confident typist with a less confident one and swap roles at half time.
- **Stretch:** `ls -l` and `ls -a` (what is the date column? why is `.git` hidden?); `cd -`; write the shortest path between any two squares on the map.

## Evidence to collect

- The pair's folder tree drawn in the notebook (lab step 6), matching what `ls` shows.
- Exit tickets: check that answer 3 is "false" and the reason mentions "only does what you type".

## Answer key

- **Human terminal:** from `home`, `cd ward-facts` is impossible → `No such file or directory`. Shortest route from `Downloads` to `ward-facts`: `cd ../school/class9/ward-facts`.
- **Lab 1:** the home folder, e.g. `/c/Users/student07` (Windows Git Bash) or `/home/student07` (Linux).
- **Lab 2:** `ls -a` adds `.` and `..` and any hidden files (names starting with a dot).
- **Lab 4:** `cd ..` moves up one folder; `cd` alone goes home; `cd -` goes back to the previous folder.
- **Lab 5:** `mkdir -p a/b/c`, `cd a/b/c`, then `cd` or `cd ~` (one command home).
- **Parsons:** `mkdir ward-facts` → `cd ward-facts` → `pwd` → `ls` (empty). Back up: `cd ..`.
- **Exit 1:** moves to the folder above. **2:** `pwd`. **3:** False: it only does what you type.
- **Free-resource 1:** absolute paths start at `/` and work from anywhere; relative paths start from the current folder. **2:** sample naming rules: no spaces, lower case, short and meaningful, don't start with `-`. **3:** `-l` long listing, `-a` all including hidden; `-p` creates parent folders as needed and does not complain if they exist. **4:** any five correct facts. **5:** accept any correct list; fewest commands usually uses one absolute or `../` path.

## Extension quest

`ls -l` adds permissions, owner, size and the **date and time the file was last changed** (the date column).
