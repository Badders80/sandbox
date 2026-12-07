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

---

## Slice 09C — PASS

Executed: 2026-12-07

- Code branch: `sprint-09-purchase-flow`
- Baseline: `89177769903abc1cffbee7429351a12f0596ca3d` (Slice 09B PASS)
- Plan version: `PLAN.md` v2.3 (single-column 512px shell, compact stepper and
  modal stake URL sync added to 09C after the 09B screenshot review)
- Implementation commit: `0fc3a90`
- Record branch: `sprint-09-planning`
- Record commit: `33e5a9c` (09C PASS block + raw evidence and screenshots); the follow-up record commit is reported in the handoff
- Raw verification: `evidence/09C-verify.txt`
- Browser walk transcript: `evidence/09C-terms-walk.txt`
- Desktop screenshot: `evidence/09C-terms-desktop.png` (1440×900)
- Mobile screenshot: `evidence/09C-terms-mobile.png` (390×844 @3x)

### Implemented

- Removed the leftover two-column split: the `lg:grid-cols-[minmax(0,1fr)_340px]`
  grid, the `lg:block` sidebar `<aside>` and the `lg:hidden` mobile-only CTA
  split are gone. Steps 1–5 now render in one single column — `max-w-[512px]`
  centred on the mobile `/invest` route, inside the `sm:max-w-[512px]` shell on
  the desktop modal.
- Replaced the viewport-wide `fixed inset-x-0` mobile bar with one sticky
  single-column footer CTA (`sticky bottom-0`, `data-purchase-footer`) that
  lives inside the 512px column and never bleeds outside the modal.
- Extracted the pure Step 1 Terms view into
  `website/src/components/purchase/Step1Terms.tsx`: the stake stepper, the
  four engine-quoted rows (initial payment, monthly thereafter, lease period,
  distribution share) in `font-mono`, and the syndicate governance card with
  the verbatim refund sentence and the NZTR-authorised-syndicator line.
- Compacted the progress track to five segments with every stage label kept in
  the accessibility tree (`sr-only`) and the active step stated in the caption.
- Made `PurchaseSummary` a compact inline strip rendered outside Step 1 only
  (`stage !== 'terms'`), with the horse thumbnail and the three key figures.
- Synced the selected stake and the current step into the URL on both entry
  paths: the desktop modal keeps the horse route (`?buy=1&view=…&stake=…`) and
  never jumps to `/invest`; the mobile route writes
  `/marketplace/[slug]/invest?view=…&stake=…`. A refresh or a redirect restores
  the same stake.
- Moved the shared `formatStake`, `formatMoney` and `stakeEquals` helpers into
  `website/src/lib/purchasePreview.ts` so the step view and the journey format
  figures the same way.

### Verified

- `pnpm --filter website test` → 25 files passed, 194 tests passed (189 from 09B
  plus 5 new 09C Step 1 contract assertions).
- `pnpm verify` → exit 0; typecheck, lint, all fence scripts (design
  enforcement clean, purchase fences clean), website 194 tests, engine 482 passed
  / 1 skipped, and both production builds.
- `just verify-db` → `verify-db: PASS`.
- Layout greps → no `lg:grid-cols-[minmax(0,1fr)_340px]`, no `lg:hidden`, no
  `fixed inset-x-0 bottom-0`, no `<aside>` in the journey; `max-w-[512px]`,
  `sticky bottom-0`, `duration-step` and the footer hook all present; no gold
  CTA fill; `BuyFlowModal.tsx` present, refund sentence wired, untouched.
- Browser walk (Playwright 1.65.2, chromium, local stack):
  - desktop 1440×900 — one 512px shell (512px panel, 510px content column),
    **0** elements outside the column, **0** sidebars, Step 1 heading at
    y=363–385 (above the fold), footer CTA inside the column.
  - mobile 390×844 — one 390px column in a 390px viewport, **0** elements
    outside the column, no horizontal overflow (`scrollWidth` 390 = viewport),
    Step 1 heading at y=459–504 (above the fold).
  - 768×900 — column 512px at left 128px, i.e. centred, not stretched.
  - the stake stepper re-quoted the engine: initial payment `$33 → $65` and
    monthly `$7 → $13` for stake 0.1 → 0.2, with the four rows moving together.
  - the stake survived a refresh on both paths (`?buy=1&view=terms&stake=0.2`
    and `/invest?view=terms&stake=0.2`), and Step 1 → Step 2 produced
    `?buy=1&view=accept&stake=0.2` on the horse route and
    `/invest?view=accept&stake=0.2` on mobile.
  - server log confirms the refresh was server-rendered with the stake:
    `GET /marketplace/mulan-the-brave?buy=1&view=terms&stake=0.2 200`.

### Mocked / configured / blocked

- Mocked: none added. The Mulan fixture survives only on the explicit
  `?preview=1` visual-review path.
- Configured (local dev only, never leaves the machine): the local Supabase API
  gateway reachable on its container IP `172.23.0.12:8000`; a local
  engine↔website service token and placeholder CF-Access id/secret;
  `WEBSITE_BUY_ENABLED=true`; the local test investor `09b.walk@example.co.nz`
  from the 09B walk.
- Blocked: none for 09C.

### Remaining risk

