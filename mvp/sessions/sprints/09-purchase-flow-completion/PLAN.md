# Sprint 09 — Purchase Flow Completion (6 Beats, Steps 0–5)

**Plan version:** 1.0 (2026-12-06)
**Plan status:** DRAFT — awaiting Owner approval
**Owner:** Evo
**Executor:** Codex in current chat
**Auditor:** Owner-managed independent `kimi-k2.7-code` auditor; assigned per executed slice

**Parent:** `/home/evo/sandbox/mvp/LAUNCH-DOD.md`, work plan G. Post-launch hardening.
**Reference build:** `/home/evo/evolution/engine/website` (legacy production — source of truth for beats, timing, modal shell)
**Visual prototype:** `/home/evo/sandbox/rebuild/purchase-flow-v2-with-deck.html` (design tokens, animations, step sequence)
**V2 target:** `/home/evo/evolution/engine_v2/website`
**Founder review:** `/home/evo/sandbox/mvp/sessions/sprints/founder-review/README.md` (functional requirements only; visual polish deferred)

---

## One-sentence outcome

The V2 purchase flow matches the legacy step-for-step, beat-for-beat: Step 0 rail hook → modal over horse page (desktop) / full-screen route (mobile) → Terms (Step 1) with stepper + 4-row + governance → Documents (Step 2) with asset story + PDS/SA accordion (scroll-to-end, in-doc tick, 4 NZTR declarations, select-all, name-bound) → KYC (Step 3) with landing gate + QR handoff + return-to-origin → Checkout (Step 4) with commitment card + Stripe badge + beat + redirect grace → Confirm (Step 5) celebration + 2 exits; every transition holds `MIN_BEAT_MS=1400`, Stripe handoffs respect `REDIRECT_GRACE_MS=8000ms`.

---

## Scope lock (from founder review)

**In (functional only — visual polish deferred to post-launch Impeccable pass):**

- **Beat machine on EVERY transition:** `MIN_BEAT_MS=1400`, `holdBeat()` (paint + hold), beat status `gate` → `idle` → `pending` → `redirecting`.
- **Stripe redirect grace:** `REDIRECT_GRACE_MS=8000ms` — if buyer still on page after 8s, show retry gate instead of spinner.
- **Desktop:** Modal over horse page (`z-[10000]`, fixed inset, dark backdrop, horse page visible, `inert`, scroll-locked, focus trap, Escape/backdrop close, focus restoration). Same dialog system as entry gate.
- **Mobile:** Full-screen `/invest` route — same step content, deep-linkable, refresh-safe (state in URL).
- **Step 0 (Rail):** Sticky 300px desktop, conversion bar mobile; $65/mo per 1%, green "AVAILABLE" badge, "BECOME AN OWNER" CTA → `router.push('?open=1&units=X', { scroll: false })`.
- **Step 1 (Terms):** "Your Investment Explained" eyebrow + horse name (22px), stake stepper (▲/▼, editable, 0.10% steps, live pricing via `/api/purchase/quote`), 4-row summary (Initial Payment / Monthly thereafter / Lease Term / **Distribution GREEN**), Governance trust card, CTA "Investment Terms & Conditions" → advances with beat.
- **Step 2 (Documents):** Asset story (2 sentences + 3 icon facts) → PDS accordion (scroll-to-end enables in-doc tick "Accept & Complete" → auto-collapses to COMPLETE, opens SA) → SA accordion (locked until PDS done, scroll-to-end, 4 NZTR declarations + select-all, in-doc tick uses PDS name) → CTA "Next (KYC)" gated on both.
- **Step 3 (KYC):** Landing gate (NZTR explanation, summary card, "Verify with Stripe Identity" CTA — nothing leaves until pressed) → QR handoff (desktop → mobile, face scan, return-to-origin) → returning investor "Confirm this is [Name]" active checkbox → failed amber (retry, contact compliance, back to marketplace) → beat on entry.
- **Step 4 (Checkout):** Landing gate ("Next we'll take you to Stripe to pay") → commitment card (horse, stake, initial large, monthly, term end) → Stripe trust badge (256-bit encrypted) → CTA "Pay $XX with Stripe" (nothing leaves until pressed) → Stripe Checkout → beat on entry, `REDIRECT_GRACE_MS=8000ms`.
- **Step 5 (Confirm):** Celebration halo + green checkmark, "Welcome to Ownership", ownership record (Contract Ref, Syndicate ID, Identity ✓, Payment ●, Status ● GREEN), two exits ("Return to marketplace" + "View MyStable →"), pending state (amber clock, Awaiting Webhook, refresh/contact).
- **Auth gate inline:** `AuthCardDialog` opens over modal (desktop) / page (mobile); `next` return path preserved through sign-in/sign-up.
- **Name flow:** Step 2 prefilled from signup; user approves/edits first+last; confirm sets `legal_name_confirmed_at`; typed signature must match. KYC mismatch loops back to Step 2.
- **Engine APIs only:** Step components call website HTTP proxies (`fetchEngineQuote`, `fetchEngineDocuments`, `postEngineIdentity`, `postEngineCheckout`) — no engine imports, no business logic in UI.

