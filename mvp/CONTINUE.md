# CONTINUE — MVP

> Shape: **Next action · Active sprint · Completed · Blockers · Pointers**.
> This file is a pointer. The resume point is the active sprint's `STATE.md`.

**Next action:** Operate live Mulan listing (`4.9%` remaining at `0.1%` increments on
`https://www.evolutionstables.nz`); archive + manually email executed Investor Packs
for any new `ES-DSL-2026-900021+` sales (pack `1.0.5`), or open optional Sprint 10
UI polish when ready.

**Active sprint:** None — Sprints 00–09, Launch Phase F cutover (2026-12-07), and
post-cutover ops closeout (2026-12-08) are COMPLETE. `main` (`c9d5fc1`), prod Supabase
(`sjzhbssggonojtodcuzb` @ schema `00040`, synthetic `@example.com` test accounts removed),
Fly Engine (`v31` with live `ENGINE_EMAIL_*` + synced `ENGINE_EXPIRE_SECRET`, rollback `v30`),
GitHub Actions `expire-checkouts.yml` cron (`ES-DSL-2026-900019` swept `open → expired`,
Mulan `stake_remaining = 4.9%`, `min_stake = 0.1%`, `step = 0.1%`), and Vercel Production
(`https://www.evolutionstables.nz` @ `evolution-3-0-d2x27q2i4`, rollback
`evolution-3-0-5z9sblmv5`, `WEBSITE_BUY_ENABLED=true`) are live and verified.

## Completed

| Sprint | Verdict | Closed |
|---|---|---|
| 00 Authority reset | Complete | 2026-11-27 |
| 01 Purchase journey | Round 6 PASS | 2026-11-30 |
| 02 Sale and MyStable | Round 8 PASS | 2026-11-30 |
| 03 Persistent website | Round 7 PASS, Owner accepted | 2026-12-01 |
| 04 Production money path | Final Slice E audit PASS, Owner accepted | 2026-12-02 |
| 05 Recovery and launch assurance | Slices A–C audit PASS, Owner accepted | 2026-12-02 |
| 06 Investor entry and purchase surface | Slices 0–E audit PASS, Owner accepted | 2026-12-03 |
| 08 Purchase flow alignment | COMPLETE — baseline locked; Slice G transferred to Sprint 09 | 2026-12-06 |
| 09 Purchase flow completion | Slices 09A–09H PASS, Round 1 audit PASS (`05c4b34`), Owner accepted (`40f3007`) | 2026-12-07 |
| 07 / Phase F Security cutover & live walk | Live Stripe secrets + webhook (`we_1TsXDLJ2fl0Q0SxYipaLCLIR` → Fly `/api/stripe/webhook`), `00040` whole-dollar ceiling rounding, live Owner Google + Identity + `$33` sale (`ES-DSL-2026-900020`), biometric KYC, contract-ID header propagation & pack `1.0.5` (`4c4537b`), plus 2026-12-08 R2 archive + Resend delivery (`01a25251-23f6-7860-b8cf-13fd7f28c798`), Fly `v31` transactional emails, and active `expire-checkouts.yml` hold sweep (`c9d5fc1`) | 2026-12-08 |

## Blockers

- **None.** Live Owner purchase `ES-DSL-2026-900020` (`0.1%`, `$33`, `PDS 03d0d477…`,
  `SA cb041a51…`, `PDF 3e65c3fe…`, `107,365` bytes) is archived and byte-verified in R2
  (`evolution-v2-legal-archive/legal/ES-DSL-2026-900020/...`), delivered via Resend
  (`01a25251-23f6-7860-b8cf-13fd7f28c798` → Gmail `1a252512d1237df9`), and recorded `sent`
  across `investor_pack_delivery` and `confirmation_email` (`proof_of_address` stays
  `requested-pending-manual`). Mulan remains at `0.1%` increments (`4.9%` remaining) by
  founder decision (2026-12-08).

## Post-launch polish (non-blocking — optional Sprint 10 after live walk)

- `Step5Confirm.tsx` (390px mobile): contract ref `ES-DSL-2026-900036` wraps
  across two lines and card `VIEW MYSTABLE` sits directly above sticky
  `OPEN MYSTABLE →`.
- `Step2Documents.tsx`: `.legal-doc` renders compiled markdown signature tables
  with raw `|` pipe characters (`whitespace-pre-wrap`).
- `Step1Terms.tsx`: sub-captions ("Five months upfront…" / "Billed monthly on
  the 1st starting Month 3") are hardcoded for `subscription_float` — branch on
  `paymentModel` before launching an `upfront` listing.
- `/mystable/page.tsx:73`: `DOWNLOAD INVESTOR PACK` CTA still uses legacy
  `bg-gold` (outside Sprint 09 scope).
- Optional UX tidy: `Get Started` opens on `Sign in` tab first (Google works on
  both tabs); `NameConfirmation` reloads the page rather than soft transition.

### Historical context — Sprint 07 (not active blockers)

- Sprint 07 Slice C live walk was resumed after the 07D audit PASS and Owner
  acceptance. Public `www` was on the audited 07D candidate
  `dpl_BLf79GrHvuzesvyjpDt4m8855WFo` at `d0046ac` (Round 3); buying remained disabled.
- 07D post-audit commit `e363b59` ("keep signed-in offer CTA out of login") was in
  the 07E candidate (`dpl_4ad1GeAMBVQ4gbgE4kQZk3o9cwyT`) but was not reviewed in Round 3.
- Slice 07E was blocked: Google rejected the `cutover` callback with
  `redirect_uri_mismatch`; three redirect URIs had to be registered on the Google
  client (`evolution-engine` project).
- Live Stripe binding was blocked: Fly held test-mode secrets and the local Stripe
  CLI had no usable live profile. Test-mode launch claims were refused by the plan.
- The 07D signed-in walk was blocked on an authenticated Google session; no user
  creation or database mutation was performed.

## Pointers

- Sprint law: `sessions/sprints/README.md`.
- Reusable pattern: `sessions/sprints/BUILD-PATTERN.md`.
- Launch order and sprint map: `LAUNCH-DOD.md`.
- Next resume point: `sessions/sprints/09-purchase-flow-completion/STATE.md`.
- Founder decisions: `sessions/sprints/founder-review/README.md`.
- Commercial trust floor: `DOD.md`.
- Historical state log (pre-2026-12-02 CONTINUE, ledger and work queue):
  `sessions/archive/2026-12-02-continue-history.md`.
