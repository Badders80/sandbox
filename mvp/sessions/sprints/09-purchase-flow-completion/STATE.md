# Sprint 09 — Purchase flow completion (6 beats, steps 0–5)

Status: EVIDENCE READY — Slice 09H evidence captured (Executor: Codex / DeepSeek V4.1 Flash); awaiting the independent `kimi-k2.7-code` audit and the Owner's acceptance

## Next action

Bind the Auditor seat (`CAST.md`) and run the independent `kimi-k2.7-code`
audit against implementation commit `40f3007`; the verdict goes in `REVIEW.md`.
Then the Owner walks the live result and accepts it. Only after both does
`STATE.md` move to `COMPLETE` and the sprint close.

Slice 09H's evidence half is done: `pnpm verify` exit 0, `just verify-db`
PASS, and the full Steps 0–5 journey walked on the desktop `1440×900` modal
and the mobile `390×844` `/invest` route with the ledger and the executed
Investor Pack SHA-256 verified on both.

## Position in the build

- **LAUNCH-DOD step:** C/D/E/F purchase-flow completion (Sprint 08 Slice G transfer).
- **Depends on:** Slice 09A PASS at `d0aa2952969556406692a44f17e6c79231e719e1`.
- **Feeds:** Public launch readiness.

## Current position

- Slices 09A–09G are complete and command-verified; the website build, tests,
  design fences, DB gate, and the desktop/mobile browser walks are green.
- Slice 09H's evidence capture is done with **zero code edits**: the branch did
  not move off `40f3007`, `pnpm verify` is exit 0, `just verify-db` is PASS, and
  the full Steps 0–5 journey was walked on both viewports with the Step 5
  record, the MyStable holding and the `public.sales` ledger row agreeing on
  the contract id, the stake, the amount and all three SHA-256 hashes.
- Code branch `sprint-09-purchase-flow` is clean at `40f3007` and is eight commits
  ahead of `origin/sprint-09-purchase-flow`.
- The purchase journey has one five-stage single-column tree, a unified
  `terms / accept / kyc / pay / confirm` vocabulary, and no retired
  `DevViewportToggle` or `view=verify` references.
- Steps 1–5 render in exactly one 512px column on both viewports, proved at
  1440×900 (512px shell, no sidebar, nothing outside the column) and 390×844
  (centred, no horizontal overflow), with Step 1 above the fold on both.
- The selected stake and the current step live in the URL on both entry paths
  and survive a refresh; Step 1 → Step 2 keeps the desktop buyer on the horse
  route (`?buy=1&view=accept&stake=…`).
- Step 0 → Step 1 is proved on both viewports: the desktop rail opens the
  `512px` modal over the horse page, the mobile bar routes to
  `/marketplace/[slug]/invest?view=terms`, and a signed-out buyer authenticates
  through the inline `EntryGateModal` and returns straight to Step 1.
- Step 2 is proved on both viewports: the SA stays locked until the PDS is read
  and ticked, the 4 canonical declarations come from the compiled pack and tick
  with select-all, the attestation is the confirmed account name, and
  "Accept & Complete" stays disabled until every condition holds. Confirming
  the legal name returns the desktop buyer to the horse route, never `/invest`.
- Step 3 is proved on both viewports: starting identity creates a real Stripe
  test session and shows the handoff without navigating away; the identity
  returns to `view=kyc` with the stake and the modal context; and the signed
  acceptance rehydrates after a full reload onto `view=kyc`.
- Step 4 is proved: the checkout gate carries the four engine-quoted figures,
  the Stripe trust badge and one solid primary; the pay CTA sent a validated
  `cancelPath` and the browser left for Stripe Checkout; a cancelled payment
  returned to `view=payment-cancelled` with the stake and an enabled way
  forward; and a stalled redirect surfaced the 8-second retry surface.
- Step 5 is proved: the checkout session's `success_url` carries the literal
  `&session_id={CHECKOUT_SESSION_ID}` appended by the server, the return lands
  inside Step 5 with the `Pending` state and **no** ownership rows, and after
  the webhook writes the sale "Refresh status" shows the complete record —
  contract `ES-DSL-2026-900034`, 0.1%, NZ$32.50, and the PDS, SA and executed
  pack SHA-256 hashes — which MyStable and the `public.sales` ledger reproduce
  field for field.
- Every live entry path is seeded from the published listing; the fixture
  survives only on the explicit `?preview=1` route.
