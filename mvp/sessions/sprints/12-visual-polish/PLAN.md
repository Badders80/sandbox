# Sprint 12 — Visual polish and composition

Status: IN REVIEW — the founder visual review has been converted into seven ordered slice contracts; no code has changed.

Scope source: `sessions/sprints/reviews/founder-visual-review.md` and the
`BACKLOG.md` row `Sprint 12 visual polish`. Code repo:
`/home/evo/evolution/engine_v2/website`. Record repo: `/home/evo/sandbox/mvp`.

## Goal

Finish the visual language the Sprint 11 founder walk requested: one mono
boundary, one shared content rhythm, coherent provider and recovery states, a
single-scroller document flow, truthful completion exits and a guarded regression
surface, without changing the transaction, provider, legal content or money path.

## Authority and baseline

- D1–D7 in the founder review are locked Owner decisions. T1–T21 are required
  outcomes; A1 accepts the Step 1 two-up card and Governance-card composition.
- The founder review is the requirements and evidence register. This `PLAN.md`,
  once approved, is the execution authority.
- Code baseline: `main` at `762b51e`; record baseline: `fe79305`.
- `website/DESIGN.md` is the visual authority. Any amendment must be landed and
  tested before the component change that depends on it.
- No API route, engine, database, migration, Stripe configuration, legal-template,
  pricing, checkout or settlement change belongs to this sprint.
- The founder-review pre-flight dated 2026-12-10 is the source for the first-pass
  file inventory and sequencing. Re-check current line numbers before editing.

## Planning resolutions for Owner review

These resolve the open choices recorded in the founder review without changing its
outcomes:

1. **T8 — promoted labels:** weight 500 extends from “click this” to “click this or
   read this as a promoted quantitative label”. Use the existing `.label-action`
   role for `PRICE`, `YOUR STAKE` and the `75% Gross Stakes` group, and amend its
   documented job to include promoted category/quantitative labels. No fifth label
   role and no new weight are added.
2. **T11 — Review cue:** the authority permits one 2s, one-shot document-row shimmer
   when a row becomes actionable. It never loops, never runs on a disabled row and is
   zeroed under reduced motion. Existing `duration-shimmer` is the duration authority.
   The motion contract explicitly permits this narrow user-triggered keyframe as an
   exception to the general transitions-only rule.
3. **T13 — completion colour:** `Review` remains gold; `Complete` uses
   `status-active`; `Locked` stays muted.
4. **T19 — Step 2 fine print:** replace the payment-acceptance sentence with
   `Identity verification is handled by Stripe. No payment is taken at this step.`
   Steps 3–4 retain the legal-pack line; Terms retains the PDS/SA links.
5. **T20 — verified heading:** the pre-verification heading is `Confirm your identity`;
   the verified heading is `Identity verified`.
6. **T21 — support subject:** failed identity uses the existing identity-specific
   `mailto:support@evolutionstables.nz` route. The exact subject is
   `Identity verification support`.

## Delivery model

Run the sprint in two internal blocks, without per-slice Owner check-ins:

- **Block 1 — foundation:** 12A → 12B → 12C.
- **Block 2 — purchase states:** 12D → 12E → 12F.
- **Final assurance:** 12G audit → triage → owned fixes → polish → final gates and
  Owner acceptance.

Each slice still produces its targeted tests, changed-state captures, evidence and
an implementation commit. At the end of each execution block, run the full
`pnpm verify`, design and purchase fences, axe, desktop/mobile walk and
`check-sprint`. Stop only for a blocker, a required external decision, or three
failed fixes against the same gate. The prior per-slice Owner-review stop is
superseded by the Owner's two-block instruction on 2026-12-10.

## Common gates

Run in `/home/evo/evolution/engine_v2/website` for every slice:

- the slice's named targeted tests with `pnpm --filter website test -- <paths>` → exit 0;
- `pnpm run test:design` → clean;
- `pnpm run test:purchase-fences` → PASS;
- no horizontal overflow at 390×844; no page-level scroll where the slice contract
  requires a single panel or sheet scroller;
- axe scan on the changed states → no serious or critical violations;
- captures from the implementation commit at 1280×900 and 390×844, stored under
  `sessions/sprints/12-visual-polish/evidence/`;
- reduced-motion and keyboard checks for any interaction touched by the slice.

At the end of each block and after final polish:

