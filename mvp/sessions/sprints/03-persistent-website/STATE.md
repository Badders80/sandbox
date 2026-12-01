# Sprint 03 — Persistent website

Status: EXECUTING — Slice D; cloud Auth and RLS proof in progress

## Goal

Move the locally proven public and authenticated website surfaces to a persistent
Vercel preview using the accepted cloud Supabase pilot, with secure auth cookies,
RLS and rollback proven. Preview buying fails closed at both the page and API
boundaries until engine hosting is approved in a later sprint.

## Next action

Configure cloud Auth for the preview origin, create only the two approved test
identities, prove real browser login/cookie refresh and run the own/cross-user/
anonymous RLS probes. Then record evidence and stop for Slice D audit.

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
- Round 3 audited Slice A PASS at `1b48d35`; the Owner accepted the same-chat audit
  exception for this slice only.
- Slice B is complete: a 424,577-byte custom backup was verified; migration dry-run
  listed only `00034`/`00035`; both migrations applied; remote schema is `00035`.
- Postflight data is unchanged: 6 horses, 4 parties, 5 party roles, 1 DSL,
  1 published DSL, 0 sales, 0 checkouts, Mulan 5.00 listed / 5.00 remaining.
- Slice B passed audit (Round 4); the Owner accepted the same-chat exception.
- Slice C is complete. Vercel project `evolution-3-0-preview` serves
  deployment `dpl_CLg6xKSyDbZ971KLmra6DPaskYaq` at target `preview`.
- Slice C passed audit (Round 5); the Owner accepted the same-chat exception.
- Public reads are 200; `/invest` is explicitly disabled; all five purchase probes
  return the locked 503; browser/HAR evidence shows zero purchase requests.
- Slice D is executing against the same preview and cloud schema `00035`.
- LAUNCH-DOD phase A is complete at `632198d`.
- The linked cloud pilot is at schema `00035`; migrations `00034` and `00035` are
  applied remotely.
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

- Slices A–C are accepted. Slice D is executing under approved plan v7.
- Vercel project access and cloud Supabase migration access are confirmed. Two test
  identities are still required for Slice D.

## Security incident

On 2026-12-01, `supabase db dump --linked --dry-run` printed the current database
password in command output. The password is considered exposed. The Owner accepted
temporary continued use and requires all passwords to be rotated at the end of this
work stream. Plan v5 prohibits repeating that dry-run command.
