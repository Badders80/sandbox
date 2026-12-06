# Sprint 08 — Purchase Flow Alignment (Legacy Beats)

**Plan version:** 2.0 (2026-12-04 — rewritten to match legacy implementation beats)
**Plan status:** APPROVED
**Owner:** Evo
**Executor:** Codex in current chat
**Auditor:** Owner-managed independent `kimi-k2.7-code` auditor; assigned per executed slice

**Parent:** `/home/evo/sandbox/mvp/LAUNCH-DOD.md`, work plan G. Post-launch hardening.
**Reference build:** `/home/evo/evolution/engine/website` (legacy production — source of truth)
**Visual prototype:** `/home/evo/sandbox/rebuild/purchase-flow-v2-with-deck.html`
**V2 target:** `/home/evo/evolution/engine_v2/website`

---

## Baseline amendment — 2026-12-06

Sprint 08 is administratively baseline-locked. Slice 08G is transferred to
Sprint 09. No live walk occurred inside Sprint 08. The historical A–F PASS
claims above remain historical claims, not current verified facts. See
`BASELINE.md` for the immutable source baseline, current gate results, and the
exact gaps transferred to Sprint 09.

---

## One-sentence outcome

The V2 purchase flow matches the legacy step-for-step, beat-for-beat: Step 0 rail hook → modal over horse page (desktop) / full-screen route (mobile) → Terms (Step 2) with stepper + 4-row + governance → Documents (Step 3) with asset story + PDS/SA accordion (scroll-to-end, in-doc tick, 4 NZTR declarations, select-all) → KYC (Step 4) with landing gate + QR handoff + return-to-origin → Checkout (Step 5) with commitment card + Stripe badge + beat + redirect grace → Confirm (Step 6) celebration + 2 exits; every transition holds the MIN_BEAT_MS, Stripe handoffs respect REDIRECT_GRACE_MS.

---

## Entry facts

- Implementation branch: `purchase-journey-visual`.
- Baseline: Sprint 07 complete — live Stripe keys, Google OAuth, Cloudflare Access, public `www` on 07D build.
- Legacy reference: `/home/evo/evolution/engine/website` (components in `horse/purchase-flow-modal.tsx`, `marketplace/purchase-flow-host.tsx`, `components/auth/auth-card.tsx`).
- Visual prototype: `/home/evo/sandbox/rebuild/purchase-flow-v2-with-deck.html` (design tokens, animations, step sequence).
- Engine APIs: `/api/purchase/quote`, `/api/purchase/documents`, `/api/purchase/identity`, `/api/purchase/checkout` — already implemented in V2.

---

## Scope lock

**In (legacy beats, ported to V2):**

- Step 0: Right rail on `/marketplace/[slug]` — sticky 300px desktop, conversion bar mobile; "BUY NOW" CTA → opens modal (desktop) / `/invest` route (mobile).
- Desktop: Modal over horse page (`z-[10000]`, fixed inset, dark backdrop, horse page `inert` + scroll-locked, focus trap, Escape/backdrop close, focus restoration). Horse page stays visible behind.
- Mobile: Full-screen route `/marketplace/[slug]/invest?view=terms&units=X` — same step content, no modal shell.
- Step 2 (Terms): Stake stepper (▲/▼, editable, 0.10% steps, live pricing), 4-row summary (Initial Payment / Monthly thereafter / Lease Term / Investor Return — Distribution label GREEN), Governance trust card, CTA "Investment Terms & Conditions" → advances with beat.
- Step 3 (Documents): **Asset story** (aboutHorse 2 sentences max, trainerBio → Elite Tutelage, bloodline → Premier Bloodline, pathway → Summer Pathway) → PDS accordion (scroll-to-end enables in-doc tick, auto-collapses to COMPLETE, opens SA) → SA accordion (locked until PDS done, scroll-to-end, 4 NZTR declarations + select-all, in-doc tick uses PDS name) → CTA "Next (KYC)" gated on both docs.
- Step 4 (KYC): Landing gate (NZTR explanation, summary card, "Verify with Stripe Identity" CTA — nothing leaves until pressed) → QR handoff (desktop → mobile, face scan, return-to-origin) → returning investor "Confirm this is [Name]" active checkbox → failed amber (retry, contact compliance, back to marketplace) → beat on entry.
- Step 5 (Checkout): Landing gate ("Next we'll take you to Stripe to pay") → commitment card (horse, stake, initial large, monthly, term end) → Stripe trust badge (256-bit encrypted) → CTA "Pay $X with Stripe" (nothing leaves until pressed) → Stripe Checkout → beat on entry, REDIRECT_GRACE_MS=8000ms on return.
- Step 6 (Confirm): Celebration halo + green checkmark, "Welcome to Ownership", ownership record (Contract Ref, Syndicate ID, Identity ✓, Payment ●, Status ●), two exits ("Return to marketplace" + "View MyStable →"), pending state (amber clock, Awaiting Webhook, refresh/contact).
- **Beat timing on EVERY transition:** MIN_BEAT_MS=1400, holdBeat() (paint + hold), beat status `gate` → `idle` → `pending` → `redirecting`.
- **Stripe redirect grace:** REDIRECT_GRACE_MS=8000ms — if buyer still on page after 8s, show retry gate instead of spinner.
- Desktop: Modal over horse page (horse page visible, `inert`, scroll-locked). Mobile: Full-screen `/invest` route.
- Same step content, same beat sequence, different container per breakpoint.

