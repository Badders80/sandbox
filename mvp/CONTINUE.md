# CONTINUE — MVP

> Next action · Active sprint · Live state · Blockers · Pointers.
> This file is a pointer. The resume point is the active sprint's `STATE.md`.

**Next action:** Run the `impeccable` skill in polish mode against `fbe31aa`, record
the polish summary, then rerun final gates and request Owner visual acceptance.

**Active sprint:** `12-visual-polish` is `AUDIT PASS` at `fbe31aa`; the Owner
accepted the Codex Kimi Round 3 audit. Impeccable polish and final visual acceptance remain.
Sprint 11 is COMPLETE and archived at
`sessions/archive/2026-12-10-sprints/11-visual-alignment/`. F1–F3, the execution-record
work and the retired Sprint 10 operator rehearsal are carried in `BACKLOG.md`.
Sprints 00–09 and the production cutover are complete (archive index:
`sessions/archive/2026-12-08-sprints/INDEX.md`).

## Live state

- Sprint 11 shipped the pinned sheet and Steps 0–5, identity-first KYC/documents,
  KYC outcomes and confirmation/MyStable treatment. Current `main` is `762b51e`;
  the final release gate passed with website 275 tests and engine 494 passed /
  1 skipped, and CI now runs one full PR gate plus a tree-identity main check.
- Production account after the name-policy correction: `kyc_status = verified`,
  `kyc_identity_name = ALEXANDER RICHARD BADDELEY` (Stripe audit source),
  `kyc_verified_name = ALEXANDER BADDELEY` (contract name on the UI, PDS/SA and
  signature). Migration `00044`.
- Slice 3 contract written in `sessions/archive/2026-12-10-sprints/11-visual-alignment/PLAN.md`:
  local safe Markdown renderer, one document open at a time, Scroll to read bar,
  four NZTR declarations inside the SA ticked individually with no bulk select,
  name-bound acceptance copy, PDS → SA auto-advance. Visual only; acceptance is
  still recorded at checkout. The execution-record work is deferred beyond
  Sprint 11.
- Site: `https://www.evolutionstables.nz` (Sprint 12 P0/rhythm fix live at code
  merge `9aad718`; Vercel `dpl_BAkHTk34sm2PuuECX5D9EicN5U7m`, aliased and Ready;
  functions in `syd1`).
- Engine: `engine-curious-dew-5954` Fly `v36` in `syd` (rollback `v35`).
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

- Sprint 12 audit is accepted; Impeccable polish and final visual acceptance are pending.
- F1–F3 from the name-policy audit remain required follow-up work in `BACKLOG.md`:
  the `00044` backfill/repair record, the multi-token first-name test and probe-gate
  hardening.
- The execution-record work — accepted/executed hash parity, immutable acceptance
  records, executed-PDF signatory evidence and reader/PDF parity — remains deferred in
  `BACKLOG.md`.
- Pilot sale `ES-DSL-2026-900020` still needs the manual proof-of-address follow-up.
- For any new `ES-DSL-2026-900021+` sale, archive to R2, manually email the executed
  Investor Pack PDF and record delivery.
- Key rotation stays the absolute last action before public promotion.

## Pointers

- Backlog and parked 5-horse roster: `BACKLOG.md`.
- Sprint law and live index: `sessions/sprints/README.md`.
- Commercial trust floor: `DOD.md`.
- Commercial and legal law: `MODEL.md`.
- History: `sessions/archive/2026-12-08-sprints/INDEX.md`,
  `sessions/archive/2026-12-10-sprints/INDEX.md`,
  `sessions/archive/2026-12-02-continue-history.md`.
