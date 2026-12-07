# Sprint 01 — Purchase journey

Status: COMPLETE — Round 6 audit PASS; closed 2026-11-30 (see CONTINUE.md)

## Current state

- Fixture-backed visual shell exists at
  `/marketplace/mulan-the-brave/invest`.
- The three investor stages and major states are implemented.
- The accepted baseline is `purchase-journey-visual@bcbdae1`.
- A Gemma3 execution attempt left an uncommitted, non-compiling worktree.
- The attempt is rejected in `REVIEW.md`; it must not be continued.
- `PLAN.md` defines the full sprint.
- `EXECUTION.md` defines Slice A only.
- `EVIDENCE.md` has no accepted evidence for the failed attempt.

## Next action

The owner must preserve or discard the failed uncommitted attempt. Return to a
clean worktree at `bcbdae1`, then execute Slice A from `EXECUTION.md`. Stop after
Slice A and update `EVIDENCE.md`.

## Artifacts

- Plan: `PLAN.md`
- Execution: `EXECUTION.md`
- Review: `REVIEW.md`
- Evidence: `EVIDENCE.md`
- Ideas: `IDEAS.md`

## Decisions

- Auth is required before documents are compiled.
- Terms may be reviewed before auth.
- Google users must confirm their full legal name.
- PDS and SA require end-of-document review before acceptance.
- A KYC legal-name mismatch blocks automatic checkout and becomes an operator
  exception.

## Blockers

- Failed worktree disposition is required before new execution.
- Google OAuth provider configuration is not present locally.
- `STRIPE_WEBHOOK_SECRET` is not present in `engine/.env.local`.
- Stripe Identity test access must be confirmed.

Do not mark the sprint approved or complete until a clean implementation passes
Slice A review and evidence.
