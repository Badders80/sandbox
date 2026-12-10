# CONTINUE — MVP

> Next action · Active sprint · Live state · Blockers · Pointers.
> This file is a pointer. The resume point is the active sprint's `STATE.md`.

**Next action:** Owner performs the final live visual review of Slice 5 at
`https://www.evolutionstables.nz`, then Sprint 11 closes and moves to the archive.
The merge, full gate, production deployment and mechanical token walk are complete.

**Active sprint:** `11-visual-alignment` is live on `main` `1562681` with Slice 5
accepted and promoted. Only the Owner's final live visual acceptance and Sprint 11
archive remain. Slice 2A remains live with Round 3 WARN and F1–F3 carried separately;
Sprint 10 was retired on 2026-12-10, and its operator rehearsal/runbook scope moved
to `BACKLOG.md`.
Sprints 00–09 and the production cutover are complete (archive index:
`sessions/archive/2026-12-08-sprints/INDEX.md`).

## Live state

- Sprint 11 is live on `main` at `1562681`: pinned sheet and Steps 0–5, identity-first
  KYC/documents, KYC outcomes and the accepted confirmation/MyStable treatment;
  full gate PASS (website 274 tests, engine 493 passed / 1 skipped). Release PR #5
  merged through protected CI.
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
  `dpl_6fvcQwJFAkV5GQruHrSaBABVFKBM`, aliased and Ready; functions in `syd1`).
- Engine: `engine-curious-dew-5954` Fly `v35` in `syd` (rollback `v34`).
- Prod Supabase: `sjzhbssggonojtodcuzb` @ schema `00044` (6 horses, 3 DSLs,
  1 profile-only publication, 2 founder accounts, 1 sale).
- Sole live and buyable offer: **Mulan The Brave** (`available`, `4.89%` remaining
  of `5.00%`, Owner-ruled `0.01%` min/step for low-value testing, expiry
  `2027-06-30`). Keep production and preview aligned at `0.01% / 0.01%`.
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

- The focused re-audit of `5383028` is run (`REVIEW.md` § Round 3): implementation
  WARN, slice completion NOT COMPLETE. Three findings are open and each needs its
  own Owner decision, not Slice 3 scope — F1, `00044` has no backfill so a
  pre-correction verified row would keep the middle name in its contract name
  (schema and data work); F2, the identity-confirmation write path has no
  multi-token first-name test (engine test work); F3, `verify-db.sh` discovers
  probes by glob, so a migration can land without one (gate hardening).
- `website/DESIGN.md` identity-first amendment is merged to code `main` at
  `939188b`; Slice 3 was implemented against it.
- Slice 3 implementation `e3b34ac` is accepted. Slice 4 implementation `6987be3`
  is live and awaits Owner review. F1–F3 remain open required work and do not enter
  Slice 4.
- The Step 3 hash shown to the buyer is the preview pack's hash (`DRAFT — NOT
  ASSIGNED`), not the executed hash. Owned and deferred to the execution-record
  work in `PLAN.md` § Deferred beyond Sprint 11.
- Mulan is live at the Owner-ruled `0.01% / 0.01%`; its first quote is `$4`
  initial / `$1` monthly.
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
