# Founder visual review — Sprint 11

**Opened:** 2026-12-10
**Status:** CLOSED 2026-12-10 — Sprint 11 baseline accepted; D1–D7 and T1–T21 transferred to Sprint 12 planning.
**Sprint:** [11-visual-alignment](../../archive/2026-12-10-sprints/11-visual-alignment)
**Context read only:** `website/DESIGN.md`, the sprint `STATE.md` and `PLAN.md` Step 0–5 contracts. No code, backend or money-path change belongs to this pass.

## Purpose

A founder-led walk of the built screens, recorded as desired outcomes. Each row is a
change we intend to make, phrased as an end-state. Solutions, estimates and sequencing
belong to the planning session that consumes this list.

## Closure

- On 2026-12-10 the Owner accepted the currently deployed purchase flow as the Sprint
  11 baseline and closed Sprint 11.
- D1–D7 and T1–T21 are not waived. They move to Sprint 12 as visual-polish requirements.
- This file remains the requirements and evidence register. Sprint 12 `PLAN.md` must
  turn the outcomes into ordered slices with pass conditions and gates; it becomes the
  execution authority.

## How to read this file

- One row per outcome; no implementation detail.
- Each row names the step, screen, state and any cross-step surface it touches.
- Backend-dependent items are marked `needs planning`; they are not resolved here.
- An item the founder accepts as-is is marked `accept` and stays in the record, so a
  later reviewer does not reopen it.

## Locked decisions

### D1 — Mono boundary (2026-12-10, founder-approved)

**Mono is machine output, not a style voice.**

- **Allowed:** hashes, session and contract IDs, version strings, and one-line machine
  metadata such as `Campaign term · Jun 2027`.
- **Not allowed:** figures, percentages, steppers, price cards, category labels
  (`PRICE`, `RETURN`), prose, status sentences, step counters.
- **Figures** use the UI face at weight 300/500 with `tabular-nums`; column alignment
  does not require a family change.
- **Tables are the only numeric exception.** A table is a semantic `<table>` with a
  header row, at least three data rows, and at least one numeric column read downward.
  Mono may appear only on the numeric cells and the column headers. Current tables:
  the horse race record (`HorseDetailsTabs.tsx:267`) and legal-document tables
  (`legalMarkdown.tsx:75`, scoped to `.legal-doc`).
- **Not tables:** `<dl>` summaries (Step 4, MyStable), the horse stat strip, the pedigree
  tree, steppers and single figures.

This decision supersedes `DESIGN.md`'s “Mono means money” and “editorial voice” clauses.

### D2 — Single-column width (2026-12-10, founder-approved)

**Single-column step content is 360px, centred in the pane.**

- Applies to Steps 2, the Step 3 list and Steps 4–5.
- Step 1’s two-up grid and the expanded legal reader keep the full 464px pane width.
- `DESIGN.md:714` and `:731` change from `max-w-[340px]` to `max-w-[360px]`.
- On a 390px viewport the pane gives 358px, so the 360px cap never narrows mobile.
- Rationale: 360 matches the accepted Step 4/5 look, sits between the edge-to-edge 464
  and the written 340, and costs one authority line rather than a code reflow.

### D3 — Step 3 uses one panel-owned scroller (2026-12-10, founder-approved)

- When PDS or SA is open, the open panel is the only scroll container. The white legal
  paper does not scroll on its own.
- The document, the declarations block and the acceptance checkbox scroll together
  inside that panel, on the dark surface below the paper. The checkboxes are **not**
  inside the white document.
- The document row header (`Product Disclosure Statement · Close`) stays fixed above
  the scroller; the sheet header and footer stay fixed.
- Opening a panel hides the intro and the other document row.

### D4 — Step 3 returns to the list only when everything is signed

- Flow: list → PDS → SA → list.
- Accepting the PDS advances directly to the SA.
- After the SA is read, all four declarations are ticked and the acceptance is signed,
  the panel closes and the list returns.
- The returned list shows both rows `Complete` and the footer CTA live. If anything is
  missing, the panel stays open and points at what remains.

### D5 — The Stripe Identity block appears only before verification

