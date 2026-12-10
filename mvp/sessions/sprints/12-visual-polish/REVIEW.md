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

---

# Sprint 12 — Visual polish and composition — Audit Round 2

## Audit metadata

- **Sprint:** `12-visual-polish`
- **Slice under review:** 12G (cross-step acceptance and final assurance), plus the
  Round 1 remediation.
- **Code commit audited:** `883308f` (`fix(purchase): close audit typography and preview gaps`)
- **Record commit audited:** `8017f77` (`docs(sprint-12): record round 1 remediation`)
- **Auditor:** Claude, separate chat — independent of the Codex executor.
- **Independence note:** This session did not execute any Sprint 12 slice. It re-ran
  the gates and inspected the code and evidence at `883308f`. The Round 1 P1
  governance finding is therefore closed by this audit.

## Freshness gate

Command: `just -f sessions/sprints/justfile check-sprint 12-visual-polish` from
`/home/evo/sandbox/mvp`.

Result: `freshness gate PASS`; `check-sprint PASS`. Evidence artifacts
`12-block1-walk.json`, `12-block2-walk.json` and `12-block2-docwalk.json` are present
and non-empty.

## Scope and boundary check

Diff range: `762b51e..883308f` in `/home/evo/evolution/engine_v2/website`.

| Area | Changed? | Verdict |
|---|---|---|
| `website/DESIGN.md`, `scripts/assert-design-tokens.sh` | Yes | 12A — in bounds |
| Purchase, marketing and auth label-role surfaces | Yes | 12B–12F — in bounds |
| `website/src/app/globals.css` shimmer | Yes | 12E — in bounds |
| `website/src/lib/purchasePreview.ts` preview fixture | Yes | **Unrecorded boundary** — P2 |
| Tests | Yes | In bounds; `listings.test.ts` is an unlisted test ripple |
| `engine/`, `supabase/`, `website/src/app/api/` | No | Out of bounds respected |

- The four-file auth/invest label-role ripple is now recorded in `STATE.md`.
- **New P2:** `purchasePreview.ts` gained `MULAN_PURCHASE_DOCUMENTS` (49 lines) to
  supply the Step 3 preview states. It is gated by `previewMode` and does not touch
  live compilation, but it is not named in the 12E contract or the `STATE.md` scope
  amendment. Add a scope amendment naming the file and stating that it is a visual
  fixture only.
- `website/tests/listings.test.ts` adds status-colour exemptions for Step 2 and
  Step 3. It is test-only and required by the new state colours, but the plan's test
  list does not name it. Record it in the same amendment or the test list.

## Gate re-run results

- `pnpm verify` at `883308f`: **PASS**. Website 34 files / 292 tests; engine 36 files
  passed, 1 skipped / 494 tests passed, 1 skipped; typecheck, lint, website and engine
  boots complete; design, purchase, search, legal and email fences clean.
- `pnpm run test:design`: clean, 161 files scanned.
- Mono guard negative proof: a temporary `website/src/__audit_mono_fixture.tsx`
  containing `font-mono text-card-heading` made the guard exit **1** with
  `font-mono on figure-scale type`; the fixture was removed and the gate re-ran clean.
- Step 3 document walk: `12-block2-docwalk.json` records 10 captures at 1280×900 and
  390×844 with `single_scroller=true`, `pane_locked=true`, `complete_rows=2`, and zero
  serious/critical axe findings.

## Round 1 dispositions

- **P1 independence** — closed by this independent Claude audit.
- **P2 `Campaign term`** — the Round 1 finding is **rejected correctly**. D1
  explicitly allows one-line machine metadata such as `Campaign term · Jun 2027`
  (`founder-visual-review.md:37-38`). The implementation is correct.
- **P2 Step 3 mixed mono role** — **fixed** at `883308f`. `Version {pack.version}`
  remains `label-spec`; the instructional copy is now a separate UI-face micro line
  (`Step3Documents.tsx:261-265`, `:294-299`).