- `pnpm verify` → exit 0;
- `just -f sessions/sprints/justfile check-sprint 12-visual-polish` in
  `/home/evo/sandbox/mvp` → PASS;
- a fresh desktop/mobile walk of every state changed in that block.

`pnpm verify` is the block/final full gate. Targeted tests and fences remain
mandatory for every slice; verification is deferred only to the named block
boundary, never waived.

## Requirement traceability

| Slice | Requirements |
|---|---|
| 12A | D1, D2–D7 recorded, T1, T7; authority for T2–T6, T8–T21 |
| 12B | D2, T16 |
| 12C | D1, T2, T3, T4, T6, T8 |
| 12D | D5, D6, T5, T9, T10, T17, T18, T19, T20, T21 |
| 12E | D3, D4, T11, T12, T13 |
| 12F | T14, T15 |
| 12G | A1 regression and every prior outcome together |

T2 is applied first in 12C across the named surfaces; later slices must preserve it.
T12 and T13 share the Step 3 state machine and must ship together.

## Slice 12A — Authority, guard and design contract

- Serves: D1–D7 and T1, T7; establishes authority for all later code slices.
- Entry state: Sprint 11 is COMPLETE and archived; plan is APPROVED and the cast is
  recorded; code `main` is `762b51e` or later with a clean diff.
- Build:
  - `website/DESIGN.md`: retire every editorial-mono clause; define mono as machine
    output only; record figures at the UI face with `tabular-nums`; preserve tables
    as the sole numeric exception; record the 360px single-column rule; record the
    one-panel scroller, Step 2 outcome contract, `Review`/`Complete` states,
    per-step fine print, Stripe Identity attribution, provider-gate composition,
    marketplace-return destinations, the T8 weight extension and the explicit
    one-shot document-row keyframe exception to the transitions-only motion rule.
  - The step-counter eyebrow is a sans label role, not `label-spec`; this must
    change in the same authority pass as the rest of T4.
  - `scripts/assert-design-tokens.sh`: add D7's narrow guard for `font-mono` on
    `text-section-heading` or `text-card-heading`; do not blanket-ban `font-mono`.
  - `website/tests/purchase-journey-visual.test.ts` and new
    `website/tests/design-mono.test.ts` pin category-label and prose roles,
    hash/session/table allowances and forbidden editorial-mono wording.
- Pass condition: authority contains no editorial-mono licence or 340px
  single-column contradiction; the guard fails the prohibited figure-scale mono
  patterns and passes approved machine/table uses; targeted source assertions pin
  labels and prose; no component styling changes yet.
- Gates: common gates, focused design-source test, and explicit negative/positive
  guard checks using temporary fixture text or a focused shell assertion.
- Evidence artifact: `EVIDENCE.md` § `12A` with commit SHA, DESIGN diff summary,
  guard output, targeted test output and the full gate.
- Manual or external step: Owner reviews the authority amendment before Slice B.
- Out of bounds: all product components, API, engine, schema, legal content, money
  path and marketing layouts. This slice changes authority, guard tests and records.
- Hands to next: an approved visual contract and an active regression guard.

## Slice 12B — Shared content width

- Serves: D2 and T16.
- Entry state: Slice 12A accepted and committed with current evidence.
- Build:
  - `website/src/components/purchase/Step2Kyc.tsx`: use the centred 360px
    single-column gate width.
  - `website/src/components/purchase/Step3Documents.tsx`: centre the document list
    at 360px while the expanded reader uses the full 464px pane width.
  - `website/src/components/purchase/PurchaseJourney.tsx`: only the narrow wrapper
    or mode wiring needed to give Steps 2 and the Step 3 list a resolved height and
    width; preserve Step 4/5 at their accepted 360px width and Step 1 at full width.
  - Tests: `website/tests/purchase-journey-visual.test.ts`,
    `website/tests/purchase-step3-documents.test.tsx`,
    `website/tests/purchase-step4-checkout.test.tsx`,
    `website/tests/purchase-step5-confirm.test.tsx`.
- Pass condition: Steps 2, the Step 3 list, Step 4 and Step 5 share one readable
  360px single-column rhythm; Step 1 remains full 464px with two cards; the open
  legal reader uses full pane width; 390px never narrows below the available pane
  width; no horizontal overflow.
- Gates: common gates and targeted width/source assertions for both modes.
- Evidence artifact: `EVIDENCE.md` § `12B` plus
  `evidence/12B-{desktop,mobile}-{step2,step3-list,step3-open,step4,step5}.png`.