- Show the provider block in the required and pending/handoff states.
- Hide it when verified and when failed.
- Step 4 keeps its block in every state because payment always involves Stripe.

### D6 — Failed KYC keeps the footer exit and adds contact in the panel

- The footer stays `Return to Marketplace`, destination `/marketplace`.
- The amber failed panel carries a `Contact support` link using
  `mailto:support@evolutionstables.nz` with an identity-specific subject.
- The header `Back` remains the second exit.

### D7 — The mono guard is narrow

- Fail any `font-mono` on `text-section-heading` or `text-card-heading`.
- Add targeted source-text assertions for category labels and prose metadata.
- Do not blanket-ban mono: hashes, IDs, session strings and table cells keep it.

## Accepted

- **A1 — Step 1 composition (2026-12-10, founder).** The two-up `Price` / `Your stake`
  cards plus the `Syndicate Governance` card are the accepted step pattern. The defect
  in Step 2 is the extra outer card, not the presence of cards.

## Candidate outcomes — typography

### T1 — Retire the editorial-mono rule

**Where:** `website/DESIGN.md:153-154`, `:272`, `:290`, `:346`, `:1079`
**Now:** mono is licensed as “the editorial voice: standfirsts and secondary-page
eyebrows” while principle 3 at `:355` says mono is not decoration. The authority
contradicts itself.
**Outcome:** the authority says mono = machine output; the editorial-voice wording is
gone from every clause, including the weight note at `:346`.

### T2 — Figures leave mono

**Where:** Step 0 offer rail (`HorseConversion.tsx:86-111`), Step 1 cards
(`Step1Terms.tsx:79-104`), Step 4 summary (`Step4Checkout.tsx:118-134`), Step 5 and
MyStable records.
**Now:** large figures use `font-mono`.
**Outcome:** figures use the UI face with tabular figures; the card and the sheet read
as one type voice.

### T3 — Category labels unify on sans

**Where:** Step 0 uses mono `label-spec` for `PRICE` / `RETURN`
(`HorseConversion.tsx:88,110`); Step 1 uses sans `label-eyebrow` for `Price` /
`Your stake` (`Step1Terms.tsx:79,104`).
**Outcome:** one label role for category labels across every step.

### T4 — Metadata lines lose mono prose (Steps 2–3)

**Where:** `Step3Documents.tsx:178`, `:186`; `Step2Kyc.tsx:68`, `:166`; step counter
`PurchaseJourney.tsx:407`.
**Now:** “Legal name from identity · …”, “Version 1.0.5 · Read to the end to accept”,
the KYC legal-name and privacy lines, and the step counter are mono.
**Outcome:** prose metadata uses sans; a version or machine string may keep mono; the
step counter uses sans.

### T5 — Step 2 stops repeating its number

**Where:** `Step2Kyc.tsx:46` repeats “Step 2 · Identity” in gold sans below the mono
header counter (`PurchaseJourney.tsx:407`).
**Outcome:** the step number appears once, in the same role and face as every other step.

### T6 — Marketing surfaces finish the walk

**Where:** landing page is nearly clean (1 mono use), but marketplace (3), horse rail
(7), horse details (22) and pedigree (7) still use mono.
**Outcome:** each remaining mono use is either a machine string, a table cell, or
converted to the UI face. No surface keeps mono because it was there before.

### T7 — Table exception is enforceable

**Where:** design test or token guard.
**Outcome:** a guard fails `font-mono` on figure-scale classes, and targeted source-text
tests pin the label and prose roles. Table and machine-string uses stay allowed.

### T8 — Bold category labels and return unit (Step 1)

**Where:** `Step1Terms.tsx:79` (`Price`), `:104` (`Your stake`), `:181-185` (`75%` and
`Gross Stakes`).
**Now:** the two card labels are `label-eyebrow` at weight 300; `75%` is weight 500
mono; `Gross Stakes` is weight 300.
**Outcome:** `PRICE`, `YOUR STAKE` and the `75% Gross Stakes` group read at the
heaviest weight the system allows (500). A true 700 would be a new weight and a
separate design-system decision.
**Cross-step:** Step 0’s `PRICE` / `RETURN` labels and any Step 4–5 equivalent take the
same treatment, or the steps disagree.
**Authority note:** weight 500 currently means “click this” in `DESIGN.md`; applying it
to non-clickable labels extends that rule and needs a planning decision.

