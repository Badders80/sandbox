# Sprint 08 — Evidence (Legacy Beats)

## Status: SLICES D, E, F COMPLETE — G pending (2026-12-05)

## Evidence log

| Slice | Step | What | Path | Hash |
|-------|------|------|------|------|
| A | Step 0 | Rail desktop | evidence/08A-rail-desktop.png | — |
| A | Step 0 | Rail mobile | evidence/08A-rail-mobile.png | — |
| A | Step 0 | Modal open beat | evidence/08A-modal-open.gif | — |
| A | Step 0 | Verify log | evidence/08A-verify.txt | — |
| B | Step 2 | Terms desktop | evidence/08B-terms-desktop.png | — |
| B | Step 2 | Terms mobile | evidence/08B-terms-mobile.png | — |
| B | Step 2 | Stepper live | evidence/08B-stepper-live.gif | — |
| B | Step 2 | Beat entry | evidence/08B-beat-entry.gif | — |
| B | Step 2 | Verify log | evidence/08B-verify.txt | — |
| C | Step 3 | Asset story | evidence/08C-asset-story.png | — |
| C | Step 3 | PDS signing | evidence/08C-pds-signing.png | — |
| C | Step 3 | SA declarations | evidence/08C-sa-declarations.png | — |
| C | Step 3 | Auth redirect | evidence/08C-auth-redirect.png | — |
| C | Step 3 | Beat entry | evidence/08C-beat-entry.gif | — |
| C | Step 3 | Verify log | evidence/08C-verify.txt | — |
| D | Step 4 | KYC landing | evidence/08D-kyc-landing.png | — |
| D | Step 4 | KYC QR | evidence/08D-kyc-qr.png | — |
| D | Step 4 | KYC returning | evidence/08D-kyc-returning.png | — |
| D | Step 4 | KYC failed | evidence/08D-kyc-failed.png | — |
| D | Step 4 | Beat entry | evidence/08D-beat-entry.gif | — |
| D | Step 4 | Verify log | evidence/08D-verify.txt | — |
| E | Step 5 | Checkout gate | evidence/08E-checkout-gate.png | — |
| E | Step 5 | Checkout declined | evidence/08E-checkout-declined.png | — |
| E | Step 5 | Beat entry | evidence/08E-beat-entry.gif | — |
| E | Step 5 | Redirect grace | evidence/08E-redirect-grace.gif | — |
| E | Step 5 | Verify log | evidence/08E-verify.txt | — |
| F | Step 6 | Confirmation | evidence/08F-confirmation.png | — |
| F | Step 6 | Confirmation pending | evidence/08F-confirmation-pending.png | — |
| F | Step 6 | Beat entry | evidence/08F-beat-entry.gif | — |
| F | Step 6 | Verify log | evidence/08F-verify.txt | — |
| G | Live Walk | Sale export | evidence/08G-sale-export.json | — |
| G | Live Walk | Ledger | evidence/08G-ledger.tsv | — |
| G | Live Walk | Executed pack | evidence/08G-executed-pack.pdf | — |
| G | Live Walk | Pack SHA-256 | evidence/08G-pack-sha256.txt | — |
| G | Live Walk | Recovery log | evidence/08G-recovery-log.txt | — |
| G | Live Walk | Rollback log | evidence/08G-rollback-log.txt | — |
| G | Live Walk | Verify log | evidence/08G-verify.txt | — |

## Baseline lock — 2026-12-06

**Implementation baseline commit:** `3838edfa9794d727ca6104c7d6fc32fc30dc2460`
**Branch:** `purchase-journey-visual`
**Pre-baseline HEAD:** `35e1f98dab6f449ccc2d48205c6d8da2391c6c32`
**Post-baseline branch:** ahead 11, behind 0
**Record commit:** this record commit; final SHA reported in the handoff

### `pnpm verify`

Command: `pnpm verify` from `/home/evo/evolution/engine_v2/website`
Exit code: `1`

