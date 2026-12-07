# Consolidation recap — 2026-12-08

Status: **proposed. Nothing moved, edited or archived yet.** This file records the
whole picture so the collapse can be approved, executed and audited from one
place.

Companion files in this folder: `README.md` (charter), `FINDINGS.md` (doc vs
reality), `CHANGES.md` (proposed doc edits, none applied).

## 1. Where the build actually is

Live and verified 2026-12-08:

- Public site `https://www.evolutionstables.nz` — HTTP 200, Vercel production
  `evolution-3-0-d2x27q2i4`, rollback `evolution-3-0-5z9sblmv5`.
- Fly engine `engine-curious-dew-5954` `v31` — `/api/health` returns
  `{"ok":true,"service":"engine","environment":"production"}`; rollback `v30`.
- Prod Supabase `sjzhbssggonojtodcuzb` — schema `00040`; 6 horses, 1 DSL,
  2 accounts, 1 sale, 3 followups.
- Listing: `available`, `published`, `subscription_float`, `5.00` listed,
  `0.10` min, `0.10` step, `4.90` remaining, expiry `2027-06-30`.
- Sale `ES-DSL-2026-900020` — `0.10%`, `$33`, pack hash `3e65c3fe…`.
- Delivered email — Resend `01a25251-23f6-7860-b8cf-13fd7f28c798`, one PDF
  attachment, body carries PDS/SA/pack hashes; `confirmation_email` and
  `investor_pack_delivery` `sent`; `proof_of_address` `requested-pending-manual`.
- Holds: `expire-checkouts.yml` run `47921134443` green; `900019` expired;
  Mulan restored to `4.90%`.
- Accounts: exactly two, both the founder's addresses; synthetic accounts gone.
- Repos clean: `sandbox` `55d639b`, `engine-v2` `72b5f58` (code `c9d5fc1`).

**Locked modules:** DSL engine + legal compiler (pack `1.0.5`), V2 website,
Supabase schema/RLS, Stripe Checkout + Identity, R2 legal archive, Resend
transactional email, hold-expiry cron.

**Not locked:** a stranger's purchase; the listing walk in production; the
visual alignment pass; upstream `upfront` listing copy.

## 2. What the AGY closeout added (2026-12-08)

Outbox fix (`confirmation_email` marked `sent` on `sale_written`; replay-safe),
`archive.ts` prod R2 support, `pnpm verify` exit 0, Fly `v31` with all
`ENGINE_EMAIL_*` secrets, GitHub `ENGINE_EXPIRE_URL`/`TOKEN`, `900020` email row
closed, `900019` swept, synthetic accounts purged, all ten sprint headers
reconciled, `sandbox` main fast-forwarded, CONTINUE/LAUNCH-DOD/engine-v2/SSOT
docs pushed.

## 3. System review result

The authority chain is **true as law, stale as status**.

| Document | Verdict |
|---|---|
| `CONTINUE.md` | accurate; one stale pointer (`09/STATE.md` while no sprint is active) |
| `LAUNCH-DOD.md` | Phase F current; Sprint 7 row still `v30`/`4c4537b`; parking-lot email row superseded by Resend |
| `DOD.md` | accurate and fully evidenced for `900020` |
| `SCOPE.md` | live content right; "first pass" and open decisions 2–4 stale |
| `MODEL.md` | commercial law intact; one divergence — upfront declared required, never exercised |
| `README.md` | accurate |
| `founder-review/` | closed; only visual alignment still open; beat hold and redirect grace resolved |
| `sprints/README.md` | index missing 08, 09, founder-review, system-review |

**The one substantive gap: no stranger has bought.** Promotion is the evidence.

## 4. Owner decisions recorded this session

- Mulan stays at `0.10%` minimum and step; `$33` entry; `4.90%` remaining.
- UI polish skipped for the closeout run.
- Visual alignment deferred until after functional lock; only trivial quick wins
  may ride along.
- Promotion DoD, assets, tracking and campaigns explicitly out of scope.
- Key rotation stays the last action.
- Sprint `STATE.md` status correctness is not a work item.

## 5. Mental model for the collapse

**Correct, with one correction.** We are not moving law into `sprints`; we are
shrinking the root to the documents that govern, and making `sprints` the only
place work happens.

```text
mvp/
  README.md      what we sell, the cut line
  DOD.md         the trust floor — the gate every sale must pass
  MODEL.md       locked commercial and legal law
  CONTINUE.md    live state + next action + pointer to the one active sprint
  BACKLOG.md     the post-launch parking lot, one table
  sprints/
    README.md    the sprint shape (lifecycle, slice contract, evidence law)
    <active>/    PLAN · STATE · EXECUTION · EVIDENCE · REVIEW
sessions/archive/
    2026-12-08-sprints/INDEX.md + the old folders
```

Rules that keep it from growing back:

1. A document earns its place only if it **binds** the build or is a **resume
   point**. Completed phases and closed reviews bind nothing.
2. One active sprint; `CONTINUE.md` points at it; closing it clears the pointer.
3. Closed sprints move to the archive with one index line: outcome, date,
   commit. They never return to the live index.
4. A new surface starts in `BACKLOG.md` and enters a sprint only by scope
   decision.

## 6. What retires, and where it goes

| Retire | Reason | Destination |
|---|---|---|
| `LAUNCH-DOD.md` | launch complete; phases A–F are history | one archive line; parking lot → `BACKLOG.md`; gates already in README/DOD |
| `SCOPE.md` | live rows duplicated in README/MODEL/DOD; rest stale | archive |
| `sessions/sprints/00`–`09/` | all complete | `sessions/archive/2026-12-08-sprints/` |
| `founder-review/` | closed 2026-12-02; residual → Sprint 11 | archive after extraction |
| `system-review/` | its outputs are consumed by the new lane | archive after extraction |

Folders and git history are preserved. Nothing is deleted.

## 7. Sprint-law change required

`sessions/sprints/README.md` currently says completed sprint folders stay in
place and must not be archived into a second tree. That rule must become:
**closed sprints move to `sessions/archive/<date>-sprints/` with an index
entry; the live index holds only open work.** Everything else in the sprint
shape — lifecycle, slice contract, evidence law, cast, freshness gate — stays
unchanged.

## 8. New sprint lane

| Sprint | Scope | Exit |
|---|---|---|
| **10 — Listing walk** | founder walk: add a fresh horse → publish → buy in prod → pack/ledger/email | one new contract ID end-to-end, screenshots + DB rows |
| **11 — Visual alignment** | deferred Impeccable pass over purchase surface against `DESIGN.md` §7–§8 | desktop + mobile captures, design detector gate |
| — | Promotion DoD, assets, tracking | after 11, separate decision |

Sprint 10 is the real go-live gate; it produces the stranger-shaped evidence
the trust floor needs.

## 9. Open decisions

1. Approve the collapse model in §5 (this is the pending confirmation).
2. `upfront` listings: re-affirm as required, or record "pilot launched
   subscription-float only".
3. Trivial quick wins: MyStable `bg-gold` token; entry-gate default tab.
4. When to run Sprint 10 — now, or after the visual pass.

## 10. Evidence for this recap

`curl -sI https://www.evolutionstables.nz` → 200 ·
`/api/health` → production ok · Supabase queries for DSL/sale/followups/accounts ·
`grep` of `purchase.ts`, `email.ts`, `mystable/page.tsx:74`,
`EntryGateModal.tsx:53` · `gh run list --workflow=expire-checkouts.yml` ·
`git log`/`ls-remote` for both repos · decoded `investor-pack-delivery.eml`.