- The desktop modal column measures 510px rather than 512px because it sits
  inside the panel's 1px border; the shell itself is exactly 512px.
- `verifyReturnPath()` still returns the mobile `/invest?view=accept&stake=…`
  path for `NameConfirmation`. PLAN §09D item 2 owns making that
  presentation-aware so confirming a name never ejects a desktop buyer out of
  the modal.
- The four summary rows and the governance card are engine-quoted text; the
  campaign end still comes from the listing rather than the compiled pack, so
  09D's pack work may restate the lease period from the compiled documents.
- The 09B rail fallback still points a signed-out visitor at `/login` when
  buying is disabled.

### Handoff

- Next slice: `09D — Step 2: Documents, 4 NZTR declarations, and name-bound signing`
- Contract: `PLAN.md` § Slice 09D
- Execution brief: `EXECUTION.md`

---

## Slice 09D — PASS

Executed: 2026-12-07

- Code branch: `sprint-09-purchase-flow`
- Baseline: `0fc3a9023bf979d0b83b87bd240b12b8cd5c7ae1` (Slice 09C PASS)
- Plan version: `PLAN.md` v2.3
- Implementation commit: `3417451`
- Record branch: `sprint-09-planning`
- Record commit: `ef4d4a3` (09D PASS block + raw evidence and screenshot); the follow-up record commit is reported in the handoff
- Raw verification: `evidence/09D-verify.txt`
- Browser walk transcript: `evidence/09D-signing.txt`
- Desktop screenshot: `evidence/09D-documents.png` (1440×900)

### Implemented

- Extracted Step 2 into `website/src/components/purchase/Step2Documents.tsx`:
  the horse asset story, the sequential PDS → SA accordion on the white
  `.legal-doc` reader surface, the acceptance ticks, the statutory declarations
  with a select-all, and the CSS-first collapse (`grid-template-rows`
  `0fr ↔ 1fr` with `duration-collapse`, 300ms, no JavaScript measurement).
- The SA stays locked until the PDS has been read to the end and ticked; the
  lock is announced in the trigger ("Locked until the PDS is read and accepted")
  and the control is disabled.
- The 4 canonical NZTR declarations now come from the compiled pack
  (`documents.declarations`), so the buyer accepts exactly the wording the
  engine compiled and checks at checkout. The static list no longer drives the
  Step 2 surface.
- Removed the re-type-name input. The attestation is the confirmed account name
  (`confirmedFullName`), persisted in the `purchase-acceptance:${dslId}` snapshot
  with the stake and document hashes, and submitted to the engine at identity
  and checkout.
- `verifyReturnPath()` is now presentation-aware: the desktop modal returns to
  `/marketplace/${slug}?buy=1&view=accept&stake=…` — the buyer never leaves the
  modal — and the mobile route returns to
  `/marketplace/${slug}/invest?view=accept&stake=…`.
- The single-column shell is untouched: Step 2 renders in the same 512px
  column, with the same sticky footer CTA. The acceptance CTA is now
  "Accept & Complete" and stays disabled (`opacity-45`) until the legal name is
  confirmed, both documents are accepted and all 4 declarations are ticked.
- Split the identity gate out of the old combined `VerifyStep` into
  `IdentityGate`, which Step 3 renders.

### Verified

- `pnpm --filter website test` → 25 files passed, 200 tests passed (194 from 09C
  plus 6 new 09D Step 2 contract assertions).
- `pnpm verify` → exit 0; typecheck, lint, all fence scripts (design
  enforcement clean, purchase fences clean), website 200 tests, engine 482 passed
  / 1 skipped, and both production builds.
- `just verify-db` → `verify-db: PASS`.
- Fence greps → no re-typed signature input and no static declaration list in
  Step 2; `duration-collapse`, `grid-rows-[0fr]`, `grid-rows-[1fr]`, `legal-doc`,
  `saLocked` and `Select all` all present; **0** changes under `engine/`, **0**
  changes to `SHA256SUMS`; `BuyFlowModal.tsx` present, refund sentence wired,
  untouched.
- Browser walk (Playwright 1.65.2, chromium, local stack):
  - desktop 1440×900 — Step 2 opened with the inline `NameConfirmation` on top
    and the CTA reading "Confirm your legal name" (disabled). Confirming the
    name returned to
    `/marketplace/mulan-the-brave?view=accept&stake=0.1&buy=1` — the horse
    route, never `/invest` — and the pack compiled
    (`POST /api/purchase/documents 200`).
  - the SA was locked before the PDS was read; reading the PDS to the end
    enabled its tick, ticking it unlocked the SA, and the SA's own tick
    unlocked the same way.
  - "Select all" ticked the 4 canonical declarations; only then did
    "Accept & Complete" enable. Clicking it advanced to
    `?view=kyc&stake=0.1&buy=1` and the identity gate appeared.
  - the persisted snapshot carried the compiled hashes, both documents read and
    accepted, the 4 canonical declarations, and `"signature":"Aroha Williams"`
    — the confirmed account name.
  - mobile 390×844 — the same lock, unlock, select-all and enabled-CTA sequence
    on `/marketplace/mulan-the-brave/invest?view=accept&stake=0.1`.

### Mocked / configured / blocked

- Mocked: none added. The Mulan fixture survives only on the explicit
  `?preview=1` visual-review path.