### T9 — Remove the second border in Step 2

**Where:** `Step2Kyc.tsx:41` wraps the whole step in `rounded-lg border border-border
bg-surface p-5`; each state panel inside repeats `rounded-lg border border-border
bg-raised p-5` (`:64`, `:98`, `:114`, `:140`, `:149`).
**Now:** two nested outlines sit on the same `bg-surface` sheet. The outer card adds a
border but no surface step, so it reads as clutter.
**Outcome:** the step content sits directly on the sheet, and the state panel is the
only raised and bordered block. Step 2 then matches Steps 1 and 3, which do not wrap the
step in a card.
**Cross-step:** applies to every Step 2 state — verified, failed, handoff, pending and
ready.

### T10 — Drop the duplicate state badges in Step 2

**Where:** `Step2Kyc.tsx:53-54`.
**Now:** the verified state shows `COMPLETED` while the panel says it is verified; the
required state shows `AVAILABLE` while the panel says “Ready when you are.”
**Outcome:** neither badge appears; the state panel carries the signal. Confirmed against
the 2026-12-10 preview captures.
**Cross-step:** keep status pills where they carry the only state signal (listing
availability, payment status).

### T11 — Make the document rows read as actions (Step 3)

**Where:** the PDS and SA rows in `Step3Documents.tsx` (PDS button around `:198`, SA at
`:250`).
**Now:** each row is a full-width button with a `focus-visible` ring only. There is no
hover state, and `Review` is static gold, so the row reads as information rather than
the required action.
**Outcome:** the whole row responds wherever the pointer is, and `Review` visibly leads
the eye as the action that must happen.
**Chosen direction (founder, 2026-12-10):**
- Row hover: `bg-raised` tint, title warms to `--color-hover`, arrow nudges 2px, all on
  `duration-hover` (200ms), with the same treatment on `focus-visible`.
- One-shot shimmer on `Review` when the row becomes actionable — PDS on entry, SA on
  unlock: a single 2s wave, then stop. Never loops, and zeroed under reduced motion.
**Authority note:** the row hover and arrow are inside DESIGN.md (`--color-raised` is
the hover surface, `--color-hover` the warm hover tone, `duration-hover` 200ms; the arrow
nudge already exists at `MarketplaceBrowser.tsx:89`). The shimmer is **not** in scope:
`DESIGN.md:787-789` assigns shimmer to `GlowPill`, the nav CTA, and says it never appears
in the purchase flow. There is also no shimmer implementation in code today. It needs an
explicit authority amendment or an in-system cue instead.
**Locked SA:** the disabled row must not hover or shimmer. It is already `disabled` at
45% opacity.

### T12 — An open document owns the pane

**Where:** `Step3Documents.tsx` — section `flex min-h-full`, open panel `flex-1`, and
`LegalReader` capped at `max-h-[55dvh]`; the pane is `overflow-y-auto` at
`PurchaseJourney.tsx:1410`.
**Now:** opening PDS or SA leaves the intro, the other document row and the acceptance
block in the pane. The reader caps at 55dvh and scrolls, so the pane scrolls too — two
vertical scrollbars.
**Outcome:** while a document is open it fills the pane from the sheet header to the
footer; the intro and the other document row are not rendered; the pane never scrolls.
The open panel is the only scroller: the white paper, declarations and acceptance
checkbox scroll together, with the row header fixed above. Closing returns the list.
Accepting the PDS advances directly to the SA; a complete SA closes the panel and returns
the list.
**Cross-step:** the pane is shared by Steps 1–5, so this needs a deliberate step-level
scroll mode rather than a global pane change.

### T13 — Completed rows read COMPLETE