**Out:**

- Visual restyle (Impeccable pass against `DESIGN.md` §7–§8) — deferred to post-launch.
- Changing step sequence, beat timing, or content hierarchy.
- Separate login page / side-quest auth.
- New window / page on desktop for Steps 1–5.
- 7 declarations (legacy has 4 NZTR).
- Mockup placeholders — numbers from `pricingForUnits` only.
- Auto-advance without beat hold.
- Spinner-only Stripe handoff.
- Vocabulary outside locked list (Stakes/Co-owners, Settlement/Distribution/Prize money, Evolution Stables).

---

## Command roots

- Implementation root: `/home/evo/evolution/engine_v2/website`
- Next.js app: `/home/evo/evolution/engine_v2/website/website`
- Sprint root: `/home/evo/sandbox/mvp`
- Sprint folder: `/home/evo/sandbox/mvp/sessions/sprints/09-purchase-flow-completion`
- Evidence root: `/home/evo/sandbox/mvp/sessions/sprints/09-purchase-flow-completion/evidence`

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
3. On redirect: beat = `redirecting`, start `REDIRECT_GRACE_MS` timer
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

## Slice plan (each slice = one functional piece + gates)

### Slice 09A — Step Component Extraction

**Entry state:**
- V2 `PurchaseJourney.tsx` (2400+ lines) contains all step logic inline.
- Engine APIs: `/api/purchase/quote`, `/api/purchase/documents`, `/api/purchase/identity`, `/api/purchase/checkout` — all implemented.
- DevViewportToggle added for testing.

**Build steps:**
1. Create `website/src/components/purchase/steps/` directory.
2. Extract pure step components (viewport-agnostic, receive props only):
   - `Step1Terms.tsx` — Terms + stepper + 4-row + governance + CTA
   - `Step2Documents.tsx` — Asset story + PDS/SA accordion + declarations + name flow
   - `Step3KYC.tsx` — Landing gate + QR handoff + returning + failed
   - `Step4Checkout.tsx` — Landing gate + commitment card + Stripe badge + CTA
   - `Step5Confirm.tsx` — Celebration + ownership record + exits + pending
3. Each component: TypeScript, React, no engine imports, calls website HTTP proxies.
4. `PurchaseJourney` imports and renders step components based on `view` state.
5. DevViewportToggle verifies both desktop modal frame and mobile full-screen.

**Pass condition:**
- Step components render correctly in both viewports.
- `pnpm verify` exit 0. `just verify-db` PASS.
- Visual: matches legacy step content (prototype + legacy reference).

**Evidence artifacts:**
- `evidence/09A-steps-desktop.png`, `evidence/09A-steps-mobile.png`, `evidence/09A-verify.txt`.

**Manual/external steps:** None.

**Out of bounds:** No modal shell, no beat machine, no rail, no auth gate.

**Hands to:** Slice 09B.

---

### Slice 09B — Beat Machine Hook + Redirect Grace Timer

**Entry state:**
- Slice 09A complete; step components extracted and wired in `PurchaseJourney`.

**Build steps:**
1. Create `website/src/lib/beatTiming.ts` (port from legacy):
   - `MIN_BEAT_MS = 1400`
   - `REDIRECT_GRACE_MS = 8000`
   - `nextPaint()` (double rAF)
   - `holdBeat(startedAt: number): Promise<void>`
   - `useBeat()` hook returning `{ beat, setBeat, holdBeat }`
2. Integrate `useBeat` into each step component:
   - On mount: `beat = 'gate'` → paint → `holdBeat()` → `beat = 'idle'`
   - On CTA click: `beat = 'pending'` → network call → on redirect: `beat = 'redirecting'`
3. Stripe redirect grace timer in Step 4 (Checkout):
   - On `window.location.assign(checkoutUrl)`, start `REDIRECT_GRACE_MS` timer
   - If timer fires before navigation: `beat = 'error'`, show retry gate (not spinner)
4. Visual indicator: beat status drives header progress segments (5 steps).

**Pass condition:**
- Every step transition shows `gate` state for ≥1400ms (visible paint).
- Stripe redirect: retry gate appears at 8s if navigation hasn't occurred.
- `pnpm verify` exit 0. `just verify-db` PASS.
- Visual: beat timing matches legacy (prototype demonstrates).

**Evidence artifacts:**
- `evidence/09B-beat-entry.gif`, `evidence/09B-redirect-grace.gif`, `evidence/09B-verify.txt`.

