#!/usr/bin/env bash
# Create a PR from the current branch with the title "Merge PR #<n> from <your git name>".
#
# Usage:
#   .github/scripts/create_pr.sh                 # PR into DEFAULT_BASE
#   .github/scripts/create_pr.sh <base-branch>   # PR into any branch
#   .github/scripts/create_pr.sh dev --draft # extra args go straight to `gh pr create`
#   .github/scripts/create_pr.sh --dry-run       # preview only (also -n); nothing is pushed/created/saved
#
# PR number:
#   - Always scans the git log for the highest "Merge PR #<n>".
#   - If you create a counter file (.github/scripts/.pr_counter, just a number like 409),
#     it is used instead, and you get a warning when it differs from the git log.
#   - The script never creates the counter file; it only updates it if it already exists.
set -euo pipefail

# ╔══════════════════════════════════════════════════════════════╗
# ║  SETTINGS — edit these to fit your project / team            ║
# ╚══════════════════════════════════════════════════════════════╝
DEFAULT_BASE="dev"                       # branch PRs go into when none is given

# PR title. Placeholders: {number} {author} {branch} {base}
TITLE_TEMPLATE="Merge PR #{number} From {author}"

# PR description (can be multi-line). Same placeholders as the title.
BODY_TEMPLATE=""

# Pattern used to find past PR numbers in the git log (must contain the number).
LOG_PATTERN='Merge PR #[0-9]+'

AUTHOR_NAME=""                               # empty = use `git config user.name`
COUNTER_FILE_NAME=".pr_counter"              # optional, lives next to this script
REMOTE="origin"
# ════════════════════════════════════════════════════════════════

# ── Log helpers ────────────────────────────────────────────────
BOLD=$'\033[1m'; DIM=$'\033[2m'; RESET=$'\033[0m'
BLUE=$'\033[34m'; GREEN=$'\033[32m'; YELLOW=$'\033[33m'; RED=$'\033[31m'; CYAN=$'\033[36m'

step()  { echo "${BLUE}${BOLD}▶${RESET} $*"; }
info()  { echo "  ${DIM}•${RESET} $*"; }
ok()    { echo "  ${GREEN}✔${RESET} $*"; }
warn()  { echo "  ${YELLOW}⚠${RESET} $*"; }
fail()  { echo "${RED}${BOLD}✖ $*${RESET}" >&2; exit 1; }

trap 'echo "${RED}${BOLD}✖ Failed at line $LINENO. Nothing after this step was done.${RESET}" >&2' ERR

# ── 1. Inputs ──────────────────────────────────────────────────
DRY_RUN=false
ARGS=()
for a in "$@"; do
  case "$a" in
    --dry-run|-n) DRY_RUN=true ;;
    *) ARGS+=("$a") ;;
  esac
done
set -- ${ARGS[@]+"${ARGS[@]}"}

BASE="${1:-$DEFAULT_BASE}"
shift || true

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
COUNTER_FILE="$SCRIPT_DIR/$COUNTER_FILE_NAME"

if $DRY_RUN; then
  echo "${YELLOW}${BOLD}DRY RUN — nothing will be pushed, created or saved.${RESET}"
  echo
fi

step "Checking setup"
if $DRY_RUN; then
  command -v gh >/dev/null || warn "gh CLI not installed (needed for a real run): brew install gh"
  gh auth status >/dev/null 2>&1 || warn "gh is not logged in (needed for a real run): gh auth login"
else
  command -v gh >/dev/null || fail "gh CLI not installed. Run: brew install gh"
  gh auth status >/dev/null 2>&1 || fail "gh is not logged in. Run: gh auth login"
fi
ok "gh CLI checked"

AUTHOR="${AUTHOR_NAME:-$(git config user.name || true)}"
[[ -n "$AUTHOR" ]] || fail "git user.name is not set. Run: git config user.name \"Your Name\""
HEAD_BRANCH="$(git rev-parse --abbrev-ref HEAD)"
[[ "$HEAD_BRANCH" != "$BASE" ]] || fail "You are on '$BASE' itself. Switch to your feature branch first."
ok "Author: ${BOLD}$AUTHOR${RESET}"
ok "Branch: ${BOLD}$HEAD_BRANCH${RESET} → ${BOLD}$BASE${RESET}"

if [[ -n "$(git status --porcelain)" ]]; then
  warn "You have uncommitted changes — they will NOT be in this PR."
fi

# ── 2. Work out the PR number ──────────────────────────────────
step "Working out the next PR number"
info "Fetching latest '$BASE' from $REMOTE (read-only)…"
git fetch --quiet "$REMOTE" "$BASE" 2>/dev/null || warn "Could not fetch '$BASE' — using local git history only."

