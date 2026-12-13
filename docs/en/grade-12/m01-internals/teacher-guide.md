# Teacher guide — Module 1: Git internals (3 periods)

**Goal:** students open the `.git` folder and see that there is no magic: **blobs** (file contents), **trees** (folders), **commits** (snapshot + parent + message), all named by a hash of their content, and **references** (branches, HEAD, tags) that are small files holding a hash. Everything from Grades 8–11 now has an explanation.

**Timing:** Period 1: hook 5 · "Understand it" 25 · unplugged object graph 10. Period 2: "See it" live 10 · lab steps 1–5 30. Period 3: lab steps 6–8 30 · Parsons 5 · exit ticket 5.
**Materials:** printed "See it" output per pair; cards in three colours (blob, tree, commit), sticky notes for `main` and `HEAD`; a terminal and an empty practice folder on each PC.

## Before class

- Run the lab once yourself in an empty folder. With `echo hi > a.txt`, the blob hash is `45b983be36b73c0788dc9cbcb76cbb80fc7bb057` on any computer.
- **Windows:** a file created in Git Bash with `echo` has LF line endings and gives the same hash. A file created in Notepad has CRLF and a different hash: use it as a demonstration that the hash depends on every byte.
- Packfiles compress storage: mention only if asked (exercise 5).

## Board drawing (copy this)

```text
 refs/heads/main --> commit c2 --parent--> commit c1
       ^               |                     |
      HEAD             tree t2               tree t1
                       |    \                 |
                    blob a   blob b         blob a     <- same content = same blob, reused
```

## Common errors

- **"Git stores differences between versions."** Conceptually it stores snapshots; unchanged content is shared because the same content has the same hash. The exit ticket checks this.
- **"The file name is in the blob."** No: the name is in the tree; the blob holds only the contents.
- **"`git add` only marks the file."** It already writes the blob into `.git/objects` (lab step 2 surprises students).
- **Typing a short hash that is too short or ambiguous.** Use at least 7 characters.
- **Editing files inside `.git` by hand.** Look, don't touch: use plumbing commands.
- **`HEAD^{tree}` mangled by the shell** on some setups: quote it, `git cat-file -p 'HEAD^{tree}'`.

## Fallbacks

- **Tier 0:** draw the object graph on paper from a printed `cat-file` listing (the unplugged activity, extended to lab step 8).
- **One computer:** run the lab on the projector; pairs build each new object as a card before you press Enter.

## Differentiation

- **Support:** give the object graph for the first commit already drawn; students add the second and third commits.
- **Stretch:** build a commit with plumbing only (exercise 1); create a branch with `git update-ref` (exercise 2); the extension quest.

## Evidence to collect

- The object graph for 3 commits and 2 files (one changed, one not) with refs, matching `git cat-file` output (lab step 8).

## Answer key

- **Unplugged third commit:** a new blob for `a.txt` ("hello"), a new tree, a new commit; `b.txt`'s blob is reused.
- **Lab 2:** one file, `.git/objects/45/b983be36b73c0788dc9cbcb76cbb80fc7bb057`: `git add` already wrote the blob.
- **Lab 3:** `cat-file -t` → `blob`; `cat-file -p` → `hi`; `git hash-object a.txt` prints the same hash.
- **Lab 4:** the commit shows `tree <hash>`, author, committer and the message (no `parent` line for the first commit); the tree lists `100644 blob 45b983b… a.txt`.
- **Lab 5:** `.git/HEAD` holds `ref: refs/heads/main`; `refs/heads/main` holds the commit hash; a new branch is a new file with the same hash; an annotated tag is an object with `object`, `type commit`, `tag`, `tagger` and its message.
- **Lab 6:** two new objects (the tree and the commit); the blob is reused because `b.txt` has the same content as `a.txt`.
- **Lab 7:** `.git/HEAD` now holds a commit hash instead of `ref: refs/heads/main` (detached HEAD).
- **Parsons:** blob for each changed file → tree → commit pointing to tree and parent → move branch file.
- **Exit 1:** an object holding one file's contents (no name). **2:** one commit hash (40 hex characters). **3:** False.
- **Free-resource 2:** `git update-ref refs/heads/test <commit-hash>` creates a branch `test`. **5:** after `git gc`, loose objects are packed into `.git/objects/pack/*.pack` with an `.idx` index.

## Extension quest

A clone sends objects in compressed packfiles, and identical content is stored only once, so even long histories are compact. `git clone --depth 1` fetches only the latest commit and its tree and blobs (a shallow clone): fast, but without old history.