- Configured (local dev only, never leaves the machine): the local Supabase API
  gateway on its container IP `172.23.0.12:8000`; a local engine↔website
  service token and placeholder CF-Access id/secret; `WEBSITE_BUY_ENABLED=true`;
  the local test investor `09b.walk@example.co.nz` from the 09B walk, whose
  `legal_name_confirmed_at` was reset to null before this walk so the
  unconfirmed → confirm → pack path could be captured end to end.
- Blocked: none for 09D.

### Remaining risk

- The legal name confirmation writes through a server action and redirects, so
  the buyer sees a full page reload at the return path; the modal re-opens from
  `?buy=1`, which is correct but not a soft transition.
- `NameConfirmation` still shows its own "Confirm name & continue" submit
  button, so Step 2 has a secondary action next to the sticky footer CTA. The
  footer remains the only solid primary.
- The engine's compiled documents were fetched for stake 0.1 only in this walk;
  the PDS → SA unlock path is stake-independent but was not re-walked at a
  different stake.
- The 09B rail fallback still points a signed-out visitor at `/login` when
  buying is disabled.

### Handoff

- Next slice: `09E — Step 3: KYC identity gate`
- Contract: `PLAN.md` § Slice 09E
- Execution brief: `EXECUTION.md`

---

## Slice 09E — PASS

Executed: 2026-12-07

- Code branch: `sprint-09-purchase-flow`
- Baseline: `3417451b0114d89f134e7fb6d07c661421bf3424` (Slice 09D PASS)
- Plan version: `PLAN.md` v2.3
- Implementation commit: `7651948`
- Record branch: `sprint-09-planning`
- Record commit: `914e21f` (09E PASS block + raw evidence and screenshot); the follow-up record commit is reported in the handoff
- Raw verification: `evidence/09E-verify.txt`
- Browser walk transcript and return-path proof: `evidence/09E-return-path.txt`
- Desktop screenshot: `evidence/09E-kyc-states.png` (1440×900)

### Implemented

- Extracted Step 3 into `website/src/components/purchase/Step3Kyc.tsx` with the
  four states: landing (nothing has left the page), the Stripe Identity handoff,
  the returning investor (already verified), and a failure an operator resolves.
  The step view renders state only — the single action for each state lives in
  the journey's sticky footer, so no step adds a second control for the same
  state.
- Starting identity is a handoff, not a redirect. The journey POSTs
  `/api/purchase/identity` and then shows the Stripe session id and its hosted
  link ("Open Stripe Identity ↗", new tab). The browser no longer navigates
  away to Stripe: the journey tab keeps `?buy=1&view=kyc&stake=…` and the
  acceptance alive.
- The identity return path is presentation-aware and lands on `view=kyc` with
  the stake: the desktop modal sends
  `/marketplace/[slug]?buy=1&view=kyc&stake=…` and the mobile route sends
  `/marketplace/[slug]/invest?view=kyc&stake=…`. `view=verify` is gone.
- `resolvePurchaseReturnPath` now accepts both return shapes — the mobile
  `/invest` route and the desktop horse route with `buy=1` — and refuses
  anything else: a return must name a known purchase step, and a desktop return
  must reopen the purchase modal.
- The signed acceptance hydrates on the identity and payment steps. The
  document-load effect now runs for `accept`, `kyc` and `pay`, so a full reload
  onto `view=kyc` restores the persisted `purchase-acceptance:${dslId}` snapshot
  (stake, both document hashes, the 4 declarations and the confirmed-name
  attestation) instead of losing it.
- Moved the purchase surface's two button treatments into
  `website/src/components/purchase/purchaseStyles.ts` so the journey shell and
  the extracted step views cannot drift apart.

### Verified

- `pnpm --filter website test` → 25 files passed, 208 tests passed (200 from 09D
  plus 8 new 09E Step 3 assertions).
- `pnpm verify` → exit 0; typecheck, lint, all fence scripts (design
  enforcement clean, purchase fences clean), website 208 tests, engine 482 passed
  / 1 skipped, and both production builds.
- `just verify-db` → `verify-db: PASS`.
- Fence greps → no `window.location.assign(data.outcome…)` (the identity never
  redirects the browser) and no `view=verify`; the only remaining
  `window.location.assign` is the Step 4 checkout navigation, which is 09F
  territory. **0** changes under `engine/`, **0** to `SHA256SUMS`, **0** to the
  API proxies; `BuyFlowModal.tsx` present and unmodified.
- Browser walk (Playwright 1.65.2, chromium, local stack):
  - desktop 1440×900 — Step 3 opened at `?buy=1&view=kyc&stake=0.1` with the
    landing state and an enabled "Start identity verification".
  - **after a full reload onto `view=kyc`** the CTA was still enabled and the
    snapshot still held 4 declarations, both accepts and
    `"signature":"Aroha Williams"` — the signed acceptance survives the reload.
  - starting the identity created a real Stripe test session
    (`vs_1UjnhSJ2fl0Q0SxYnQzzlDhT`) and showed its hosted link, **without the
    browser navigating away** (`POST /api/purchase/identity 200`).
  - after the status flip a webhook would make, "Check status" returned the
    returning-investor state: badge COMPLETED, copy "Your identity is verified
    on this account", and the footer advanced to "Continue to payment".
  - mobile 390×844 — Step 3 at `/marketplace/mulan-the-brave/invest?view=kyc&stake=0.1`
    with the acceptance hydrated.

