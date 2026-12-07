# Consolidation plan — 2026-12-08 (Rev 3 — Mulan-only go-live)

Status: **ready for Owner review. No step has been run.** Owner `go` required.

Goal: shrink `sandbox/mvp` to the five documents that govern live work, make
`sessions/sprints/` the sole active work surface, lock all completed sprints and
superseded plans into `archive/` untouched, and seed **Sprint 10 (operator walk
& runbook sync)** and **Sprint 11 (visual alignment)**.

Locked Owner decisions (2026-12-08):

- **Mulan stays the sole live public offer** (`4.90%` remaining at `0.10%`
  increments). No 6-horse showcase side quest before go-live.
- **Remaining 5 horses parked in `BACKLOG.md`** with target states (`Lady
  Ketchikan` Coming Soon; `Hottathanafantasy` Sold Out / `fully_allocated`;
  `First Gear` & `Prudentia` Retired / `completed`; `I Stole A Manolo` hold) and
  their two code prerequisites recorded for a post-go-live sprint.
- **No backward box-ticking:** superseded docs move to `archive/` via `git mv`
  as-is; `archive/` and `audits/` are never retro-edited or linted.
- **`upfront` model** left unresolved (no `MODEL.md` commercial change); UI
  quick wins deferred to Sprint 11; promotion DoD out of scope; key rotation
  stays absolute last.

## 0. Guardrails

- Work only in `/home/evo/sandbox/mvp`. `engine_v2` is not touched by this
  collapse commit.
- Baseline: `main` `55d639b`. Before starting, `git status --short` must show
  only `sessions/sprints/system-review/` untracked.
- Nothing is deleted. Retirements use `git mv`.
- Historical files in `sessions/archive/`, `docs/archive/` and `audits/` are
  never edited to satisfy new rules.
- One commit, exact paths, no `git add .`.
- No push until the Owner approves the commit.

## 1. Archive the completed record (untouched)

Create `sessions/archive/2026-12-08-sprints/` and move as-is:

```bash
mkdir -p sessions/archive/2026-12-08-sprints docs/archive
git mv sessions/sprints/00-authority-reset               sessions/archive/2026-12-08-sprints/
git mv sessions/sprints/01-purchase-journey              sessions/archive/2026-12-08-sprints/
git mv sessions/sprints/02-sale-and-mystable             sessions/archive/2026-12-08-sprints/
git mv sessions/sprints/03-persistent-website            sessions/archive/2026-12-08-sprints/
git mv sessions/sprints/04-production-money-path         sessions/archive/2026-12-08-sprints/
git mv sessions/sprints/05-recovery-and-launch-assurance sessions/archive/2026-12-08-sprints/
git mv sessions/sprints/06-investor-entry                sessions/archive/2026-12-08-sprints/
git mv sessions/sprints/07-security-cutover              sessions/archive/2026-12-08-sprints/
git mv sessions/sprints/08-purchase-flow-alignment       sessions/archive/2026-12-08-sprints/
git mv sessions/sprints/09-purchase-flow-completion      sessions/archive/2026-12-08-sprints/
git mv sessions/sprints/founder-review                   sessions/archive/2026-12-08-sprints/
git mv LAUNCH-DOD.md  sessions/archive/2026-12-08-sprints/LAUNCH-DOD-retired.md
git mv SCOPE.md       sessions/archive/2026-12-08-sprints/SCOPE-retired.md
git mv docs/plans     docs/archive/2026-12-08-plans
```

`system-review/` stays in place until steps 6–7 seed Sprints 10–11, then moves
last into `sessions/archive/2026-12-08-sprints/system-review`.

Write `sessions/archive/2026-12-08-sprints/INDEX.md`:

| Entry | Outcome | Date |
|---|---|---|
| `00-authority-reset/` | Complete — MVP/Launch DoD established | 2026-11-27 |
| `01-purchase-journey/` | Round 6 PASS | 2026-11-30 |
| `02-sale-and-mystable/` | Round 8 PASS | 2026-11-30 |
| `03-persistent-website/` | Round 7 PASS, Owner accepted | 2026-12-01 |
| `04-production-money-path/` | Final Slice E PASS, Owner accepted | 2026-12-02 |
| `05-recovery-and-launch-assurance/` | Slices A–C PASS, Owner accepted | 2026-12-02 |
| `06-investor-entry/` | Slices 0–E PASS, Owner accepted | 2026-12-03 |
| `07-security-cutover/` | Live cutover + Owner walk (`ES-DSL-2026-900020`) | 2026-12-07 |
| `08-purchase-flow-alignment/` | Complete, baseline locked | 2026-12-06 |
| `09-purchase-flow-completion/` | Round 1 PASS, Owner accepted | 2026-12-07 |
| `founder-review/` | Closed, applied to Sprint 06; visual pass moved to Sprint 11 | 2026-12-02 |
| `system-review/` | Doc-vs-reality review & consolidation plan; outputs seeded Sprints 10–11 | 2026-12-08 |
| `LAUNCH-DOD-retired.md` | Launch complete; parking lot moved to `BACKLOG.md` | 2026-12-08 |
| `SCOPE-retired.md` | Live rows absorbed into `README.md` / `MODEL.md` / `DOD.md` | 2026-12-08 |

## 2. Rewrite `CONTINUE.md`

Replace `CONTINUE.md` with the lean live pointer:

```markdown
# CONTINUE — MVP

> Next action · Active sprint · Live state · Blockers · Pointers.
> This file is a pointer. The resume point is the active sprint's `STATE.md`.

**Next action:** Owner reviews `sessions/sprints/10-operator-walk/PLAN.md` (local
operator rehearsal + `OPERATIONS.md` sync) and
`sessions/sprints/11-visual-alignment/PLAN.md` (purchase-surface visual pass).

**Active sprint:** None — Sprint 10 is `IN REVIEW` and Sprint 11 is `DRAFT`.
Sprints 00–09 and the production cutover are complete (archive index:
`sessions/archive/2026-12-08-sprints/INDEX.md`).

## Live state

- Site: `https://www.evolutionstables.nz` (Vercel `evolution-3-0-d2x27q2i4`,
  rollback `evolution-3-0-5z9sblmv5`).
- Engine: `engine-curious-dew-5954` Fly `v31` (rollback `v30`).
- Prod Supabase: `sjzhbssggonojtodcuzb` @ schema `00040` (6 horses, 1 DSL,
  2 founder accounts, 1 sale).
- Sole live offer: **Mulan The Brave** (`available`, `4.90%` remaining of
  `5.00%`, `0.10%` min/step, expiry `2027-06-30`). Remaining 5 horses stay
  unpublished per 2026-12-08 Owner decision (see `BACKLOG.md`).
- Pilot sale: `ES-DSL-2026-900020` (`$33`, `0.10%`), archived in R2, pack and
  confirmation emails sent via Resend; `proof_of_address` pending manual
  follow-up.
- Holds: swept every 5 minutes by GitHub Actions `expire-checkouts.yml`.

## Blockers

- None. For any new `ES-DSL-2026-900021+` sale (pack `1.0.5`), archive to R2 and
  manually email the executed Investor Pack PDF + record delivery.

## Pointers

- Backlog & parked 5-horse roster: `BACKLOG.md`.
- Sprint law & active index: `sessions/sprints/README.md`.
- Commercial trust floor: `DOD.md`.
- Commercial & legal law: `MODEL.md`.
```

## 3. Create `BACKLOG.md`

Single parking-lot document at root (no phases), capturing the 5-horse roster
decision and code notes so nothing is lost:

```markdown
# BACKLOG — Post-cutover parking lot

Items deliberately outside the active sprint. Nothing enters a sprint without an
Owner scope decision.

## Queued / near-term candidates

