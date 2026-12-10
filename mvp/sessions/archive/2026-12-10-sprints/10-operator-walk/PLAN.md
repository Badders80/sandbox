# Sprint 10 — Operator walk

Scope source: `BACKLOG.md` (operational parking lot) and `CONTINUE.md` blockers.
Code repo: `/home/evo/evolution/engine_v2/website`. Record repo: `/home/evo/sandbox/mvp`.

## Goal

Prove the operator listing surface works and make its runbook true, **without
adding a second public offer or a second sale in production.** Mulan stays the
sole live and buyable offer (Owner decision, 2026-12-08).

## Why local, not production

`00027_close_draft.sql` closes an `available` DSL as `completed`;
`00029_closed_row_immutable.sql` then blocks every later update, including
`published`. `dsls_horse_id_end_date_key` freezes `(horse_id, end_date)`. The
public read policy filters `published = true` only, and `completed` ranks in the
marketplace. A published-then-closed prod listing is a permanent public card and
a burned end date. A paid prod sale is permanent (`R-SALE-01`). So the
create → publish → take down → close rehearsal runs on local Supabase only.

## Out of scope

- Publishing, editing or closing any production DSL; any new production sale.
- Creating or publishing the Owner-approved non-buyable roster entries
  (Lady Ketchikan as `coming_soon`; Prudentia and First Gear as `completed`);
  those wait for a separate roster slice after Mulan go-live.
- Hottathanafantasy and I Stole A Manolo (`BACKLOG.md`), visual polish
  (Sprint 11), promotion, key rotation.

### Slice A — Operator surface and local listing rehearsal

- Serves: `BACKLOG.md` "Content intake / operator script" row — proves the
  operator app can list a horse end to end.
- Entry state: `sandbox` main after the 2026-12-08 collapse commit; `engine_v2`
  `main` at `c9d5fc1` or later; local Supabase running on `:54422` at schema
  `00040`.
- Build: nothing new. Allowed paths: none in source; records only.
- Pass condition: on **local**, an existing seeded horse goes `/dsl/new` →
  readiness satisfied → narrative approved → `Publish` → appears on local
  `/marketplace` → `Take down` → `close_dsl`, and the closed row refuses further
  update (`00029`). On **prod**, the engine host refuses unauthenticated access.
- Gates:
  - `curl -s -o /dev/null -w '%{http_code}' https://engine-curious-dew-5954.fly.dev/` → `401`.
  - Local walk transcript (HTTP/SQL output) for each lifecycle step, including
    the refused post-close update (`23514`, "is closed and cannot be edited").
  - `just verify-db` in `engine_v2/website` → PASS.
- Evidence artifact: `EVIDENCE.md` with the raw outputs above and local
  screenshots of `/dsl/[id]` before and after publish.
- Manual or external step: Owner supplies an authenticated operator session only
  if a prod read-only look at `/dsl` is wanted; fallback is the unauthenticated
  `401` proof alone. No prod writes either way.
- Out of bounds: any prod write, any `engine_v2` source change, the prod DSL
  for Mulan.
- Hands to next slice: a recorded, repeatable operator lifecycle and the exact
  contradictions between it and `engine/OPERATIONS.md`.

### Slice B — Runbook sync and live Mulan check

- Serves: `CONTINUE.md` blocker "manual pack emailing" and the stale-runbook
  finding in `system-review` (archived).
- Entry state: Slice A evidence recorded.
- Build: edit `engine/OPERATIONS.md` in `engine_v2/website` so it matches the
  built app: Stripe live mode (not test); Resend sends buyer confirmation and
  founder sale emails, Investor Pack PDF attachment and delivery record stay
  manual (`archive-executed-pack.ts`, `record-pack-delivery.ts`); separate
  `/horses`, `/owners`, `/trainers`, `/dsl`, `/sales` screens; the current
  `available` readiness rule per `engine/src/lib/readiness.ts` and
  `00023_images_never_block.sql` (owner and trainer attached, commercial terms
  and distribution schedule set, registered horse, narrative approved — images
  never block, so every "three images minimum" line is removed); hold expiry via `expire-checkouts.yml`.
- Pass condition: every statement in the edited sections is either verified by a
  gate below or traceable to a source path; no remaining "test mode", "only
  operator screen is the DSL page" or "three images" text.
- Gates:
  - `pnpm verify` in `engine_v2/website` → exit 0.
  - `grep -niE 'test mode|only operator screen|three images|at least three' engine/OPERATIONS.md` → no match.
  - Read-only prod query: Mulan `status = available`, `stake_remaining = 4.90`,
    `min_stake = 0.10`, `step = 0.10`.
  - Public site `https://www.evolutionstables.nz/marketplace` → HTTP 200 and the
    Mulan card present.
- Evidence artifact: `EVIDENCE.md` with the diff commit SHA (code repo), gate
  outputs and the prod read-only row.
- Manual or external step: none.
- Out of bounds: pricing, legal templates, migrations, any other source file.
- Hands to next: a true runbook; Sprint 11 may start.

## Exit

Operator lifecycle proven locally, runbook matches code, prod unchanged.
Sprint closes by moving to `sessions/archive/` with an `INDEX.md` line.
