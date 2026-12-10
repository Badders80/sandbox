# Sprint 12 — Visual polish and composition — Audit Round 1

## Audit metadata

- **Sprint:** `12-visual-polish`
- **Slice under review:** 12G (cross-step acceptance and final assurance)
- **Code commit audited:** `ca708401a03ce7a1033185aea35a720ace8cc792`
- **Record commit audited:** `e066e2b841f26f784400c9a58c53af256cf5e92b`
- **Auditor harness/model:** Codex desktop (GPT-5)
- **Independence note:** This audit was performed by Codex, which is the same harness/model recorded as the **Executor** in `CAST.md`. The cast named Claude as the independent auditor for 12G. The Owner explicitly directed Codex to run the audit in this chat, so the audit proceeded, but it is a self-audit and not an independent audit under the sprint's cast. This independence violation is recorded as a governance finding; a separate Claude audit remains the correct next step if the Owner wants full independence.

## Freshness gate

Command: `just -f sessions/sprints/justfile check-sprint 12-visual-polish` run from `/home/evo/sandbox/mvp`

Result: `freshness gate PASS (12-visual-polish)`

- `STATE.md` status: `EXECUTING — Block 2 gate green; independent 12G audit pending`
- `CAST.md`: exists, executor present, auditor present, cast signed off
- `CONTINUE.md`: names `12-visual-polish` as active
- Evidence artifacts: `evidence/12-block1-walk.json` and `evidence/12-block2-walk.json` present and non-empty

## Scope / boundary check

Diff range: `762b51e..ca70840` in `/home/evo/evolution/engine_v2/website`

| Area | Changed? | Verdict |
|---|---|---|
| `website/src` (approved purchase + marketing surfaces) | Yes | In bounds |
| `website/tests` | Yes | In bounds |
| `website/DESIGN.md` | Yes | 12A authority — in bounds |
| `scripts/assert-design-tokens.sh` | Yes | 12A guard — in bounds |
| `engine/src` | No | Out of bounds respected |
| `supabase/migrations/` | No | Out of bounds respected |
| `website/src/app/api` | No | Out of bounds respected |
| `website/src/lib/checkout`, `stripe`, `legal` | No | Out of bounds respected |
| `website/src/components/email` | No | Out of bounds respected |

**Scope ripple noted (minor):** Three auth/login files were touched to replace `label-spec` with `label-eyebrow`: `website/src/app/login/authFormStyles.ts`, `website/src/app/login/confirm-name/ConfirmLegalNameForm.tsx`, and `website/src/components/auth/EntryGateModal.tsx`. These are not explicitly listed in the 12C slice contract, but the change is a direct consequence of the 12A/12C typographic contract (retiring `label-spec` for non-machine copy) and is behaviour-neutral. No scope amendment exists. This is recorded as a P2 boundary ripple, not a blocker.

## Gate re-run results

### Full sprint gate: `pnpm verify`

Run from `/home/evo/evolution/engine_v2/website` at commit `ca70840`.

Result: PASS

```text
website: 34 test files passed; 291 tests passed
engine: 36 test files passed, 1 skipped; 494 tests passed, 1 skipped
typecheck: Done
lint: Done
website build: Done
engine build: Done
design enforcement: clean
purchase fences: clean
all fences: clean
```

### Targeted test matrix

Command: `pnpm --filter website test -- tests/design-mono.test.ts tests/purchase-journey-visual.test.ts tests/purchase-step2-kyc.test.tsx tests/purchase-step3-documents.test.tsx tests/purchase-step4-checkout.test.tsx tests/purchase-step5-confirm.test.tsx`

Result: PASS — 34 test files / 291 tests passed.

### Design fence

Command: `pnpm run test:design` (via `scripts/assert-design-tokens.sh`)

Result: `design enforcement: clean (161 files scanned, theme file exempt)`

### Purchase fences

Command: `pnpm run test:purchase-fences` (via `scripts/assert-purchase-fences.sh`)

Result: `purchase fences: clean (7 rule groups)`

### Rendered walk evidence

Block 1 walk: `evidence/12-block1-walk.json` — 18 desktop/mobile captures.

- axe findings: only `heading-order` and `landmark-complementary-is-top-level` with `moderate` impact on the `horse` and `step0` captures.
- Zero serious or critical axe findings.
- No horizontal overflow recorded.

Block 2 walk: `evidence/12-block2-walk.json` — 20 desktop/mobile captures.

- axe findings: none.
- Zero serious or critical axe findings.
- No horizontal overflow recorded.
- Measured checks: Step 2 width 360px desktop / 358px mobile; Step 4 return href `/marketplace`; Step 5 exits visible without scroll at 390×844.

### Evidence artifacts

All referenced PNG captures exist and are non-empty:

- Block 1: 18 captures under `evidence/12-block1-*`
- Block 2: 20 captures under `evidence/12-block2-*`

## Per-slice verdict table