| Item | Current state / treatment | Promote when / prerequisites |
|---|---|---|
| **5-horse stable showcase roster** | Mulan is the sole live offer (`available`). Prod holds 5 unpublished horse rows: **Lady Ketchikan** (target: `coming_soon`), **Hottathanafantasy** (target: `fully_allocated` / Sold Out), **First Gear** & **Prudentia** (target: `completed` / Retired), **I Stole A Manolo** (hold / optional `coming_soon`). | Owner opens a roster sprint. Requires two code changes first: (1) non-`available` publish controls in `engine/src/app/dsl/actions.ts` (`publishDslAction` currently hardcodes `status: 'available'` + full deal readiness); (2) non-buyable horse detail rail fixes in `website/src/app/marketplace/[slug]/page.tsx` and `HorseConversion.tsx` (guard unpriced `$null`, use dynamic trainer name instead of `"Stephen Gray"`, and stop pointing `REGISTER INTEREST` / `NOTIFY ME` at `/invest?view=terms`). |
| **`upfront` payment-model public copy** | Engine + DB support `upfront`; `Step1Terms.tsx` sub-captions are hardcoded to `subscription_float`. | Before publishing any `upfront` (≤5-month) listing, or during Sprint 11 if Owner rules on `MODEL.md`. |
| **Promotion DoD, tracking & campaign assets** | Deferred until functional walk + visual pass settle. | After Sprints 10–11 complete. |
| **Credential rotation** | Founder-managed, explicitly last action. | Founder chooses the rotation window right before public promotion. |

## Deferred to Sprint 11 (`11-visual-alignment`)

- `Step5Confirm.tsx` (390px mobile): contract ref wrap + stacked `VIEW MYSTABLE` / `OPEN MYSTABLE →` CTAs.
- `Step2Documents.tsx`: `.legal-doc` raw `|` pipe table rendering.
- `Step1Terms.tsx`: `subscription_float` vs `upfront` caption branching (pending Owner ruling).
- `mystable/page.tsx:74`: legacy `bg-gold` on `DOWNLOAD INVESTOR PACK`.
- `EntryGateModal.tsx:53` & `NameConfirmation`: `GET STARTED` default tab (`signin` vs `signup`) + soft transition.
- Six 2026-12-08 purchase-review nuggets (amber KYC fail state, `settling` exit button removal, `"I, <confirmed name>, …"` PDS acceptance, optional Identity QR, declined-payment `Try again`, MyStable KYC banner + greeting).

## Operational parking lot (manual by design)

| Item | Treatment now | Promote when |
|---|---|---|
| Automated Investor Pack PDF email | Buyer confirmation + founder sale emails automated via Resend (Fly `v31`); executed PDF attachment + `record-pack-delivery.ts` manual | Sales volume makes manual pack emailing unreliable |
| Automated proof-of-address requests | Manual request and verification; `proof_of_address` stays `pending` | Follow-up volume or missed evidence becomes material |
| Billing portal, cancel, lookup APIs | Manual in Stripe Dashboard | Recurring collection or cancellations become risky |
| Automated monthly billing, dunning, payouts, tax | Manual outside the app | Manual recurring ops become a control risk |
| Content intake / single-touch operator script | Engine operator app (`/horses`, `/owners`, `/trainers`, `/dsl`, `/sales`) + Loveracing loader | Onboarding volume becomes the constraint |
| Notifications and investor updates | Manual email | Regular investor-update cadence begins |
| Richer MyStable, cap table, data room | Minimal holding view + executed PDF download | Investors need broader portfolio features |
| Owner-to-Evolution authority workflow | Recorded external check before publish | Evolution operates for third-party owners at scale |
| Design lab / component playground | None (`DESIGN.md` governs directly) | Multiple frontend contributors need a live gallery |
| Video / Racing Weekly | Deferred | Content stream resumes |
| Event claim and terms disclosure | Not required by current legal gates | Counsel requires them |
```

## 4. Edit `README.md` and sweep live pointers only

Edit `README.md`:

- Reading order: `1. CONTINUE.md`, `2. DOD.md`, `3. MODEL.md`, `4. BACKLOG.md`,
  `5. appendix/` (remove `LAUNCH-DOD.md` and `SCOPE.md`).
- Replace `"Active focused plans live in docs/plans/…"` with `"Active delivery
  work lives only in sessions/sprints/; closed sprints and retired plans live in
  sessions/archive/ and docs/archive/."`