- **P2 auth scope ripple** — recorded in `STATE.md`; the four files are behaviour-neutral
  label-role replacements.

## New findings

### [P2] Step 5 secondary label wraps in the pinned footer

**File:** `website/src/components/purchase/Step5Confirm.tsx:43-52`
**Evidence:** `evidence/12-block2-step5-complete-desktop.png` and `-mobile.png`.
**Impact:** `RETURN TO MARKETPLACE` wraps onto two lines inside the half-width secondary
button at both viewports, growing the footer and breaking the single-line label
treatment. The pair is visible, but it is not clean.
**Owning slice:** 12F.
**Disposition:** adjust the footer pair so the secondary label fits on one line — for
example a wider secondary column, reduced horizontal padding, or a stacked pair below a
breakpoint. The label itself is locked by T15, so do not shorten it without an Owner
decision.

### [P2] Completed document rows still say “Read to the end to accept”

**File:** `website/src/components/purchase/Step3Documents.tsx:261-265`, `:294-299`
**Evidence:** `evidence/12-block2-step3-complete-desktop.png` — both rows read
`COMPLETE` while the line below still says `Read to the end to accept`.
**Impact:** the completed state contradicts its own instruction. The secondary line
also wraps to two lines at 360px.
**Owning slice:** 12E.
**Disposition:** make the secondary line state-aware: read-to-accept when actionable,
the locked reason when locked, and `Accepted` or `View document` when complete. The copy
change also resolves the wrap.

### [P2] Step 2 authority says one bordered block but the rendered state has two

**Files:** `website/DESIGN.md:720-721` and
`website/src/components/purchase/Step2Kyc.tsx:58-84`.
**Evidence:** `evidence/12-block2-step2-required-desktop.png` — the Stripe provider block
and the “Ready when you are” state panel are two bordered raised blocks. The same is true
in pending/handoff.
**Impact:** the authority says “the raised state panel is the only bordered block”
(`:721`) while also requiring the provider block (`:725`). The code follows T17; the
authority sentence is stale.
**Owning slice:** 12A for the authority wording, or 12D if the provider block is merged
into the state panel.
**Disposition:** amend the sentence to name the provider block as the one additional
bordered surface, or merge the block. Do not leave the contradiction.

### [P2] Preview fixture changed without a scope amendment

**File:** `website/src/lib/purchasePreview.ts` (`MULAN_PURCHASE_DOCUMENTS`, 49 lines).
**Impact:** the preview states are now testable, which is good, but the file is not in
the 12E contract or the `STATE.md` scope amendment. The change is preview-only and does
not touch live compilation.
**Owning slice:** 12E / record.
**Disposition:** add a one-line scope amendment naming the file and stating that it is a
visual fixture, not the compiled legal pack. Add `listings.test.ts` to the test ripple if
strict boundary hygiene is wanted.

### [P3] Verified identity intro remains in the present tense

**File:** `website/src/components/purchase/Step2Kyc.tsx:53-56`
**Evidence:** `evidence/12-block2-step2-verified-desktop.png`.
**Impact:** the heading is correctly `Identity verified`, but the intro still says
“Stripe Identity verifies…”, describing the process rather than the completed state.
**Disposition:** optional copy tweak; the heading and panel already carry the state.

## Per-slice verdicts

| Slice | Verdict | Notes |
|---|---|---|
| 12A — Authority/guard | PASS | DESIGN amendments and guard present; negative proof reproduced. |
| 12B — Shared width | PASS | 360px rhythm evidenced; no overflow. |
| 12C — Figures/labels/mono | PASS | Round 1 mixed-role finding fixed; `Campaign term` correctly retained. |
| 12D — Identity gate | WARN | State behaviour correct; DESIGN “only bordered block” wording contradicts the provider block. |
| 12E — Document flow | WARN | One-scroller, complete flow and shimmer correct; completed-row copy is stale; preview fixture needs a scope amendment. |
| 12F — Completion/exits | WARN | Centring works; secondary footer label wraps. |
| 12G — Cross-step acceptance | WARN | Gate-green, but the three P2 visual/copy findings and the scope amendment must be dispositioned. |

