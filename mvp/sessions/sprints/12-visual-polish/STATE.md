# Sprint 12 — Visual polish and composition

Status: EXECUTING — Round 2 fixes green at `fbe31aa`; independent Round 3 audit pending

## Next action

Claude independently audits `fbe31aa` against `REVIEW.md` Round 2. Codex does
not self-audit 12G; any findings route to their owning slices.

## Position in the build

- **Scope source (sprint or BACKLOG row):** `BACKLOG.md` row `Sprint 12 visual polish`
  and `sessions/sprints/reviews/founder-visual-review.md`.
- **Depends on:** Sprint 11 COMPLETE and archived at code `762b51e`; founder review
  closed with D1–D7 and T1–T21 transferred without waiver.
- **Feeds:** the next approved visual implementation pass, then operational/backend
  backlog work.

## Current position

- Blocks 1–2, Round 1 remediation and Round 2 remediation are green. Current
  implementation head is `fbe31aa`; independent Round 3 audit remains open.
- Seven ordered slices A–G cover authority/guard, shared width, typography,
  Step 2, Step 3, Step 5 and final cross-step acceptance.
- The plan maps every T1–T21 outcome and keeps A1 as an accepted regression.
- The founder review remains the requirements and evidence register; `PLAN.md`
  becomes execution authority only after Owner approval.
- Both Claude plan-review rounds are patched: Step 4 is owned by 12F; the T6
  inventory includes landing, horse-detail and gallery category labels; 12A amends
  the step counter and keyframe rule; T8 uses `.label-action`; `BuyFlowModal.tsx` is
  explicit in 12C; and Impeccable is invoked as skill modes with the correct
  audit → fix → polish order.

## Decisions

- The Owner accepted the Sprint 12 plan on 2026-12-10 after two Claude review
  rounds; the final reviewed record is `e9fb971`. — Owner acceptance, 2026-12-10.
- Execution is split into two internal blocks without per-slice Owner check-ins:
  12A–C, then 12D–F; 12G runs the independent audit, owned fixes, polish and final
  acceptance. Full gates run at each block boundary and after polish. — Owner
  direction, 2026-12-10.
- D1–D7 are locked by the Owner in the founder review, 2026-12-10.
- A1 accepts the Step 1 two-up card and Governance-card composition, 2026-12-10.
- Planner resolutions for Owner review: T8 extends the `.label-action` role to
  promoted quantitative labels; T11 permits one-shot document shimmer with an
  explicit keyframe exception and reduced-motion off; T13 uses green `status-active`
  for Complete; T19 uses identity-specific Step 2 fine print; T20 uses `Identity
  verified`; T21 uses the identity support subject.
- Round 2 P2s are fixed: state-aware completed rows, single-line completion exits,
  corrected Step 2 authority and the preview-fixture scope record. The P3 intro
  copy is accepted as-is. — Audit disposition, 2026-12-10.
- Round 1 `Campaign term` finding is rejected: D1 explicitly allows that one-line
  machine metadata. The Step 3 mixed-role finding is fixed. — Audit disposition,
  2026-12-10.
- Impeccable is supplementary assurance: optional skill `shape` mode only for a
  material planning gap; independent audit mode → owned fixes → re-run gates →
  executor polish mode → final acceptance. It does not replace `DESIGN.md`, the
  founder decisions or sprint gates.
- No API, engine, database, migration, provider, legal-content, pricing, checkout
  or settlement change is planned.

## Scope amendments

- Owner-approved 2026-12-10 during Round 1 remediation: 12C's label-role cleanup
  also touches `website/src/app/login/authFormStyles.ts`,
  `website/src/app/login/confirm-name/ConfirmLegalNameForm.tsx`,
  `website/src/components/auth/EntryGateModal.tsx` and
  `website/src/app/marketplace/[slug]/invest/page.tsx`. These are behaviour-neutral
  `label-spec` → `label-eyebrow` replacements required by D1 and T6. No auth or
  routing logic changed.
- Owner-approved 2026-12-10 during Round 2 remediation:
  `website/src/lib/purchasePreview.ts` may carry `MULAN_PURCHASE_DOCUMENTS`, a
  preview-only fixture used solely to exercise Step 3 visual states. It is not the
  compiled legal pack and never reaches a live buyer. `website/tests/listings.test.ts`
  may record the exact Step 2 and Step 3 status-colour class exemptions required by
  their approved states.

## Artifacts

- Cast: `CAST.md` — at execution only
- Plan: `PLAN.md`
- Execution: `EXECUTION.md` — at execution
- Evidence: `EVIDENCE.md` — at execution
- Requirements register: `../reviews/founder-visual-review.md`

## Blockers

- Round 2 code fixes passed; Claude independent audit at `fbe31aa` is the next gate.