```text
$ pnpm run typecheck && pnpm run lint && pnpm run test && pnpm run build
$ pnpm --recursive --if-present run typecheck
Scope: 2 of 3 workspace projects
engine typecheck$ next typegen && tsc --noEmit
website typecheck$ next typegen && tsc --noEmit
website typecheck: Generating route types...
engine typecheck: Generating route types...
engine typecheck: ✓ Route types generated successfully
website typecheck: ✓ Route types generated successfully
website typecheck: src/components/purchase/PurchaseJourney.tsx(246,3): error TS2322: Type '"verify"' is not assignable to type '"terms" | "accept" | "kyc" | "pay" | "confirm" | "return"'.
website typecheck: src/components/purchase/PurchaseJourney.tsx(1330,13): error TS2345: Argument of type '"verify"' is not assignable to parameter of type 'SetStateAction<PurchasePreviewState>'.
website typecheck: src/components/purchase/PurchaseJourney.tsx(1414,9): error TS2367: This comparison appears to be unintentional because the types 'PurchasePreviewState' and '"verify"' have no overlap.
website typecheck: src/components/purchase/PurchaseJourney.tsx(1493,9): error TS2322: Type '{ horseName: string; slug: string; listedStake: number; remainingStake: number; minimumStake: number; maximumStake?: number | undefined; step: number; investorSplit: number; campaignEnd: string; retailPerPercentMonth?: number | undefined; } | { ...; } | null' is not assignable to type '(Omit<{ horseName: string; slug: string; listedStake: number; remainingStake: number; minimumStake: number; maximumStake?: number | undefined; step: number; investorSplit: number; campaignEnd: string; retailPerPercentMonth?: number | undefined; }, "retailPerPercentMonth"> & { ...; }) | null'.
website typecheck:   Type '{ listedStake: number; remainingStake: number; minimumStake: number; step: number; investorSplit: number; campaignEnd: string; }' is not assignable to type 'Omit<{ horseName: string; slug: string; listedStake: number; remainingStake: number; minimumStake: number; maximumStake?: number | undefined; step: number; investorSplit: number; campaignEnd: string; retailPerPercentMonth?: number | undefined; }, "retailPerPercentMonth"> & { ...; }'.
website typecheck:     Type '{ listedStake: number; remainingStake: number; minimumStake: number; step: number; investorSplit: number; campaignEnd: string; }' is missing the following properties from type 'Omit<{ horseName: string; slug: string; listedStake: number; remainingStake: number; minimumStake: number; maximumStake?: number | undefined; step: number; investorSplit: number; campaignEnd: string; retailPerPercentMonth?: number | undefined; }, "retailPerPercentMonth">': horseName, slug
website typecheck: src/components/purchase/PurchaseJourney.tsx(1554,9): error TS2367: This comparison appears to be unintentional because the types '"accept" | "kyc" | "pay" | "confirm" | "return"' and '"verify"' have no overlap.
website typecheck: src/components/purchase/PurchaseJourney.tsx(1851,14): error TS2367: This comparison appears to be unintentional because the types '"terms" | "accept" | "kyc" | "pay" | "confirm" | "return"' and '"verify"' have no overlap.
website typecheck: src/components/purchase/PurchaseJourney.tsx(2235,14): error TS2367: This comparison appears to be unintentional because the types '"terms" | "accept" | "kyc" | "pay" | "confirm" | "return"' and '"verify"' have no overlap.
website typecheck: Failed
/home/evo/evolution/engine_v2/website/website:
[ERR_PNPM_RECURSIVE_RUN_FIRST_FAIL] website@0.0.0 typecheck: `next typegen && tsc --noEmit`
Exit status 1
[ELIFECYCLE] Command failed with exit code 1.
[ELIFECYCLE] Command failed with exit code 1.
```

### `just verify-db`

Command: `just verify-db` from `/home/evo/evolution/engine_v2/website`
Exit code: `0`