## Verdict

**WARN / implementation PASS with P2 findings.** The Round 1 code findings are fixed,
the governance P1 is closed, and every command gate passes at `883308f`. 12G cannot be
marked full PASS until the Step 5 footer wrap, the Step 3 completed-row copy, the Step 2
authority contradiction and the preview-fixture scope amendment are dispositioned.

## Next action

1. 12E — state-aware document-row secondary line; add the `purchasePreview.ts` scope
   amendment.
2. 12F — make the footer pair fit `Return to Marketplace` on one line.
3. 12A or 12D — resolve the “only bordered block” sentence.
4. Re-run the owning slice gates, then the final 12G walk and `pnpm verify`.
5. Owner visual acceptance after the re-run. The P3 intro copy may be accepted as-is.

---

# Sprint 12 — Visual polish and composition — Audit Round 3

## Audit metadata

- **Sprint:** `12-visual-polish`
- **Slice under review:** 12G (cross-step acceptance and final assurance), plus the Round 2 remediation.
- **Code commit audited:** `fbe31aa8187ebd45fa2499176c3c23db7cfd7e13`
- **Record commit audited:** `62a873ed69e4252e93259eb4c0f860cba48588de`
- **Auditor harness/model:** Codex desktop (GPT-5)
- **Independence note:** This audit was performed by Codex. The execution cast in `CAST.md` names Codex as Executor and Claude as the independent auditor for 12G. The Owner explicitly directed Codex to run the audit in this chat, so the audit proceeded, but it is a self-audit and not the independent audit the sprint cast requires. The Round 2 audit by Claude closed the prior P1 governance finding; this Round 3 reintroduces the same governance concern because the Owner chose Codex over Claude for this round.

## Freshness gate

Command: `just -f sessions/sprints/justfile check-sprint 12-visual-polish` run from `/home/evo/sandbox/mvp`.

Result: `freshness gate PASS (12-visual-polish)`

- `STATE.md` status: `EXECUTING — Round 2 fixes green at fbe31aa; independent Round 3 audit pending`
- `CAST.md`: exists, executor present, auditor present, cast signed off
- `CONTINUE.md`: names `12-visual-polish` as active
- Evidence artifacts: `evidence/12-block1-walk.json`, `evidence/12-block2-walk.json`, `evidence/12-block2-docwalk.json`, `evidence/12-round2-walk.json` present and non-empty

## Scope / boundary check

Diff range: `762b51e..fbe31aa` in `/home/evo/evolution/engine_v2/website`.

| Area | Changed? | Verdict |
|---|---|---|
| `website/DESIGN.md`, `scripts/assert-design-tokens.sh` | Yes | 12A — in bounds |
| Purchase and marketing label-role surfaces | Yes | 12B–12F — in bounds |
| `website/src/app/globals.css` shimmer | Yes | 12E — in bounds |
| `website/src/lib/purchasePreview.ts` preview fixture | Yes | Owner-approved scope amendment — in bounds |
| `website/tests/listings.test.ts` status-colour ripple | Yes | Owner-approved scope amendment — in bounds |
| Auth/invest label-role ripple (4 files) | Yes | Owner-approved Round 1 scope amendment — in bounds |
| `engine/`, `supabase/`, `website/src/app/api/`, checkout/stripe/legal/email modules | No | Out of bounds respected |

The `STATE.md` scope amendments now record both the Round 1 auth/invest ripple and the Round 2 `purchasePreview.ts` / `listings.test.ts` ripple. No unrecorded out-of-bounds change was found.

## Gate re-run results

### Full sprint gate: `pnpm verify`

