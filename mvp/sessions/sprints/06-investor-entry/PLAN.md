# Sprint 06 — Investor entry and purchase surface

Plan version: 0.10 — Slice F (visual alignment) added; Slice B blocked on Google (2026-12-03)
Plan status: APPROVED — Slices 0–A audited PASS; Slice B is executed through the
code, email, recovery and build gates; Google enablement and the live walk remain
blocked.
Founder review: `../founder-review/README.md` (closed; decisions locked).

## One-sentence outcome

A visitor signs up with Google or email, confirms the name their ownership
documents are issued in, and completes the purchase workflow inside one modal —
before the domain is cut over.

## Position and order

- **LAUNCH-DOD step:** F. Security and cutover — product surface before the
  public launch walk.
- **Depends on:** Sprint 05 (complete).
- **Feeds:** Sprint 07 Slice B and Slice C.
- **Execution order:** **Sprint 06 (0–F) → activate Sprint 07 → 07-A → 07-B →
  07-C.** One active sprint at a time.
- The Owner may start the DNS/mail-record migration as an external action while
  this sprint runs; that is not sprint execution.

## External prerequisites (Owner)

1. Google Cloud OAuth client (web) + secret; redirect URIs for the current
   `vercel.app` host and `www.evolutionstables.nz`. As of 2026-12-03 the local
   provider reports Google disabled and no client values are available. This
   blocks provider enablement and the live Google walk, not local code gates.
2. Slice 0 maintenance window **approved for 2026-12-02** using active test
   project `bnxytinikttypaxixemw` as the temporary slot. Take a fresh dump and
   canary its pause/restore before touching `evo-02-prod`.
3. DNS migration to Cloudflare started (records first), needed later by 06.
## Scope lock

In: legacy-account export, name model, entry-gate modal, name confirmation, KYC
mismatch loop, purchase modal, trainer public read, final visual alignment
(Slice F).

Out: live Stripe keys, production cutover, Cloudflare Access itself (Sprint 07),
new purchase logic.

## Contract rules for every slice

- Entry: record `git rev-parse HEAD`, branch and clean-worktree status before
  editing. Baseline for this plan is branch `purchase-journey-visual`; the actual
  entry commit is recorded per run.
- Every gate is a command with an expected result, or a named artifact produced
  in this run.
- Every slice names its evidence files under `evidence/`.
- A manual or external step names who performs it, the acceptable evidence if it
  is blocked, and the fallback.
- One slice at a time; stop at the boundary.

## Slice 0 — Legacy account recovery (evo-02-prod)

- **Serves:** launch data continuity; answers whether legacy accounts exist.
- **Entry state:** Owner approved the 2026-12-02 maintenance window and the use of
  `bnxytinikttypaxixemw` as the temporary active slot. The account that owns
  `ejdenhlpvtldiljxawtd` is authenticated; the baseline branch and commit are
  recorded in `EXECUTION.md`.
- **Build:**
  1. Record the before state with `supabase projects list -o json`.
  2. Take a fresh full custom-format dump of `bnxytinikttypaxixemw` through the
     PostgreSQL 17 container. Require mode 0600, a SHA-256, and `pg_restore --list`
     entries for `auth.users`, `public.sales` and `public.checkout_sessions`.
  3. Canary `bnxytinikttypaxixemw`: pause, restore, and poll to
     `ACTIVE_HEALTHY`. If the canary fails, stop before touching `evo-02-prod`.
  4. Pause `bnxytinikttypaxixemw`; restore `evo-02-prod`; require
     `ACTIVE_HEALTHY`.
  5. Export `auth.users`, `auth.identities` and `public.profiles`. Use direct
     `pg_dump --data-only` when an existing DB credential is available. Because
     the Management API cannot reveal the legacy DB password and no password
     reset is authorised, the permitted fallback is a read-only
     `/v1/projects/ejdenhlpvtldiljxawtd/database/query` export of those three
     tables. The restored legacy schema was confirmed to use `public.profiles`
     rather than `public.accounts`. Pipe the response directly to GPG without
     printing rows. Store the
     encrypted export and key material under `~/.supabase/legacy-exports/`,
     mode 0600.
  6. Record only table counts and the encrypted export SHA-256 in a manifest.
  7. Re-pause `evo-02-prod`; restore `bnxytinikttypaxixemw` to
     `ACTIVE_HEALTHY`; record the after state.
  8. If `bnxytinikttypaxixemw` cannot be restored after the legacy restore,
     rebuild it from the fresh dump using the Sprint 05 staged restore runbook,
     update the environment ref if required, and record the deviation.