LOG_LAST="$(git log --all --format=%s | grep -oE "$LOG_PATTERN" | grep -oE '[0-9]+' | sort -n | tail -1 || true)"
LOG_LAST="${LOG_LAST:-0}"
info "Highest PR in git log: #$LOG_LAST"

# Open PRs (anyone's branch) already hold numbers that are not in the log yet.
if OPEN_TITLES="$(gh pr list --state open --limit 200 --json title --jq '.[].title' 2>/dev/null)"; then
  OPEN_LAST="$(printf '%s\n' "$OPEN_TITLES" | grep -oE "$LOG_PATTERN" | grep -oE '[0-9]+' | sort -n | tail -1 || true)"
  OPEN_LAST="${OPEN_LAST:-0}"
  info "Highest PR in open PR titles: #$OPEN_LAST"
  if (( OPEN_LAST > LOG_LAST )); then
    LOG_LAST="$OPEN_LAST"
  fi
else
  warn "Could not list open PRs (is gh logged in?) — another open PR may already use the next number."
fi

if [[ -f "$COUNTER_FILE" ]]; then
  COUNTER_LAST="$(tr -dc '0-9' < "$COUNTER_FILE")"
  [[ -n "$COUNTER_LAST" ]] || fail "$COUNTER_FILE_NAME exists but has no number in it. Put a number in it or delete it."
  info "Counter file found: #$COUNTER_LAST (this will be used)"
  LAST="$COUNTER_LAST"
  if (( COUNTER_LAST > LOG_LAST )); then
    warn "Counter (#$COUNTER_LAST) is HIGHER than git log (#$LOG_LAST)."
    warn "Fine if your last PR isn't merged yet — otherwise check $COUNTER_FILE_NAME."
  elif (( COUNTER_LAST < LOG_LAST )); then
    warn "Counter (#$COUNTER_LAST) is LOWER than git log (#$LOG_LAST) — the number may be reused!"
    warn "Update $COUNTER_FILE_NAME or delete it to use the git log."
  else
    ok "Counter matches git log"
  fi
else
  info "No counter file — using git log"
  LAST="$LOG_LAST"
fi
NEXT=$((LAST + 1))
ok "Next PR number: ${BOLD}#$NEXT${RESET}"

fill() {
  local t="$1"
  t="${t//\{number\}/$NEXT}"; t="${t//\{author\}/$AUTHOR}"
  t="${t//\{branch\}/$HEAD_BRANCH}"; t="${t//\{base\}/$BASE}"
  printf '%s' "$t"
}
TITLE="$(fill "$TITLE_TEMPLATE")"
BODY="$(fill "$BODY_TEMPLATE")"

# ── 3. Check for existing open PRs from this branch ────────────
step "Checking GitHub for open PRs from '$HEAD_BRANCH'"
OPEN_PRS="$(gh pr list --head "$HEAD_BRANCH" --state open --json number,title,baseRefName,url \
  --jq '.[] | "\(.number)\t\(.baseRefName)\t\(.title)\t\(.url)"' 2>/dev/null)" \
  || { warn "Could not ask GitHub (is gh logged in?) — skipping this check."; OPEN_PRS=""; }

EXISTING_NUM=""; EXISTING_TITLE=""; EXISTING_URL=""
if [[ -z "$OPEN_PRS" ]]; then
  ok "No open PRs from this branch"
else
  while IFS=$'\t' read -r num base title url; do
    if [[ "$base" == "$BASE" ]]; then
      EXISTING_NUM="$num"; EXISTING_TITLE="$title"; EXISTING_URL="$url"
    else
      warn "Also open: GitHub #$num into '$base' — \"$title\""
      warn "  If it uses your next number, the new PR may duplicate it."
    fi
  done <<< "$OPEN_PRS"
fi