- Manual or external step: Owner visual review of the five captured states.
- Out of bounds: document state transitions, typography roles, provider blocks,
  Step 2 outcomes and Step 5 centring. Width and wrapper behavior only.
- Hands to next: stable dimensions for typography and later screenshots.

## Slice 12C — Figures, labels and mono cleanup

- Serves: D1 and T2, T3, T4, T6, T8.
- Entry state: Slice 12B accepted and committed with current evidence.
- Build:
  - Purchase surfaces: `HorseConversion.tsx`, `Step1Terms.tsx`,
    `Step2Kyc.tsx`, `Step3Documents.tsx`, `Step4Checkout.tsx`,
    `Step5Confirm.tsx`, `PurchaseJourney.tsx` and
    `website/src/app/mystable/page.tsx`.
  - Marketing surfaces named by T6: `MarketplaceBrowser.tsx`,
    `HorseDetailsTabs.tsx`, `PedigreeTree.tsx`, `HorseGallery.tsx`,
    `website/src/app/page.tsx` and `website/src/app/marketplace/[slug]/page.tsx`.
    The page and horse-detail `label-spec` uses are category labels, not machine
    metadata; move them to the sans role. The gallery counter is a figure and moves
    to the UI face with `tabular-nums`.
  - Legacy source module `BuyFlowModal.tsx` is included for repository-wide D7
    compliance: align its figures and prose without restoring or mounting the
    component. It remains inactive; existing tests assert that the live pages do not
    import it.
  - Replace figure and numeric UI faces with inherited UI type plus
    `tabular-nums`; remove mono from prose, labels, percentages, steppers and the
    step counter; use one sans category-label role; apply the existing
    `.label-action` role only to its T8-promoted labels. Keep hashes,
    session/contract IDs, version strings and legal table numeric cells in mono.
  - Tests: `purchase-journey-visual.test.ts`, `purchase-step4-checkout.test.tsx`,
    `purchase-step5-confirm.test.tsx` and `design-mono.test.ts`; the focused design
    test carries horse, marketplace and pedigree source assertions.
- Pass condition: every remaining `font-mono` in the named surfaces is a machine
  string or a legal-table cell/header; figures align with tabular numerals and read
  in the UI face; category labels and prose share the sans roles; the step counter
  uses sans while its duplicate Step 2 label remains owned by 12D; the 75% group
  reads at weight 500.
- Gates: common gates plus targeted purchase, marketplace, horse-detail and pedigree
  tests; a mono inventory before and after.
- Evidence artifact: `EVIDENCE.md` § `12C` with mono inventory, commit SHA and
  `evidence/12C-{desktop,mobile}-{step0,step1,step4,step5,landing,marketplace,horse,gallery,pedigree}.png`.
- Manual or external step: Owner visual review of purchase and marketing specimens.
- Out of bounds: layout dimensions from 12B, provider composition, document scroll
  behavior and backend/data access.
- Hands to next: a single typographic voice before per-step state work.

## Slice 12D — Identity gate states

- Serves: D5, D6 and T5, T9, T10, T17, T18, T19, T20, T21.
- Entry state: Slice 12C accepted and committed with current evidence.
- Build:
  - `website/src/components/purchase/Step2Kyc.tsx`: remove the outer card and
    duplicate Step/AVAILABLE/COMPLETED signals; use one centred gate stack with a
    left-aligned raised state panel; make the heading state-aware; add the official
    unmodified Stripe wordmark and factual `Identity verification powered by Stripe`
    block in required and pending/handoff states only; use calm amber for failure and
    add the identity-specific support link.
  - `website/src/components/purchase/PurchaseJourney.tsx`: narrow state/exit wiring
    for the identity-specific footer fine print and failed-state exits. The footer
    stays `Return to Marketplace` to `/marketplace`; Back remains the second exit.
  - Reuse `website/public/brand/providers/stripe-wordmark.svg`; do not recolor it.
  - Tests: `purchase-journey-visual.test.ts`, a new
    `purchase-step2-kyc.test.tsx`, and paired provider assertions in
    `purchase-step4-checkout.test.tsx`.
- Pass condition: required, handoff, pending, verified, missing-name and failed
  states are visually distinct; the Stripe Identity block is absent when verified or
  failed; failed identity is amber, says no payment was taken, offers support and
  keeps the two exits; the verified heading and legal name agree; one step number and
  one state signal remain; Step 2 fine print is identity-specific.