Run from `/home/evo/evolution/engine_v2/website` at commit `fbe31aa`.

Result: PASS

```text
website: 34 test files passed; 292 tests passed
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

Result: PASS — 34 test files / 292 tests passed.

### Design fence

Command: `pnpm run test:design` (via `scripts/assert-design-tokens.sh`)

Result: `design enforcement: clean (161 files scanned, theme file exempt)`

### Purchase fences

Command: `pnpm run test:purchase-fences` (via `scripts/assert-purchase-fences.sh`)

Result: `purchase fences: clean (7 rule groups)`

### Round 2 finding verification

#### 1. Step 5 secondary footer label wrap

**File:** `website/src/components/purchase/Step5Confirm.tsx:37`
**Code:**
```tsx
<div className="grid grid-cols-1 gap-3 sm:grid-cols-[minmax(0,0.85fr)_minmax(0,1.15fr)]">
```
**Evidence:** `evidence/12-round2-walk.json` records `return_label_line_rects = 1` at both desktop and mobile.
**Verdict:** FIXED. The secondary column is now wider on desktop and the pair stacks on mobile, keeping `Return to Marketplace` on one line.

#### 2. Completed Step 3 rows still said “Read to the end to accept”

**File:** `website/src/components/purchase/Step3Documents.tsx:261-265` and `:294-299`
**Code:**
```tsx
<span>{pdsComplete ? 'Accepted' : 'Read to the end to accept'}</span>
```
```tsx
{saComplete ? 'Accepted' : saLocked ? 'Locked until the PDS is read and accepted' : 'Read to the end to accept'}
```
**Evidence:** `website/tests/purchase-step3-documents.test.tsx:195-196` asserts two `Accepted` matches and zero `Read to the end to accept` in the complete state; `evidence/12-round2-walk.json` records `accepted_rows = 2` at both viewports.
**Verdict:** FIXED. The secondary line is state-aware and completed rows read `Accepted`.

#### 3. Step 2 authority contradiction

**File:** `website/DESIGN.md:721`
**Code:** `provider block and raised state panel are the only two bordered surfaces.`
**Evidence:** `website/tests/design-mono.test.ts:30` asserts this sentence is present.
**Verdict:** FIXED. The authority now correctly names the provider block and the raised state panel as the two bordered surfaces.

#### 4. Preview fixture scope amendment

**File:** `website/src/lib/purchasePreview.ts`
**Evidence:** `STATE.md` § Scope amendments now names `website/src/lib/purchasePreview.ts` as a preview-only fixture and `website/tests/listings.test.ts` as the test-only status-colour ripple.
**Verdict:** RECORDED. The boundary is now explicit.

#### 5. Verified identity intro copy (P3)

**File:** `website/src/components/purchase/Step2Kyc.tsx:53-56`
**Code:** `Stripe Identity verifies your live driver licence or passport photo and biometric selfie before payment.`
**Verdict:** ACCEPTED AS-IS. The state-aware heading (`Identity verified`) and verified legal-name panel already carry the completed state; the intro sentence is descriptive and was accepted by the Owner in the Round 2 disposition.

## Per-slice verdict table

| Slice | Verdict | Notes |
|---|---|---|
| 12A — Authority/guard | PASS | DESIGN.md corrected; guard clean; negative proof remains reproducible. |
| 12B — Shared width | PASS | 360px rhythm evidenced; no overflow. |
| 12C — Figures/labels/mono | PASS | `Campaign term` correctly retained as machine metadata; mixed-role finding fixed. |
| 12D — Identity gate | PASS | Six states covered; provider block present only on required/pending; failed state amber with support link; authority contradiction resolved. |
| 12E — Document flow | PASS | One-scroller contract, PDS→SA→list state machine, state-aware row copy, one-shot shimmer with reduced-motion zeroing; preview fixture scope recorded. |
| 12F — Completion/exits | PASS | Marketplace returns, MyStable primary, centred completion, single-line footer labels at both viewports. |
| 12G — Cross-step acceptance | N/A | This is the audit slice itself. |

## Findings

### [P0] None

### [P1] Governance — audit independence compromised

**File:** `CAST.md`
**Evidence:** `CAST.md` lists Executor = Codex and Auditor = Claude. This Round 3 audit was run by Codex at the Owner's direct request, after the Owner had previously stated "Next: Claude independently audits fbe31aa for Round 3. Codex does not self-audit 12G."
**Impact:** The 12G slice contract and `AUDITOR-PROMPT.md` require an independent auditor. A self-audit cannot satisfy that requirement, even when all command gates pass.
**Disposition:** Record-only. The Owner must either (a) have Claude run a separate Round 3 (or Round 4) independent audit and treat this round as preliminary, or (b) formally override the cast in `CAST.md` and accept a non-independent Codex audit.

### [P2] None

### [P3] None

## Implementation verdict

**PASS / all command gates green.**

The implementation at `fbe31aa` satisfies every re-run command gate: `pnpm verify`, design fence, purchase fences, targeted tests, and the Round 2 remediation evidence all pass. Every Round 2 finding is either fixed, recorded, or accepted as-is.

## Slice completion verdict

**12G cannot be marked full PASS in this round because the audit is not independent.** The P1 governance finding remains open. If the Owner overrides the cast and accepts a Codex self-audit, the implementation is ready for final cross-step walk, `check-sprint`, and Owner visual acceptance. Otherwise, a Claude independent audit is the required next gate.

## Next action

Owner decision required: confirm this Codex self-audit as the final 12G audit (cast override), or run Claude's independent Round 3/4 audit before final acceptance.

---

# Post-merge live finding — 2026-12-10 (P0)

**Status:** OPEN — blocks Step 3 acceptance and contradicts the Round 3 PASS.

**Surface:** production `/marketplace/mulan-the-brave?buy=1&view=accept&stake=0.01`,
Step 3 with the PDS open. Reproduced on the public preview
`/marketplace/mulan-the-brave/invest?preview=1&view=accept` at 390×844.

**Symptom:** the legal document cannot be scrolled. The pane clips at 504px, the inner
scroller is 911px tall with `scrollHeight === clientHeight`, and the Accept footer stays
disabled. The buyer cannot reach the read-to-end gate.

**Measurements (Playwright):**

```text
pane:     clientHeight 504, scrollHeight 991, overflow hidden (preview selector removed)
panel:    height 959
scroller: clientHeight 911, scrollHeight 911, scrollTop 0 after setting 400
```

With the preview fixture selector left in the DOM, the pane scrollHeight is 1119.
Production-like evidence must remove the fixture; the clipped scroller is 911/911 in
both cases.

**Cause:** the accept-stage wrapper in `PurchaseJourney.tsx:1510-1515` is not
height-constrained — it carries only `transition duration-step`. The Step 3 section's
`min-h-full` (`Step3Documents.tsx:217`) therefore resolves to content height, so the panel
and scroller expand to 911px while the pane clips at 504px. The inner scroller has no
overflow to scroll.

**Verified fix:** add `flex min-h-0 flex-1 flex-col` to the stage wrapper when
`documentPaneOpen`, and change the open Step 3 section from `min-h-full` to
`min-h-0 flex-1`. DOM-injected on the live page with the preview selector removed:
pane 504/504, scroller 424/911, `scrollTop = 487` after setting 600.

**Evidence gap:** `12-block2-docwalk.json` records `single_scroller=true` by counting
containers; it never asserts `scrollHeight > clientHeight` or that a scroll changes
`scrollTop`. The final walk must add both.

**Evidence artifact:** `evidence/12-live-step3-scroll-bug-mobile.png`.

**Verdict:** **P0**. The Round 3 PASS cannot stand for the live flow. Fix, deploy and
re-run the document walk before acceptance.