# ── Existing PR into the same base → only push new commits ─────
if [[ -n "$EXISTING_NUM" ]]; then
  warn "This branch already has an open PR into '$BASE' — GitHub allows only one."
  NEW_COMMITS="$(git log --oneline "$REMOTE/$HEAD_BRANCH..HEAD" 2>/dev/null || true)"
  NEW_COUNT="$(printf '%s\n' "$NEW_COMMITS" | grep -c . || true)"

  echo
  echo "${CYAN}${BOLD}┌─ Existing PR ────────────────────────────────────────${RESET}"
  echo "${CYAN}│${RESET} Title : ${BOLD}$EXISTING_TITLE${RESET}"
  echo "${CYAN}│${RESET} Link  : $EXISTING_URL"
  echo "${CYAN}│${RESET} Into  : $BASE"
  echo "${CYAN}│${RESET} New commits not pushed yet ($NEW_COUNT):"
  [[ -n "$NEW_COMMITS" ]] && printf '%s\n' "$NEW_COMMITS" | sed "s/^/${CYAN}│${RESET}   /"
  echo "${CYAN}${BOLD}└──────────────────────────────────────────────────────${RESET}"
  echo

  if (( NEW_COUNT == 0 )); then
    ok "Nothing new to push. The PR is up to date."; exit 0
  fi
  if $DRY_RUN; then
    step "Dry run — a real run would:"
    info "git push -u $REMOTE HEAD   (adds the $NEW_COUNT commit(s) above to the existing PR)"
    info "No new PR is created, the counter is not changed."
    echo; echo "${YELLOW}${BOLD}✔ Dry run finished. Nothing was changed.${RESET}"; exit 0
  fi
  read -r -p "Push these commits to the existing PR? [y/N] " REPLY
  [[ "$REPLY" =~ ^[Yy]$ ]] || { warn "Cancelled. Nothing was pushed."; exit 0; }
  step "Pushing '$HEAD_BRANCH' to $REMOTE"
  git push -u "$REMOTE" HEAD 2>&1 | sed "s/^/  ${DIM}│${RESET} /"
  echo; echo "${GREEN}${BOLD}✔ Done!${RESET}  Commits added to ${BOLD}$EXISTING_TITLE${RESET}"
  echo "   $EXISTING_URL"
  exit 0
fi

# ── 4. Preview ─────────────────────────────────────────────────
COMMITS="$(git log --oneline "$REMOTE/$BASE..HEAD" 2>/dev/null || git log --oneline -10)"
COMMIT_COUNT="$(printf '%s\n' "$COMMITS" | grep -c . || true)"

echo
echo "${CYAN}${BOLD}┌─ PR preview ─────────────────────────────────────────${RESET}"
echo "${CYAN}│${RESET} Title : ${BOLD}$TITLE${RESET}"
echo "${CYAN}│${RESET} From  : $HEAD_BRANCH"
echo "${CYAN}│${RESET} Into  : $BASE"
[[ -n "$BODY" ]] && printf '%s\n' "$BODY" | sed "s/^/${CYAN}│${RESET} Body  : /"
[[ $# -gt 0 ]] && echo "${CYAN}│${RESET} Extra : $*"
echo "${CYAN}│${RESET} Commits ($COMMIT_COUNT):"
printf '%s\n' "$COMMITS" | sed "s/^/${CYAN}│${RESET}   /"
echo "${CYAN}${BOLD}└──────────────────────────────────────────────────────${RESET}"
echo

if $DRY_RUN; then
  step "Dry run — these are the steps a real run would do:"
  info "git push -u $REMOTE HEAD"
  info "gh pr create --base \"$BASE\" --title \"$TITLE\"${*:+ $*}"
  if [[ -f "$COUNTER_FILE" ]]; then info "Update $COUNTER_FILE_NAME → #$NEXT"; else info "No counter file — nothing saved"; fi
  echo
  echo "${YELLOW}${BOLD}✔ Dry run finished. Nothing was changed.${RESET}"
  exit 0
fi

read -r -p "Create this PR? [y/N] " REPLY
[[ "$REPLY" =~ ^[Yy]$ ]] || { warn "Cancelled. Nothing was pushed or created."; exit 0; }

# ── 5. Push ────────────────────────────────────────────────────
step "Pushing '$HEAD_BRANCH' to $REMOTE"
git push -u "$REMOTE" HEAD 2>&1 | sed "s/^/  ${DIM}│${RESET} /"
ok "Pushed"

# ── 6. Create PR ───────────────────────────────────────────────
step "Creating PR on GitHub"
URL="$(gh pr create --base "$BASE" --title "$TITLE" --body "$BODY" "$@")"
ACTUAL="${URL##*/}"
ok "Created PR → $URL"

# ── 7. Update counter (only if you created one) ────────────────
if [[ -f "$COUNTER_FILE" ]]; then
  echo "$NEXT" > "$COUNTER_FILE"
  ok "Counter file updated → #$NEXT"
fi
[[ "$ACTUAL" != "$NEXT" ]] && info "GitHub's own PR number is #$ACTUAL — the title keeps your number #$NEXT."

# ── Done ───────────────────────────────────────────────────────
echo
echo "${GREEN}${BOLD}✔ Done!${RESET}  ${BOLD}$TITLE${RESET}"
echo "   $URL"