- Gates: common gates plus the targeted Step 2 state matrix and paired Step 4
  regression.
- Evidence artifact: `EVIDENCE.md` § `12D` plus
  `evidence/12D-{desktop,mobile}-{required,pending,handoff,verified,missing-name,failed}.png`.
- Manual or external step: Owner visual review of all six outcome states.
- Out of bounds: Stripe Identity route/webhook/session behavior, account schema,
  document compilation, pricing, payment and Steps 3–5 internals.
- Hands to next: a stable identity gate with no provider, copy or state ambiguity.

## Slice 12E — Document row and single-scroller flow

- Serves: D3, D4 and T11, T12, T13.
- Entry state: Slice 12D accepted and committed with current evidence.
- Build:
  - `website/src/components/purchase/Step3Documents.tsx`: make document rows
    respond across the full row; warm the title, tint with `bg-raised`, nudge the
    arrow 2px and mirror the treatment on focus; add the authorised one-shot Review
    shimmer only when actionable; render `Review`, `Complete` and `Locked` states.
  - Implement the list → PDS → SA → list state machine. Opening hides the intro,
    the other row and sheet-level pane scrolling. The open panel owns the only
    scroller; its fixed row header sits above a scroll region containing the paper,
    declarations on the dark surface and acceptance. Accepting PDS opens SA;
    completing SA returns to both rows marked `Complete`; incomplete stays open.
  - `website/src/components/purchase/PurchaseJourney.tsx`: narrow pane scroll-mode
    and completion wiring only; keep the legal acceptance snapshot and server gates
    unchanged.
  - `website/src/app/globals.css`: only if needed to express the authorised one-shot
    shimmer using the existing duration token and reduced-motion rules.
  - Tests: `purchase-step3-documents.test.tsx`, `purchase-journey-visual.test.ts`,
    plus source assertions for one scroller, no disabled hover/shimmer and complete
    state transitions.
- Pass condition: exactly one scroll container in open-document mode; sheet header
  and footer stay pinned; PDS acceptance advances to SA; all four declarations and
  signed acceptance are required before the list returns; both rows then read
  `Complete`; reopen remains available; disabled SA never responds; shimmer runs
  once and is absent under reduced motion.
- Gates: common gates plus targeted state-machine, keyboard and reduced-motion tests.
- Evidence artifact: `EVIDENCE.md` § `12E` plus
  `evidence/12E-{desktop,mobile}-{list,pds,sa-declarations,complete,reopened}.png`.
- Manual or external step: Owner visual and interaction review across the five
  states, including keyboard scroll and one-scroller measurement.
- Out of bounds: legal text/version/content, safe Markdown parser semantics,
  document compilation, per-document server acceptance records, payment and schema.
- Hands to next: the approved document flow and truthful row completion states.

## Slice 12F — Completion centring and exits

- Serves: T14 and T15 across Steps 4 and 5.
- Entry state: Slice 12E accepted and committed with current evidence.
- Build:
  - `website/src/components/purchase/PurchaseJourney.tsx`: give Step 5's pane
    wrapper resolved height so the existing `justify-center` can work; preserve
    top-aligned scrolling for taller states and Steps 1–4; update the completion
    footer pair to `View MyStable` primary and `Return to Marketplace` secondary,
    with destination `/marketplace`.
  - `website/src/components/purchase/Step4Checkout.tsx`: change the recovery exit
    labelled `Return to Marketplace` from `/marketplace/[slug]` to `/marketplace`, so
    the label and destination agree.
  - `website/src/components/purchase/Step5Confirm.tsx`: only the exit copy or
    structure needed to support the new shared footer contract; retain the 64px tick,
    ownership record, collapsed hashes and no pre-settlement MyStable link.
  - Tests: `purchase-step4-checkout.test.tsx`, `purchase-step5-confirm.test.tsx`,
    `purchase-journey-visual.test.ts` and `purchase-flow.test.ts`.
- Pass condition: complete, confirming, settling and exception states are centred
  when they fit and top-align when they overflow; the footer pair is fully visible at
  390×844; every `Return to Marketplace` exit in Steps 4 and 5 goes to `/marketplace`;
  `Back to horse` is used only for a horse-page destination; no exit duplicates in
  the body.
- Gates: common gates plus targeted height, destination and 390px visibility tests.
- Evidence artifact: `EVIDENCE.md` § `12F` plus
  `evidence/12F-{desktop,mobile}-{step4-recovery,complete,settling,exception}.png`.
