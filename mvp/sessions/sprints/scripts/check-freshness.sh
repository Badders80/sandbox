#!/usr/bin/env bash
set -euo pipefail
SPRINT="${1:?usage: check-freshness.sh <sprint-folder>}"
SPRINTS_ROOT="${SPRINTS_ROOT:-/home/evo/sandbox/mvp/sessions/sprints}"
ROOT="${SPRINTS_ROOT}/${SPRINT}"
CONTINUE="${CONTINUE_FILE:-/home/evo/sandbox/mvp/CONTINUE.md}"
fail=0

status="$(grep -m1 '^Status:' "${ROOT}/STATE.md" 2>/dev/null | sed 's/^Status:[[:space:]]*//')"
if [[ -z "$status" ]]; then
  echo "FAIL: no Status line in ${ROOT}/STATE.md"
  exit 1
fi
terminal=0
grep -qi 'complete' <<<"$status" && terminal=1
blocked=0
grep -qi '^blocked' <<<"$status" && blocked=1
planning=0
grep -Eqi '^(draft|in review|approved)' <<<"$status" && planning=1

echo "--- status: ${status}"

executing=0
grep -Eqi '^(executing|evidence ready|slice|audit pass)' <<<"$status" && executing=1

if [[ $executing -eq 1 ]]; then
  if grep -q '\[x\] Cast confirmed' "${ROOT}/CAST.md"; then
    echo "OK: cast signed off"
  else
    echo "FAIL: executing sprint has no checked 'Cast confirmed'"; fail=1
  fi
else
  echo "SKIP: cast sign-off (not executing)"
fi

active="$(grep -m1 'Active sprint:' "$CONTINUE" || true)"
if [[ $terminal -eq 1 ]]; then
  if grep -qF "$SPRINT" <<<"$active"; then
    echo "FAIL: ${SPRINT} is COMPLETE but CONTINUE still names it active"; fail=1
  else
    echo "OK: terminal sprint not named active"
  fi
elif [[ $blocked -eq 1 ]]; then
  echo "SKIP: blocked sprint; CONTINUE may name another"
elif [[ $planning -eq 1 ]]; then
  echo "SKIP: planning-stage sprint; CONTINUE pointer not required"
else
  if grep -qF "$SPRINT" <<<"$active"; then
    echo "OK: CONTINUE names ${SPRINT} as active"
  else
    echo "FAIL: ${SPRINT} is active but CONTINUE does not name it (pointer='${active}')"; fail=1
  fi
fi

if grep -Eqi '^audit pass' <<<"$status"; then
  if [ -f "${ROOT}/REVIEW.md" ]; then
    echo "OK: AUDIT PASS has REVIEW.md"
  else
    echo "FAIL: AUDIT PASS requires REVIEW.md"; fail=1
  fi
elif [[ $terminal -eq 0 && -f "${ROOT}/REVIEW.md" ]]; then
  echo "INFO: REVIEW.md exists; verify its latest round against STATE.md"
else
  echo "SKIP: no REVIEW.md (chat gate re-run covers this slice)"
fi

if grep -Eqi '^(draft|in review|approved|executing|evidence ready|audit pass|complete|blocked|slice)' <<<"$status"; then
  echo "OK: status is a lifecycle state"
else
  echo "FAIL: '${status}' is not a lifecycle state"; fail=1
fi

if [[ $fail -ne 0 ]]; then
  echo "freshness gate FAILED (${SPRINT})"
  exit 1
fi
echo "freshness gate PASS (${SPRINT})"