**Manual/external steps:** None.

**Out of bounds:** No modal shell, no rail, no auth gate.

**Hands to:** Slice 09C.

---

### Slice 09C — Wire Steps into `/invest` Route (Deep-Link Fallback)

**Entry state:**
- Slices 09A–09B complete; step components + beat machine working in `PurchaseJourney`.

**Build steps:**
1. `PurchaseJourney` reads `searchParams` for `view`, `stake`, `preview` — drives initial state.
2. URL updates on step advance (replace, not push): `?view=accept&stake=1.50` etc.
3. Deep-linkable: pasted URL restores exact step + stake.
4. Refresh-safe: no localStorage dependency for step state.
5. Preview mode (existing) works for all steps.
6. DevViewportToggle verifies mobile full-screen route works end-to-end.

**Pass condition:**
- `/invest?view=terms&stake=2.0` opens at Step 1 with 2% stake.
- Step advances update URL; browser back/forward works.
- Full 6-beat walk completes on mobile viewport.
- `pnpm verify` exit 0. `just verify-db` PASS.

**Evidence artifacts:**
- `evidence/09C-deep-link.gif`, `evidence/09C-full-walk-mobile.gif`, `evidence/09C-verify.txt`.

**Manual/external steps:** None.

**Out of bounds:** No desktop modal shell, no rail.

**Hands to:** Slice 09D.

---

### Slice 09D — Step 0: Right Rail + Modal Open Gate

**Entry state:**
- V2 horse page (`/marketplace/[slug]`) renders with existing `HorseOfferRail`.
- Engine quote API returns live pricing.
- `/invest` route complete (Slice 09C).

**Build steps:**
1. Update `HorseOfferRail` → price per 1% ($65/mo), green "AVAILABLE" badge, "BECOME AN OWNER" CTA.
2. Sticky 300px desktop, conversion bar mobile.
3. CTA uses `usePurchaseFlowOpener` → `router.push('?open=1&units=X', { scroll: false })`.
4. `PurchaseFlowHost` on horse page reads `?open=1`:
   - Desktop: mounts `PurchaseFlowModal` in portal (modal over horse page)
   - Mobile: redirects to `/invest?view=terms&units=X` (Slice 09C)
5. Beat on modal open: `gate` → paint → `holdBeat()` → `idle`.

**Pass condition:**
- Rail shows $65/mo per 1%, green AVAILABLE, "BECOME AN OWNER" CTA.
- CTA opens modal (desktop) / `/invest` route (mobile) with beat hold.
- Horse page visible behind modal, scroll-locked, `inert`.
- `pnpm verify` exit 0. `just verify-db` PASS.

**Evidence artifacts:**
- `evidence/09D-rail-desktop.png`, `evidence/09D-rail-mobile.png`, `evidence/09D-modal-open.gif`, `evidence/09D-verify.txt`.

**Manual/external steps:** None.

**Out of bounds:** No changes to Steps 1–5 components.

**Hands to:** Slice 09E.

---

### Slice 09E — Desktop Modal Shell

**Entry state:**
- Slice 09D complete; `PurchaseFlowHost` opens modal on desktop.
- Step components + beat machine ready.

**Build steps:**
1. Create `PurchaseFlowModal.tsx` (port from legacy `purchase-flow-modal.tsx` shell):
   - `z-[10000]`, fixed inset, dark backdrop `bg-black/85`
   - Frame: `max-w-lg h-[900px] max-h-[calc(100dvh-2rem)]` — **never scrolls** (overflow-hidden flex-col)
   - Header row: Back (if any) + Close (✕, 44×44, right inset)
   - Step owns `flex-1` middle zone; footer pinned
   - Body scroll lock: `document.body.style.overflow = 'hidden'`
   - Horse page content: `inert` attribute set, visible behind backdrop
   - Focus trap, Escape/backdrop close, focus restoration on close
2. Render step components (from Slice 09A) inside modal frame.
3. Beat machine (Slice 09B) drives transitions inside modal.
4. Close handler: `router.replace()` strips `open`, preserves `units`.

**Pass condition:**
- Modal opens over horse page, horse page visible + `inert` + scroll-locked.
- Fixed frame size (never resizes between steps).
- Header progress (5 segments) updates per step.
- Close returns to horse page with `units` preserved.
- `pnpm verify` exit 0. `just verify-db` PASS.
- Visual: matches legacy modal shell (prototype + legacy reference).

**Evidence artifacts:**
- `evidence/09E-modal-shell.png`, `evidence/09E-focus-trap.gif`, `evidence/09E-verify.txt`.

**Manual/external steps:** None.

**Out of bounds:** No changes to step components, no mobile changes.

**Hands to:** Slice 09F.

---

### Slice 09F — Inline Auth Gate

