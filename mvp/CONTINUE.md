# CONTINUE — MVP

> Next action · Active sprint · Live state · Blockers · Pointers.
> This file is a pointer. The resume point is the active sprint's `STATE.md`.

**Next action:** Rule whether the PDS/SA and signature should use the shortened
first-and-last name while Stripe retains the full verified legal name for audit.

**Active sprint:** `11-visual-alignment` has Slice 2A at `AUDIT PASS` (`b62b6c0`), live in production with the Stripe Identity walk passed and the name-policy ruling pending; Sprint 10 is `APPROVED` but deferred.
Sprints 00–09 and the production cutover are complete (archive index:
`sessions/archive/2026-12-08-sprints/INDEX.md`).

## Live state

- Sprint 11 is live on `main` at `93bba26`: pinned Step 1 sheet +
  identity-first KYC/documents order; full gate PASS (website 245, engine 492
  passed / 1 skipped). One real Stripe KYC name-capture walk remains.
- Slice 2A implementation passed independent audit Round 2 (`d748756`) on
  `sprint-11/2a-kyc-outcomes` at `b62b6c0`; local migration `00043` applied. Not
  merged or deployed.
- Site: `https://www.evolutionstables.nz` (Vercel
  `dpl_X1ejSxF3i1MjPCuxtNznFFgQUqub`, functions in `syd1`; rollback
  `dpl_5Y91DD8a5xoJ2LMnpHLKvMn3FjZe`).
- Engine: `engine-curious-dew-5954` Fly `v33` in `syd` (rollback `v32`).
- Prod Supabase: `sjzhbssggonojtodcuzb` @ schema `00042` (6 horses, 3 DSLs,
  1 profile-only publication, 2 founder accounts, 1 sale).
- Sole live and buyable offer: **Mulan The Brave** (`available`, `4.90%` remaining
  of `5.00%`, temporary `0.01%` min/step for low-value testing, expiry
  `2027-06-30`). Restore production to `1.00%` min and `0.50%` increments after
  the test walk.
- Historical completed records live: **Prudentia** and **First Gear**, both
  published `completed` with an Owner provenance note, null commercial terms and
  no buy path (`3b2c72a`; migration `00041`).
- Profile-only **Lady Ketchikan** is live `coming_soon` from her horse profile,
  with no DSL (`4f84a95`; migration `00042`). The rail blurs pricing/return and
  uses `KEEP ME POSTED`. Hottathanafantasy and I Stole A Manolo remain parked.
- Pilot sale: `ES-DSL-2026-900020` (`$33`, `0.10%`), archived in R2, pack and
  confirmation emails sent via Resend; `proof_of_address` pending manual
  follow-up.
- Holds: swept every 5 minutes by GitHub Actions `expire-checkouts.yml`.

## Blockers

- Slice 2A is implementation-audited but not deployed; one real Stripe Identity
  document walk must confirm the captured legal name compiles into PDS/SA.
- Mulan's temporary `0.01% / 0.01%` testing values must be restored to `1.00% /
  0.50%` after testing.
- For any new `ES-DSL-2026-900021+` sale (pack `1.0.5`), archive to R2, manually
  email the executed Investor Pack PDF and record delivery.
- Key rotation stays the absolute last action before public promotion.

## Pointers

- Backlog and parked 5-horse roster: `BACKLOG.md`.
- Sprint law and live index: `sessions/sprints/README.md`.
- Commercial trust floor: `DOD.md`.
- Commercial and legal law: `MODEL.md`.
- History: `sessions/archive/2026-12-08-sprints/INDEX.md`,
  `sessions/archive/2026-12-02-continue-history.md`.