**Where:** the row label in `Step3Documents.tsx`, currently `Review`, then `Close` while
open.
**Now:** the label never reflects acceptance.
**Outcome:** once a document is read and accepted, its row reads `Complete` and stays
reopenable. When the SA is read, all four declarations are ticked and the acceptance is
signed, the panel closes, the list returns, and both rows read `Complete`. If anything
is missing, the panel stays open.
**Colour (proposed):** `Review` stays gold because it is the action; `Complete` turns
`status-active` green because the work is done — the same mapping as the progress track,
where the active step is gold and completed steps are green. The reverse would make a
finished item compete with the action still owed. `Locked` stays muted.

### T14 — Centre the Step 5 completion in the pane

**Where:** `Step5Confirm.tsx:75` already asks for `min-h-full … justify-center`, but the
pane’s intermediate wrapper in `PurchaseJourney.tsx` has no resolved height, so the
section stays content-height and the centring never applies.
**Now:** the tick, message and ownership record sit at the top with a large empty area
below.
**Outcome:** the complete-state block is vertically centred in the space between the
sheet header and the footer, using the viewport’s available height. When the content is
taller than that space it top-aligns and scrolls normally. The confirming, settling and
exception states take the same treatment.
**Cross-step:** the pane is shared, so this must not change the top-aligned, scrollable
layout of Steps 1–4.

### T15 — Exit labels and destinations agree

**Where:** Step 5’s secondary exit (`Step5Confirm.tsx:46-48`) says `Back to horse`;
the KYC-failed footer exit (`PurchaseJourney.tsx:1228`) and the Step 4 recovery link
(`Step4Checkout.tsx:104`) say `Return to Marketplace`. All three point at
`/marketplace/[slug]`, the horse page.
**Now:** two labels promise the marketplace and land on the horse page; one label is
accurate.
**Outcome (founder-confirmed, 2026-12-10):** every exit labelled `Return to marketplace`
goes to `/marketplace`. Step 5’s secondary exit takes that label and destination. If a
horse-page exit is wanted, it is labelled `Back to horse`.

### T16 — One content width per layout mode

**Where:** Steps 4 and 5 use `mx-auto max-w-[360px]`; Steps 1–3 use the full pane width.
The sheet is `max-w-[512px]` with 24px pane gutters, so full width is 464px.
**Now:** Step 4’s single column breathes at 360px; Step 3’s list runs edge to edge at
464px, so the steps read as different documents.
**Outcome:** single-column step content — Steps 2, 3 list, 4 and 5 — shares the centred
`360px` column. The expanded legal reader uses the full 464px pane width for line length
and tables. Step 1’s two-up card grid stays full width because two columns need it.
**Why:** 360px is the width the payment gate already proves; it gives Step 3 the same
margins without squeezing Step 1’s stepper. The list-to-document width change is a mode
shift, not a layout jump, because the sheet header stays fixed and the document replaces
the list.

### T17 — Step 2 presents Stripe like Step 4 does

**Where:** `Step4Checkout.tsx:140-154` renders the official Stripe wordmark,
“Payments processed by Stripe” and a hosted-checkout explanation in a raised card.
`Step2Kyc.tsx` names Stripe only in body copy (`:59`, `:115`).
**Now:** payment gets a provider trust block; identity gets a sentence.
**Outcome:** Step 2 carries the same provider block — the official unmodified Stripe
wordmark, “Identity verification powered by Stripe”, and a short statement that Stripe
checks the document and nothing is charged. No purple styling and no partnership claim.
**Visibility:** present in the required and pending/handoff states; hidden when verified
or failed.

### T18 — The two provider gates share one composition

**Where:** `Step4Checkout.tsx:58-61` uses `mx-auto max-w-[360px] … justify-center` with a
centred intro; `Step2Kyc.tsx:41` is a left-aligned card pinned to the top.
**Now:** payment is a centred gate; identity is a card at the top with a large empty area
below.
**Outcome:** Step 2 uses the same centred gate stack as Step 4 — centred intro, 360px
column, state panel left-aligned within it — and top-aligns only when the content is
taller than the pane. After T9 the outer card is gone, so this is the remaining
composition step.

### T19 — Fine print is step-specific

