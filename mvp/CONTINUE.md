# CONTINUE — MVP

> Next action · Active sprint · Live state · Blockers · Pointers.
> This file is a pointer. The resume point is the active sprint's `STATE.md`.

**Next action:** Open `sessions/sprints/11-visual-alignment/STATE.md` and perform
one real Stripe Identity document walk on `sprint-11/integration` at `bc5a0f6`.

**Active sprint:** `11-visual-alignment` is `EVIDENCE READY`; Sprint 10 is `APPROVED` but deferred.
Sprints 00–09 and the production cutover are complete (archive index:
`sessions/archive/2026-12-08-sprints/INDEX.md`).

## Live state

- Sprint 11 integration is `EVIDENCE READY` on `sprint-11/integration` at `bc5a0f6`:
  pinned Step 1 sheet + identity-first KYC/documents order; full gate PASS (
  website 243, engine 492 passed / 1 skipped). Not merged or deployed; one real
  Stripe KYC name-capture walk remains.
- Site: `https://www.evolutionstables.nz` (Vercel
  `dpl_5Y91DD8a5xoJ2LMnpHLKvMn3FjZe`; rollback
  `dpl_BPuodF5WhN3dcNjnNHhbCvh8hBRy`).
- Engine: `engine-curious-dew-5954` Fly `v31` (rollback `v30`).
- Prod Supabase: `sjzhbssggonojtodcuzb` @ schema `00042` (6 horses, 3 DSLs,
  1 profile-only publication, 2 founder accounts, 1 sale).
- Sole live and buyable offer: **Mulan The Brave** (`available`, `4.90%` remaining
  of `5.00%`, `0.10%` min/step, expiry `2027-06-30`).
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

- Sprint 11 production release waits on one real Stripe Identity document walk,
  then Owner acceptance of `bc5a0f6`, merge, push and deploy.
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