| Slice | Verdict | Notes |
|---|---|---|
| 12A — Authority/guard | PASS | DESIGN.md updated, guard extended, targeted tests pass. |
| 12B — Shared width | PASS | 360px rhythm evidenced; width tests pass; no overflow. |
| 12C — Figures/labels/mono | WARN | Two residual `label-spec` uses on non-machine category/instructional copy. See findings. |
| 12D — Identity gate | PASS | Six states covered; provider block present only on required/pending; failed state amber with support link. |
| 12E — Document flow | PASS | One-scroller contract, PDS→SA→list state machine, one-shot shimmer with reduced-motion zeroing. |
| 12F — Completion/exits | PASS | Marketplace returns, MyStable primary, centred completion, 390px exit visibility. |
| 12G — Cross-step acceptance | N/A | This is the audit slice itself. |

## Findings

### [P0] None

### [P1] Governance — audit independence compromised

**File:** `CAST.md`
**Evidence:** `CAST.md` lists Executor = Codex and Auditor = Claude. This audit was run by Codex at the Owner's direct request.
**Impact:** The 12G slice contract and `AUDITOR-PROMPT.md` require an independent auditor. A self-audit cannot satisfy that requirement.
**Disposition:** Record-only. The Owner must either (a) re-run this audit in a separate Claude session and treat this round as preliminary, or (b) formally override the cast in `CAST.md` and accept a non-independent audit.

### [P2] Mono boundary — `label-spec` used for non-machine category copy

**File:** `website/src/components/HorseConversion.tsx:74`
**Code:** `<p className="mt-3 label-spec text-muted-foreground">Campaign term · {offer.campaignTerm}</p>`
**Plan reference:** 12C pass condition: "category labels and prose share the sans roles"; DESIGN.md defines `.label-spec` as the mono "machine metadata and numeric table headers/cells" role.
**Impact:** "Campaign term" is a category label, not machine metadata. It is rendered in the mono face via the `label-spec` role, contradicting the retired "Mono means money" rule and the 12C contract.
**Owning slice:** 12C
**Disposition:** Fix in 12C — replace with a sans category-label role (e.g., `label-eyebrow`) and re-run 12C gates.

### [P2] Mono boundary — `label-spec` mixes machine metadata with instructional copy

**File:** `website/src/components/purchase/Step3Documents.tsx:261` and `:291`
**Code:**
```tsx
<span className="mt-1 block label-spec text-muted-foreground">
  Version {pack.version} · Read to the end to accept
</span>
```
**Plan reference:** 12C EVIDENCE.md claims "Remaining `label-spec` uses are machine/version/session metadata only." `Version {pack.version}` is machine metadata; "Read to the end to accept" is instructional copy.
**Impact:** The instructional half of the string is rendered in the mono face because it shares the `label-spec` span with the version. This weakens the mono boundary and is inconsistent with the documented contract.
**Owning slice:** 12C
**Disposition:** Fix in 12C — split the version metadata (keep `label-spec`) from the instructional copy (use `label-eyebrow` or equivalent), then re-run 12C gates.

### [P2] Scope ripple — auth/login surfaces touched without recorded amendment

**Files:** `website/src/app/login/authFormStyles.ts`, `website/src/app/login/confirm-name/ConfirmLegalNameForm.tsx`, `website/src/components/auth/EntryGateModal.tsx`
**Change:** `label-spec` → `label-eyebrow` in three auth files not explicitly listed in the 12C slice contract.
**Plan reference:** 12C Build lists purchase and marketing surfaces; does not list auth/login surfaces.
**Impact:** Behaviour-neutral and aligned with the 12A/12C typographic contract, but the change is unrecorded. The auditor's boundary check required a pause to verify it did not alter behaviour.
**Owning slice:** 12C (as the typographic cleanup slice)
**Disposition:** Record-only. No code change required, but if the sprint wants strict boundary hygiene, add a one-line scope amendment to `STATE.md` noting these three files were touched as a ripple of the label-role retirement.

## Implementation verdict

**WARN / implementation PASS with findings**

The implementation at `ca70840` satisfies every re-run command gate: `pnpm verify`, design fence, purchase fences, targeted tests, and rendered walk all pass. The only code findings are two P2 residual `label-spec` uses in 12C that do not match the documented mono boundary. The P1 governance finding is the independence violation noted above.

## Slice completion verdict

**12G cannot be marked full PASS** in this round because:

1. The audit is not independent (P1 governance finding).
2. Two P2 code findings in 12C remain unaddressed.

Once the Owner decides how to handle independence (Claude re-audit or cast override) and the 12C findings are fixed with their gates re-run, the 12G final cross-step walk, `pnpm verify`, `check-sprint`, and Owner visual acceptance can proceed.

## Next action

Owner decision required: re-run this audit in a separate Claude session for true independence, or override the cast and accept a Codex self-audit. If overriding, route the two 12C `label-spec` findings back to 12C for fix and re-gate before final 12G acceptance.