- Add to `"Rules for this folder"`: `"Completed sprints and closed reviews move
  to sessions/archive/ untouched with an index entry; historical archive and
  audit files are never retro-edited."`

Sweep the remaining live pointers (never touching `archive/` or `audits/`):

| Live file | Line(s) | Edit |
|---|---|---|
| `DOD.md` | 6 | Retarget `LAUNCH-DOD.md` link to `CONTINUE.md` |
| `MODEL.md` | 444 | Remove `sandbox/mvp/SCOPE.md` from Sources |
| `reference/README.md` | 7 | Replace `LAUNCH-DOD.md` / `SCOPE.md` with `BACKLOG.md` |
| `sessions/README.md` | 7–8 | Replace stale Sprint 06/07 status prose with pointer to `sprints/` and `archive/` |
| `sessions/sprints/README.md` | 4, 144, 198, 265, 277–291 | Amend sprint law & index per §5 |
| `sessions/sprints/STATE-TEMPLATE.md` | 11 | `LAUNCH-DOD step:` → `Scope source (sprint or BACKLOG):` |
| `sessions/sprints/EXECUTION-TEMPLATE.md` | 19 | Remove `../../../LAUNCH-DOD.md` from `Read first` |

## 5. Amend sprint law & align `check-sprint` for planning states

Edit `sessions/sprints/README.md`:

- Replace `"Completed sprint folders stay in place…"` with: **closed sprints move
  untouched to `sessions/archive/<date>-sprints/` with a one-line `INDEX.md`
  entry; the live `sessions/sprints/` folder holds only open or queued work.**
- Replace `"LAUNCH-DOD.md remains the authority for sprint order and boundaries"`
  (and lines 144, 198, 265) with `CONTINUE.md` (live state), `DOD.md` (trust
  floor), and `BACKLOG.md` (deferred scope).
- Update the `Index` table to list only:
  - `10-operator-walk/` — Operator rehearsal & `OPERATIONS.md` sync (`IN REVIEW`)
  - `11-visual-alignment/` — Purchase-surface visual alignment (`DRAFT`)
  - Archive pointer: `../archive/2026-12-08-sprints/INDEX.md` (Sprints `00`–`09`,
    `founder-review`, `system-review`).

Patch `sessions/sprints/justfile` and `sessions/sprints/scripts/check-freshness.sh`
so planning states (`DRAFT`, `IN REVIEW`, `APPROVED`) match `sprints/README.md`
without fake boilerplate files:

- `justfile` (`cast-check`): inspect `Status:` in `STATE.md`; enforce `CAST.md`
  presence only when status starts with `executing`, `evidence ready`, or
  `slice`; otherwise print `SKIP: CAST.md (planning stage)`.
- `scripts/check-freshness.sh`: skip the `CONTINUE.md` `Active sprint:` match
  when status starts with `draft`, `in review`, or `approved` (same as `blocked`).

## 6. Seed Sprint 10 — `10-operator-walk` (`IN REVIEW`)

Create `sessions/sprints/10-operator-walk/PLAN.md` and `STATE.md` (`Status: IN REVIEW`).

Scope lock (per 2026-12-08 Owner decision): **Mulan remains the sole live public
offer in production.** Sprint 10 proves the operator listing surface locally and
locks the operator runbook without publishing a second horse or creating a
throwaway sale in production.

- **Slice 10A — Operator surface & local listing rehearsal.**
  - Verify prod Fly operator auth boundary (`/` returns `401` unauthenticated;
    authenticated operator reaches `/dsl`, `/horses`, `/owners`, `/trainers`,
    `/sales` with zero prod writes).
  - Against **local** Supabase (`:54422`), walk the full operator lifecycle on
    an existing seeded horse (e.g. Lady Ketchikan locally): `/dsl/new` → Legal
    Preview PDF (`1.0.5`; version and hash displayed) → narrative signoff →
    `Publish` → verify local `/marketplace` card → `Take down` (`unpublish`) →
    `close_dsl` (confirming `00027`/`00029` immutability after unpublish).
  - Evidence: command/HTTP outputs + local screenshots in `EVIDENCE.md`.