### Stripe platform note (read before 09F)

Stripe does not persist `return_url` for a document Identity session. Probed
directly against the Stripe API in test mode: a session created with
`return_url=https://example.com/…?buy=1&view=kyc&stake=0.1` comes back with
`"return_url": null`, while the engine's own `return_url` form field is sent
correctly. So the buyer's verified status arrives through the identity webhook
(`identity.verification_session.verified`), not through a Stripe redirect. The
handoff opens Stripe in a new tab and the journey tab stays on
`?buy=1&view=kyc&stake=…`; "Check status" reads the account's `kyc_status` and
advances to Step 4. This is Stripe behaviour, not a website defect, and no
`engine/` code was changed.

### Mocked / configured / blocked

- Mocked: none added. The Mulan fixture survives only on the explicit
  `?preview=1` visual-review path.
- Configured (local dev only, never leaves the machine): the local Supabase API
  gateway on its container IP `172.23.0.12:8000`; a local engine↔website
  service token and placeholder CF-Access id/secret; `WEBSITE_BUY_ENABLED=true`;
  the local test investor `09b.walk@example.co.nz`; the local Stripe test key.
- The identity proxy requires an HTTPS request origin, so the local walk ran
  behind a small edge-emulation proxy on `127.0.0.1:3100` that sets
  `x-forwarded-proto: https` and `x-forwarded-host`, exactly as Vercel/Cloudflare
  do. Over plain HTTP the proxy correctly refuses with "purchase redirects
  require an HTTPS request origin".
- Local test-account state changed during the walk: `kyc_status` was set to
  `verified` on `09b.walk@example.co.nz` to stand in for the Stripe webhook.
- Blocked: none for 09E.

### Remaining risk

- The handoff shows the Stripe session link and id; **no QR image is rendered**
  (there is no QR dependency in the website, and adding one is a product
  decision). The link is what a QR would encode.
- The identity status is refreshed only when the buyer presses "Check status";
  nothing polls in the background.
- Stripe not honouring `return_url` means a buyer who completes the document
  check on another device must come back to the journey tab and refresh the
  status. 09F and 09G should treat the webhook as the source of truth.
- `StatusBadge`'s ruled map has no KYC vocabulary, so the badge is used only
  where it maps truthfully (`available` on landing, `completed` when verified);
  pending and failed are carried by the card copy. Adding KYC rows to the
  ruled map would be a DESIGN/PLAN ruling, not a slice change.
- The 09B rail fallback still points a signed-out visitor at `/login` when
  buying is disabled.

### Handoff

- Next slice: `09F — Step 4: Checkout gate`
- Contract: `PLAN.md` § Slice 09F
- Execution brief: `EXECUTION.md`

---

## Slice 09F — PASS

Executed: 2026-12-07

- Code branch: `sprint-09-purchase-flow`
- Baseline: `76519486611d4a6aee41ade7252b5d6fec4e3805` (Slice 09E PASS)
- Plan version: `PLAN.md` v2.3
- Implementation commit: `cf3d4a7`
- Record branch: `sprint-09-planning`
- Record commit: `16fa0a4` (09F PASS block + raw evidence and screenshots); the follow-up record commit is reported in the handoff
- Raw verification: `evidence/09F-verify.txt`
- Browser walk transcript and Stripe session proof: `evidence/09F-redirect-grace.txt`
- Desktop screenshot: `evidence/09F-checkout-gate.png` (1440×900)
- Stall screenshot: `evidence/09F-redirect-grace.png` (1440×900)

### Implemented

- Extracted Step 4 into `website/src/components/purchase/Step4Checkout.tsx`: the
  commitment card, the four engine-quoted figures in `font-mono`, the
  "Secure Checkout by Stripe" trust badge, and the single white primary CTA
  ("Pay $33"). The card owns that CTA, so the sticky footer is not rendered on
  the pay step and the view never carries two solid primaries.
- The checkout request now carries a browser-supplied `cancelPath`, and
  `website/src/app/api/purchase/checkout/route.ts` validates it through
  `resolvePurchaseReturnPath` before it reaches the engine. A cancelled
  payment therefore comes back to the same horse, the same stake and the same
  route it left: `?buy=1&view=payment-cancelled&stake=…` on the desktop modal and
  `/invest?view=payment-cancelled&stake=…` on the mobile route. The
  `successUrl` is deliberately untouched — it belongs to Slice 09G.
- `payment-cancelled` and `payment-declined` render a state with a way forward:
  the copy states that no payment was taken and the "Pay $33" CTA stays enabled
  when the signed acceptance is intact.
