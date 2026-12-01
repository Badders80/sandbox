# Sprint 03 — Persistent website

Status: EVIDENCE READY — Slice A complete at `1b48d35`; independent audit pending

## Goal

Move the locally proven public and authenticated website surfaces to a persistent
Vercel preview using the accepted cloud Supabase pilot, with secure auth cookies,
RLS and rollback proven. Preview buying fails closed at both the page and API
boundaries until engine hosting is approved in a later sprint.

## Next action

The Owner runs the independent Slice A audit in a separate chat against
implementation commit `1b48d35`. `REVIEW.md` must be extended with a Slice A
verdict. Do not begin Slice B until the audit passes or its WARN is accepted.

## Current position

- Cast is locked in `CAST.md`: Owner Evo; Planner/Executor Codex in this chat;
  Auditor in a separate Owner-operated chat.
- Round 1 plan audit returned FAIL on the disabled-purchase boundary and evidence
  gate. Version 2 resolved all three findings and assigned the boundary change to
  Slice C.
- Round 2 returned WARN for one implementation-root command defect. Version 3 adds
  an explicit command-location contract; the Owner accepted the WARN conditions.
- Slice A is complete at `1b48d35`: preview deployment and rollback contracts exist,
  the environment matrix is explicit, all gates pass and evidence is recorded.
- Five sequential slices still require an audit between slices; Slice B has not begun.
- LAUNCH-DOD phase A is complete at `632198d`.
- The linked cloud pilot is at schema `00033`; migrations `00034` and `00035` are
  pending remote application.
- The accepted website already contains the SSR/middleware work. The stale
  "re-apply from stash" entry instruction has been retired.

## Entry conditions

- Sprint 01 passed Round 5 and Sprint 02 passed Round 8.
- Accepted baseline `632198d` is both local `HEAD` and `origin/dsl-sidequest`.
- Preview uses the cloud pilot only after backup and forward migration to `00035`.
- Cloud sales must remain zero and Mulan must remain a full 5.00 offered stake
  before preview work. Any mismatch stops for Owner disposition; Sprint 03 performs
  no destructive reset.
- Local development remains on local Supabase and its existing `.env.local`.
- The website receives only the cloud URL and publishable key; no service-role or
  Stripe secret may enter the website.

## Locked boundaries

- One slice, then one independent audit, then the next slice.
- Preview buying is fail-closed with `WEBSITE_BUY_ENABLED=false`: direct `/invest`
  renders a non-interactive disabled surface, every `/api/purchase/*` handler returns
  the locked 503 response, and no purchase request reaches the engine.
- No cloud reset, content edit, new sale, checkout, production alias, DNS or engine
  hosting.
- RLS evidence uses real cloud Auth sessions; service-role and cookie-shim evidence
  are rejected.
- A slice is not complete without current commands, named artifacts and `EVIDENCE.md`.

## Artifacts

- Cast: `CAST.md`
- Plan: `PLAN.md`
- Review: `REVIEW.md` (auditor creates)
- Execution: `EXECUTION.md` (created only for an approved slice)
- Evidence: `EVIDENCE.md` (created by the executor during the slice)
- Ideas: `IDEAS.md` (optional)

## Blockers

- Slice A must pass independent audit before Slice B begins.
- Vercel project access, cloud Supabase migration access and two test identities
  must be available at their respective slice gates.
