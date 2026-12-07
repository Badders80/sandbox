# Findings — documents vs live reality

Date: 2026-12-08. Baseline: `sandbox` `main` `55d639b`.

Method: read each authority document, then tested its state claims against live
evidence — `https://www.evolutionstables.nz` (HTTP 200), Fly `v31`
(`/api/health` → `{"ok":true,"service":"engine","environment":"production"}`),
prod Supabase `sjzhbssggonojtodcuzb`, the delivered `.eml`, GitHub run
`47921134443`, and both repository heads (`72b5f58`, `55d639b`).

## Verdict

The authority chain is substantially true. The drift is in status text, not in
law. One substantive gap remains: the trust floor is proven by the founder, not
by a stranger.

## CONTINUE.md — keep; one pointer stale

True as written: schema `00040`; one sale `ES-DSL-2026-900020` (`0.10%`,
`$33`); listing `4.90%` remaining at `0.10` min/step; Fly `v31`; expire cron
green; two accounts, both founder addresses; `confirmation_email` and
`investor_pack_delivery` `sent`; `proof_of_address`
`requested-pending-manual`.

- Stale: "Next resume point: `09-purchase-flow-completion/STATE.md`" while
  Active sprint is None.
- Still true: every item in the polish list. Verified in source — the MyStable
  CTA still uses `bg-gold` (`mystable/page.tsx:74`), the entry gate still opens
  on `signin` (`EntryGateModal.tsx:53`), Step 1 captions and the Step 2 raw
  `|` rendering are unchanged.
- Accurate: "manually email packs for `900021+`". The sale path emails the
  buyer confirmation with a MyStable link only; there is no archive call in
  `purchase.ts`/`purchaseStore.ts`, and `investor_pack_delivery` is marked by
  `scripts/record-pack-delivery.ts`.

## LAUNCH-DOD.md — keep; two stale rows

- Phase F row is current (`c9d5fc1`, `v31`, 2026-12-08).
- Sprint 7 row contradicts it: still `v30` and `4c4537b`. Stale.
- Parking-lot row "Automated Investor Pack email — send manually from Google
  Workspace" is superseded: buyer confirmation and founder sale emails now send
  from Fly `v31` via Resend. Only the pack attachment and delivery record stay
  manual.
- Next action 1 ("DoD COMPLETE") matches reality; item 2 is accurate.

## DOD.md — keep, no change needed

Acts 1–7 and the four refusals still describe the live path. Act 6 is evidenced
for `900020`: the delivered `.eml` carries one `application/pdf` attachment
(`ES-DSL-2026-900020-Investor-Pack.pdf`) and the body carries the PDS, SA and
pack SHA-256 values.

The unproven clause is `README.md`'s "a person who is not the founder": the only
sale is the founder's second Google account. Promotion produces that evidence;
it is not a document defect.

## SCOPE.md — keep; decisions table stale

- `Status: first pass` no longer describes a launched product.
- "Open decisions" 2, 3 and 4 are resolved in the build: Stripe Identity is
  mandatory in the journey; the sale is through the public site; the archive
  was manual and completed for `900020`. They should be marked resolved, not
  left open.

## MODEL.md — keep as commercial law; one divergence

Live listing matches the model: `subscription_float`, `5.00` listed, `0.10`
minimum and step, `4.90` remaining, expiry `2027-06-30`.

Divergence: the monthly-model section says monthly and upfront are both
"required for the first-sale critical path". Only `subscription_float` has been
exercised, and Step 1 copy is hardcoded to it. Either re-affirm upfront as a
launch requirement or record that the pilot launched subscription-only. Owner
decision; no code change implied.

The KYC caveat (Stripe Identity's document-only flow has not been verified
against every proof-of-address obligation) remains accurate and is reflected by
`proof_of_address = requested-pending-manual`.

## founder-review/README.md — closed; residual list is smaller than it looks

- Closed 2026-12-02, applied to Sprint 06.
- Still open **by founder decision**: the visual alignment pass (§7–§8). Deferred.
- Post-launch UX candidates are both resolved in Sprint 09: the artificial beat
  hold is retired and `REDIRECT_GRACE_MS=8000` shipped.
- Cloudflare menu untouched, post-launch by design.
- Legacy account recovery done: 6 users / 7 identities exported to the private
  vault.

## sessions/sprints/README.md — index stale

The index lists 00–07 only. 08, 09, founder-review and system-review are
missing. Minor, but it is the map of the record.

## Quick wins vs the visual pass

- Trivial, one line each: MyStable CTA token (`bg-gold`) and the entry gate's
  default tab. Both are cosmetics already on the polish list.
- Not trivial: Step 2 markdown tables need a renderer; Step 5 mobile wrapping
  needs layout work. Leave both to the deferred visual pass.

## The one substantive gap

No stranger has bought. Everything else is operated, automated or recorded.
