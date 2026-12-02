# Sprint 06 — Investor entry and purchase surface

Status: EVIDENCE READY — 06E executed at `7775a39`; independent audit pending
(2026-12-03)

## Next action

Owner runs the independent 06E audit against `7775a39` using the permanent
`sessions/sprints/AUDITOR-PROMPT.md`. Do not close Sprint 06 until it returns PASS.

## Position in the build

- **LAUNCH-DOD step:** F. Security and cutover — product surface before the public
  launch walk.
- **Depends on:** Sprint 05; Slices 0–D audited PASS.
- **Feeds:** Sprint 07 Slices B and C.
- **Execution order:** Sprint 06 (0–E) → activate Sprint 07 → 07-A → 07-B → 07-C.
  One active sprint at a time.

## Current position

- Slice 0 audit PASS in `REVIEW.md` Round 1.
- Slice A audit PASS in Round 2 at `04bdcd1`.
- Slice B audit PASS in Round 3 at `7a3188f`, including the live Google walk.
- Slice C audit PASS in Round 4 at `03fbc1e`; local schema is `00037`.
- Slice D audit PASS in Round 5 at `e63c3ac`.
- 06E is EVIDENCE READY at `7775a39`: the public trainer projection exposes
  approved profile fields and official links while `contact` and `other` remain
  inaccessible at the database grant layer.
- Migration `00038_public_trainer_profile.sql` is applied locally; `contact` and
  `other` return `401/42501` to anon.
- The Mulan Trainer tab shows Stephen Gray Racing, its company, location, bio,
  achievements and official links.
- Clean `7775a39` full gate: website 169, engine 482 passed / 1 skipped, both
  builds. Schema `00038`; `verify-db` passes.
- 21st review has 0 findings; axe has 0 violations; security review has no
  blocking finding.
- The horse-page Buy Now actions now open the existing `PurchaseJourney` in one
  responsive dialog; `/marketplace/[slug]/invest` remains the fallback and
  Stripe-return target.
- Modal state is carried by `?buy=1`, with trigger open, Back/Forward, direct deep
  links, Escape, overlay and close-button paths covered by the browser walk.
- The focus trap now ignores `display:none` responsive duplicates, and focus
  restoration is deferred until the closing pointer event completes.
- Clean `e63c3ac` full gate: website 165, engine 482 passed / 1 skipped, both
  builds. The dirty-worktree count is 168 because of three preserved Sprint 07
  tests.
- Stripe test-mode walk created one sale:
  `72749bcf-8185-49a6-8d37-6c25d4dd3e93`.

## Decisions

- **Plan acceptance:** Owner Evo confirmed Codex as Planner/Executor and the Owner
  as independent Auditor.
- **One modal:** desktop uses a centred capped dialog; below `sm` it is a
  full-screen, independently scrollable sheet.
- **History authority:** opening pushes `?buy=1`; closing uses Back semantics when
  the open state was added by the trigger, and removes the query on a direct deep
  link.
- **Authentication handoff:** unauthenticated Buy Now opens the shared GET STARTED
  dialog with the horse page plus `?buy=1`, so the modal reopens after auth.
- **Fallback preserved:** the `/invest` route remains the full-page and Stripe-return
  journey.
- **Visual alignment:** 06F remains withdrawn from sprint scope and returns
  post-launch from `../founder-review/README.md`.
- One active sprint only.

## Artifacts

- Cast: `CAST.md`
- Plan: `PLAN.md` v0.13, 06E evidence ready
- Execution: `EXECUTION.md` (06E)
- Review: Rounds 1–5 PASS; 06E audit pending
- Evidence: `EVIDENCE.md`; 06E artifacts are `evidence/slice-e-*`

## Blockers

- None in 06E execution. Independent audit is the next required gate.
