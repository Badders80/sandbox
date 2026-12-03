# Founder review — investor entry and purchase entry

Date: 2026-12-02
Status: **closed 2026-12-02 — applied to Sprint 06** (`../06-investor-entry/`).

Deployment reviewed: https://evolution-3-0-money-preview.vercel.app
Source: HEAD `4e244bf` (Vercel Production), test Supabase `bnxytinikttypaxixemw`, Stripe test mode.

Purpose: founder walk of the live V2 deployment, to decide what enters Sprint 07
(the launch gate) versus a later sprint.

## Reference behavior — legacy production (www.evolutionstables.nz)

Observed in a real browser on 2026-12-02:

- `GET STARTED` is a button that opens a **modal**, not a page.
- Sign in: **Continue with Google**, or email + password, forgot-password link,
  and "Need an account? Sign up".
- Create account: **Continue with Google**, **FIRST NAME**, **LAST NAME** (with
  the note "This is the name your ownership documents are issued in."), email,
  password.
- Mobile (390×844): the dialog is a fixed full-screen sheet (card 358×816 inside
  a 390×844 overlay). Desktop: a centred card.

This is the target behavior for the V2 entry gate.

## Findings

### Finding 1 — the investor entry gate

- `GET STARTED` links to `/marketplace` (`website/src/components/NavBar.tsx:89`).
  It is a browse CTA, not an authentication gate.
- `/login` renders email sign-in and a "Continue with Google" button, but the
  deployed Supabase project reports `{"email":true,"google":false}` — Google
  cannot succeed.
- Name capture is one field in both paths: `fullName` on email signup,
  `legalName` on the Google confirmation page. There are no first/last fields.

### Finding 2 — the purchase entry

- `/marketplace/mulan-the-brave` shows step 0 in the right offer rail. `BUY NOW`
  is a link to `/marketplace/mulan-the-brave/invest?view=terms` — a dedicated
  route.
- `website/src/components/BuyFlowModal.tsx` exists but is unused, and it is the
  legacy client-controlled `accountId` component flagged in the Sprint 01 audit.
  Do not revive it; present the existing secure `PurchaseJourney` in a dialog.

### Finding 3 — the trainer tab

- The Trainer tab is a hardcoded placeholder
  (`HorseDetailsTabs.tsx:156-171`) and no `parties` query exists in the app.
- The data is present: Mulan's DSL points at party `f9cc623d…`,
  **Stephen Gray Racing** (SGR), Copper Belt Lodge, Awahuri, Palmerston North;
  role `trainer,owner`.
- The tab needs a public-safe party read (display_name, company, location, bio,
  achievements, links), not the raw table (which holds `contact` and `other`).

### Finding 4 — the legacy live site is functionally down, and its users are stranded

Verified 2026-12-02:

- `www.evolutionstables.nz/` returns 200 (static shell); `/marketplace` returns
  500 ("server-side exception").
- The live site's Vercel production environment points at Supabase project
  `ejdenhlpvtldiljxawtd` (**evo-02-prod**), which is **INACTIVE/paused**.
- No local backup exists for that project (`~/.supabase/pilots/backups/` has
  only the test and pilot projects).
- `project_restore_after_expiry` is disabled on the free organization, so the
  paused project cannot be reactivated without freeing a slot or upgrading.

Consequence: any accounts or investor data captured on the legacy site are
unreachable today, and there is no migration plan. They are not in the V2 test
project or the launch pilot (both hold only the two synthetic test identities).

## Agreed direction — entry gate

- `GET STARTED` opens the sign-in / create-account **modal** on every page.
- **Google signup is one click, done.** Capture `given_name` / `family_name`
  from the Google profile; fall back to splitting `full_name`, else leave empty.
- **Email signup asks First name + Last name** (required), plus email and
  password.
- **No name confirmation at signup.** One confirmation exists, at the documents
  step.
- Completing `GET STARTED` (Google or email) creates the single `accounts`
  profile. MyStable is the signed-in view of that same profile; with no holdings
  it shows the empty/pending state. No duplicate profiles.
- At the name step, two cases are distinct:
  - **Not authenticated:** open `GET STARTED` with a return path to the same
    horse, stage and stake. Never show a name form to a user who has no account.
  - **Authenticated but first/last missing:** stay on step 2 with the fields
    required, fill and confirm. Do not bounce them back to account creation.
- Current code redirects the second case to `/login/confirm-name`
  (`invest/page.tsx:107`). Under this design that confirmation becomes the
  inline step 2; the separate page is retired or kept only as a fallback.

## Agreed direction — step 0 on the page, steps 1–5 in the modal