- `REDIRECT_GRACE_MS = 8000` is wired strictly as a stalled-navigation
  fallback. The buyer clicks Pay, and if the journey has not left for Stripe
  within 8s the retry surface appears ("Nothing has been charged", "Retry
  checkout", and the session link when one exists). There is no artificial hold
  on the normal path: the same click navigates to Stripe immediately.
- Retired the artificial beat hold. `website/src/lib/beatTiming.ts` now holds
  only `REDIRECT_GRACE_MS`; `MIN_BEAT_MS`, `holdBeat` and `nextPaint` are gone
  from the source.
- `NameConfirmation` now renders only when `stage === 'accept' || !nameReady`,
  so a confirmed Step 2 name card no longer pushes the Step 3 identity gate below
  the fold.
- Folded the purchase surface's shared button treatments and icons into
  `website/src/components/purchase/purchaseUi.tsx` (renamed from
  `purchaseStyles.ts`), so the journey shell and the step views cannot drift.

### Verified

- `pnpm --filter website test` → 25 files passed, 216 tests passed (208 from 09E
  plus 8 new 09F Step 4 assertions).
- `pnpm verify` → exit 0; typecheck, lint, all fence scripts (design
  enforcement clean, purchase fences clean), website 216 tests, engine 482 passed
  / 1 skipped, and both production builds.
- `just verify-db` → `verify-db: PASS`.
- Fence greps → `MIN_BEAT_MS` and `holdBeat` are gone from `website/src`;
  `REDIRECT_GRACE_MS` is the only clock left. **0** changes under `engine/`,
  **0** to `SHA256SUMS`, **0** to the other API proxies; `BuyFlowModal.tsx`
  present and unmodified.
- Browser walk (Playwright 1.65.2, chromium, local stack, **no payment taken**):
  - Step 3 no longer shows the confirmed name card (`nameCard: false`, the
    identity heading at y=420).
  - Step 4 rendered the checkout gate with the trust badge, the four figures
    (your stake 0.1%, initial payment $33, monthly from month three $7,
    investor split 75%), the solid enabled "Pay $33" CTA and **no** sticky
    footer (one primary in the purchase surface).
  - the pay CTA carried
    `cancelPath: /marketplace/mulan-the-brave?buy=1&view=payment-cancelled&stake=0.1`
    and the browser navigated to `checkout.stripe.com`.
  - the cancelled return landed on `?buy=1&view=payment-cancelled&stake=0.1` with
    "Checkout was cancelled", "No payment was taken…" and an enabled
    "Pay $33" to go forward.
  - the stalled redirect surfaced the retry surface **8353 ms** after the click
    (REDIRECT_GRACE_MS 8000 plus click-to-paint).
  - the Stripe session itself was read back from the Stripe API:
    `status: open`, `payment_status: unpaid`, `amount_total: 3250` NZD,
    `cancel_url: …/marketplace/mulan-the-brave?buy=1&view=payment-cancelled&stake=0.1`,
    `success_url: …/mystable?session_id={CHECKOUT_SESSION_ID}` (untouched).

### Mocked / configured / blocked

- Mocked: none added. The Mulan fixture survives only on the explicit
  `?preview=1` visual-review path.
- Configured (local dev only, never leaves the machine): the local Supabase API
  gateway on its container IP `172.23.0.12:8000`; a local engine↔website
  service token and placeholder CF-Access id/secret; `WEBSITE_BUY_ENABLED=true`;
  the local Stripe test key; the local test investor `09b.walk@example.co.nz`.
- The purchase proxies refuse a plain-HTTP origin, so the local walk ran behind
  a small edge-emulation proxy on `127.0.0.1:3100` that sets
  `x-forwarded-proto: https` and `x-forwarded-host`, exactly as Vercel/Cloudflare
  do. Over plain HTTP the proxy correctly refuses with "purchase redirects
  require an HTTPS request origin".
- The stall was proved by holding the checkout call open rather than by blocking
  the Stripe navigation: aborting a navigation replaces the page with
  `chrome-error://chromewebdata/`, so it cannot show an in-page fallback.
- One real Stripe **test-mode** Checkout session was created and left open and
  unpaid; no card was entered and no payment was made.
- Blocked: none for 09F.

### Remaining risk

- The desktop cancel URL is the horse route with `buy=1`, so a cancelled
  payment reopens the purchase modal over the horse page. That is the intended
  context, but the buyer must close the modal to leave it.
- The `successUrl` still points at `/mystable?session_id=…`, so a **successful**
  payment does not yet land in Step 5. That is Slice 09G's work and was left
  untouched here by instruction.
- The retry surface's "Open Stripe Checkout" link only appears once a session
  exists; when the stall happens before the session is created, only "Retry
  checkout" is offered.
- Stripe's Identity `return_url` is still not honoured (see Slice 09E), so the
  buyer refreshes the identity status manually.

### Handoff

- Next slice: `09G — Step 5: In-flow confirmation and MyStable agreement`
- Contract: `PLAN.md` § Slice 09G
- Execution brief: `EXECUTION.md`

---

## Slice 09G — PASS

Executed: 2026-12-07

- Code branch: `sprint-09-purchase-flow`
- Baseline: `cf3d4a7` (Slice 09F PASS)
- Plan version: `PLAN.md` v2.3
- Implementation commit: `40f3007`
- Record branch: `sprint-09-planning`
- Record commit: `936d921` (09G PASS block + raw evidence and screenshots); the follow-up record commit is reported in the handoff
- Raw verification: `evidence/09G-verify.txt`
- Browser walk transcript: `evidence/09G-walk.txt`
- Ledger / Investor Pack agreement: `evidence/09G-ledger-pack.txt`
- Pending-state screenshot: `evidence/09G-pending.png` (1440×900)
- Confirmation screenshot: `evidence/09G-confirm.png` (1440×900)
- MyStable screenshot: `evidence/09G-mystable.png`

### Implemented

- Extracted Step 5 into `website/src/components/purchase/Step5Confirm.tsx`: the
  four states (`confirming`, `settling`, `complete`, `exception`), the
  `font-mono` ownership record (contract reference, stake, amount paid, PDS
  hash, SA hash, executed pack hash) and the two exits, "View MyStable" and
  "Back to horse". "Refresh status" re-reads the settlement on demand.
- The checkout request now carries a browser-supplied `successPath`, and
  `website/src/app/api/purchase/checkout/route.ts` validates it through
  `resolvePurchaseReturnPath`, refuses any path that already carries a
  `session_id`, and appends the **literal** `&session_id={CHECKOUT_SESSION_ID}`
  on the server. The placeholder is never percent-encoded, because Stripe
  substitutes only the literal form.
- The live settlement is read through `readMyStable` only, via a thin
  authenticated `GET /api/purchase/status?session_id=…`
  (`website/src/app/api/purchase/status/route.ts`). That file performs no
  `.from(...)` query of its own, so `assert-purchase-fences.sh` stays green
  and `website/src/lib/mystable.ts` remains the only reader of `accounts` and
  `sales`.
- `PurchaseJourney.tsx` reads the settlement for the session it came back with,
  keeps the settlement state separate from the URL view, and the sticky footer
  mirrors the live settlement rather than the old preview result. The old
  `OutcomeStep` and its `StatusBadge` import are gone.
- The ownership record shows the amount to the cent, so Step 5, MyStable and
  the operator ledger state the same figure.

### Verified

- `pnpm --filter website test` → 26 files passed, 232 tests passed (216 from 09F
  plus 16 new 09G assertions: 4 journey/Step 5 contract tests, 1 status-route
  unit file, and the origin-route success-path refusals).
- `pnpm verify` → exit 0; typecheck, lint, every fence script (design
  enforcement clean, **purchase fences clean**), website 232 tests, engine
  482 passed / 1 skipped, and both production builds.
- `just verify-db` → `verify-db: PASS`.
- Fence greps → **0** changes under `engine/`, **0** to `SHA256SUMS`, **0** to
  the other API proxies (`/quote`, `/documents`, `/identity`), **0** schema or
  migration changes; `BuyFlowModal.tsx` present and unmodified; zero
  `DevViewportToggle` references and zero `view=verify` references in
  `website/src` and `website/tests`.
- Browser walk (Playwright, chromium, local stack, **no real payment**):
  - Step 0 → Step 4 unchanged: the inline entry gate authenticated
    `09b.walk@example.co.nz`, the PDS→SA unlock ticked, the 4 canonical
    declarations ticked with select-all, the acceptance was signed, and the
    identity gate advanced to the checkout gate.
  - the checkout request carried
    `successPath: /marketplace/mulan-the-brave?buy=1&view=confirming&stake=0.1`
    and the browser left for Stripe Checkout.
  - the Stripe session was read back from the Stripe API
    (`cs_test_a0gUFnfjWdF57pfMrtPHdgNj1QaVSqmr0Xn2JUaYHbSnc2oNOPgO5YDQ4q`,
    `amount_total: 3250` nzd) and its **success_url** is
    `…?buy=1&view=confirming&stake=0.1&session_id={CHECKOUT_SESSION_ID}` —
    the literal placeholder, appended by the server.
  - the browser was sent to that success URL and landed **inside Step 5**: the
    `Pending` badge, "Your payment is settling", the pending notice, and
    **0 ownership rows** — no contract, no stake, no amount, no hash. A pending
    payment never claims ownership.
  - after the webhook wrote the sale, "Refresh status" produced the complete
    record: `ES-DSL-2026-900034`, `0.1%`, `$32.50`, PDS
    `143f852f…67e9b`, SA `175db266…58dd`, executed pack
    `50fe0437…00a92`.
  - MyStable and the ledger agree field for field: same contract id, same
    stake, same NZ$32.50, same three SHA-256 hashes, the same
    `stripe_session_id`, and `checkout_sessions.status = completed`.

### Mocked / configured / blocked

- Mocked: the settlement trigger only. Stripe's hosted Checkout never mounts
  its card fields for an automated browser (neither the new `/g/pay` nor the
  classic `/c/pay` surface exposes a card input to the driver), so **no card
  was entered and no card was charged**. The checkout session, the success
  URL, the return navigation and the engine's webhook handling are real; the
  `checkout.session.completed` event was signed with the local Stripe CLI
  relay secret and carried Stripe's own session object with
  `payment_status: "paid"`. `evidence/09G-ledger-pack.txt` §7 records this in
  full.
- Configured (local dev only, never leaves the machine): the local Supabase
  stack on `127.0.0.1:54421`; the engine on `127.0.0.1:3001` with a local
  engine↔website service token; `WEBSITE_BUY_ENABLED=true`; the local Stripe
  test key; the Stripe CLI relay forwarding
  `checkout.session.completed` to the engine; and a TLS edge-emulation proxy
  on `127.0.0.1:3443` (self-signed) so the Stripe success URL — which is
  always `https://…` — could actually be followed by the browser.
- The local test investor `09b.walk@example.co.nz` and the two local sales
  written by this walk are local fixtures.
- Blocked: none for 09G. The engine's operator UI (`/sales`) needs
  `ENGINE_OPERATOR_USER`/`ENGINE_OPERATOR_PASSWORD`, which the local stack does
  not configure, so the ledger was read from the `public.sales` table the
  engine writes.

### Remaining risk

- The purchase surface quotes whole dollars (`formatMoney`,
  `maximumFractionDigits: 0`), so Step 4 still shows "Pay $33" for a NZ$32.50
  charge. The Step 5 ownership record shows the exact amount, so the receipt
  line, MyStable and the ledger agree; the quoted figures on Steps 1, 2 and 4
  keep the 09C rounding convention.
- The exception state ("Your payment needs review") is exercised by the unit
  contract only; no webhook failure was produced in the walk, so its copy has
  not been seen on a real page.
- The Stripe success URL is `https://127.0.0.1:3443/...` in the local walk.
  On a real deployment the origin is the public host, and the same code path
  applies unchanged.
- The engine's DSL hold bookkeeping left `stake_remaining` at 3.60 against
  1.20 of completed sales on the Mulan DSL; that difference comes from earlier
  local checkouts and is engine-side, outside the 09G boundary.

### Handoff

- Next slice: `09H — End-to-end evidence and Owner live walk`
- Contract: `PLAN.md` § Slice 09H
- Execution brief: `EXECUTION.md`

---

## Slice 09H — EVIDENCE READY (evidence capture only)

Executed: 2026-12-07

- Code branch: `sprint-09-purchase-flow`
- Baseline: `40f3007` (Slice 09G PASS) — **the branch did not move during 09H**
- Plan version: `PLAN.md` v2.3
- Implementation commit under test: `40f3007` (unchanged; 09H made zero code edits)
- Record branch: `sprint-09-planning`
- Record commit: `3bf6a60` (09H evidence block + raw evidence and screenshots); the follow-up record commit is reported in the handoff
- Raw verification: `evidence/09H-verify.txt`
- Browser walk transcript: `evidence/09H-walk.txt`
- Ledger / executed Investor Pack verification: `evidence/09H-ledger-pack.txt`
- Desktop journey screenshot: `evidence/09H-desktop-journey.png` (1440×900, Step 5 complete)
- Mobile journey screenshot: `evidence/09H-mobile-journey.png` (390×844, Step 5 complete)
- Desktop pending-state screenshot: `evidence/09H-desktop-pending.png`
- Mobile pending-state screenshot: `evidence/09H-mobile-pending.png`
- Desktop / mobile MyStable screenshots: `evidence/09H-desktop-mystable.png`,
  `evidence/09H-mobile-mystable.png`

### Scope of this block

This is the **evidence capture** half of Slice 09H, as instructed. It does not
close the sprint:

- `REVIEW.md` was **not** written — `CAST.md` gives `REVIEW.md` to the
  independent `kimi-k2.7-code` auditor only.
- `STATE.md` was **not** flipped to `COMPLETE` — the sprint closes on the
  auditor's PASS **and** the Owner's acceptance, neither of which exists yet.
- **Zero code edits**: `git status --porcelain` was empty at capture time and
  `git diff --name-only 40f3007..HEAD` is empty.

### Verified

- `pnpm verify` → exit 0; typecheck, lint, every fence script (design
  enforcement clean, **purchase fences clean**), website 26 files / 232 tests,
  engine 36 files / 482 passed + 1 skipped, and both production builds.
- `just verify-db` → `verify-db: PASS`.
- Boundary greps → `engine/` **0**, `SHA256SUMS` **0**, `supabase/` (schema)
  **0**, `website/src` **0**, `website/tests` **0**,
  `BuyFlowModal.tsx` **0** changes between `40f3007` and `HEAD`.
- The served website build is the `40f3007` build (BUILD_ID
  `k7NjsGDmsuNAoJmW17n5-`, and the Step 5 cents formatter from `40f3007` is
  present in the served chunk).
- **Desktop 1440×900 (purchase modal over the horse page)** — the full
  Steps 0–5 journey:
  - Step 0: the "BECOME AN OWNER" rail CTA opened the inline `EntryGateModal`;
    the buyer signed in as `09b.walk@example.co.nz` and returned straight to
    `?buy=1&view=terms&stake=0.1`.
  - Step 1: the live quote rendered "Your stake in Mulan The Brave (NZ)"; the
    footer CTA read "Review and sign".
  - Step 2: `?buy=1&view=accept&stake=0.1`; the PDS→SA unlock ticked (2
    ticks → 6 after select-all), the 4 canonical declarations came from the
    compiled pack, and "Accept & Complete" enabled only then.
  - Step 3: `?buy=1&view=kyc&stake=0.1`; the verified account advanced with
    "Continue to payment".
  - Step 4: `?buy=1&view=pay&stake=0.1`; the checkout request carried
    `successPath: /marketplace/mulan-the-brave?buy=1&view=confirming&stake=0.1`
    and `cancelPath: /marketplace/mulan-the-brave?buy=1&view=payment-cancelled&stake=0.1`,
    and the browser left for Stripe Checkout.
  - Step 5: the Stripe success URL (read back from the Stripe API with the
    literal `{CHECKOUT_SESSION_ID}` placeholder) landed inside Step 5 with the
    `Pending` badge and **0 ownership rows**; after the settlement, "Refresh
    status" produced the complete record — `ES-DSL-2026-900035`, 0.1%, $32.50,
    PDS `143f852f…67e9b`, SA `175db266…58dd`, executed pack
    `b727875b…70624`.
  - Layout: one **512px** column, `scrollWidth` 1440 = viewport (no horizontal
    overflow), the sticky footer inside the viewport, the confirmation heading
    at y=377.
- **Mobile 390×844 (full-screen `/invest` route)** — the same journey:
  - Step 0: the mobile CTA opened the inline gate with the `/invest` return
    path; after sign-in the buyer was on
    `/marketplace/mulan-the-brave/invest?view=terms&stake=0.1`.
  - Steps 2–4 stayed on the `/invest` route at `view=accept`, `view=kyc` and
    `view=pay`, and the checkout request carried the mobile
    `successPath: /marketplace/mulan-the-brave/invest?view=confirming&stake=0.1`.
  - Step 5: the mobile success URL landed inside Step 5 with `Pending` and
    **0 ownership rows**, then `ES-DSL-2026-900036`, 0.1%, $32.50, executed
    pack `081eedee…e7ccf`.
  - Layout: one column at 375px inside a 390px viewport, `scrollWidth` 375 ≤
    390 (no horizontal overflow), the sticky footer inside the viewport, the
    confirmation heading at y=152.
- **Ledger and executed Investor Pack SHA-256** (`evidence/09H-ledger-pack.txt`):
  on both journeys the Step 5 ownership record, the MyStable holding and the
  `public.sales` ledger row state the same contract id, the same stake, the
  same NZ$32.50 and the same three SHA-256 hashes — the PDS, the SA and the
  executed Investor Pack PDF. Every field matched on both viewports. The
  executed pack hash the engine froze at settlement is the hash MyStable
  serves for download and the hash Step 5 shows.
- The pending state never claimed ownership on either viewport: the `Pending`
  badge, the settling copy, **0** ownership rows, and both exits
  ("View MyStable", "Back to horse") plus "Refresh status" always available.

### Mocked / configured / blocked

- Mocked: the settlement trigger only, identical to 09G. Stripe's hosted
  Checkout never mounts its card fields for an automated browser, so **no card
  was entered and no card was charged**. The checkout session, the success
  URL, the return navigation and the engine's webhook handling are real; the
  `checkout.session.completed` event was signed with the local Stripe CLI
  relay secret and carried Stripe's own session object with
  `payment_status: "paid"`. Recorded in `evidence/09H-ledger-pack.txt`.
- Configured (local dev only, never leaves the machine): the local Supabase
  stack on `127.0.0.1:54421`; the engine on `127.0.0.1:3001` with a local
  engine↔website service token; `WEBSITE_BUY_ENABLED=true`; the local Stripe
  test key; the Stripe CLI relay forwarding `checkout.session.completed` to
  the engine; and a TLS edge-emulation proxy on `127.0.0.1:3443` (self-signed)
  so the always-`https://` Stripe success URL could be followed by the
  browser. `ENGINE_EMAIL_API_KEY` was blanked so no confirmation email was
  sent.
- Local fixtures only: the test investor `09b.walk@example.co.nz` and the two
  sales this walk wrote (`ES-DSL-2026-900035`, `ES-DSL-2026-900036`).
- Blocked: none for the evidence capture. Two items remain open by design and
  are **not** the executor's to close:
  1. the independent `kimi-k2.7-code` audit against `40f3007` (`REVIEW.md`),
  2. the Owner's acceptance of the live result.

### Remaining risk

- The purchase surface quotes whole dollars (`formatMoney`,
  `maximumFractionDigits: 0`), so Step 4 reads "Pay $33" for a NZ$32.50
  charge. The Step 5 ownership record shows the exact amount, so the receipt
  line, MyStable and the ledger agree.
- The exception state ("Your payment needs review") is covered by the unit
  contract only; no webhook failure was produced in the walk.
- The Stripe success URL is `https://127.0.0.1:3443/...` in the local walk.
  On a real deployment the origin is the public host and the same code path
  applies unchanged.
- A real card payment has still never been driven through Stripe's hosted
  Checkout in this environment; that limitation is Stripe's, not the
  website's, and it is the one part of the money path the Owner must walk
  live.

### Audit verdict and Owner acceptance

- **Independent audit (`REVIEW.md`, commit `05c4b34`):** Round 1 **PASS** against
  clean implementation commit `40f3007533a17525c4b0387c8b5e02f99c65ca04` (`pnpm verify`
  exit 0, `just verify-db` PASS, `check-sprint` PASS, zero 09H code edits, and
  direct Postgres verification of `ES-DSL-2026-900035` and `ES-DSL-2026-900036`
  hashes/amounts/follow-ups).
- **Owner acceptance:** Accepted by Owner (Evo) on 2026-12-07.

### Handoff

- Sprint 09 closed (`STATE.md` → `COMPLETE`) at implementation commit `40f3007`.
- Next: Push/merge `sprint-09-purchase-flow` (`40f3007`) and run production
  cutover prep (Google Cloud Console callback URIs, prod Supabase email-confirm
  check, live Stripe keys, and Owner live walk before flipping
  `WEBSITE_BUY_ENABLED=true`).
