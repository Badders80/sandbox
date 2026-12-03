# Sprint execution — 07-security-cutover — Slice D

Status: blocked — anonymous evidence complete; signed-in walk requires an authenticated Google session

## Baseline

- Branch: `purchase-journey-visual`
- Commit: `e363b593fbbbc87297f344b7af5f34167353adb2` (07D signed-in CTA fix)
- Worktree: preserve unrelated `.gitignore`, `.21st/`, banner PDFs,
  `website/.gitignore` and `website/.impeccable/` files.
- Plan version: `PLAN.md` v1.5, approved 2026-12-03.
- Review verdict: Slice 07A Round 1 PASS (`a705c7e`); Slice 07B Round 2 PASS (`5e22d6f`); Slice 07D Round 3 PASS.
- Cast: executor = Codex current chat; independent audit per executed slice.

## Slice contract

- Slice: `07D` — Account state before the live walk
- Contract: `PLAN.md` § Slice D

## Run binding

- Implementation root: `/home/evo/evolution/engine_v2/website`.
- Production project: `evolution-3-0`, `prj_xxztNQporsqCJxd35MgrbaN7gqtB`.
- Current checkout link: `evolution-3-0-money-preview`, which is out of bounds for
  the production candidate.
- Prior deployment: `dpl_BWbb5WCLy3CwCxpNYNnH6VEqB28H`.
- Final 07D candidate: `dpl_8sStaf9xSzijajzP2cbDp7AxVejz` (READY).
- `www` now points to the 07D candidate; apex redirects to `www`; `cutover`
  remains on the prior deployment for rollback.
- Buying remains disabled throughout 07D.

## Bounds

- Allowed: account-state source, focused tests, no-domain Vercel candidate,
  staging alias rehearsal, browser evidence and governance records.
- Out of bounds: `www`/apex changes, buy enabled, live payment, Identity start,
  database migration or mutation, account deletion, auth-provider configuration,
  launch inventory edit and deletion of the prior deployment.

## Gates

- `pnpm verify` → exit 0.
- `bash scripts/assert-design-tokens.sh` → exit 0.
- Focused Vitest coverage for header state, dialog close/focus and auth errors →
  pass.
- Browser desktop/mobile walk for anonymous, signed-in, close paths, focus return
  and originating `next` path → pass with screenshots.
- New candidate inspection → READY, Production target and expected commit.
- `cutover` alias current → candidate → current rehearsal → pass; final pointer
  returns to the prior deployment.
- `www` and apex pointers remain unchanged.
- `just -f sessions/sprints/justfile check-sprint 07-security-cutover` → PASS.
- Evidence artifacts named in `PLAN.md` § Slice C.

## Audit binding

- Auditor re-runs every Slice D gate and checks the mergeable diff, browser states,
  account-name projection, auth error mapping and deployment boundary.
- Secret values must never be printed.
- Prior deployment, candidate deployment and final alias pointers must match the
  evidence byte-for-byte.

## Stop conditions

- Any `www`/apex alias movement or buy-flag change would occur.
- Candidate needs database mutation, auth-provider configuration or live payment.
- Any required gate fails after three focused fixes.