```text
bash scripts/verify-db.sh
== verify-db target: 127.0.0.1:54422 (credentials not printed) ==
== probes ==
 pg_advisory_lock 
------------------
 
(1 row)

 release_checkout_stake 
------------------------
                      1
(1 row)

 expire_checkout_stakes 
------------------------
                      1
(1 row)

 release_checkout_stake 
------------------------
                      1
(1 row)

     outcome      | sale |                                                             reason                                                              
------------------+------+---------------------------------------------------------------------------------------------------------------------------------
 paid_unfulfilled |      | checkout a7d36db7-6735-4372-9d0c-45e6948ad194 is released: its stake was returned before the money arrived; no sale was written
(1 row)

 n  |                                  check_name                                  | result |                                                             detail                                                              
----+------------------------------------------------------------------------------+--------+---------------------------------------------------------------------------------------------------------------------------------
  1 | fixture: the retail rate is 76 and no listing stores a start                 | PASS   | retail_monthly_per_percent is generated from wholesale 70
  2 | A1 reserve takes the stake out of the listing                                | PASS   | listed 10, stake 5, remaining 5
  3 | A1 record_sale writes the sale                                               | PASS   | sale_written
  4 | U21 sale-time start is the first of the executed month                       | PASS   | 2026-11-01
  5 | U21 remaining months are inclusive to the expiry                             | PASS   | 8
  6 | U21 a float listing with more than five months charges subscription_float    | PASS   | subscription_float
  7 | 00035 the sale carries the contract id and the exact pack bytes              | PASS   | contract_id + pdf bytes + hash copied from the checkout row
  8 | 00035 the delivery outbox seeds the three follow-up rows                     | PASS   | confirmation pending, pack pending with hash, proof-of-address manual
  9 | U18 the snapshot copies every executed term                                  | PASS   | rates, split, stake shape, end, style, schedule, parties
 10 | H6 the hold is claimed and the checkout completed                            | PASS   | stake_returned_at stays null: the stake is in the sale
 11 | 00035 the replay does not duplicate the outbox rows                          | PASS   | unique(sale_id, kind) guards the rows
 12 | H6 a replayed webhook returns the same sale and writes no second row         | PASS   | idempotent by stripe_session_id
 13 | 00035 the replay does not duplicate the outbox rows                          | PASS   | unique(sale_id, kind) guards the rows
 14 | U20 identity: listed = sold + open holds + held paid_unfulfilled + remaining | PASS   | A: 10 = 5 sold + 0 open + 0 held + 5 remaining
 15 | U20 release records stake_returned_at and returns the stake                  | PASS   | released, returned, remaining 5
 16 | H6 a released hold writes no sale and marks paid_unfulfilled                 | PASS   | checkout 587355b6-39ca-4e4f-bcb8-fa872b32880d is released: its stake was returned before the money arrived; no sale was written
 17 | U20 a paid_unfulfilled whose stake was returned contributes no capacity      | PASS   | A: 10 = 5 sold + 0 open + 0 held + 5 remaining
 18 | H6 a non-NZD charge writes no sale and holds the stake                       | PASS   | checkout 240810a1-a5a6-498c-a70d-66f888b2d55f was charged in usd, not nzd; no sale was written
 19 | U20 a held paid_unfulfilled contributes capacity                             | PASS   | A: 10 = 5 sold + 0 open + 5 held + 0 remaining
 20 | H6 an amount that disagrees with the bound quote writes no sale              | PASS   | checkout da2191b5-09d6-4494-b108-8ef741d5d66b: Stripe reports 1 cents but the bound quote is 114000 cents; no sale was written
 21 | U21 three remaining months force upfront on a float listing                  | PASS   | model upfront, 3 months, $1140.00
 22 | U19 close is refused while an open hold exists                               | PASS   | dsl 55555555-5555-4555-8555-555555555553 cannot be closed: 1 held and 0 returned unresolved checkout(s) exist
 23 | U20 expiry records stake_returned_at and returns the stake                   | PASS   | expired, returned, remaining 10
 24 | U19 close succeeds once no open or paid_unfulfilled checkout remains         | PASS   | status completed, closed_at/reason/by set
 25 | U19 a second close is refused                                                | PASS   | dsl 55555555-5555-4555-8555-555555555553 is already closed
 26 | U19 close is refused while a held paid_unfulfilled exists                    | PASS   | dsl 55555555-5555-4555-8555-555555555551 cannot be closed: 1 held and 1 returned unresolved checkout(s) exist
 27 | U19 close is refused while a returned paid_unfulfilled exists                | PASS   | dsl 55555555-5555-4555-8555-555555555554 cannot be closed: 0 held and 1 returned unresolved checkout(s) exist
 28 | H6 UPDATE on sales is refused                                                | PASS   | sales is append-only: UPDATE is refused
 29 | H6 DELETE on sales is refused                                                | PASS   | sales is append-only: DELETE is refused
 30 | H6 TRUNCATE on sales is refused                                              | PASS   | sales is append-only: TRUNCATE is refused
 31 | H6 UPDATE, DELETE and TRUNCATE are revoked from every API role               | PASS   | none granted
(31 rows)

 failures 
----------
        0
(1 row)

                                                                                                                                                                                                                                                                                     resolve_paid_unfulfilled                                                                                                                                                                                                                                                                                     
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
 (a6666666-6666-4666-8666-666666666666,cs_probe_resolve,a5555555-5555-4555-8555-555555555555,a4444444-4444-4444-8444-444444444444,"Probe Buyer",probe-resolve@example.co.nz,"Probe Resolve Horse",5.00,1900.00,2026-11-15,"# PDS","# SA",aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa,bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb,paid_unfulfilled,"2026-12-06 02:06:20.546873+00","2026-12-06 01:56:20.546873+00","2026-12-06 01:56:20.546873+00","2026-12-06 01:56:20.546873+00","2026-12-06 01:56:20.546873+00",operator,"refunded, no sale",,,,,,,,)
(1 row)

  status   |           closed_at           | closed_reason | closed_by 
-----------+-------------------------------+---------------+-----------
 completed | 2026-12-06 01:56:20.546873+00 | season ended  | operator
(1 row)

 n |                    check_name                     | result |                                                    detail                                                     
---+-------------------------------------+--------+---------------------------------------------------------------------------------------------------------------
 1 | fixture: 5 held by an unresolved paid_unfulfilled | PASS   | remaining=5.00
 2 | close before resolve refused                      | PASS   | dsl a5555555-5555-4555-8555-555555555555 cannot be closed: 1 held and 0 returned unresolved checkout(s) exist
 3 | resolution records the operator, time and note    | PASS   | operator | refunded, no sale
 4 | resolution returns the held stake                 | PASS   | remaining=10.00
 5 | resolution stamps stake_returned_at               | PASS   | 2026-12-06 01:56:20.546873+00
 6 | second resolution refused                         | PASS   | checkout a6666666-6666-4666-8666-666666666666 is already resolved
 7 | close succeeds after resolution                   | PASS   | completed | season ended
(7 rows)

 failures 
----------
        0
(1 row)

   status    |           closed_at           |  closed_reason  | closed_by 
-------------+-------------------------------+-----------------+-----------
 coming_soon | 2026-12-06 01:56:20.561543+00 | draft abandoned | operator
(1 row)

 n |             check_name              | result |                           detail                           
---+-------------------------------------+--------+------------------------------------------------------------
 1 | a coming_soon draft closes in place | PASS   | coming_soon | draft abandoned
 2 | a second draft close is refused     | PASS   | dsl b5555555-5555-4555-8555-555555555555 is already closed
(2 rows)

                                                                                                                             close_dsl                                                                                                                              
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
 (c5555555-5555-4555-8555-555555555551,c3333333-3333-4333-8333-333333333333,,,,,coming_soon,f,,,,5.00,1.00,1.00,5.00,,c2222222-2222-4222-8222-222222222222,c1111111-1111-4111-8111-111111111111,,,,,,,,"2026-12-06 01:56:20.569493+00","draft abandoned",operator,)
(1 row)

 n |                           check_name                           | result |                                       detail                                       
---+----------------------------------------------------------------+--------+------------------------------------------------------------------------------------
 1 | the archived draft is closed in place                          | PASS   | coming_soon | closed_at=2026-12-06 01:56:20.569493+00
 2 | a second dateless draft is allowed after the first is archived | PASS   | open dateless drafts=1
 3 | a second open dateless draft is refused                        | PASS   | duplicate key value violates unique constraint "dsls_one_dateless_draft_per_horse"
(3 rows)

                                                                                                                             close_dsl                                                                                                                              
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
 (d5555555-5555-4555-8555-555555555551,d3333333-3333-4333-8333-333333333333,,,,,coming_soon,f,,,,5.00,1.00,1.00,5.00,,d2222222-2222-4222-8222-222222222222,d1111111-1111-4111-8111-111111111111,,,,,,,,"2026-12-06 01:56:20.578504+00","draft abandoned",operator,)
(1 row)

                                                                                                                                                                                                                                                                             close_dsl                                                                                                                                                                                                                                                                             
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
 (d5555555-5555-4555-8555-555555555552,d3333333-3333-4333-8333-333333333333,2028-06-30,,subscription_float,fourteen_day,completed,t,70.00,7000.00,75.00,5.00,1.00,1.00,5.00,"Monthly within 14 days of NZTR settlement",d2222222-2222-4222-8222-222222222222,d1111111-1111-4111-8111-111111111111,"{""trainer.bio"": true, ""horse.about_horse"": true, ""horse.race_expectation"": true, ""horse.racing_outlook_and_pedigree"": true}","2026-12-06 01:56:20.578504+00",synthetic-approval-hash,,,,,"2026-12-06 01:56:20.578504+00","season ended",operator,76.00)
(1 row)

 n |                check_name                 | result |                                 detail                                  
---+-------------------------------------------+--------+-------------------------------------------------------------------------
 1 | the draft closes in place                 | PASS   | coming_soon | closed_at=2026-12-06 01:56:20.578504+00
 2 | editing a closed draft is refused         | PASS   | dsl d5555555-5555-4555-8555-555555555551 is closed and cannot be edited
 3 | un-closing is refused                     | PASS   | dsl d5555555-5555-4555-8555-555555555551 is closed and cannot be edited
 4 | the listed DSL closes to completed        | PASS   | completed | closed_at=2026-12-06 01:56:20.578504+00
 5 | a closed listed DSL cannot be resurrected | PASS   | dsl d5555555-5555-4555-8555-555555555552 is closed and cannot be edited
(5 rows)

                  evidence                   
---------------------------------------------
 additive retail pricing is generated in SQL
(1 row)

 n |                        check_name                        | passed |                                                         detail                                                          
---+----------------------------------------------------------+--------+-------------------------------------------------------------------------------------------------------------------------
 1 | acceptance evidence is stored with hashes and timestamps | t      | PDS/SA timestamps, declarations and typed signature present
 2 | a second acceptance is refused                           | t      | record_checkout_acceptance: checkout 229235e5-f109-4b6f-b6fa-83384e6cc647 is missing, already bound or already accepted
 3 | acceptance evidence is immutable                         | t      | checkout acceptance evidence is immutable
 4 | Stripe cannot bind before acceptance                     | t      | checkout acceptance must be recorded before Stripe binds the checkout
 5 | acceptance function is service-role only                 | t      | service_role execute; authenticated denied
(5 rows)

 n |                  check_name                  | passed |                               detail                                
---+----------------------------------------------+--------+---------------------------------------------------------------------
 1 | horses.pedigree is jsonb                     | t      | jsonb
 2 | a Loveracing snapshot is stored on the horse | t      | https://loveracing.nz/stud-book/460867/Mulan-The-Brave-NZ-2023.aspx
(2 rows)

 n |                          check_name                          | passed |                              detail              
---+--------------------------------------------------------------+--------+----------------------------------
 1 | horses.image_order is a smallint array with an empty default | t      | ARRAY / _int2 / '{}'::smallint[]
 2 | the saved display order is stored unchanged                  | t      | {3,1,2}
(2 rows)

 n |                            check_name                             | passed |                               detail                                
---+-------------------------------------------------------------------+--------+------------------------------------------------------------------------
 1 | name columns and nullable full_name are present                   | t      | first_name:NO:''::text, full_name:YES:null, last_name:NO:''::text
 2 | no-name signup creates an empty unconfirmed account               | t      | first='', last='', full=null, confirmed=f
 3 | Google display name is not used as a legal name                   | t      | first='', last='', full=null
 4 | Google given/family names compose full_name without confirming it | t      | first='Aroha', last='Williams', full='Aroha Williams', confirmed=f
 5 | explicit legacy full_name is preserved and unconfirmed            | t      | first='', last='', full='Legacy Person', confirmed=f
(5 rows)

              set_config              
--------------------------------------
 f1000000-0000-4000-8000-000000000001
(1 row)

                                                                                 confirm_account_name                                                                                 
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
 (f1000000-0000-4000-8000-000000000001,"Aroha Williams",verified-name-match@example.co.nz,unverified,"2026-12-06 01:56:20.633443+00","2026-12-06 01:56:20.633443+00",Aroha,Williams,)
(1 row)

              set_config              
--------------------------------------
 f1000000-0000-4000-8000-000000000002
(1 row)

 n |                       check_name                        | passed |                                detail                                
---+---------------------------------------------------------+--------+----------------------------------------------------------------------
 1 | verified-name column and confirmation RPC are present   | t      | accounts.kyc_verified_name + public.confirm_account_name(text, text)
 2 | confirmation composes and confirms the full name        | t      | first=Aroha, last=Williams, full=Aroha Williams, confirmed=t
 3 | verified-name mismatch is refused and stays unconfirmed | t      | full=null, confirmed=f
(3 rows)

 n |                 check_name                  | passed |                            detail                            
---+---------------------------------------------+--------+--------------------------------------------------------------
 1 | trainer-only policy and helper exist        | t      | parties_read_public_trainer + public.is_public_trainer(uuid)
 2 | anon receives safe columns only             | t      | safe columns granted; contact and other refused
 3 | anon can read the published trainer profile | t      | Stephen Gray Racing visible through a published DSL
 4 | helper refuses non-public parties           | t      | every exposed party has a published trainer DSL
(4 rows)

 n |                  check_name                  | passed |                            detail                            
---+---------------------------------------------+--------+--------------------------------------------------------------
 1 | anon can read published catalog tables      | t      | dsls/horses SELECT only
 2 | anon cannot read private account tables     | t      | accounts/sales/followups/checkouts not granted to anon
 3 | authenticated can read own account surfaces | t      | read-own tables granted; checkout sessions stay service-only
 4 | no public write privileges remain           | t      | client roles have no direct table writes
 5 | trainer contact fields remain private       | t      | contacts and other are absent from column grants
(5 rows)

 pg_advisory_unlock 
--------------------
 t
(1 row)

== check-db ==
== TS resolver vs the fixture set ==

 RUN  v3.2.7 /home/evo/evolution/engine_v2/website/engine

 ✓ tests/narrative-parity.test.ts (7 tests) 3ms

 Test Files  1 passed (1)
      Tests  7 passed (7)
   Start at  14:56:21
   Duration  307ms (transform 55ms, setup 0ms, collect 57ms, tests 3ms, environment 0ms, prepare 60ms)

== SQL function vs the same fixture set ==
BEGIN
CREATE TABLE
INSERT 0 1
INSERT 0 6
INSERT 0 2
INSERT 0 2
INSERT 0 6
psql:/home/evo/evolution/engine_v2/website/scripts/check-db-narrative.sql:111: NOTICE:  ok  records-only
psql:/home/evo/evolution/engine_v2/website/scripts/check-db-narrative.sql:111: NOTICE:  ok  overrides-win
psql:/home/evo/evolution/engine_v2/website/scripts/check-db-narrative.sql:111: NOTICE:  ok  partial-override-with-missing-record
psql:/home/evo/evolution/engine_v2/website/scripts/check-db-narrative.sql:111: NOTICE:  ok  whitespace-is-trimmed-on-both-sides
psql:/home/evo/evolution/engine_v2/website/scripts/check-db-narrative.sql:111: NOTICE:  ok  no-party-means-no-trainer-bio
psql:/home/evo/evolution/engine_v2/website/scripts/check-db-narrative.sql:111: NOTICE:  ok  every-source-empty-resolves-to-null
DO
psql:/home/evo/evolution/engine_v2/website/scripts/check-db-narrative.sql:111: NOTICE:  narrative parity: 6/6 cases agree
ROLLBACK
check:db: TS and SQL agree on every fixture case
verify-db: PASS
```