**Out:**

- Changing step sequence, beat timing, or content hierarchy.
- Separate login page / side-quest auth (auth is inline via AuthCardDialog / EntryGateModal with `next` return path).
- New window / page on desktop for Steps 2–6 (modal over horse page only).
- 7 declarations (legacy has 4 NZTR).
- Mockup placeholders ($76/$380/21mo) — numbers from `pricingForUnits` only.
- Auto-advance without beat hold (every transition must paint + hold MIN_BEAT_MS).
- Spinner-only Stripe handoff (REDIRECT_GRACE_MS=8000ms required).
- Vocabulary outside locked list (Stakes/Co-owners, Settlement/Distribution/Prize money, Evolution Stables).

---

## Command roots

- Implementation root: `/home/evo/evolution/engine_v2/website`.
- Next.js app: `/home/evo/evolution/engine_v2/website/website`.
- Sprint root: `/home/evo/sandbox/mvp`.
- Sprint folder: `/home/evo/sandbox/mvp/sessions/sprints/08-purchase-flow-alignment`.
- Evidence root: `/home/evo/sandbox/mvp/sessions/sprints/08-purchase-flow-alignment/evidence`.

Run `pnpm`, build, repository commands from implementation root. Governance/evidence commands from sprint root.

---

## Legacy beat contracts (copied from `/home/evo/evolution/engine/website`)

### Beat machine (from `purchase-flow-modal.tsx`)

```ts
type Beat = 'gate' | 'idle' | 'pending' | 'redirecting' | 'error'
const MIN_BEAT_MS = 1400
const REDIRECT_GRACE_MS = 8000

async function holdBeat(startedAt: number): Promise<void> {
  await nextPaint() // 2 rAF
  const elapsed = Date.now() - startedAt
  if (elapsed < MIN_BEAT_MS) await sleep(MIN_BEAT_MS - elapsed)
}
```

**Every step transition:**
1. Set beat = `gate` → paint → `holdBeat()` → beat = `idle`
2. User action → beat = `pending` → network call
3. On redirect: beat = `redirecting`, start REDIRECT_GRACE_MS timer
4. If timer fires before navigation → beat = `error`, show retry gate

### Modal shell (desktop)

- `z-[10000]`, fixed inset, dark backdrop (`bg-black/85`)
- Frame: `max-w-lg h-[900px] max-h-[calc(100dvh-2rem)]` — **never scrolls** (overflow-hidden flex-col)
- Header row: Back (if any) + Close (✕, 44×44, right inset)
- Step owns `flex-1` middle zone; footer pinned
- Body scroll lock: `document.body.style.overflow = 'hidden'`
- Horse page content: `inert` attribute set, visible behind backdrop

### Mobile route

- `/marketplace/[slug]/invest?view=terms&units=X` — full-screen, same step content
- Deep-linkable, refresh-safe (state in URL)

### Auth gate (inline, not side-quest)

- `AuthCardDialog` opens over modal (desktop) / page (mobile)
- `next` return path preserved through sign-in/sign-up
- Server actions `signInWithEmailAction` / `signUpWithEmailAction` redirect to `next`

---

## Slice plan (each slice = one legacy step + beat timing)

### Slice A — Step 0: Right Rail + Modal Open