- **Pass condition:** a fresh test-project dump exists; the canary and final test
  restore reach `ACTIVE_HEALTHY`; the encrypted legacy export exists with
  verified counts; `evo-02-prod` returns to `INACTIVE`; and no credential or
  personal row appears in the repository or output.
- **Gates:**
  - `stat -c '%a %s' <fresh-bnx-dump>` → `600` and a positive byte count. Evidence:
    `evidence/slice-0-bnx-dump.txt`.
  - `docker run ... pg_restore --list <fresh-bnx-dump>` → contains `TABLE DATA auth
    users`, `TABLE DATA public sales`, `TABLE DATA public checkout_sessions`.
    Evidence: `evidence/slice-0-bnx-restore-list.txt`.
  - `supabase projects list -o json` → before/canary/legacy/after states recorded
    in `evidence/slice-0-projects.tsv`; final
    `evo-02-prod=INACTIVE`, `bnxytinikttypaxixemw=ACTIVE_HEALTHY`,
    `sjzhbssggonojtodcuzb=ACTIVE_HEALTHY`.
  - `evidence/slice-0-canary.log` → `PASS` with both canary states.
  - Read-only SQL count query → counts recorded in
    `evidence/slice-0-legacy-counts.tsv`.
  - `sha256sum <encrypted-export>` → recorded in
    `evidence/slice-0-export-hash.txt`; matches
    `evidence/slice-0-export-manifest.json`.
- **Evidence:** `evidence/slice-0-projects.tsv`,
  `slice-0-bnx-dump.txt`, `slice-0-bnx-restore-list.txt`,
  `slice-0-canary.log`, `slice-0-legacy-counts.tsv`,
  `slice-0-export-manifest.json`, `slice-0-export-hash.txt`, and, only when
  blocked, `slice-0-restore-refusal.json`. PII deletion is recorded in
  `slice-0-export-deletion.txt`.
- **Manual or external step:** Owner Evo authorised the short window and the
  `bnxytinikttypaxixemw` temporary slot. Stop before declaring the accounts
  unrecoverable if `evo-02-prod` restore is refused; that requires a new explicit
  Owner decision recorded in STATE Decisions.
- **PII lifecycle:** encrypted export, 0600, Owner-only access; retention 30 days
  or until the Owner decides migration; deletion recorded in evidence. Emails and
  password hashes never enter git, chat or command output.
- **Out of bounds:** no writes beyond the authorised `bnxytinikttypaxixemw`
  pause/restore and `evo-02-prod` restore/export/re-pause; no user migration into
  V2, DNS changes, credential reset, application code edit or credential in git.
- **Hands to next slice:** an exported set or a recorded Owner decision.
## Slice A — Name model

- **Serves:** first/last capture for the PDS/SA.
- **Entry state:** Slice 0 audit PASS in `REVIEW.md` Round 1; baseline branch
  `purchase-journey-visual` at
  `4e244bf946de4e13126c00ac1d2b3f326684a7be`.
- **Build:**
  1. Add migration `00036_account_names.sql` with non-null
     `accounts.first_name` and `accounts.last_name` defaulting to empty strings,
     and drop the `full_name` NOT NULL constraint.
  2. Backfill first/last only where the existing `full_name` splits into exactly
     two whitespace-separated tokens. Preserve every existing `full_name` byte.
  3. Redefine `handle_auth_user_created` to accept missing names. Prefer explicit
     `first_name`/`last_name`, then Google `given_name`/`family_name`. Compose
     `full_name` only when both name parts exist; accept an explicit legacy
     `full_name` unchanged. Never infer from email or the Google display `name`.
     Always leave `legal_name_confirmed_at` null at signup.
  4. Add `tests/name-model.test.ts` and `probe-00036.sql`; update the superseded
     00034 confirmation assertion and bump `EXPECTED_SCHEMA` to `00036`.
