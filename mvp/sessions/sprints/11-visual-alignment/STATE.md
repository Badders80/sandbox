# Sprint 11 — Visual alignment

Status: EVIDENCE READY — Slice 0 accepted and locked; Slice 1 implemented at `08ee746` and awaiting Owner visual review.

## Next action

Owner reviews `evidence/11-1-desktop.png` and `evidence/11-1-mobile.png` against the reference sheet and the locked sheet contract in `website/DESIGN.md`. Owner either accepts Slice 1 or returns concrete visual fixes. Slice 2 does not start before that.

After Slice 1 acceptance, integrate the identity-first side quest (`e759296`, currently on `main`) with the isolated Slice 1 branch, resolve the expected purchase-file overlap, and re-run `pnpm verify`. Then Slice 2 is the identity gate and Slice 3 is the document reader.

## Position in the build

- **Scope source (sprint or BACKLOG row):** `BACKLOG.md` "Deferred to Sprint 11".
- **Depends on:** Owner/auditor acceptance of Slice 1.
- **Feeds:** Slice 2 document reader inside the pinned sheet body pane.

## Current position

- Slice 0 accepted by the Owner and locked (`86be6fd`).
- Slice 1 implementation committed at `08ee746` on branch `sprint-11/slice-1-sheet` (base `86be6fd`).
- The sheet is now one template for all five steps: pinned header, one scrolling pane, pinned footer, one back control, one close control.
- Step 1 is the two-up Price / Your stake card grid, the four-row figure list with its currency as a unit element, and the Syndicate Governance card.
- The page-scale heading, the duplicate Back row and the persistent horse/pricing card are gone.
- Every figure still comes from the engine quote; the reference sheet's stale numbers were not copied.
- `pnpm verify` exit 0 (website 240 tests, engine 490 passed / 1 skipped), design enforcement clean, purchase fences PASS.
- Identity-first side quest committed on `main` at `e759296`: Step 2 is KYC, Step 3
  is documents, and the KYC-verified legal name is the only name compiled into and
  signed on the PDS/SA. The signup `full_name` remains the system name.
- `pnpm verify` passes after the side quest (website 237 tests, engine 492 passed /
  1 skipped).
- The side quest is not deployed. It must be reconciled with the isolated Slice 1
  branch before Slice 2 execution.

## Decisions

- Visual pass is executed in six reviewable slices matching Steps 0–5 — Owner direction, 2026-12-08.
- Each slice stops for Owner visual review before the next slice — Owner direction, 2026-12-08.
- Backend, API, schema, legal-content and money-path work requires an explicit Owner decision before it enters a slice — Owner direction, 2026-12-08.
- Sprint 11 supports `subscription_float` only; `upfront` copy remains deferred — Owner ruling, 2026-12-08.
- Codex executes; Claude holds the Owner/planner/auditor role in a separate chat/tab — Owner, 2026-12-08.
- Slice 0 includes narrow `NavBar.tsx` event-mode wiring so `GET STARTED` opens sign-up without changing auth behaviour — execution-plan clarification, 2026-12-08.
- PDS/SA pre-purchase links are deferred because the existing listing projection has no document URLs and adding them would require backend scope — Slice 0 execution decision, 2026-12-08.
- Sprint 10 execution is deferred until after go-live and removed from Sprint 11's critical path — Owner, 2026-12-08.
- Slice 0 accepted and locked by the Owner, 2026-12-08.
- The reference sheet is a style guide with stale data: layout, wording and density are adopted; its figures are not — Owner, 2026-12-08.
- The sheet contract (title, eyebrow labels, one back control, sign out, definite shell height, pane gutters, currency unit, no number roll, Step 1 fine print) is locked in `website/DESIGN.md` — Owner, 2026-12-08.
- `website/tests/listings.test.ts` gained a scoped exemption for the two `status-active` uses DESIGN.md prescribes for the sheet; every other status key stays fenced out — Slice 1 execution decision, 2026-12-08.
- Slice 1 was built in an isolated worktree rather than the shared checkout, because a live agent session was editing the same two purchase files — Slice 1 execution decision, 2026-12-08.
- Owner side quest: swap identity and documents so KYC captures the legal name before document compilation. `full_name` remains the signup/system name; `kyc_verified_name` is the legal contract name. No inline purchase name confirmation remains — Owner, 2026-12-08.

## Artifacts

- Cast: `CAST.md`
- Plan: `PLAN.md`
- Execution: `EXECUTION.md`
- Evidence: `EVIDENCE.md`
- Screenshots: `evidence/11-0-desktop.png`, `evidence/11-0-mobile.png`, `evidence/11-0-entry-signup.png`, `evidence/11-1-desktop.png`, `evidence/11-1-mobile.png`

## Blockers

- Owner visual review of Slice 1.
- Reconcile side-quest commit `e759296` with `sprint-11/slice-1-sheet` before Slice 2.