**Entry state:**
- V2 horse page (`/marketplace/[slug]`) renders with existing `HorseOfferRail`.
- Engine quote API (`/api/purchase/quote`) returns live pricing.
- Sprint 07 complete; local DB has Mulan with published DSL.

**Build steps:**
1. Update `HorseOfferRail` → price per 1% ($65/mo), green "AVAILABLE" badge, "BECOME AN OWNER" CTA.
2. Sticky 300px desktop, conversion bar mobile.
3. CTA uses `usePurchaseFlowOpener` → `router.push('?open=1&units=X', { scroll: false })`.
4. Desktop: `PurchaseModalHost` reads `?open=1` → opens `PurchaseFlowModal` in portal (modal over horse page, horse page `inert`, scroll-locked).
5. Mobile: `?open=1` → full-screen `/invest` route.
6. Beat on modal open: `gate` → paint → `holdBeat()` → `idle`.

**Pass condition:**
- Rail shows $65/mo per 1%, green AVAILABLE, "BECOME AN OWNER" CTA.
- CTA opens modal (desktop) / `/invest` route (mobile) with beat hold.
- Horse page visible behind modal, scroll-locked, `inert`.
- `pnpm verify` exit 0. `just verify-db` PASS.
- Visual: matches legacy rail + modal open beat.

**Evidence artifacts:**
- `evidence/08A-rail-desktop.png`, `evidence/08A-rail-mobile.png`, `evidence/08A-modal-open.gif` (beat), `evidence/08A-verify.txt`.

**Manual/external steps:** None.

**Out of bounds:** No changes to Steps 2–6, no engine API changes.

**Hands to:** Slice B.

---

### Slice B — Step 2: Term Sheet (Terms & Stepper)

**Entry state:**
- Slice A complete; modal open at `view=terms`.
- Engine quote API returns live pricing for selected stake.

**Build steps:**
1. Step 2 content in modal `flex-1` zone: "Your Investment Explained" eyebrow + horse name (22px heading).
2. Two stat cards: Price (live $/mo per 1%) + Stake stepper (▲/▼, editable field, 0.10% steps, live pricing via `/api/purchase/quote`).
3. 4-row summary: Initial Payment (join float + 2 mo) / Monthly thereafter / Lease Term (month range, e.g. "Jun — Sep 2028") / **Investor Return (Distribution — GREEN label)**.
3. Governance trust card: "Your initial payment covers the deposit... fixed monthly payment through [termEndMonth]... Returns distributed quarterly... At expiry, payments stop and your deposit is returned."
3. CTA: "Investment Terms & Conditions" (SolidPillButton).
4. Beat on entry: `gate` → paint → `holdBeat()` → `idle`.
5. Stake stepper: ▲/▼ buttons, editable field, 0.10% steps, live `/api/purchase/quote` per change, validation (multiple of step, within min/max).
6. On CTA click: beat = `pending` → `setView('accept')` → `holdBeat()` → advance.

**Pass condition:**
- Stepper updates price, initial, monthly in real-time.
- 4-row summary + governance card render correctly; Distribution label GREEN.
- CTA advances to Step 3 with beat hold.
- `pnpm verify` exit 0. `just verify-db` PASS.
- Visual: matches legacy Step 2.

**Evidence artifacts:**
- `evidence/08B-terms-desktop.png`, `evidence/08B-terms-mobile.png`, `evidence/08B-stepper-live.gif`, `evidence/08B-beat-entry.gif`, `evidence/08B-verify.txt`.

**Manual/external steps:** None.

**Out of bounds:** No changes to rail, Steps 3–6, engine APIs.

**Hands to:** Slice C.

---

### Slice C — Step 3: Documents (PDS/SA Accordion + Asset Story)

**Entry state:**
- Slice B complete; `view=accept` (Step 3).
- Engine documents API (`/api/purchase/documents`) compiles PDS/SA for selected stake.
- User may or may not be signed in.

**Build steps:**
1. **Auth gate:** If not signed in → `AuthCardDialog` with `next` return path to Step 3. After sign-in → return to Step 3, no progress lost.
2. **Asset story (Zone 3/4):** Rendered at top of Step 3.
   - aboutHorse: first 2 sentences max (hard cap).
   - 3 icon facts derived from campaign highlights:
     - Elite Tutelage (trainerBio/conditioned by/prepared by)
     - Premier Bloodline (sire line/by European champion)
     - Summer Pathway (target pathway/debut/raceExpectation)
   - Falls back gracefully when content missing.