- **Slice 10B — `engine/OPERATIONS.md` sync & live Mulan pre-promotion check.**
  - Reconcile `engine/OPERATIONS.md` with live `v31` code (Stripe live mode;
    Resend transactional emails + manual Investor Pack PDF boundary; separate
    `/horses`, `/owners`, `/trainers`, `/dsl`, `/sales` screens; images never
    block a listing — `00023` removed the three-image clause and the public
    card shows a placeholder until images are uploaded).
  - Confirm `pnpm verify` exit 0 in `engine_v2/website` and verify live Mulan
    read-only health (`4.90%` remaining, `0.10%` min/step, draft preview `1.0.5`).

## 7. Seed Sprint 11 — `11-visual-alignment` (`DRAFT`)

Create `sessions/sprints/11-visual-alignment/PLAN.md` and `STATE.md` (`Status: DRAFT`).

Carries the deferred Impeccable pass over the purchase surface against
`website/DESIGN.md` §7–§8, the 5 UI polish items from `BACKLOG.md`, and the 6
surviving 2026-12-08 purchase-review nuggets (amber KYC fail state, `settling`
MyStable exit removal, `"I, <confirmed name>, …"` PDS acceptance, optional
Identity QR, declined-payment `Try again`, MyStable KYC-failed banner +
post-purchase greeting). Gated by desktop + 390px mobile captures, `pnpm verify`,
and the design-token detector.

After seeding Sprints 10 and 11, move `system-review/` into the archive. It is
untracked, so `git mv` alone fails — stage it first:

```bash
git add sessions/sprints/system-review
git mv sessions/sprints/system-review sessions/archive/2026-12-08-sprints/system-review
```

## 8. Verification (run before commit)

```bash
just -f sessions/sprints/justfile check-sprint 10-operator-walk
just -f sessions/sprints/justfile check-sprint 11-visual-alignment
ls *.md
grep -rn 'LAUNCH-DOD\|SCOPE\.md' --include='*.md' . | grep -vE 'archive|audits'
git status --short
git diff --stat
```

Expected:
- Both `check-sprint` runs exit 0 (`PASS`, skipping cast/evidence/active-pointer
  at planning stage).
- Root `.md` files are exactly: `BACKLOG.md`, `CONTINUE.md`, `DOD.md`,
  `MODEL.md`, `README.md`.
- Reference `grep` returns zero matches outside `archive/` and `audits/`.

## 9. Commit and rollback

Single local commit (exact paths staged, **unpushed** until Owner review):

```text
docs(mvp): collapse root authorities, archive sprints 00-09, and seed sprints 10-11

Retire LAUNCH-DOD, SCOPE and docs/plans to archive, move Sprints 00-09,
founder-review and system-review untouched to sessions/archive/2026-12-08-sprints,
rewrite CONTINUE for Mulan-only live state, add BACKLOG with the parked 5-horse
roster, align sprint law and check-sprint for planning states, and seed Sprints
10 (operator walk) and 11 (visual alignment).
```

Rollback, least destructive first: `git revert <sha>` (keeps history), or
`git reset --soft 55d639b` before push. Avoid `git reset --hard` in this shared
checkout.

## 10. Resulting shape

```text
sandbox/mvp/
  README.md  DOD.md  MODEL.md  CONTINUE.md  BACKLOG.md
  sessions/
    README.md
    sprints/
      README.md  justfile  scripts/  *-TEMPLATE.md  AUDITOR-PROMPT.md  BUILD-PATTERN.md
      10-operator-walk/{PLAN,STATE}.md        (IN REVIEW)
      11-visual-alignment/{PLAN,STATE}.md     (DRAFT)
    archive/
      2026-12-08-sprints/{INDEX.md, 00..09/, founder-review/, system-review/, LAUNCH-DOD-retired.md, SCOPE-retired.md}
      2026-11-*.md  2026-12-02-continue-history.md
  docs/archive/{2026-12-08-plans/, ...}
  audits/  out/  reference/  appendix/        (untouched)
```
