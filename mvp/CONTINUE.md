# CONTINUE — MVP

> Next action · Active sprint · Live state · Blockers · Pointers.
> This file is a pointer. The resume point is the active sprint's `STATE.md`.

**Next action:** Close the focused re-audit of the Slice 2A name-policy
correction at `5383028`, then take the Owner `go` on the Slice 3 contract and
execute the Step 3 document reader.

**Active sprint:** `11-visual-alignment` has Slice 2A live on code `5383028` with a focused name-policy re-audit pending; the Slice 3 contract is written and PLANNED; Sprint 10 is `APPROVED` but deferred.
Sprints 00–09 and the production cutover are complete (archive index:
`sessions/archive/2026-12-08-sprints/INDEX.md`).

## Live state

- Sprint 11 is live on `main` at `5383028`: pinned Step 1 sheet, identity-first
  KYC/documents order, KYC outcome completion and the first-and-last name policy;
  full gate PASS (website 248, engine 493 passed / 1 skipped). The owner live
  Stripe Identity walk passed and is recorded in `EVIDENCE.md`.
- Production account after the name-policy correction: `kyc_status = verified`,
  `kyc_identity_name = ALEXANDER RICHARD BADDELEY` (Stripe audit source),
  `kyc_verified_name = ALEXANDER BADDELEY` (contract name on the UI, PDS/SA and
  signature). Migration `00044`.
- Slice 3 contract written in `sessions/sprints/11-visual-alignment/PLAN.md`:
  local safe Markdown renderer, one document open at a time, Scroll to read bar,
  four NZTR declarations inside the SA ticked individually with no bulk select,
  name-bound acceptance copy, PDS → SA auto-advance. Visual only; acceptance is
  still recorded at checkout. The execution-record work is deferred beyond
  Sprint 11.
- Site: `https://www.evolutionstables.nz` (Vercel
  `dpl_Ay9vPErE1bU19Cy991uxyFjuYEcw`, aliased; functions in `syd1`).
- Engine: `engine-curious-dew-5954` Fly `v35` in `syd` (rollback `v34`).
- Prod Supabase: `sjzhbssggonojtodcuzb` @ schema `00044` (6 horses, 3 DSLs,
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

- The focused re-audit of the Slice 2A name-policy correction `5383028` is
  pending, and it gates the start of Slice 3.
- `website/DESIGN.md` still describes the pre-identity-first step order and must
  be amended in its own documentation commit before Slice 3 is implemented.
- The Step 3 hash shown to the buyer is the preview pack's hash (`DRAFT — NOT
  ASSIGNED`), not the executed hash. Owned and deferred to the execution-record
  work in `PLAN.md` § Deferred beyond Sprint 11.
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
