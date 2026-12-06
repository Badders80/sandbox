# Sprint 09 — Purchase flow completion — Evidence log

Accumulates across slices (`09A`–`09H`) per `PLAN.md` v2.2. Each executed slice
appends its verified block and non-empty artifact files under `evidence/`.

## Evidence law

A claim without a command and its current output, a commit SHA plus path, or a
screenshot/artifact created in that run is not evidence.

---


## Slice 09A — PASS

Executed: 2026-12-07

- Code branch: `sprint-09-purchase-flow`
- Baseline: `a1c73aae3a7db90f7cd953e8fa82665865c31a2c`
- Implementation commit: `d0aa2952969556406692a44f17e6c79231e719e1`
- Record branch: `sprint-09-planning`
- Record commit: `0083934` (09A PASS block + raw evidence); follow-up record commit is reported in the handoff
- Raw verification: `evidence/09A-verify.txt`
- Raw state/reference proof: `evidence/09A-state-machine.txt`

### Implemented

- Consolidated `PurchasePreviewState`, `currentStage`, `currentKyc`, and five-stage
  progress labels on the locked `terms → accept → kyc → pay → confirm` vocabulary.
- Split the retired `verify` state exactly: Step 1→2 uses `view=accept`; identity
  return uses `view=kyc`.
- Kept desktop modal navigation on the horse route by guarding `replaceState`
  to `presentation === 'page'`.
- Removed `DevViewportToggle`, the desktop mockup wrapper, and the duplicated JSX
  render tree; one five-stage single-column tree remains.
- Separated identity controls from the Step 2 accept surface and kept them on
  Step 3 (`showIdentity={stage === 'kyc'}`).
- Completed the live `resolvedOffer` shape with `horseName` and `slug`.
- Aligned the 09A visual contract and auth/origin fixtures without pre-implementing
  the deferred 09C–09G step assertions.

### Verified

- `pnpm --filter website test` → 25 files passed, 184 tests passed.
- `pnpm verify` → exit 0; typecheck, lint, design fences, tests, and production
  builds passed. Website: 184 tests passed. Engine: 482 passed, 1 skipped.
- `just verify-db` → `verify-db: PASS`; local Postgres target
  `127.0.0.1:54422`; all SQL probes passed.
- `rg -n "DevViewportToggle|view=verify" website/src website/tests` → no matches
  (exit 1); zero `rounded-[` / `shadow-[` / `z-[` / raw colour references remain
  in the purchase journey.
- `git diff --check` → clean.
- Worktree after implementation commit → clean.

### Mocked / configured / blocked

- Mocked: none added by 09A. Existing test doubles and preview-mode fixtures remain
  in place.
- Configured: `just verify-db` used the active local DB target at
  `127.0.0.1:54422`; credentials were not printed.
- Blocked: none for 09A or the 09B handoff.
- External KYC, payment, and live browser walks were not part of this command-gated
  slice.

### Remaining risk

- The full Step 3 KYC gate and the Step 0 rail/modal/auth wiring remain owned by
  later slices; 09A proves only the foundation, state split, and green build.

### Handoff

- Next slice: `09B — Step 0: rail, modal shell, mobile route, inline auth`
- Contract: `PLAN.md` § Slice 09B
- Execution brief: `EXECUTION.md`

---

## Slice 09B — PASS

Executed: 2026-12-07

- Code branch: `sprint-09-purchase-flow`
- Baseline: `d0aa2952969556406692a44f17e6c79231e719e1` (Slice 09A PASS)
- Implementation commit: `8917776`
- Record branch: `sprint-09-planning`
- Record commit: `f76a490` (09B PASS block + raw evidence and screenshots); the follow-up record commit is reported in the handoff
- Raw verification: `evidence/09B-verify.txt`
- Browser walk transcript: `evidence/09B-auth-return.txt`
- Desktop screenshot: `evidence/09B-desktop-modal.png` (1440×900)
- Mobile screenshot: `evidence/09B-mobile-invest.png` (390×844 @3x)

### Implemented

- Flipped every purchase CTA to the white solid primary
  (`bg-heading text-on-light hover:bg-hover`, `min-h-11`) in `HorseConversion.tsx`
  and the horse-page trigger; the rail fallback now shows the listing-aligned
  `offer.ctaLabel` instead of a hard-coded "BECOME AN OWNER".
- Replaced the `MULAN_PURCHASE_PREVIEW` spread on both live entry paths with one
  shared seed builder, `purchasePreviewForListing(listing)`: listing facts only,
  no fixture trainer, no fixture legal version, no client-computed price. The
  investor split comes from `requireInvestorSplit` and never falls back to 75.