3. **Accordion (one open at a time, equal share when closed):**
   - PDS (index 1): scroll-to-end enables in-doc tick "Accept & Complete" → auto-collapses to COMPLETE, opens SA.
   - SA (index 2): locked until PDS COMPLETE. Scroll-to-end enables in-doc tick.
   - Both: tick label "Review →" → "Signed ✓" after tick.
4. **PDS in-doc tick:** "I [FirstName] [LastName], have read and accept the Product Disclosure Statement." + "Edit name" button. Auto-advances to SA on tick.
5. **SA in-doc tick:** 4 NZTR declarations with **select-all** toggle:
   - "I am at least 18 years of age."
   - "I am not subject to any racing disqualification or exclusion order."
   - "I have provided verified proof of identity acceptable to the Syndicate Manager."
   - "I understand participation is strictly as a leaseholder and confers no direct ownership."
   - SA tick uses PDS name: "I [FirstName] [LastName], accept the Syndicate Agreement and confirm the declarations above."
6. **Signed state:** Both docs show "Signed ✓" chip. CTA "Next (KYC)" (SolidPillButton) disabled until both COMPLETE.
7. Beat on entry: `gate` → paint → `holdBeat()` → `idle`.
8. Acceptance recorded **once at checkout** (not at Step 3). SessionStorage snapshot per stake+hashes.

**Pass condition:**
- Asset story renders (2 sentences + 3 icon facts).
- PDS: scroll-to-end → in-doc tick with name → auto-advances to SA.
- SA: locked until PDS done → scroll-to-end → 4 declarations + select-all → in-doc tick (uses PDS name).
- CTA disabled until both "Signed ✓".
- Beat on entry holds MIN_BEAT_MS.
- `pnpm verify` exit 0. `just verify-db` PASS.
- Visual: matches legacy Step 3.

**Evidence artifacts:**
- `evidence/08C-asset-story.png`, `evidence/08C-pds-signing.png`, `evidence/08C-sa-declarations.png`, `evidence/08C-auth-redirect.png`, `evidence/08C-beat-entry.gif`, `evidence/08C-verify.txt`.

**Manual/external steps:**
- Owner: confirm Google OAuth works for sign-in (Sprint 07E).

**Out of bounds:** No changes to rail, Steps 2, 4–6, engine APIs.

**Hands to:** Slice D.

---

### Slice D — Step 4: KYC (Identity Gate)

**Entry state:**
- Slice C complete; both docs "Signed ✓" → CTA "Next (KYC)" advances to `view=kyc`.
- Engine identity API (`/api/purchase/identity`) returns Stripe Identity URL.
- User is signed in.

**Build steps:**
1. **Landing gate (`kycState === 'required'`):**
   - "Verified by Stripe Identity" eyebrow.
   - Heading: "Investor Identity Gate".
   - NZTR explanation: "NZTR regulations require a verified government ID before a syndicate lease is issued. Verification takes about 2 minutes and nothing is charged."
   - Summary card: Name, Allocation ("X.XX% leasehold"), Status "Awaiting Stripe verification".
   - CTA: "Verify with Stripe Identity ↗" (SolidPillButton) — **nothing leaves until pressed**.
2. **QR handoff (`kycState === 'verification-pending'`):**
   - "Complete your identity check" heading.
   - "Scan the QR code to continue on your phone. Your face scan is included, and a desktop session returns to this desktop at the end."
   - QR code via `api.qrserver.com` (180×180) pointing to return URL.
   - Summary card: Name, Allocation, Status "Awaiting Stripe verification".
   - "Check status" CTA (polls `/api/purchase/identity`).
3. **Returning investor (`kycState === 'verified'`):**
   - "You've already completed your identity check".
   - "Confirm this is [FullName]" active checkbox → enables "Continue to payment".
4. **Failed (`kycState === 'failed'`):**
   - Amber alert (`border-gold/40 bg-gold/10`), "There was an issue with your verification. Someone from Evolution will be in touch. This is not the buyer's fault."
   - 3 options: "Retry verification" → restarts KYC, "Contact compliance" (mailto), "Back to marketplace".
5. **Beat on entry:** `gate` → paint → `holdBeat()` → `idle`.
6. **Start Identity:** POST `/api/purchase/identity` with acceptance + returnPath → `window.location.assign(verificationUrl)`.
6. **Recheck Identity:** GET `/api/purchase/identity` → updates KYC state.