- Manual or external step: Owner visual review of all three states and both exits.
- Out of bounds: settlement, webhook, MyStable query semantics and any Step 1–4
  vertical re-composition.
- Hands to next: the final step and all exits ready for cross-step acceptance.

## Impeccable design assurance

Impeccable is advisory, not a second design authority. Its modes are invoked through
the `impeccable` skill, not as CLI verbs.

- Do not replace or regenerate `DESIGN.md`; 12A owns the authority amendment.
- The agreed assurance order is: independent audit → triage → fix in the owning
  slice → re-run that slice's gates → Impeccable polish last → final cross-step
  gates and Owner acceptance.
- An Owner-designated independent reviewer in a separate session invokes the
  `impeccable` skill in **audit** mode after 12F. This reviewer reports findings and
  does not edit.
- The Owner/planner triages findings. Any required code change reopens the owning
  slice and its evidence; 12G does not become a catch-all patch.
- After those fixes pass their gates, the executor invokes the `impeccable` skill in
  **polish** mode as the final craft pass. Any edit remains within the already
  approved file boundary of the owning slice.
- Capture the audit report, finding dispositions and polish change summary in
  `EVIDENCE.md` § `12G`.
- The skill in `shape` mode is optional before execution only if plan review exposes
  a material UX ambiguity. The locked founder decisions remain binding.
- Targeted `typeset`, `layout` or `animate` modes may advise their owning slices, but
  open-ended redesign commands are out of scope.

## Slice 12G — Impeccable assurance, cross-step acceptance and close

- Serves: A1 regression, T1–T21 together, and the final technical/craft assurance
  pass.
- Entry state: Slices 12A–12F accepted and committed with current evidence.
- Build:
  1. An independent reviewer in a separate session invokes the `impeccable` skill in
     **audit** mode on the rendered purchase, marketplace, horse and MyStable paths.
     The reviewer reports only.
  2. Owner/planner triages P0–P2 findings and names the owning slice for each.
  3. The executor fixes findings in those owning slices, updates their evidence and
     re-runs their named gates. No finding is patched as an unowned 12G change.
  4. After owned fixes pass, the executor invokes the `impeccable` skill in **polish**
     mode as the final craft pass. Polish edits are confined to approved slice paths
     and trigger the same gates.
  5. Re-walk Steps 0–5 plus marketplace, horse details, pedigree and MyStable. Update
     `EVIDENCE.md` and `STATE.md` only for final acceptance and archive records.
- Pass condition: all D1–D7 and T1–T21 are evidenced or explicitly deferred by
  Owner decision; A1 remains unchanged; mono appears only on approved machine/table
  uses; widths, provider gates, document scrolling, completion centring and exits
  agree across desktop and mobile; the audit-to-fix-to-polish order is evidenced;
  every named gate passes at the post-polish commit.
- Gates: common gates; the full targeted purchase/marketing matrix; final
  `pnpm verify`; final `check-sprint`; desktop 1280×900 and mobile 390×844 walk;
  reduced motion; keyboard traversal; axe on every changed state; one independent
  Impeccable audit report, every P0–P2 disposition, and one final polish summary.
- Evidence artifact: `EVIDENCE.md` § `12G` with final SHA, command output, complete
  capture set, axe results, overflow/scroller measurements, requirement sign-off
  table, `evidence/12G-impeccable-audit.md`,
  `evidence/12G-impeccable-dispositions.md` and
  `evidence/12G-impeccable-polish.md`.
- Manual or external step: the Owner-designated independent reviewer runs audit mode;
  the executor runs polish mode after triage; the Owner performs final visual
  acceptance. If accepted, update `STATE.md` to COMPLETE, update `CONTINUE.md`,
  archive the sprint and add the archive-index line.
- Out of bounds: any source change not already owned by 12A–12F. Audit findings and
  polish edits reopen the owning slice and its evidence; 12G never becomes a generic
  late patch.
- Hands to next: Sprint 12 complete and archived; remaining backend/test hardening
  stays in `BACKLOG.md`.

## Exit

Every T1–T21 outcome has code and evidence, or an explicit Owner-approved deferral;
D1–D7 are traceable through authority, implementation and tests; A1 remains intact;
`pnpm verify`, design and purchase fences, axe, reduced motion, keyboard and both
viewport walks pass at the final commit; Sprint 12 may then be accepted, marked
COMPLETE and archived.
