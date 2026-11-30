# Sprint 02 — Sale and MyStable execution plan

Plan version: 5 (revised 2026-12-01 — Slice D scope owner-approved: website session auth, MyStable download gate, operator pack-delivery procedure)
Plan status: executing — Slices A–C audited complete; Slice D scope approved under v5

Parent: `../LAUNCH-DOD.md` (sprint map §2 + work plan E step 13) and `../../DOD.md`
(the one-sale trust floor: the walk, the four refusals, evidence-on-every-row).

## One-sentence outcome

The final sale schema and writer land BEFORE the sprint's only real payment, so
that one Stripe test-mode purchase produces exactly one recorded sale carrying
one executed Investor Pack — the same PDF bytes then evidenced into the buyer's
hand (manual send) and into MyStable, with durable delivery/follow-up records
and all four DOD refusals evidenced against that one sale.

## Entry facts (post Sprint 01, Round-5 audit)

- The purchase journey writes an open `checkout_sessions` row and lands the
  buyer on `/mystable?session_id={CHECKOUT_SESSION_ID}`.
- `mystable.ts` already renders a pending state until a sale exists
  (`PENDING_CHECKOUT_NOTICE`); no ownership language while pending.
- The engine webhook verifies the Stripe signature and `recordSaleAtomically`
  (probed green) guarantees one-sale-per-payment, replay-same-sale,
  append-only sales, draw-down, and close refusal while money is in flight.
- The zero-sale invariant is strict: the pilot's trust floor is ONE sale, so no
  slice in this sprint may create a sale that does not remain THE sale.

## Second DeepSeek review incorporated (v3 changes)

Round 2 (DeepSeek v4.1 flash, 2026-11-30) accepted five v2 fixes and returned
one blocking verdict: **the schema/writer must land before the sprint's only
real sale, which then stays unchanged through B–D.** Applied, plus the round's
other findings:

1. **Sole-sale lifecycle (HIGH):** no payment walk happens before the final
   schema + writer land. v3 order: A (pending read-model) → B (schema `00035`
   + atomic writer + probes, no payment) → C (THE real payment: webhook sale,
   replay, MyStable flip) → D (delivery + follow-ups) → E (refusals + ledger).
   Exactly one real payment across the whole sprint; every later slice walks
   THAT sale.
2. **Writer source of truth (HIGH):** the caller never supplies pack bytes or
   hashes. `record_sale_atomically` reads the bound checkout row's
   `executed_pack_pdf`/hash/contract id by checkout id, re-computes
   sha256(bytes) INSIDE the transaction, and refuses when it does not equal the
   row's stored hash — a tampered or missing pack can never become a sale.
3. **PDF timing (HIGH):** the contract id is allocated and rendered into the
   PDF BEFORE its hash freezes, and the pack is compiled after acceptance and
   before Stripe binding (inside the existing openCheckoutSession document
   pipeline).
4. **Delivery is a retryable outbox (HIGH):** `sale_followups` starts as an
   outbox: statuses `pending → sent` (`welcome_email`, `proof_of_address`),
   columns `requested_at`, `sent_at`, `resend_message_id`; the manual Investor
   Pack send records the delivery with the attachment's hash; replay of the
   webhook re-runs pending deliveries instead of duplicating them.
5. **Download route contract (MEDIUM):** the pack endpoint uses the signed-in
   user client under `sales_read_own`, returns 404 for anyone else's sale, never
   uses the service role, and keeps PDF bytes out of MyStable's metadata query
   (bytes only via the download route).
6. **Follow-up constraints (MEDIUM):** `unique(sale_id, kind)`, constrained
   statuses, explicit timestamps, RLS joined through the owning sale.
7. **Email workflow split (authority-aligned):** the automated
   `buyer_sale_written` email remains a plain sale confirmation (no attachment);
   the Investor Pack email is the MANUAL launch treatment per the LAUNCH-DOD
   parking lot — bytes generated automatically, attached manually, delivery
   recorded in `sale_followups` with the attachment hash. STATE.md wording
   follows this split.
8. **Fresh evidence gates:** D's attachment evidence is the saved `.eml` (or its
   attachment export) — `sha256sum` of that attachment equals the sale's
   `executed_pack_pdf_hash`, which equals the MyStable download hash. Prose or
   message-id-only claims remain insufficient.

## Scope