- **Pass condition:** email and Google accounts can exist with empty names, and
  `full_name` remains the document/signature authority.
- **Gates:**
  - `pnpm --dir website exec vitest run tests/name-model.test.ts` → all pass.
  - `supabase migration up --local` → schema reaches `00036`.
  - `just verify-db` → exit 0 (all probes, including the name-model probe).
  - DB probe: insert an `auth.users` row without `full_name`/`name` metadata →
    no trigger exception; account name fields are empty/null;
    `legal_name_confirmed_at` is null. Evidence: `evidence/slice-a-db-probes.log`.
  - `pnpm verify` → exit 0.
- **Evidence:** `evidence/slice-a-tests.log`, `slice-a-db-probes.log`,
  `slice-a-verify.log`.
- **Manual or external step:** none.
- **Out of bounds:** no change to sale snapshots or executed packs; no destructive
  rewrite of an existing non-empty `full_name`; no entry-gate UI or purchase-flow
  changes.
- **Hands to next slice:** the confirmed-name model.

## Slice B — Entry gate modal

- **Serves:** `GET STARTED` as the investor gate.
- **Entry state:** Slice A audit PASS in `REVIEW.md` Round 2 at `04bdcd1`; the
  clean audit reports 146 website tests. The Owner directed Slice B. Google OAuth
  values are not present, so the provider/walk portion is expected to block.
- **Build:**
  1. Add one shared entry-gate modal and open it from both desktop and mobile
     `GET STARTED` actions. Preserve the current internal path and query for the
     post-auth return. Use a centred card on desktop and full-screen sheet below
     `sm`; trap focus, close on Escape/overlay/button, restore focus and lock
     background scrolling.
  2. Provide sign-in and create-account modes. Sign-in includes email/password,
     Google, a forgot-password path and account-mode switches. Create-account
     includes Google, required first name and last name, email and password.
  3. Validate and trim first/last independently. Email signup sends only
     `first_name` and `last_name` metadata; the database trigger composes
     `full_name`. Never infer a legal name from email or Google display text and
     never mark the legal name confirmed at signup.
  4. Google signup is one click and returns to the origin. If Google omits one or
     both names, leave them empty for Slice C. The callback must not detour a
     normal entry signup through the standalone legal-name confirmation page.
  5. Enable the Google provider only when the Owner supplies client values and
     redirect URIs. Record the disabled provider response and stop the Google
     portion when they are absent.
- **Pass condition:** every `GET STARTED` opens the accessible entry-gate modal;
  a new user completes email signup and lands back where they started with
  exactly one account row. With provider values, Google signup does the same in
  one click.
- **Gates:**
  - `pnpm --dir website exec vitest run tests/entry-gate.test.ts tests/auth-entry.test.ts`
    → all pass.
  - Source/behavior gate: both `GET STARTED` actions open the same dialog; the
    dialog contains the required modes, names, Google action and forgot-password
    path; the Google callback returns to the origin without a signup-time name
    confirmation.
  - Local email signup walk → returns to the origin and creates exactly one
    `accounts` row with `first_name`, `last_name`, composed `full_name` and null
    `legal_name_confirmed_at`. Evidence:
    `evidence/slice-b-email-walk.log` and `evidence/slice-b-email-walk.png`.
  - `curl -sS "$WEBSITE_SUPABASE_URL/auth/v1/settings" -H "apikey: $WEBSITE_SUPABASE_ANON_KEY" > evidence/slice-b-auth-settings.json` and `jq -e '.external.google == true' evidence/slice-b-auth-settings.json` → exit 0.
  - Executor walks Google signup → returns to the origin page; one `accounts`
    row. Evidence: `evidence/slice-b-google-walk.log` and screenshot
    `evidence/slice-b-google-walk.png`.
  - `pnpm verify`, `git diff --check` and `check-sprint 06-investor-entry` → exit 0.