**Pass condition:**
- Landing gate renders before any redirect (beat hold).
- QR handoff works (desktop → mobile → return-to-origin).
- Returning investor sees active confirmation checkbox.
- Failed shows amber with 3 recovery options.
- Beat on entry holds MIN_BEAT_MS.
- `pnpm verify` exit 0. `just verify-db` PASS.
- Visual: matches legacy Step 4.

**Evidence artifacts:**
- `evidence/08D-kyc-landing.png`, `evidence/08D-kyc-qr.png`, `evidence/08D-kyc-returning.png`, `evidence/08D-kyc-failed.png`, `evidence/08D-beat-entry.gif`, `evidence/08D-verify.txt`.

**Manual/external steps:**
- Owner: confirm Stripe Identity test mode works.

**Out of bounds:** No changes to Steps 2–3, 5–6, engine APIs.

**Hands to:** Slice E.

---

### Slice E — Step 5: Checkout (Payment Gate)

**Entry state:**
- Slice D complete; KYC verified → "Continue to payment" advances to `view=checkout`.
- Engine checkout API (`/api/purchase/checkout`) creates Stripe session.

**Build steps:**
1. **Landing gate:**
   - "Next we'll take you to Stripe to pay. Nothing leaves this page until you press the payment button."
   - Commitment card: horse name, stake, **Initial payment (large, section-heading)**, monthly, term end.
   - Stripe trust badge: LockIcon + "Secure Checkout by Stripe" + "256-bit encrypted checkout tokenizes your subscription and establishes your initial reserve."
   - CTA: "Pay $XX with Stripe" (SolidPillButton) — **nothing leaves until pressed**.
2. **Beat on entry:** `gate` → paint → `holdBeat()` → `idle`.
3. **Start Checkout:** POST `/api/purchase/checkout` with acceptance + stake → `window.location.assign(checkoutUrl)`.
3. **REDIRECT_GRACE_MS = 8000ms:** If buyer still on page after 8s → beat = `error`, show retry gate (not spinner).
3. **Success:** Stripe redirects back → `view=confirm` (Step 6).
3. **Declined/Cancelled:** "Payment Failed" / "Payment Cancelled" heading, "Nothing has been charged. Your stake reservation returns when the checkout session expires."
   - Commitment card repeated.
   - 3 options: "Try again" (back to checkout gate), "Contact Evolution Stables" (mailto), "Back to marketplace".

**Pass condition:**
- Commitment card + Stripe trust badge render.
- CTA "Pay $XX with Stripe" — nothing leaves until pressed.
- Beat on entry holds MIN_BEAT_MS.
- REDIRECT_GRACE_MS=8000ms respected (no spinner after 8s).
- Declined shows 3 recovery options.
- `pnpm verify` exit 0. `just verify-db` PASS.
- Visual: matches legacy Step 5.

**Evidence artifacts:**
- `evidence/08E-checkout-gate.png`, `evidence/08E-checkout-declined.png`, `evidence/08E-beat-entry.gif`, `evidence/08E-verify.txt`.

**Manual/external steps:**
- Owner: confirm Stripe test mode checkout works.

**Out of bounds:** No changes to Steps 2–4, 6, engine APIs.

**Hands to:** Slice F.

---

### Slice F — Step 6: Confirm (Celebration + 2 Exits)

**Entry state:**
- Slice E complete; payment accepted → `view=confirm`.
- Sale record written to DB. Executed Investor Pack generated.

**Build steps:**
1. **Complete state (`result === 'complete'`):**
   - Celebration: ambient halo (animated radial gradient) + green checkmark seal (spring animation).
   - "Welcome to Ownership." heading.
   - "You are now a registered owner in [horseName]. Your X.XX% digital syndication lease is active."
   - Ownership record (dl): Contract Ref, Syndicate ID, Identity ✓ Stripe Identity Verified, Payment ● Confirmed via Stripe, Status ● Logged & Active (GREEN).
   - Two exits: "Return to marketplace" (Link) + "View MyStable →" (SolidPillButton with ArrowIcon).
