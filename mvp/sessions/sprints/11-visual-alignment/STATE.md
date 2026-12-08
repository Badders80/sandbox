# Sprint 11 — Visual alignment

Status: IN REVIEW — production is deployed at `main`/`93bba26`; Slice 2A KYC outcome completion is planned and awaiting Owner `go`.

## Next action

Review `PLAN.md` § Slice 2A. If accepted, execute Slice 2A from the latest
`main`; the real Stripe Identity walk becomes Slice 2A acceptance evidence, not
an isolated untracked test.

## Position in the build

- **Scope source (sprint or BACKLOG row):** `BACKLOG.md` "Deferred to Sprint 11".
- **Depends on:** Owner/auditor acceptance of Slice 1.
- **Feeds:** Slice 2A KYC outcome completion, then Slice 3 document reader.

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
- Integration branch `sprint-11/integration` merges `main` (`e759296`) and approved
  Slice 1 (`08ee746`) at merge commit `bcebcbb`.
- Full combined gate passes: website 242 tests, engine 492 passed / 1 skipped,
  typecheck, lint, all fences and both builds clean.
- Integrated preview confirms pinned Step 1 sheet, Step 2 KYC with verified legal
  name, Step 3 documents, and no 390px horizontal overflow.
- Independent review remediation committed at `bc5a0f6`: verified accounts with
  no captured legal name can re-run Identity; purchase entry returns to Terms;
  retired confirm-name routing removed from the active purchase entry.
- Review correction: Stripe document verification has no `options[document][name]`
  parameter. First/last names are automatic verified outputs for supported document
  checks; the code retrieves them with `expand[]=verified_outputs`.
- `93bba26` merges the green integration into `main`, adds the complete
  cent-level stake ladder, and sets the temporary `0.01%` Mulan test
  granularity. Production Vercel is `dpl_X1ejSxF3i1MjPCuxtNznFFgQUqub`
  (`syd1`) and Fly Engine is `v33` (`syd`).
- Production Supabase Mulan is `0.01%` min/step with `4.90%` remaining. Only the
  two commercial controls changed; remaining inventory and all other fields are
  unchanged.
- Slice 2A is planned as one bounded KYC slice: retain/resume the Stripe session,
  distinguish processing/requires-input/canceled/verified, persist the provider
  failure reason, send a redacted founder lead alert, and complete the Step 2
  recovery UI. No implementation has started.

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
- Slice 1 accepted by the Owner after the repaired local walk, 2026-12-08.
- The reference sheet is a style guide with stale data: layout, wording and density are adopted; its figures are not — Owner, 2026-12-08.
- The sheet contract (title, eyebrow labels, one back control, sign out, definite shell height, pane gutters, currency unit, no number roll, Step 1 fine print) is locked in `website/DESIGN.md` — Owner, 2026-12-08.
- `website/tests/listings.test.ts` gained a scoped exemption for the two `status-active` uses DESIGN.md prescribes for the sheet; every other status key stays fenced out — Slice 1 execution decision, 2026-12-08.
- Slice 1 was built in an isolated worktree rather than the shared checkout, because a live agent session was editing the same two purchase files — Slice 1 execution decision, 2026-12-08.
- Owner side quest: swap identity and documents so KYC captures the legal name before document compilation. `full_name` remains the signup/system name; `kyc_verified_name` is the legal contract name. No inline purchase name confirmation remains — Owner, 2026-12-08.
- Owner authorized production deployment and a temporary `0.01%` minimum and
  increment for low-value testing. Restore to `1.00%` minimum and `0.50%`
  increments after testing — Owner, 2026-12-09.
- Owner approved planning one additional sprint slice for KYC outcomes: returning
  users confirm the KYC-linked legal name; failed users receive a minimal failure
  screen; the founder receives the lead and Stripe failure reason; manual KYC
  approval is an out-of-band follow-up, not an automatic override — Owner,
  2026-12-09.
- Stripe Identity provider status is authoritative: `processing` is pending,
  `requires_input` is a recoverable check failure with `last_error`, `canceled` is
  restartable rather than fraud, and retries should reuse the retained session and
  its refreshed URL — Stripe Identity guidance checked 2026-12-09.

## Artifacts

- Cast: `CAST.md`
- Plan: `PLAN.md`
- Execution: `EXECUTION.md`
- Evidence: `EVIDENCE.md`
- Screenshots: `evidence/11-0-desktop.png`, `evidence/11-0-mobile.png`, `evidence/11-0-entry-signup.png`, `evidence/11-1-desktop.png`, `evidence/11-1-mobile.png`

## Blockers

- Slice 2A awaits Owner acceptance of the written plan; no code has changed.
- One real Stripe KYC name-capture walk remains acceptance evidence for Slice 2A.
- Temporary `0.01% / 0.01%` Mulan settings must be restored to `1.00% / 0.50%`
  after testing.
