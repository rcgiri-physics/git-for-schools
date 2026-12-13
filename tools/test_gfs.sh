#!/usr/bin/env bash
# Tests for tools/gfs: build small repos that should pass and fail each exercise.
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
gfs="$root/tools/gfs"
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
export GIT_AUTHOR_NAME="Student 07" GIT_AUTHOR_EMAIL="s07@example.invalid"
export GIT_COMMITTER_NAME="Student 07" GIT_COMMITTER_EMAIL="s07@example.invalid"
failures=0
expect() { # expect pass|fail exercise repo
  if bash "$gfs" check "$2" -C "$3" >"$tmp/out" 2>&1; then got=pass; else got=fail; fi
  if [ "$got" = "$1" ]; then echo "ok: $2 $1 ($(basename "$3"))"; else echo "FAIL: $2 expected $1, got $got"; cat "$tmp/out"; failures=$((failures + 1)); fi
}
new() { git init -q -b main "$tmp/$1"; cd "$tmp/$1"; }
c() { git add -A && git commit -q -m "$1"; }

# g08-m03: starter has 6 commits
bash "$root/practice-repos/g08-class-magazine/make-repo.sh" "$tmp/mag" >/dev/null 2>&1
expect fail g08-m03 "$tmp/mag"
cd "$tmp/mag"
for i in 1 2 3; do echo "line $i" >> article.md; c "Add line $i"; done
printf 'idea\nmore\n' > my-notes.md; c "Add notes"
expect pass g08-m03 "$tmp/mag"
echo junk >> article.md; expect fail g08-m03 "$tmp/mag"; git restore article.md

# g08-m05
git revert --no-edit HEAD >/dev/null; expect pass g08-m05 "$tmp/mag"

# g09-m03 / g09-m04
new branches; echo a > poem.txt; c "Add poem"
expect fail g09-m03 "$tmp/branches"
git switch -q -c add-verse; echo b >> poem.txt; c "Add verse"
git switch -q main; git switch -q -c fix-spelling; echo A > poem.txt; c "Fix spelling"
expect pass g09-m03 "$tmp/branches"
expect fail g09-m04 "$tmp/branches"
git switch -q main; echo B > poem.txt; c "Change line 1"
git merge -q fix-spelling >/dev/null 2>&1 || true
expect fail g09-m04 "$tmp/branches"          # conflict still open
echo B > poem.txt; git add poem.txt; git commit -q --no-edit
expect pass g09-m04 "$tmp/branches"

# g09-m05: bare "server"
git init -q --bare -b main "$tmp/server.git"
git clone -q "$tmp/server.git" "$tmp/clone" 2>/dev/null; cd "$tmp/clone"; echo x > a; c "Add a"
expect fail g09-m05 "$tmp/clone"
git push -q origin main 2>/dev/null; expect pass g09-m05 "$tmp/clone"

# g10-m06
new release; echo x > a; c "Add a"; git tag v1.0.0
printf '# Changelog\n## [Unreleased]\n' > CHANGELOG.md; c "Add changelog"
expect fail g10-m06 "$tmp/release"           # lightweight tag
git tag -d v1.0.0 >/dev/null; git tag -a v1.0.0 -m "First public version"
expect pass g10-m06 "$tmp/release"

# g11-m08 (needs Python)
if command -v python3 >/dev/null || command -v python >/dev/null; then
  cp -r "$root/practice-repos/g11-data-thread" "$tmp/data"; cd "$tmp/data"; rm -f clean/.gitkeep
  git init -q -b main; git add raw; git commit -q -m "Add raw data"
  py="$(command -v python3 || command -v python)"; "$py" clean.py >/dev/null; c "Add cleaning script and clean data"
  expect fail g11-m08 "$tmp/data"            # no tag yet
  git tag -a data-v1.0 -m "First data release"
  expect pass g11-m08 "$tmp/data"
  echo "5,extra,Testpur,1" >> raw/schools.csv; c "Edit raw by hand"
  expect fail g11-m08 "$tmp/data"
fi

# g12-m05
new secrets; echo "API_KEY=FAKE-1" > .env; c "Add config"
expect fail g12-m05 "$tmp/secrets"
git rm -q --cached .env; echo .env > .gitignore; echo "API_KEY=" > .env.example; c "Keep secrets out of the repo"
expect pass g12-m05 "$tmp/secrets"

bash "$gfs" check nonsense -C "$tmp/secrets" >/dev/null 2>&1 && { echo "FAIL: unknown exercise should fail"; failures=$((failures + 1)); } || echo "ok: unknown exercise rejected"
[ "$failures" -eq 0 ] && echo "gfs tests ok"
exit "$failures"
