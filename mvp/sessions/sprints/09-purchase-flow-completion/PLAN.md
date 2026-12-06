# Sprint 09 — Purchase Flow Completion (6 Beats, Steps 0–5)

**Plan version:** 2.0 (2026-12-06)
**Plan status:** DRAFT — revised against the Sprint 08 baseline; awaiting Owner approval
**Owner:** Evo
**Executor:** Codex in current chat
**Auditor:** Owner-managed independent `kimi-k2.7-code` auditor; assigned per executed slice

**Code branch:** `sprint-09-purchase-flow`
**Code baseline:** `sprint-08-baseline` / `3838edfa9794d727ca6104c7d6fc32fc30dc2460`
**Record branch:** `sprint-09-planning`
**Record baseline:** `sessions/sprints/08-purchase-flow-alignment/BASELINE.md`
**Starting pointer:** `sessions/sprints/09-purchase-flow-completion/START.md`

**Unchanged authorities:**

- Commercial trust floor: `/home/evo/sandbox/mvp/DOD.md`
- Production handoff: `/home/evo/sandbox/mvp/LAUNCH-DOD.md`
- Design authority: `/home/evo/evolution/engine_v2/website/website/DESIGN.md`

---

## One-sentence outcome

One genuine six-beat purchase journey, Steps 0–5, works without dead ends on
desktop and mobile, uses the existing V2 auth and engine contracts, and is
proved by current evidence against the unchanged DoDs.

## Baseline facts

- `pnpm verify` FAIL at website typecheck.
- `just verify-db` PASS.
- No live walk occurred inside Sprint 08.
- Historical Sprint 08 A–F PASS claims are not current proof.
- The current source contains a duplicated render branch, mixed
  `verify`/`accept`/`kyc` state vocabulary, an incomplete resolved-offer shape,
  seven declarations instead of four NZTR declarations, an invalid KYC return
  view, and an unused redirect-grace constant.

## Design-authority decision

`DESIGN.md` Rule 24 forbids holding conversion steps behind artificial elapsed
time. Sprint 09 therefore defaults to **no `MIN_BEAT_MS` hold**. The legacy
1400 ms beat may be reintroduced only by an explicit Owner amendment to the
design authority. This prevents Sprint 09 from inheriting the baseline's
architecture conflict.

## Scope lock

**In:**

- Repair the purchase-flow build and state machine.
- Complete Steps 0–5 with the existing auth, modal, mobile route, and engine
  proxies.
- Use the existing `EntryGateModal` / `open-entry-gate` auth path.
- Preserve refresh-safe URL state and inline return paths.
- Produce current desktop/mobile and test-mode evidence.

**Out:**

- Visual restyle or Impeccable polish.
- A new DoD or any change to `DOD.md` / `LAUNCH-DOD.md`.
- Real payment, KYC submission, rollback, or external transaction by the agent.
- Reopening Sprint 08 implementation.
- Activating Sprint 09 before Owner approval.

---

## Slice plan

### Slice 09A — Build repair and state-machine consolidation

**Entry state:** clean `sprint-09-purchase-flow` at `3838edf`.

**Build steps:**

1. Fix the website typecheck failures in `PurchaseJourney.tsx`.
2. Remove the duplicated render branches and one of the duplicate JSX trees.
3. Align `PurchasePreviewState`, `currentStage`, `currentKyc`, and
   `resolvedOffer` on one vocabulary.
4. Make the progress indicator match the actual five purchase stages.
5. Keep the existing engine proxies and auth contracts unchanged.

**Pass condition:**

- `pnpm verify` exit 0.
- `just verify-db` PASS.
- No `view=verify` state remains in the purchase flow.

**Evidence:** `evidence/09A-verify.txt`, `evidence/09A-state-machine.txt`.

**Out of bounds:** no rail, modal, auth, KYC, checkout, or visual changes.

**Hands to:** 09B.

---

### Slice 09B — Step 0: rail, modal shell, mobile route, inline auth

**Build steps:**

1. Keep the rail price, availability, and ownership CTA aligned with the engine
   listing.
2. Desktop opens the modal over the horse page with `inert`, scroll lock, focus
   trap, Escape/backdrop close, and focus restoration.
3. Mobile uses `/marketplace/[slug]/invest`.
4. Unsigned users enter through the existing `EntryGateModal` and return to the
   same horse, view, and stake.
5. Use the current URL vocabulary: `buy=1`, `view=...`, `stake=...`.