**Where:** `PurchaseJourney.tsx:1357-1383`. Every stage except Terms and Confirm shows
“Legal pack X · Your acceptance is recorded before payment.”
**Now:** Step 2 shows an acceptance line although no acceptance happens there.
**Outcome:** each step’s fine print states only what is true for that step. Step 2 drops
the acceptance line or replaces it with an identity statement; Steps 3–4 keep it; Terms
keeps the PDS/SA links.

### T20 — Step 2 heading reflects the state

**Where:** `Step2Kyc.tsx:47-52` always says “Confirm your identity”, even when the panel
below says it is verified.
**Now:** a verified buyer reads “Confirm your identity”, `COMPLETED`, then “Your identity
is verified on this account.”
**Outcome:** the heading is state-aware — “Confirm your identity” before verification,
“Identity verified” after. T10 removes the duplicate badge.

### T21 — Failed identity uses the calm amber state

**Where:** `Step2Kyc.tsx:98-112` renders a neutral `bg-raised` panel; `DESIGN.md:713-714`
requires calm amber (`status-pending`, never `destructive`) with Contact and Back exits.
**Now:** the failed state looks like every other panel and offers only
`Return to Marketplace`.
**Outcome:** failed identity uses the amber recovery treatment, states that no payment was
taken, and carries a `Contact support` link inside the panel; the footer keeps
`Return to Marketplace`, and Back remains the header control. No destructive red.
**Evidence:** `../../archive/2026-12-10-sprints/11-visual-alignment/evidence/founder-2026-12-10-step2-failed-desktop.png`.

## Cross-step watch-list

- **Stripe surfaces:** Steps 2 and 4 both present Stripe. A visual change to one is a
  paired item for the other.
- **Sheet chrome:** every step shares the pinned header, progress track and footer.
- **Document/hash treatment:** Step 3’s preview pack and Step 5’s executed pack must not
  visually imply they are the same artifact.
- **Labels and status language:** one role per job across steps, not one style per
  component.

## Walk log

| Step | Source | Outcomes raised | Status |
|---|---|---|---|
| 0 | Founder screenshot, 2026-12-10 | T2, T3, T6 | Typography only |
| 1 | Founder screenshot, 2026-12-10 | T2, T3, T8 | A1 accepted; typography and weight |
| 2 | Founder screenshots, 2026-12-10 | T5, T9, T10, T17, T18, T19, T20, T21 | Numbering, nesting, provider, copy, failed state |
| 3 | Founder screenshots, 2026-12-10 | T2, T4, T11, T12, T13 | Typography, affordance, scroll, states |
| 4 | Founder screenshot, 2026-12-10 | T2, T16 | Width comparison |
| 5 | Founder screenshot, 2026-12-10 | T2, T14, T15 | Complete state |

## Visual evidence — 2026-12-10

Step 2 captured from the public preview fixture (`?preview=1`) on production:

- `../../archive/2026-12-10-sprints/11-visual-alignment/evidence/founder-2026-12-10-step2-unverified-desktop.png` —
  required state, 1280×900.
- `../../archive/2026-12-10-sprints/11-visual-alignment/evidence/founder-2026-12-10-step2-unverified-mobile.png` —
  required state, 390×844.
- `../../archive/2026-12-10-sprints/11-visual-alignment/evidence/founder-2026-12-10-step2-pending-desktop.png` —
  pending state, 1280×900.
- `../../archive/2026-12-10-sprints/11-visual-alignment/evidence/founder-2026-12-10-step2-failed-desktop.png` —
  failed state, 1280×900.

The Preview state selector is fixture-only and does not appear in the live flow.

## Outcome index — 2026-12-10