2. **Pending state (`result === 'confirming'`):**
   - Amber clock icon, "Settlement Pending" heading.
   - "Stripe webhooks have not yet confirmed the payment. Ownership is held until settlement finalizes."
   - Record: Contract Ref, Syndicate ID, Identity ✓, Payment ⏳ Awaiting Webhook, Status ● Pending Confirmation (GOLD).
   - Actions: "Refresh status" (reload) + "Contact support" (mailto).
3. **Exception state (`result === 'exception'`):** Alert with reference code.
4. **Progress bar:** All 5 segments complete (gold).
5. **Beat on entry:** `gate` → paint → `holdBeat()` → `idle`.

**Pass condition:**
- Celebration halo + checkmark + "Welcome to Ownership."
- Ownership record with all 5 fields.
- Two exits work (Marketplace / MyStable).
- Pending state renders correctly with refresh/contact.
- All 5 progress segments complete (gold).
- Beat on entry holds MIN_BEAT_MS.
- `pnpm verify` exit 0. `just verify-db` PASS.
- Visual: matches legacy Step 6.

**Evidence artifacts:**
- `evidence/08F-confirmation.png`, `evidence/08F-confirmation-pending.png`, `evidence/08F-beat-entry.gif`, `evidence/08F-verify.txt`.

**Manual/external steps:** None.

**Out of bounds:** No changes to Steps 2–5, engine schema changes.

**Hands to:** Slice G.

---

### Slice G — Live Walk + Evidence Capture

**Entry state:**
- Slice F complete; confirmation UI passes visual/unit gates.
- Engine APIs: quote, documents, identity, checkout all functional.
- Live Stripe keys configured (Sprint 07).
- Google OAuth working (Sprint 07E).
- Launch database `sjzhbssggonojtodcuzb` at schema 00039, Mulan published, 5.00% inventory.

**Build steps:**
1. Execute full 6-step live walk on `www.evolutionstables.nz`:
   - Step 0: Rail → "BECOME AN OWNER" CTA
   - Step 2: Terms → stepper → CTA
   - Step 3: Documents → asset story → PDS/SA accordion → name-bound signing → declarations select-all → CTA
   - Step 4: KYC → landing gate → Stripe Identity QR → return-to-origin → CTA
   - Step 5: Checkout → commitment card → Stripe Checkout (live card) → CTA
   - Step 6: Confirm → celebration → ownership record → exits
2. Capture evidence:
   - Sale export JSON (engine API)
   - Ledger TSV (sale, inventory 4.90%, revenue agree)
   - Executed Investor Pack PDF + SHA-256 (matches contract ID)
   - Recovery log (Sprint 05 runbook: export/backup/restore verified)
   - Public rollback rehearsal: `www` candidate → prior → candidate (sale persists)

**Pass condition:**
- Full walk completes without error.
- Sale recorded, ledger agrees, pack matches contract ID.
- Recovery/rollback verified.
- Evidence artifacts captured and hashes recorded.

**Gates:**
- `pnpm verify` exit 0. `just verify-db` PASS.
- Live walk evidence complete (7 artifacts).
- Kimi audit 08G PASS.

**Evidence artifacts:**
- `evidence/08G-sale-export.json`, `evidence/08G-ledger.tsv`, `evidence/08G-executed-pack.pdf`, `evidence/08G-pack-sha256.txt`, `evidence/08G-recovery-log.txt`, `evidence/08G-rollback-log.txt`, `evidence/08G-verify.txt`.

**Manual/external steps:**
- Owner: execute live walk with `baddeley0@gmail.com` (real card).
- Owner: accept live walk evidence.
- Kimi: audit 08G.

**Out of bounds:** No changes to prior slices, engine schema changes, test-mode walk (live Stripe only).

**Hands to:** Sprint 08 close.

---

## Cross-slice hard stops

- Sprint 07 not complete.
- Any beat transition without `holdBeat()` MIN_BEAT_MS.
- Stripe redirect without REDIRECT_GRACE_MS handling.
- Asset story missing from Step 3.
- Declarations ≠ 4 NZTR with select-all.
- Desktop Steps 2–6 not in modal over horse page.
- Credential value in source, logs, evidence, or browser output.
- Any required gate fails after three focused fixes.

---

## Sprint close gate

Slices A–G pass independent audits and Owner acceptance.
`EVIDENCE.md`, beat timing evidence, live walk evidence, rollback evidence all exist.
`pnpm verify`, `just verify-db`, Sprint 08 freshness gate pass.
Only then may `STATE.md` become `COMPLETE`.