In:

- executed Investor Pack PDF compiled from the frozen, accepted documents with
  the contract id allocated and rendered before hashing; persisted with the
  checkout row before money moves;
- the one real Stripe test-mode payment writing exactly one `sales` row +
  contract id + executed pack pdf bytes/hash atomically;
- idempotent replay evidence from the real captured event against that one sale;
- the four refusal behaviours captured live + the four-field ledger agreement;
- MyStable serving the executed pack via an RLS-guarded download and clearing
  the pending notice once the sale exists;
- `sale_followups` outbox rows for the manual pack send and the automated
  confirmation, with delivery status transitions recorded.

Out:

- automated Investor Pack sending (launch treatment is manual send; automation
  is a parking-lot promotion);
- automated proof-of-address chasing; external/offsite archive tooling (Sprint 5);
- cloud deployment, origin pinning, secret rotation cutover (Sprint 3/6);
- multi-horse/multi-owner and richer holding views;
- any code path able to write a second sale or recompile documents at read time.

## Locked decisions

1. The engine is the only writer of sales; the website only reads. No slice may
   produce a second pilot sale.
2. Payment completion is Stripe test-mode only in the local pilot; no live keys.
3. The executed Investor Pack is compiled from the frozen, accepted markdown —
   never recompiled at read time — and becomes immutable with the sale.
4. The Investor Pack email is a MANUAL launch treatment (per LAUNCH-DOD parking
   lot) using the automatically generated bytes; the automated
   `buyer_sale_written` email is a plain confirmation only; the
   proof-of-address request is manual and durably recorded.
5. No MyStable content is served while the pending rule applies.
6. Webhook/listener secrets live only in gitignored env files; run artifacts
   never contain their values.

## Schema note (fix at source; migration BEFORE the sprint's only real sale)

Migration `00035_executed_pack.sql` (`EXPECTED_SCHEMA=00035`, probes ride the
same commit):

- `checkout_sessions`: `contract_id text`, `executed_pack_pdf bytea`,
  `executed_pack_pdf_hash text` — written at checkout-open (post-acceptance,
  pre-Stripe-bind);
- `sales`: `contract_id text not null unique`,
  `executed_pack_pdf_hash text not null` — populated only by
  `record_sale_atomically` from the bound checkout row;
- `public.sale_followups`: `id uuid pk`, `sale_id references sales`, `kind text`
  check in ('confirmation_email','investor_pack_delivery','proof_of_address'),
  `attachment_sha256 text` (pack/confirmation rows), `status text` check in
  ('pending','sent','failed','requested-pending-manual'), `requested_at
  timestamptz`, `sent_at timestamptz`, `resend_message_id text`, `operator
  text`, `evidence_path text`, `unique(sale_id, kind)`, RLS joined through the
  owning sale (owner select), service-role write;
- `record_sale_atomically`: params collapse to `p_checkout_id uuid`;
  inside the transaction it reads the bound checkout row (documents, acceptance,
  pdf bytes + hash + contract id), re-computes `digest(executed_pack_pdf,'sha256')`
  and refuses unless it equals the stored hash, then inserts the sale with the
  pack columns and seeds the follow-up rows — a sale without a frozen pack is
  unrepresentable.