| ID | Where | Outcome |
|---|---|---|
| D1 | Authority | Mono = machine output; figures and labels use the UI face with tabular figures; tables are the only numeric exception. |
| A1 | Step 1 | Two-up Price / Your stake cards plus the Governance card accepted as the step pattern. |
| T1 | DESIGN.md | Retire the editorial-mono clauses. |
| T2 | All steps | Figures leave mono; UI face at 300/500 with tabular numerals. |
| T3 | Steps 0–1 | One sans label role for category labels. |
| T4 | Steps 2–3 | Mono prose and the step counter move to sans. |
| T5 | Step 2 | Remove the duplicate step label. |
| T6 | Marketing | Finish the mono walk on marketplace, horse and pedigree. |
| T7 | Guard | Make the table-only mono exception testable. |
| T8 | Step 1 | PRICE, YOUR STAKE and 75% Gross Stakes at weight 500. |
| T9 | Step 2 | Remove the outer card; keep the state panel. |
| T10 | Step 2 | Drop the duplicate COMPLETED and AVAILABLE badges. |
| T11 | Step 3 | Rows respond on hover; arrow; one-shot shimmer on Review. |
| T12 | Step 3 | Open document owns the pane; panel-owned single scroller; PDS → SA handoff. |
| T13 | Step 3 | Complete only after all declarations and acceptance; gold Review, green Complete. |
| T14 | Step 5 | Centre the completion between header and footer. |
| T15 | Exits | Every Return to Marketplace exit points to `/marketplace`. |
| T16 | Layout | Single-column steps at 360px; document reader and Step 1 two-up at full width. |
| T17 | Step 2 | Stripe Identity block before verification, matching Step 4. |
| T18 | Steps 2 & 4 | Provider gates share one centred composition. |
| T19 | Footer | Fine print states only what is true for that step. |
| T20 | Step 2 | Heading reflects the verified state. |
| T21 | Step 2 | Failed identity uses the amber state and a support link. |

## Execution readiness — pre-flight (2026-12-10)

A consistency and feasibility audit of D1, A1 and T1–T21 against `DESIGN.md` and the
current code. No code changed in this pass.

**Baseline, 2026-12-10:** `pnpm run test` — website 275 passed; engine 494 passed /
1 skipped; design, purchase, search, legal and email fences all clean.

### 1. Restorations vs amendments

**Code has drifted from authority — the fix is already required:**

- T5 — `DESIGN.md:682` gives every step one title and one eyebrow.
- T9 — the sheet is one surface; the outer Step 2 card adds a second outline.
- T10 — `DESIGN.md:713-714` forbids `available` / `completed` badges on KYC.
- T12 — `DESIGN.md:721-725` requires the open panel to hide the intro and flex-fill the
  pane.
- T14 — `DESIGN.md:738` requires a centred Step 5.
- T18 — `DESIGN.md:713` requires a centred `.gate` stack for Step 2.
- T20 — a state-aware heading follows from the same contract; no new visual rule.
- T21 — `DESIGN.md:713-714` requires calm amber for failed identity, never destructive.

**DESIGN.md must be amended before code:**

- **T1, T2, T3, T4, T6, T8** — rewrite the mono clauses at `:153-154`, `:272`, `:290`,
  `:346`, `:355` and `:1079`; figures move to the UI face with `tabular-nums`.
- **T7** — add a narrow mono guard. Do not ban `font-mono` outright: hashes, IDs, session
  strings and table cells keep it. Recommended rule: fail any `font-mono` on a figure
  class (`text-section-heading` / `text-card-heading`); keep label and prose enforcement
  in the existing source-text visual tests.
- **T11** — extend shimmer beyond `GlowPill` for a one-shot document-row cue, and state
  that a one-shot keyframe is allowed and zeroed under reduced motion.
- **T13** — add the `Review` → `Complete` row-state contract.
- **T15** — change the Step 5 footer pair from `Back to horse` to `Return to marketplace`
  with destination `/marketplace`; `DESIGN.md:686` and `:738` name the horse page.
- **T16** — change the single-column cap from `max-w-[340px]` at `:714` and `:731` to
  `max-w-[360px]`, matching the live Step 4/5. If the authority stays 340, Step 4/5 must
  shrink; choose one before code.
- **T17** — add the Stripe Identity provider block to the Step 2 contract.
- **T19** — add per-step fine print; the generic acceptance line is false on KYC.
- **T12 extension** — “the pane does not scroll while a document is open” is stricter
  than `:721-725`; record it.
- **T21** — amber is already authority; record the Contact exit if the contract’s
  “Contact and Back exits” is to be literal.

### 2. Sequencing

1. **Authority commit:** `DESIGN.md` + T7 guard + update the source-text tests that
   encode the old rules.