**Entry state:**
- Slices 09D–09E complete; modal opens on desktop, route on mobile.
- User may not be signed in when clicking "BECOME AN OWNER".

**Build steps:**
1. `PurchaseFlowHost` detects unsigned user on `?open=1`:
   - Opens `AuthCardDialog` over modal (desktop) / page (mobile)
   - `next` return path = current horse + stake (`/marketplace/[slug]?open=1&units=X`)
2. `AuthCardDialog` (port from legacy `auth-card.tsx`):
   - Google OAuth (one click, scrapes given_name/family_name)
   - Email signup (First name + Last name required, plus email/password)
   - No name confirmation at signup — happens at Step 2
   - On complete: redirects to `next` (returns to purchase flow at same step)
3. If user signed in but first/last missing: Step 2 shows fields required, fill and confirm.
4. `legal_name_confirmed_at` set at Step 2 confirm — **not at signup**.

**Pass condition:**
- Unsigned user: "BECOME AN OWNER" → auth dialog → returns to same step + stake.
- Google signup: one click, name scraped, returns to purchase flow.
- Email signup: First + Last required, returns to purchase flow.
- No name confirmation at signup; Step 2 handles it.
- `pnpm verify` exit 0. `just verify-db` PASS.

**Evidence artifacts:**
- `evidence/09F-auth-google.gif`, `evidence/09F-auth-email.gif`, `evidence/09F-return-path.gif`, `evidence/09F-verify.txt`.

**Manual/external steps:**
- Owner: confirm Google OAuth works (Sprint 07 dependency).

**Out of bounds:** No changes to step components, beat machine, modal shell.

**Hands to:** Slice 09G.

---

### Slice 09G — End-to-End Verification + Evidence Capture

**Entry state:**
- Slices 09A–09F complete; full 6-beat flow functional on both viewports.

**Build steps:**
1. Execute full 6-step walk on desktop (modal) and mobile (route):
   - Step 0: Rail → "BECOME AN OWNER"
   - Step 1: Terms → stepper → CTA
   - Step 2: Documents → asset story → PDS/SA accordion → name-bound signing → declarations select-all → CTA
   - Step 3: KYC → landing gate → Stripe Identity QR → return-to-origin → CTA
   - Step 4: Checkout → commitment card → Stripe Checkout (test card) → CTA
   - Step 5: Confirm → celebration → ownership record → exits
2. Verify beat timing on every transition (`MIN_BEAT_MS=1400`).
3. Verify redirect grace timer (`REDIRECT_GRACE_MS=8000ms`).
4. Verify auth gate return path.
5. Verify KYC mismatch loop (if testable).
6. Capture evidence per slice + full walk.

**Pass condition:**
- Full walk completes without error on both desktop and mobile.
- All beat timings hold.
- Redirect grace works.
- Auth gate returns to correct step.
- `pnpm verify` exit 0. `just verify-db` PASS.
- Kimi audit 09G PASS.

**Evidence artifacts:**
- `evidence/09G-full-walk-desktop.gif`, `evidence/09G-full-walk-mobile.gif`, `evidence/09G-beat-timing.log`, `evidence/09G-redirect-grace.log`, `evidence/09G-verify.txt`.

**Manual/external steps:**
- Owner: execute test walk with test Stripe card.
- Kimi: audit 09G.

**Out of bounds:** No code changes.

**Hands to:** Sprint 09 close.

---

## Cross-slice hard stops

- Any beat transition without `holdBeat()` `MIN_BEAT_MS=1400`.
- Stripe redirect without `REDIRECT_GRACE_MS=8000ms` handling.
- Desktop Steps 1–5 not in modal over horse page (horse page not visible/`inert`/scroll-locked).
- Auth gate redirects to separate page (must be inline dialog).
- Step content hierarchy changed from legacy spec.
- 7 declarations (must be 4 NZTR with select-all).
- Mockup placeholders in pricing.
- Credential value in source, logs, evidence, or browser output.
- Any required gate fails after three focused fixes.

---

## Sprint close gate

Slices 09A–09G pass independent audits and Owner acceptance.
`EVIDENCE.md`, beat timing evidence, redirect grace evidence all exist.
`pnpm verify`, `just verify-db`, Sprint 09 freshness gate pass.
Only then may `STATE.md` become `COMPLETE`.

---

## Notes for executor

- **Work from V2 implementation root:** `/home/evo/evolution/engine_v2/website`
- **Reference legacy code** in `/home/evo/evolution/engine/website` for exact beat timing, modal shell, declarations, asset story.
- **Use DevViewportToggle** in `PurchaseJourney` to test both viewports during development.
- **Engine APIs are complete** — step components call website HTTP proxies only.
- **Visual polish is explicitly out of scope** — founder review defers Impeccable pass to post-launch.
- **Each slice must pass `pnpm verify` and `just verify-db`** before handing to next.

