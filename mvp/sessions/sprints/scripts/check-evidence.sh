#!/usr/bin/env bash
set -euo pipefail
SPRINT="${1:-02-sale-and-mystable}"
ROOT="/home/evo/sandbox/mvp/sessions/sprints/${SPRINT}"
EVIDENCE="${ROOT}/EVIDENCE.md"

if [[ ! -f "$EVIDENCE" ]]; then
  status="$(grep -m1 '^Status:' "${ROOT}/STATE.md" 2>/dev/null | sed 's/^Status:[[:space:]]*//' || true)"
  if grep -Eqi '^(executing|evidence ready|slice|audit pass)' <<<"$status"; then
    echo "EVIDENCE.md missing at ${EVIDENCE} (executing sprint)"
    exit 1
  fi
  echo "SKIP: no EVIDENCE.md (not executing)"
  exit 0
fi

missing=()
empty=()
ok=()

while IFS= read -r rel; do
  path="${ROOT}/${rel}"
  if [[ ! -e "$path" ]]; then
    missing+=("$rel")
  elif [[ ! -s "$path" ]]; then
    empty+=("$rel")
  else
    ok+=("$rel")
  fi
done < <(grep -oE 'evidence/[A-Za-z0-9._/-]+' "$EVIDENCE" | sort -u)

for rel in "${ok[@]}"; do echo "OK: ${rel}"; done
for rel in "${missing[@]}"; do echo "MISSING: ${rel}"; done
for rel in "${empty[@]}"; do echo "EMPTY: ${rel}"; done

if [[ ${#missing[@]} -ne 0 || ${#empty[@]} -ne 0 ]]; then
  echo "Evidence artifact check FAILED"
  exit 1
fi

echo "Evidence artifacts present and non-empty"