- contract id pipeline (bound to `MODEL.md`'s durable-sale record): the engine
  allocates `ES-DSL-YYYY-NNNNNN` at checkout-open BEFORE the PDF renders
  (engine-side allocator retried on collision; the pilot's existing
  `ES-DSL-2026-900018` preview id uses the same format), prints it in both
  documents, and freezes its hash with the pdf. The local pilot stores the
  bytes in the DB column; immutable object storage + object key is Sprint 5's
  promotion (LAUNCH-DOD step 14) — the DB copy is the pilot's frozen source
  until then, noted in the migration comment.

## State machine

```text
checkout open (contract id allocated and rendered; pdf compiled; hash frozen)
  └─ payment completes
       └─ webhook (verified signature, real captured event)
            ├─ record_sale_atomically: sale + contract_id + pack bytes/hash
            │   (sha256 re-verified in-transaction) + followup outbox rows
            ├─ webhook replay (same captured event) → same sale; outbox re-run
            ├─ investor: manual pack email (bytes from the DB export) →
            │   sale_followups transition pending → sent + resend_message_id
            │   + attachment sha256 == executed_pack_pdf_hash
            └─ MyStable: pending → holding; download sha256 == same hash
```

## Vertical slices

### A. MyStable pending read-model (return path, no post-sale claims)

Contract:

- **Serves:** DOD walk row 5 (pending before webhook) + LAUNCH-DOD step 13
  precondition; accepted WITHOUT post-webhook claims.
- **Entry state:** Sprint 01 approved; one open checkout row available.
- **Build:** website-only. MyStable shows the pending notice, the reserved
  stake with no ownership language, and a check-status control that only
  re-reads `resolveMyStableView`.
- **Pass condition:** with no sale, MyStable shows pending and never pack bytes
  or hashes; no post-webhook claims accepted in this slice.
- **Gates:** `pnpm -C website test` (exit 0), `pnpm -C website build` (exit 0),
  `pnpm verify` (exit 0), `evidence/slice-a-mystable-pending.log` (URLs +
  screenshot) recorded against a commit SHA.
- **Out of bounds:** engine writes; post-webhook holding rendering; pack serving.
- **Hands to next slice:** pending surface honest; state hook ready for D.

### B. Final schema + atomic writer (no payment)

Contract:

- **Serves:** LAUNCH-DOD step 13's precondition (sale carries the frozen pack)
  + "fix schema and data at the source".
- **Entry state:** Slice A accepted; no real payment has happened yet (the
  sole-sale guarantee).
- **Build:** engine + SQL only — migration `00035` (schema above),
  `record_sale_atomically` re-parameters (bytes from the bound checkout row,
  in-transaction sha256 recompute + compare, refusal on mismatch), the SQL sale
  writer path in `purchaseStoreSupabase`, probes for: mismatch refused, refusal
  without a pack, replay refusal, close-with-money refusal, `contract_id`
  nullability/uniqueness, `sale_followups` kind/status/unique constraints, RLS
  cross-owner denial, and the outbox pending→sent transition; website
  `mystable.ts` SELECT gains the new columns (pdf bytes EXCLUDED from every
  metadata query).
- **Pass condition:** `just verify-db` green at schema 00035 with the new
  probes; sale count still 0; no payment walk in this slice.
- **Gates:** the migration file + probe files + the verify-db run; SQL exports
  in `evidence/slice-b-schema.log`; `pnpm verify`.
- **Out of bounds:** real payments; email/MyStable delivery work.
- **Hands to next slice:** the sale writer can accept exactly one real payment.

### C. The one real payment (webhook sale + replay + MyStable flip)

Contract:

- **Serves:** DOD walk rows 3–4 + refusal 2; LAUNCH-DOD sprint-2 exit.
- **Entry state:** Slice B accepted; stripe listen forwarding to the engine
  webhook with the ephemeral local `STRIPE_WEBHOOK_SECRET` only in the
  gitignored `engine/.env.local` (presence + `git check-ignore` evidence,
  never the value).
- **Build:** engine/ops only — drive the hosted checkout once with test card
  data; capture the live event; MyStable pending → holding on return.
- **Pass condition:** exactly ONE hosted checkout completion; one sale row with
  `contract_id`, pack bytes whose sha256 equals `executed_pack_pdf_hash` and
  equals the checkout row's pre-payment hash; stake drawn down; replay (below)
  writes nothing new. MyStable's holding flip is OBSERVED here but accepts in
  slice D (no slice depends on a later slice's deliverable). No second Stripe
  completion is authorised anywhere; the oversell refusal is evidenced in
  slice E by a pre-payment engine probe (a checkout attempt beyond the
  remaining stake refused before any Stripe call).
- **Replay gate (concrete):** archive the event payload + `Stripe-Signature`
  header exactly as delivered; replay with
  `curl -X POST localhost:3001/api/stripe/webhook -H "Stripe-Signature: …" --data-binary @event.json`
  within the 300 s tolerance; record: same event id, HTTP 200,
  `"idempotentReplay": true`, `select count(*) from public.sales` = 1.
- **Gates:** `evidence/slice-c-sale-walk.log` (stripe listen delivery log,
  webhook HTTP responses, sale-row SQL export, replay capture + curl run);
  `pnpm verify`.
- **Out of bounds:** website code; a second real payment accepted as a sale.
- **Hands to next slice:** THE one sale exists, unchanged through D–E.

### D. Delivery outbox: manual pack email + MyStable download + follow-ups + website session auth

Contract:

- **Serves:** DOD walk rows 5–6 + LAUNCH-DOD step 13 (manual send treatment), plus the
  Slice C website-auth follow-up (owner-approved 2026-12-01) because D's MyStable evidence
  must be the real signed-in user surface, not a cookie shim.
- **Entry state:** Slice C accepted — sale `ES-DSL-2026-900020` exists with the executed pack;
  `sale_followups` already holds `confirmation_email=sent`, `investor_pack_delivery=pending`,
  `proof_of_address=requested-pending-manual`; `sales_read_own` and
  `sale_followups_read_own` policies exist. Known defects this slice must remove: website
  reads a legacy `evo_access_token` cookie nothing writes, and the horse-page BuyFlowModal
  calls the engine directly (CORS).
- **Build — engine/ops:** the outbox seeding and replay re-run are already in place (Slice B);
  verify them without auto-sending the pack. Add one guarded operator procedure
  (`engine/scripts/record-pack-delivery.ts` or an equivalently audited command) that:
  1. takes the contract id, the saved `.eml` path (or an explicit attachment path plus the
     `.eml` evidence path) and the operator name;
  2. exports `sales.executed_pack_pdf`, computes its SHA-256, and refuses unless it equals
     `executed_pack_pdf_hash`;
  3. extracts/hashes the email attachment and refuses unless it equals the same hash;
  4. updates only the `investor_pack_delivery` row — `status=sent`,
     `attachment_sha256`, `operator`, `evidence_path`, `sent_at` — and refuses an unknown
     contract, wrong kind/status, or any attempt to mutate the sale or its bytes;
  5. prints the exact hash/row SQL evidence for `evidence/slice-d-delivery.log`.
  No service role moves into the website.
- **Build — website:**
  - **Session auth at source.** `marketplace/[slug]` and `mystable` resolve the user with
    `createSupabaseServerClient().auth.getUser()` + `readAccountProfile`; remove every
    `AUTH_TOKEN_COOKIE`/`evo_access_token` read. No bare access-token cookie.
  - **One buying surface.** Remove the horse-page BuyFlowModal as a purchase control (the horse
    page links to `/marketplace/[slug]/invest`), or proxy all of its calls through the
    same-origin `/api/purchase/*` routes. `/invest` stays the only buying surface; no browser
    call to `WEBSITE_ENGINE_URL` for purchase.
  - **MyStable holding view** adds contract id, executed-pack SHA-256, the three follow-up
    statuses (confirmation sent + resend id present, pack delivery sent + operator/evidence
    path, proof of address requested-pending-manual) and the pack download link.
  - **Pack route** `/api/mystable/pack?session_id=…`: resolves the user from the Supabase SSR
    session, selects the sale by `stripe_session_id` and `user_id` under `sales_read_own`,
    returns 404 for a non-owner or unknown session, and streams `sales.executed_pack_pdf` as
    `application/pdf` with an attachment filename, `Cache-Control: no-store` and
    `X-PDF-SHA256`. Service role is never used and never reaches the browser.
- **Pass condition:** a real signed-in browser (no cookie shims, no pre-seeded token) opens the
  MyStable holding view, sees contract id, stake, amount, executed hash, PDS/SA hashes and
  follow-up statuses, and downloads the pack. The DB-exported bytes, the manual email's saved
  attachment and the MyStable download all hash to `executed_pack_pdf_hash`. A non-owner
  download returns 404. `sale_followups` shows `confirmation_email=sent` with a resend id,
  `investor_pack_delivery=sent` with `attachment_sha256` + operator + evidence path, and
  `proof_of_address=requested-pending-manual`. `rg` proves no `evo_access_token` reads and no
  direct browser purchase call remain.
- **Gates:** `pnpm verify` (exit 0), `pnpm -C website test` (exit 0), `pnpm -C website build`
  (exit 0). Hash the DB bytes correctly:

  ```
  psql "$DB_URL" -Atc "select encode(executed_pack_pdf,'hex') from public.sales where contract_id='ES-DSL-2026-900020'" \
    | xxd -r -p | sha256sum
  ```

  (a `\copy` of `bytea` writes hex text, not PDF bytes, and would fail the hash comparison).
  Sign in through the real login UI, save the session cookie jar, then
  `curl -b jar "$WEBSITE/api/mystable/pack?session_id=…" | sha256sum`; a second jar for a
  different account must return 404. Hash the `.eml` attachment and record the follow-up SQL
  export. `evidence/slice-d-delivery.log` records every hash with its producing command.
- **Out of bounds:** automated chase; changing sale bytes or any `sales` row; a second payment
  or sale; service role in the website/browser; faking MyStable with a cookie shim instead of
  the real login session.
- **Hands to next slice:** buyer-side DOD rows provable against the one sale; website session
  auth is real (Sprint 3 starts from a clean auth surface, not a carry-over defect).

### E. Refusal matrix + ledger agreement (trust floor close-out)

Contract:

- **Serves:** DOD walk row 7 + refusals 1–4.
- **Entry state:** Slices A–D accepted (one sale, unchanged).
- **Build:** live DB evidence: oversell refused; the replay refusal from slice
  C's captured event; `update/delete/truncate` on THE sale refused;
  close-with-money refused; the operator ledger row comparing sold, remaining,
  revenue, and `term_end` with the sale snapshot.
- **Pass condition:** four refusal outputs + the four-field ledger agreement,
  recorded against the walk commit.
- **Gates:** `evidence/slice-e-refusals.log` (each psql command + output),
  `just verify-db`, `pnpm verify`.
- **Hands to next slice:** LAUNCH-DOD sprint-2 exit complete; handoff to
  Sprint 3 (whose first act restores the engine env to the cloud pilot).

## Test plan

Website (existing + new): pending read-model; holding render fields; pack
download route (RLS-guarded, byte-exact, 404 cross-user); follow-up statuses.

Live walk (Stripe test mode): one payment → one sale carrying the executed pack;
replay → same sale + outbox re-run; MyStable pending → holding; attachment hash
equality (DB export == email attachment == download); ledger four-field
agreement; refusal matrix captured.

## Dependencies / risks

- `stripe listen` requires the local Stripe CLI profile; the ephemeral
  `whsec_…` lives only in the gitignored engine env; rotate after the run.
- One real test payment creates REAL local pilot data; the engine env stays on
  the local stack until Sprint 3 restores the cloud pilot.
- The schema bump rides one commit with the writer change (verify-db enforces
  the version); the payment walk waits for it.

## Audit-response appendix

Round 1 (DeepSeek v4.1 flash): NEEDS REVISION — 3 HIGH/4 MEDIUM/1 LOW, all
mapped into v2. Round 2: five v2 fixes confirmed ADDRESSED; blocking finding
(sole-sale lifecycle) plus PDF timing, writer source of truth, delivery outbox,
download route contract, follow-up constraints, LAUNCH-DOD email split — all
mapped into v3 above. Round 2 verdict text: "make the final pack schema/writer
land before the sole real sale, then carry that one sale unchanged through B–D"
— v3 reorders precisely that way.

Round 3 (DeepSeek v4.1 flash, 2026-11-30): PDF slice, A-split, replay gate,
ledger term_end, download contract, and the email split confirmed RESOLVED
(6/8 round-2 items). Remaining findings, incorporated into v4:

1. `sale_followups` gains `kind='investor_pack_delivery'` with
   `attachment_sha256` — slice D's gates cannot pass without it.
2. Two retry entrypoints defined: (a) the webhook replay re-runs PENDING
   outbox rows with the idempotent sale return; (b) the manual Investor Pack
   re-send is an operator re-run of the manual procedure updating the same
   row (uniqueness keeps it one row).
3. Slice C no longer gates on the MyStable holding flip — C proves the
   sale/pack bytes/replay; the holding render is accepted in slice D.
4. Contract id pipeline bound to MODEL.md: `ES-DSL-YYYY-NNNNNN`, allocated by
   the engine at checkout-open before rendering, collision-retried; printed in
   the PDF; `sales.contract_id` becomes not null unique.
5. Payment lifecycle: exactly ONE hosted checkout completion in slice C; the
   oversell refusal is evidenced in slice E by a pre-payment engine probe
   (checkout attempt beyond remaining stake refused before any Stripe call),
   never by a second Stripe completion.
6. Probe coverage extended: contract-id nullability/uniqueness, follow-up
   kind/status/unique constraints, RLS cross-owner denial, outbox transition.
7. Slice D gates name executable commands + byte artifacts.