- **Evidence:** `evidence/slice-b-entry-gate.log`,
  `slice-b-auth-settings.json`, `slice-b-email-walk.log`,
  `slice-b-email-walk.png`, `slice-b-reset-walk.log`, `slice-b-mobile.png`,
  `slice-b-verify.log`; when the provider is available,
  `slice-b-google-walk.log` and `slice-b-google-walk.png`. The blocked provider
  record is `slice-b-google-blocked.json`.
- **Manual or external step:** Owner supplies the Google client ID/secret and
  redirect URIs outside the repository; Executor performs the walk. If the
  provider cannot be enabled, record the disabled response as
  `evidence/slice-b-google-blocked.json` and stop.
- **Out of bounds:** no purchase-flow or purchase-modal changes; no database
  migration; no legal-name confirmation redesign; no Google credential in git,
  chat or logs. Preserve the pre-existing Sprint 07 hunks in
  `purchase-flow.test.ts`; only its signup-contract assertions may change.
- **Hands to next slice:** a signed-in user with first/last possibly empty.

## Slice C — Name confirmation (step 2) and KYC loop

- **Serves:** one confirmed name across the PDS/SA, KYC result and payment path.
- **Entry state:** Slice B PASS; entry commit recorded.
- **Build:** confirm-or-edit card at the top of `verify`; Confirm disabled until
  both fields are non-empty; confirming sets the marker; unauthenticated users
  open `GET STARTED`; a KYC name mismatch returns to step 2 and requires re-sign
  before payment.
- **Pass condition:** no user can sign the PDS/SA without a confirmed name, and a
  mismatch cannot reach payment without re-signing.
- **Gates:**
  - `pnpm --dir website exec vitest run tests/name-confirm.test.ts` → all pass.
  - `pnpm --dir website exec vitest run tests/kyc-mismatch.test.ts` → all pass.
  - Server-side tests prove blank names and stale signatures cannot reach docs,
    identity or checkout. Evidence: `evidence/slice-c-server-gates.log`.
  - `pnpm verify` → exit 0.
- **Evidence:** `evidence/slice-c-name-confirm.log`, `slice-c-kyc-loop.log`,
  `slice-c-server-gates.log`, `slice-c-verify.log`.
- **Manual or external step:** Executor runs matching and mismatching Stripe
  Identity test-mode walks. A provider refusal is evidence; live KYC is never
  substituted.
- **Out of bounds:** no live identity, executed-pack mutation or payment-logic
  replacement; the existing secure journey remains the authority.
- **Hands to next slice:** the complete six-step journey on the route.

## Slice D — Purchase modal

- **Serves:** steps 1–5 as one desktop dialog / mobile full-screen sheet while
  preserving the `/invest` deep-link fallback.
- **Entry state:** Slice C PASS; entry commit recorded.
- **Build:** step 0 stays on the horse-page rail; `BUY NOW` opens
  `PurchaseJourney` in a central dialog (desktop) / full-screen sheet (mobile);
  `/invest` remains the deep-link fallback. The dialog traps focus, closes on
  Escape, restores trigger focus, makes the page inert, preserves history/deep
  links and returns safely from Stripe.
- **Pass condition:** a buyer completes steps 1–5 from the horse page without
  leaving the modal, on desktop and mobile.
- **Gates:**
  - `pnpm --dir website exec vitest run tests/purchase-modal.test.ts` → all pass.
  - Desktop and mobile screenshots: `evidence/slice-d-desktop.png`,
    `evidence/slice-d-mobile.png` (no horizontal overflow; sheet full-screen at
    390×844).
  - Keyboard/browser walk: focus trap, Escape, restore focus, Back/Forward,
    refresh/deep link and Stripe return. Evidence: `evidence/slice-d-modal-a11y.log`.
  - Full Stripe-test-mode walk → one sale created; record sale id in
    `evidence/slice-d-walk.log`.
  - `pnpm verify` → exit 0.
- **Evidence:** `evidence/slice-d-tests.log`, `slice-d-desktop.png`,
  `slice-d-mobile.png`, `slice-d-modal-a11y.log`, `slice-d-walk.log`,
  `slice-d-verify.log`.
- **Manual or external step:** Executor runs the Stripe-test-mode walk with no live
  keys. Blocked-path evidence is the provider response plus the failed step.
