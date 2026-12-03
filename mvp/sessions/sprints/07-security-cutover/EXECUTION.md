# Sprint execution — 07-security-cutover — Slice E

Status: blocked — Google rejects the cutover callback with redirect_uri_mismatch

## Baseline

- Branch: `purchase-journey-visual`
- Commit: `35e1f98dab6f449ccc2d48205c6d8da2391c6c32` (07E branded Google sign-in)
- Worktree: preserve unrelated `.gitignore`, `.21st/`, banner PDFs,
  `website/.gitignore` and `website/.impeccable/` files.
- Plan version: `PLAN.md` v1.6, approved 2026-12-03.
- Review verdict: Slice 07A Round 1 PASS (`a705c7e`); Slice 07B Round 2 PASS (`5e22d6f`); Slice 07D Round 3 PASS.
- Cast: executor = Codex current chat; independent audit per executed slice.

## Slice contract

- Slice: `07E` — Branded Google sign-in before the live walk
- Contract: `PLAN.md` § Slice E

## Run binding

- Implementation root: `/home/evo/evolution/engine_v2/website`.
- Production project: `evolution-3-0`, `prj_xxztNQporsqCJxd35MgrbaN7gqtB`.
- Current checkout link: `evolution-3-0-money-preview`, which is out of bounds for
  the production candidate.
- Prior deployment: `dpl_BWbb5WCLy3CwCxpNYNnH6VEqB28H`.
- Final 07E candidate: `dpl_4ad1GeAMBVQ4gbgE4kQZk3o9cwyT` (READY).
- `www` now points to the 07D candidate; apex redirects to `www`; `cutover`
  remains on the prior deployment for rollback.
- Buying remains disabled throughout 07E.

## Bounds

- Allowed: app-mediated Google routes, focused tests, no-domain Vercel candidate,
  Production OAuth env names, redirect-URI registration, browser evidence and
  governance records.
- Out of bounds: Supabase Google provider configuration, email/password auth,
  database migrations or mutation, custom domains, OAuth consent-screen branding
  or verification, the purchase flow and any `www`/apex alias change.

## Gates

- `pnpm verify` → exit 0.
- Ported Google OAuth tests → pass.
- Browser desktop/mobile consent walk → consent names `evolutionstables.nz`.
- Google authorization request and page/HAR contain no `*.supabase.co` or secret.
- Email sign-in and entry-gate tests → pass.
- `cutover` alias current → candidate → current rehearsal → pass.
- `www` and apex pointers remain unchanged.
- `just -f sessions/sprints/justfile check-sprint 07-security-cutover` → PASS.
- Evidence artifacts named in `PLAN.md` § Slice C.

## Audit binding

- Auditor re-runs every Slice E gate and checks the app-mediated flow, return path,
  inline error mapping, deployment boundary and absence of Supabase host leakage.
- Secret values must never be printed.
- Prior deployment, candidate deployment and final alias pointers must match the
  evidence byte-for-byte.

## Stop conditions

- Any `www`/apex alias movement or buy-flag change would occur.
- Candidate needs Supabase provider configuration or database mutation.
- Any required gate fails after three focused fixes.