- The mobile `/invest` route is now listing-driven (no Mulan-slug gate), keeps
  the `?preview=1` fixture explicit, and still fails closed before auth.
- Both entry paths read `view`, `stake` and `session_id` from the URL. The modal
  host resolves them at open time and passes them to the journey; the journey
  clamps its quote index to the ladder it actually has and accepts
  `initialSessionId`.
- Removed the artificial step hold: `holdBeat` / `MIN_BEAT_MS` are gone from the
  modal host. The shell now uses `duration-modal-enter` on entry and
  `duration-modal-exit` on exit, with the exit delay read back from the applied
  motion token rather than hand-typed.
- Gated unsigned buyers through the existing inline `EntryGateModal` on both
  viewports: desktop returns to `/marketplace/[slug]?buy=1`, mobile returns to
  `/marketplace/[slug]/invest?view=terms`. No purchase CTA pushes `/login`.
- Fixed the `open-purchase-modal` listener effect to carry a dependency array.

### Verified

- `pnpm --filter website test` → 25 files passed, 189 tests passed (184 from
  09A plus 5 new 09B Step 0 contract assertions).
- `pnpm verify` → exit 0; typecheck, lint, all fence scripts (design
  enforcement clean, purchase fences clean), website 189 tests, engine 482 passed
  / 1 skipped, and both production builds.
- `just verify-db` → `verify-db: PASS`.
- Token/fence greps → no `bg-gold`, `text-on-gold`, `holdBeat` or `MIN_BEAT_MS`
  anywhere in the purchase entry surfaces; `BuyFlowModal.tsx` present, refund
  sentence wired, untouched by this slice.
- Browser walk (Playwright 1.65.2, chromium, local stack):
  - desktop 1440×900 — signed-out rail click opened the inline entry gate with
    `returnPath=/marketplace/mulan-the-brave?buy=1`; after sign-in the gate
    detached, the purchase modal opened on the horse route (final URL
    `?buy=1`) at Step 1, panel `max-width: 512px`, `transition-duration: 0.24s`.
  - mobile 390×844 — signed-out mobile-bar click opened the inline entry gate
    with `returnPath=/marketplace/mulan-the-brave/invest?view=terms`; after
    sign-in the buyer landed on that full-screen route at Step 1.
  - both Step 1 screens showed the five active stages
    (Invest / Verify & sign / Identity check / Stripe settlement / Ownership
    active) and the live engine quote (`$7`), not fixture pricing.
  - signed-in modal reopen latency: 26 ms (DESIGN Rule 24 — no ≥1400 ms hold).
  - server log confirms the return path survives the auth hop:
    `POST /marketplace/mulan-the-brave 303` → `GET …?buy=1 200`.

### Mocked / configured / blocked

- Mocked: none added. The Mulan fixture survives only on the explicit
  `?preview=1` visual-review path.
- Configured (local dev only, never leaves the machine):
  - the local Supabase API gateway `supabase_kong_website` was attached to no
    Docker network, so the whole local API was unreachable; it was reconnected
    to `supabase_network_website` and restarted. The container's published
    `54421` host mapping is still absent, so the walk used the gateway's
    container IP `172.23.0.12:8000` for `WEBSITE_SUPABASE_URL` / `SUPABASE_URL`.
  - a local engine↔website service token and placeholder CF-Access id/secret,
    matching `ENGINE_INTERNAL_TOKEN` / `WEBSITE_ENGINE_INTERNAL_TOKEN`.
  - `WEBSITE_BUY_ENABLED=true` for the walk.
  - a local test investor `09b.walk@example.co.nz` was created in the local
    Supabase auth for the walk — a local dev account only, no schema change and
    no production data.
- Blocked: none for 09B.

### Remaining risk

- `website/src/lib/beatTiming.ts` still exports the now-unused `MIN_BEAT_MS` /
  `holdBeat` helpers. The call is gone from the modal host; the module sits
  outside the 09B boundary, so 09F should retire it with the redirect grace work.
- When buying is disabled the rail falls back to a plain link whose unsigned
  target is still `/login?next=…`. The inline entry gate covers the live
  purchase CTA only.
- A signed-out deep link to `?buy=1` does not open the entry gate by itself;
  the buyer clicks the rail CTA, which then opens the gate.
- `view`, `stake` and `session_id` are now plumbed to the journey, but only the
  session reference is surfaced. Steps 1–5 consume them in 09C–09G.

### Handoff

- Next slice: `09C — Step 1: Terms and live quote`
- Contract: `PLAN.md` § Slice 09C
- Execution brief: `EXECUTION.md`