- **Out of bounds:** do not reuse `BuyFlowModal.tsx`; no purchase-logic changes or
  live payment state.
- **Hands to next slice:** launch-walk-ready surface.

## Slice E — Trainer public read

- **Serves:** expose the linked trainer profile through a public-safe projection.
- **Entry state:** Slice D PASS; entry commit recorded.
- **Build:** public-safe party read (display_name, company, location, bio,
  achievements, links) wired into `HorseDetailsTabs`.
- **Pass condition:** Mulan's Trainer tab shows Stephen Gray Racing, and
  `contact`/`other` are not exposed.
- **Gates:**
  - `pnpm --dir website exec vitest run tests/trainer-profile.test.ts` → all pass.
  - REST probe returns display_name/company/location for the trainer party and no
    contact fields. Evidence: `evidence/slice-e-party-read.json`.
  - Screenshot `evidence/slice-e-trainer.png`.
- **Evidence:** `evidence/slice-e-tests.log`, `slice-e-party-read.json`,
  `slice-e-trainer.png`.
- **Manual or external step:** none.
- **Out of bounds:** no exposure of `parties.contact` or `parties.other`; no write
  to party data.
- **Hands to next slice:** Sprint 06 close.

## Slice F — Visual alignment (purchase surface)

- **Serves:** the deferred purchase-surface restyle in
  `../founder-review/README.md`; one visual language across home, marketplace and
  the purchase surface.
- **Entry state:** Slice E PASS and audited; every functional element is in place
  (entry gate, name step, KYC loop, purchase modal, trainer tab); Sprint 07 is
  not active.
- **Build:** one visual pass across the purchase surface against `DESIGN.md`
  §7–§8 — card shapes, stepper, display type, spacing, colour and motion. Reuse
  the project tokens and existing primitives; presentation only. Do not chase
  per-screenshot fixes.
- **Pass condition:** the purchase surface reads as the same visual system as the
  home page and marketplace under `DESIGN.md` §7–§8, on desktop and mobile, with
  no change to purchase behaviour, routes or state machine.
- **Gates:**
  - `pnpm --dir website exec vitest run tests/purchase-flow.test.ts tests/purchase-modal.test.ts tests/entry-gate.test.ts`
    → all pass.
  - Desktop and mobile screenshots of the entry gate, step 2 and the purchase
    modal: `evidence/slice-f-purchase-desktop.png`,
    `evidence/slice-f-purchase-mobile.png`; no horizontal overflow at 390×844.
  - Design detector run against `DESIGN.md` §7–§8 → no unresolved findings.
    Evidence: `evidence/slice-f-design-detector.log`.
  - axe reports zero violations on the entry gate and the purchase modal.
    Evidence: `evidence/slice-f-axe.log`.
  - `pnpm verify`, `git diff --check` and `check-sprint 06-investor-entry` → exit
    0, 0 and PASS.
- **Evidence:** `evidence/slice-f-tests.log`, `slice-f-purchase-desktop.png`,
  `slice-f-purchase-mobile.png`, `slice-f-design-detector.log`, `slice-f-axe.log`,
  `slice-f-verify.log`.
- **Manual or external step:** Owner visually accepts the screenshots against
  `DESIGN.md` §7–§8; the screenshots plus the detector log are the evidence.
- **Out of bounds:** no purchase logic, route, state-machine, schema, API or copy
  changes beyond presentation; no new component library or design-system
  dependency; no live payment or production state.
- **Hands to next slice:** the final-look surface for the Sprint 07 launch walk.

## Cross-slice hard stops

- No credential or personal data in git, chat or command output.
- No writes to the launch pilot or evo-02-prod.
- A slice stops at its boundary; the KYC loop is the only in-slice return.
- No slice runs until `STATE.md` is `APPROVED` and the cast is signed at
  `EXECUTING`.
- The visual restyle runs only as Slice F, after E and before Sprint 07 Slice C;
  no per-screenshot fixes before then.

## Sprint close gate

Slices 0–F pass with evidence and independent audit where triggered;
`pnpm verify`, `git diff --check` and `check-sprint 06-investor-entry` pass;
`STATE.md` becomes COMPLETE. Sprint 07 may then be activated.