The journey shell stays `PURCHASE_STAGES = ['terms', 'verify', 'pay']`. Step 0
lives on the horse page; the rest of the workflow runs inside the purchase
modal. `GET STARTED` is the gate outside the six steps.

| Step | Screen | Where |
|---|---|---|
| — | GET STARTED → sign-in / create-account modal | gate; returns to the same horse and stake |
| 0 | Offer rail: stake, terms summary, `BUY NOW` | horse page, right rail (mobile: summary above the CTA) |
| 1 | Choose commitment / stake | modal, stage `terms` |
| 2 | **Confirm name (tick) or edit first/last** | modal, top of `verify` |
| 3 | Sign PDS/SA | modal, `verify` |
| 4 | KYC | modal, `verify` |
| 5 | Pay | modal, `pay` |
| — | Confirming / complete / exception | modal final state, same dialog |

Rules:

- Step 2 shows First / Last prefilled from signup. The user approves or edits.
  Confirm stays disabled until both fields are non-empty. Confirming sets
  `legal_name_confirmed_at` — **not signup**. The user owns the confirmed name.
- Step 3 signs the PDS/SA against the confirmed name; the typed signature must
  match it.
- Step 4 (KYC) may return a different verified name. That updates the account
  **forward** only. An already-signed PDS/SA is never backdated or rewritten.
- If KYC differs from the confirmed name, the flow returns to step 2, re-confirms
  and re-signs (step 3), then pays (step 5). Payment, signature and executed pack
  then carry one name. If it matches, payment proceeds directly.
- The executed pack is immutable: archived by hash and bucket-locked.

## Agreed direction — storage

- `accounts.first_name` and `accounts.last_name`, with `full_name` composed from
  them. `full_name` remains the authority for the PDS/SA and the signature match.
- Existing rows keep their current `full_name`; backfill first/last only where a
  safe split exists.

## Agreed direction — purchase entry presentation

- `BUY NOW` opens the purchase workflow in a central modal: mid-screen desktop,
  full-screen sheet on mobile. Same dialog system as the entry gate.
- `/marketplace/[slug]/invest` remains the deep-link fallback.
- Do not reuse `BuyFlowModal.tsx`; render `PurchaseJourney` inside the dialog.

## Cutover principle

**Go straight to the live website as soon as the gate and purchase surface are
ready. No intermediate deployments or temporary setups that later need edits.**

With the legacy site returning 500 and no traffic, one cutover is better than a
sequence of partial ones. The cutover event: mail records recreated in
Cloudflare (MX/SPF/DKIM/DMARC) → nameservers moved → `www`/apex pointed at the
V2 Vercel project → Access enabled. The V2 production deployment already exists;
at go-live its Stripe/Supabase secrets are swapped to live values in the same
event, not before.

## Legacy account recovery (proposed)

The legacy accounts live in the paused project `ejdenhlpvtldiljxawtd`
(evo-02-prod). There is no local backup, and `project_restore_after_expiry` is
disabled, so restore may be refused.

Proposed step, carried into the sprint plan only after this review closes:

- Prove restore capability, then restore evo-02-prod within a maintenance window
  (the test project may be paused for that window and restored afterwards).
- Export `auth.users`, `auth.identities` and `public.accounts`; store privately
  (0600, never in git); record counts and a hash manifest.
- Re-pause evo-02-prod and return the test project to active.
- If restore is refused or no slot can be freed: record the accounts as
  unrecoverable and proceed. No user migration is attempted in that case.

PII rule: emails and password hashes never enter git, chat or command output.

## Deferred — purchase-surface visual alignment

The purchase journey does not currently share the visual language of the home
page and marketplace that the founder has marked as the preferred look. The
cause is component composition, not tokens: `PurchaseJourney.tsx` carries its
own card shapes, stepper and display-type treatments, while `DESIGN.md` remains
the single style authority and the tokens are already central.

Decision: **defer the restyle** until the functional elements are in place
(entry gate, name step, KYC loop, purchase modal, trainer tab). Then run one
Impeccable pass across the purchase surface against `DESIGN.md` §7–§8, with
desktop and mobile screenshots and the design detector as the gate.

Rules until then:

- New work (entry-gate modal, name step) follows `DESIGN.md` from the start.
- Structural choices are made now (modal, six steps); only surface polish is
  deferred.
- Do not chase per-screenshot fixes; capture divergences here as they are found.

## Integration — Sprint 06, not Sprint 07

Sprint 07 already has three slices: A private engine and Access, B production
candidate and rollback, C public cutover and launch walk. This work is product
surface, not security cutover, so it does not belong inside that scope lock.

Create **Sprint 06 — Investor entry and purchase surface**, executed while
Sprint 07 Slice A is blocked on DNS:

- **Slice 0 — Legacy account recovery:** the evo-02-prod export above, with the
  restore refusal path recorded. No migration unless the export succeeds.
- **Slice A — Name model:** `first_name`/`last_name`, composed `full_name`,
  trigger relaxation (signup without name metadata), move
  `legal_name_confirmed_at` from signup to the step-2 confirm, backfill policy,
  tests.
- **Slice B — Entry gate modal:** `GET STARTED` opens sign-in/create-account,
  Google provider enabled (external credential step), email first/last, return
  path, tests.
- **Slice C — Name confirm (step 2) and the KYC mismatch loop** in the journey,
  on the existing route; tests.
- **Slice D — Purchase modal:** step 0 on the horse page, steps 1–5 in a central
  dialog (desktop) / full-screen sheet (mobile), `/invest` deep-link fallback,
  tests.
- **Slice E — Trainer public read** (Finding 3). May move to Sprint 08 if not
  launch-blocking.

Launch ordering: **Sprint 07 Slice C (public cutover and launch walk) waits for
Sprint 06 completion**, because the launch walk must traverse the new gate and
modal. Sprint 07 Slice A continues independently.

No-throwaway rule: nothing is built twice. The name step is built inside the
final journey shell, not on a temporary page; the purchase modal wraps the
existing `PurchaseJourney` instead of replacing it; the domain cutover is one
event, not a staged move.

Visual alignment — post-launch (updated 2026-12-03): the pass was withdrawn from
Sprint 06 (06F removed) so it does not hold the launch. Revisit after launch with
one Impeccable pass against `DESIGN.md` §7–§8, desktop and mobile screenshots, and
the design detector as the gate. Owner taste decides.

## Prerequisites / remaining questions

1. Google Cloud OAuth client: client ID/secret provider, and the authoritative
   redirect URIs (vercel.app now, `evolutionstables.nz` at go-live).
2. Migration path for existing `accounts` rows (first/last backfill policy).
3. Confirm the entry modal is the default from every `GET STARTED`, with a
   return path to the current page.

## Post-launch candidates — Cloudflare (2026-12-03)

Not in launch scope. A menu to pick from later, in rough value order:

1. **Turnstile** on the entry gate — invisible bot protection for sign-ups.
2. **WAF / rate limits** on `/auth`, checkout and webhook paths.
3. **Cloudflare Images** — resize and format horse photos at the edge.
4. **R2** — already in use; the natural home for Investor Packs and archives.
5. **Zero Trust** for any operator/internal tool, not just the engine.
6. **Tunnels** — demo the local engine or Supabase without opening ports.
7. **Workers** — edge proxies or redirects if Vercel rewrites become limiting.
8. **Stream** — video for Racing Weekly, if that workstream resumes.
9. **Logpush** — request-level logs to R2 for launch forensics.

Rule: adopt only when a real need appears; each one adds a dependency.

## Post-launch UX candidates — legacy purchase flow (2026-12-03)

Source: `/home/evo/audit/website/GAP-ANALYSIS.md` and
`GAP-ANALYSIS-SUMMARY.md`, an external audit dated 2026-12-03. Every claim was
checked against V2 source; two hold.

1. **Beat system.** Legacy paints each purchase stage before the network call
   (`MIN_BEAT_MS = 1400`, `holdBeat()` with a double rAF). V2 has none, so a stage
   change can read as a skipped step. The founder walk on 2026-09-14 recorded
   exactly that ("Step 4 looked skipped"). Legacy source:
   `engine/website/apps/web/src/components/horse/purchase-flow-modal.tsx`.
2. **Redirect grace timer.** Legacy returns the buyer to the consent gate if
   Stripe Checkout has not navigated after 8 seconds (`REDIRECT_GRACE_MS`). V2 has
   no fallback, so a stalled session leaves the buyer on a spinner. Same file.

Checked and rejected — do not re-open without new evidence:

- Checkout retry: `checkoutBusy` resets in `finally`
  (`website/src/components/purchase/PurchaseJourney.tsx:1203`), so Pay works again.
- Raw error codes: the engine already returns plain sentences
  (`engine/src/lib/purchase.ts:151`).
- MyStable missing: it exists (`website/src/app/mystable/page.tsx`, 212 lines).
- `localStorage` acceptance: `sessionStorage` is stake- and hash-keyed and survives
  the KYC redirect; persisting legal acceptance across visits is a legal decision.
- Collapsible page intro: covered by the deferred visual alignment above.

Rule: both land behind the post-launch visual pass. Neither is launch scope, and
neither justifies a new slice inside Sprint 07.
