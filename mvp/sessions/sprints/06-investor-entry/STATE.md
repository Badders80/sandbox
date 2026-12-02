# Sprint 06 — Investor entry and purchase surface

Status: BLOCKED — Slice B code/email/recovery gates pass; Google provider and live
walk are unavailable (2026-12-03)

## Next action

Owner supplies the Google OAuth client ID/secret and redirect URIs, enables the
provider, and runs the Slice B Google signup walk. Do not start Slice C until
Slice B returns PASS.

## Position in the build

- **LAUNCH-DOD step:** F. Security and cutover — product surface before the public
  launch walk.
- **Depends on:** Sprint 05; Slice 0 and Slice A audited PASS.
- **Feeds:** Sprint 07 Slices B and C.
- **Execution order:** Sprint 06 (0–F) → activate Sprint 07 → 07-A → 07-B → 07-C.
  One active sprint at a time.

## Current position

- Slice 0 audit PASS in `REVIEW.md` Round 1.
- Slice A audit PASS in `REVIEW.md` Round 2 at `04bdcd1`; its clean run recorded
  146 website tests, 482 engine tests and 1 skipped.
- Slice B plan reviewed at v0.9 and executed through the local code/email gates.
- Both desktop and mobile `GET STARTED` actions open one accessible entry-gate
  modal; the 390×844 mobile sheet is full-screen and axe reports zero violations.
- Email signup returns to the originating path with one account row, first/last
  names, composed `full_name`, and null legal-name confirmation.
- Forgot-password and recovery work end to end through local Mailpit and update
  the password before returning to MyStable.
- The dirty shared-worktree full gate passes: website 154, engine 482 passed / 1
  skipped, both builds. Three preserved Sprint 07 tests account for the difference
  from the expected clean Slice B count of 151.
- Google provider reports `external.google=false`; no client values are available.
  This is the only Slice B blocker.

## Decisions

- **Plan acceptance:** Owner Evo confirmed Codex as Planner/Executor and the Owner
  as independent Auditor.
- **Slice A review:** the 00034 signup-confirmation assertion was superseded by the
  current step-2 confirmation model.
- **Name authority:** `full_name` remains the PDS/SA and signature authority.
  First/last are capture fields; legal-name confirmation happens later.
- **No inference:** email and Google display text never become legal-name fields.
- **Visual alignment (2026-12-03):** the deferred restyle is Slice F (`06F`),
  run after E and before Sprint 07 Slice C; no third-party design system.
- One active sprint only. Sprint 07 activates after Sprint 06 completes.
- PII export lifecycle remains encrypted, 0600 and Owner-only.

## Artifacts

- Cast: `CAST.md`
- Plan: `PLAN.md` v0.10, Slice F added; Slice B executed through local gates
- Execution: `EXECUTION.md` (Slice B)
- Review: Slice 0 and A PASS; Slice B audit not started
- Evidence: `EVIDENCE.md`; Slice B artifacts are `evidence/slice-b-*`

## Blockers

- Google OAuth client ID/secret and redirect URIs are absent; provider remains
  disabled and the live Google signup walk cannot run.
- Slice C waits for Slice B PASS.