2. **T16 width** before any screenshots: every later capture depends on it.
3. **T2/T3/T4/T8 type work**, then T6 marketing mono audit.
4. **Step 2:** T5, T9, T10, T17, T18, T19, T20, T21.
5. **Step 3:** T11, T12, T13.
6. **Step 5:** T14, T15.
7. **Cross-step walk** at 1280×900 and 390×844; run the full gate.

Width before type, because a width change reflows every step and invalidates screenshots;
type before step work for the same reason.

### 3. Test and guard impacts

- `website/tests/purchase-step5-confirm.test.tsx:50,58-59` asserts `Back to horse` and
  its order — update for T15.
- `website/tests/purchase-journey-visual.test.ts:303` asserts `Step2Kyc` contains
  `StatusBadge` — invert for T10.
- `website/tests/purchase-journey-visual.test.ts:410` asserts `Back to horse` — update for
  T15. `:412` asserts `font-mono` in Step 5; it stays true because hashes and session IDs
  keep mono, but confirm after T2.
- `website/tests/purchase-step3-documents.test.tsx` asserts two collapsed panels and the
  conditional `openDocument` renders; T12/T13 must preserve both shapes. No test change is
  expected unless the close/auto-advance flow changes.
- `website/tests/purchase-step4-checkout.test.tsx` — no width assertion found; recheck
  after T16.
- `scripts/assert-design-tokens.sh` does not police mono today; T7 adds a narrow rule.
  T11 must use the `duration-shimmer` utility (`globals.css:171`), never an arbitrary
  duration, because the guard rejects `duration-[...]`.
- `scripts/assert-purchase-fences.sh` does not touch these surfaces; no change expected.
- Gates: `pnpm run test:design`, `pnpm run test:purchase-fences`, `pnpm verify`; browser
  1280×900 and 390×844; axe; reduced motion; hover verified by rule and the compiled
  `@media (hover:hover)` because the headless browser reports `(hover: none)`.

### 4. Decisions — resolved (D2–D7)

1. **Width — D2:** 360px.
   - Desktop: the sheet is 512px with 24px pane gutters, so 464px is usable. A 360px
     column leaves 52px each side; 340px leaves 62px.
   - Mobile: 390px viewport with 16px gutters leaves 358px. A 360px cap never binds;
     a 340px cap narrows every mobile step by 18px.
   - 360 is the accepted Step 4/5 look already on production. 340 is a visual change to
     approved screens and needs new captures.
   - 464 everywhere is too wide for a 512px modal at body size. Step 1 stays full width
     because two cards at 360px would be ~174px each — too tight for the 44px steppers.
   - Cost: one `DESIGN.md` line versus a code reflow plus fresh evidence.
2. **T12 SA acceptance — D3:** the open panel owns the single scroller. The document,
   declarations and checkbox scroll together; the checkboxes stay on the dark surface,
   not inside the white paper.
3. **T13 close condition — D4:** return to the list only when the SA is read, all four
   declarations are ticked and the acceptance is signed; otherwise stay open.
4. **T17 provider visibility — D5:** required and pending/handoff only; hidden when
   verified or failed.
5. **T21 contact route — D6:** a `Contact support` link in the amber panel using
   `mailto:support@evolutionstables.nz`; the footer stays `Return to Marketplace`.
6. **T7 guard shape — D7:** fail `font-mono` on figure-scale classes, plus targeted
   source-text assertions for labels and prose; no blanket mono ban.

### 5. Definition of done for execution

- `DESIGN.md` amendments accepted and recorded.
- Every T item implemented or explicitly deferred with a reason.
- No page-level scroll in Step 3 document mode; exactly one scroller.
- Mono appears only on machine strings and table cells or headers.
- Every exit label matches its destination.
- `pnpm verify`, `test:design`, `test:purchase-fences`, axe and both viewports pass;
  evidence captured per step.

## Not in this review

Backend flow, Stripe wiring, Supabase data, legal content, settlement, merge and deploy
are context only. If a visual outcome depends on one of them, it is marked
`needs planning` and left for the planning session.