**Pass condition:**

- Desktop and mobile both reach Step 1 from the rail.
- Auth returns to the originating step without losing stake.
- `pnpm verify` and `just verify-db` pass.

**Evidence:** desktop/mobile screenshots and auth-return capture.

**Out of bounds:** no Terms/Documents/KYC/checkout changes.

**Hands to:** 09C.

---

### Slice 09C — Step 1: Terms and live quote

**Build steps:**

1. Render the live engine quote, stake stepper, 4-row summary, and governance
   card.
2. Keep pricing exclusively engine-authoritative.
3. Advance to Documents with the selected stake preserved in URL state.

**Pass condition:**

- Stake changes update quote and summary.
- No fixture pricing is used in the live path.
- Gates pass.

**Evidence:** desktop/mobile Terms captures and quote-change capture.

**Out of bounds:** no document signing or payment changes.

**Hands to:** 09D.

---

### Slice 09D — Step 2: Documents and name-bound signing

**Build steps:**

1. Add the asset story.
2. Make PDS and SA sequential: PDS scroll-to-end and tick unlock SA.
3. Use exactly four NZTR declarations with select-all.
4. Bind the typed signature to the confirmed account name.
5. Persist the acceptance snapshot per stake and document hashes.

**Pass condition:**

- SA remains locked until PDS is complete.
- CTA remains disabled until both documents and declarations are complete.
- Gates pass.

**Evidence:** asset-story, PDS, SA, and signature captures.

**Out of bounds:** no KYC or checkout changes.

**Hands to:** 09E.

---

### Slice 09E — Step 3: KYC identity gate

**Build steps:**

1. Render landing, QR handoff, returning-investor, and failed states.
2. Start Stripe Identity only through the existing identity proxy.
3. Return to `view=kyc` with the selected stake.
4. Recheck status without losing acceptance.

**Pass condition:**

- No redirect occurs before the landing gate.
- Return-to-origin lands on the KYC step.
- Gates pass.

**Evidence:** KYC state captures and return-path capture.

**Out of bounds:** no real KYC submission and no checkout changes.

**Hands to:** 09F.

---

### Slice 09F — Step 4: Checkout gate

**Build steps:**

1. Render the commitment card and Stripe trust badge.
2. Start hosted Stripe Checkout through the existing checkout proxy.
3. Handle cancel and return states without dead ends.
4. Add redirect-grace handling only if the Owner approves the design exception;
   otherwise keep the existing navigation behavior.

**Pass condition:**

- No payment leaves before the CTA.
- Cancel returns to the checkout gate.
- Gates pass.

**Evidence:** checkout-gate, cancel, and return captures.

**Out of bounds:** no real payment by the agent.

**Hands to:** 09G.

---

### Slice 09G — Step 5: confirmation and MyStable

**Build steps:**

1. Render complete, pending, and exception confirmation states.
2. Show the ownership record and two exits.
3. Make live Stripe success reach the correct confirmation or MyStable pending
   state.
4. Prove MyStable and the operator ledger agree with the sale.

**Pass condition:**

- Confirmation has no dead end.
- Pending never claims ownership.
- Gates pass.

**Evidence:** confirmation, MyStable, ledger, and pack captures.

**Out of bounds:** no visual polish and no schema changes.

**Hands to:** 09H.

---

### Slice 09H — End-to-end evidence and Owner live walk

**Build steps:**

1. Run the full six-beat journey on desktop and mobile in test mode.
2. Capture auth, quote, documents, KYC return, checkout return, confirmation,
   MyStable, ledger, and executed pack evidence.
3. Record exact commands, exit codes, and commit SHAs.
4. Owner executes the final live walk only when explicitly authorised.

**Pass condition:**

- Current evidence matches the current commit.
- Independent audit passes.
- Owner accepts the live result.

**Evidence:** `evidence/09H-*`.

**Out of bounds:** no code changes in this slice.

**Hands to:** Sprint 09 close.

---

## Cross-slice hard stops

- Any use of fixture pricing in a live path.
- Any return to `view=verify`.
- Any payment or KYC submission by the agent.
- Any new DoD or design-authority amendment without Owner approval.
- Any required gate failure left unresolved after three focused fixes.

## Sprint close gate

Slices 09A–09H pass independent audits and Owner acceptance. Current
`pnpm verify`, `just verify-db`, and evidence checks pass. Only then may
`STATE.md` become `COMPLETE`.