- Legacy reference: `/home/evo/evolution/engine/website` (4 NZTR declarations,
  sequential PDS→SA, asset story).
- Visual prototype: `/home/evo/sandbox/rebuild/purchase-flow-v2-with-deck.html`.

## Decisions

- 6 beats, steps 0–5 (Step 0 = offer rail, Steps 1–5 = single mobile-first `512px` column).
- Desktop (`≥1024px`): `PurchaseModalHost` portals the `512px` column over the horse page (`?buy=1`, `z-modal`, `inert`, scroll lock, focus trap).
- Mobile (`<1024px`): full-screen `/marketplace/[slug]/invest` route rendering the same step components.
- Auth is gated between Step 0 → Step 1 via inline `EntryGateModal` (`open-entry-gate`), keeping `/marketplace` public and returning straight to Step 1 with stake preserved; inline `NameConfirmation` sits at Step 2 before PDS/SA signing.
- Primary CTAs are white solid (`bg-heading text-on-light`, `.label-action`, never `bg-gold`), integrating `DESIGN.md` tokens/primitives throughout.
- No artificial `MIN_BEAT_MS=1400` step hold — the modal host no longer calls
  `holdBeat`; `REDIRECT_GRACE_MS=8000` remains a Step 4-only stalled-navigation
  fallback.
- White solid primary CTAs on every purchase entry (`bg-heading text-on-light`),
  with the rail label aligned to the live listing status and capacity.
- Both entry paths read `view`, `stake` and `session_id` from the URL, so the
  later slices can redirect into the right step without hard-coding a view.
- Steps 1–5 render in one single 512px column: no sidebar split, one sticky
  footer CTA inside the column, a compact five-segment progress track that
  keeps every stage label accessible, and a compact inline summary outside
  Step 1.
- The selected stake and the current step are written back to the URL on stake
  changes and on the Step 1 → Step 2 transition, on both entry paths.
- The legal attestation is the confirmed account name; there is no second
  re-typed signature to keep in step with it.
- The 4 NZTR declarations are rendered from the compiled pack
  (`documents.declarations`), not from a static list, so the buyer accepts
  exactly the wording the engine checks at checkout.
- Identity starts only from the Step 3 landing CTA and is a handoff, never a
  browser redirect; Stripe does not persist `return_url` for a document
  Identity session, so the verified status arrives through the identity
  webhook and the buyer refreshes it with "Check status".
- A hosted return must name a known purchase step, and a desktop return must
  also reopen the purchase modal (`buy=1`); `view=verify` is retired.
- The checkout cancel path and the success path are both browser-supplied and
  validated by the purchase return policy. The success path carries the view,
  the stake and the route; the session id is never accepted from the browser —
  the server appends the literal `&session_id={CHECKOUT_SESSION_ID}`.
- `REDIRECT_GRACE_MS=8000` is the only clock in the purchase flow: it surfaces a
  retry surface when the buyer has not left for Stripe. The artificial beat hold
  is retired.
- Visual polish (Impeccable pass) remains deferred to post-launch.

## Artifacts

- Cast: `CAST.md`
- Plan: `PLAN.md` (v2.3 — Slice 09H evidence captured, closing on the audit
  and the Owner's acceptance)
- Execution: `EXECUTION.md` (prepared for Slice 09H)
- Review: `REVIEW.md` (Auditor seat only — not written by the executor)
- Evidence: `EVIDENCE.md` (09A–09G PASS blocks, the 09H evidence block, and the
  raw artifacts)

## Blockers

- None for the executor. Two open items sit with other seats and are **not**
  the executor's to close:
  1. the independent `kimi-k2.7-code` audit against `40f3007` → `REVIEW.md`
     (Auditor seat; `REVIEW.md` is that seat's file alone);
  2. the Owner's acceptance of the live result.
- Environment note (not a code blocker): the local Supabase API gateway's
  published `54421` host mapping was missing during the 09B–09F walks, so
  those walks used the gateway container IP (`172.23.0.12:8000`). The published
  mapping is back for 09G and later.
- Environment note (not a code blocker): Stripe's hosted Checkout never mounts
  its card fields for an automated browser, so no card can be charged from the
  walk. The 09G settlement was triggered by a locally signed test-mode event
  to the engine's real webhook endpoint; the limitation and the fallback are
  recorded in `evidence/09G-ledger-pack.txt` §7 and in `EVIDENCE.md`.
