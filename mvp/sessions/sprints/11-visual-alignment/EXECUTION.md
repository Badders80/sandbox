# Sprint execution — Sprint 11 — Slice 1

Status: EVIDENCE READY

## Baseline

- Branch: `main`
- Commit: `86be6fd852c18bbc0704df0adf2ef6154664022b` (Slice 0, accepted and locked)
- Plan version/commit: `3400457` or later
- Implementation commit: `08ee746`
- Review verdict: Owner accepted the six-slice plan in chat, 2026-12-08; accepted
  and locked Slice 0 in chat, 2026-12-08; Slice 1 audit pending
- Cast (`CAST.md`): executor = Claude in the Owner's chat (Owner direction,
  2026-12-08, "amend DESIGN.md and build step 1"); auditor = Owner visual review

## Read first

- `/home/evo/sandbox/mvp/CONTINUE.md`
- `sessions/sprints/11-visual-alignment/CAST.md`
- `sessions/sprints/11-visual-alignment/STATE.md`
- `sessions/sprints/11-visual-alignment/PLAN.md`
- `sessions/sprints/11-visual-alignment/EXECUTION.md`
- `website/DESIGN.md` § "Purchase flow — modal sheet and step compositions"

## Slice contract

- Slice: `11-1` — Pinned sheet and Step 1 terms
- Contract: `PLAN.md` § Slice 1, extended by the sheet contract locked in
  `website/DESIGN.md` (Owner, 2026-12-08)

## Run binding

- Executor harness/model: Claude (Opus 5.5) in the Owner's Code tab
- Worktree and baseline commit: `/home/evo/evolution/engine_v2-worktrees/sprint11-slice1`,
  branch `sprint-11/slice-1-sheet`, base `86be6fd`
- Why a worktree: a live Codex session was editing `PurchaseJourney.tsx` and
  `PurchaseModalTrigger.tsx` in the shared checkout at the same time
- Environment: local website dev server (`:3100`), local engine (`:3001`), local
  Supabase. The shared checkout's env files were not modified; the worktree
  carries gitignored local-only values (`WEBSITE_BUY_ENABLED=true`, a local
  engine internal token, dummy Cloudflare Access values)

## Bounds

- Source files allowed:
  - `website/DESIGN.md` — the sheet contract (Owner-approved amendment)
  - `website/src/components/purchase/PurchaseModalTrigger.tsx`
  - `website/src/components/purchase/PurchaseJourney.tsx`
  - `website/src/components/purchase/Step1Terms.tsx`
  - `website/tests/purchase-journey-visual.test.ts`
  - `website/tests/listings.test.ts` — the scoped status-key fence exemption
- Files explicitly out of bounds: APIs, auth actions, database, migrations,
  legal templates, pricing, the money path, Steps 2–5 internals, and the route
  page.

## Implementation contract

- Existing behaviour to preserve: live buy trigger, signed-in direct entry,
  anonymous inline authentication, mobile handoff, modal URL state, keyboard and
  focus trap, listing statuses, quote selection and stake sync.
- Framework/library constraints: Next.js 15, React 19, Tailwind v4 and named
  design tokens only.
- Data authority: existing listing and account projections. The engine quote is
  the only source of a figure; the reference sheet's numbers were not copied.
- Placeholder policy: never fake live listing or auth state.
- Prohibited shortcuts: no raw palette values, no backend additions, no legacy
  component port, no second CTA pattern, no copy of the reference sheet's
  palette, typography, radii, shadows or timings.

## Gates

- `pnpm --filter website test -- tests/purchase-modal.test.ts tests/purchase-journey-visual.test.ts`
  → exit 0 (26 files, 240 tests).
- `pnpm run test:design` → clean.
- `pnpm run test:purchase-fences` → PASS.
- `pnpm verify` → exit 0.
- Desktop 1280×900 and mobile 390×844 captures for the sheet.
- Open/close and long-content containment check in the browser.

## Audit binding

- Environment/preconditions: local dev server; screenshots must identify the
  implementation commit.
- Commands the auditor must reproduce: the targeted test command, design and
  purchase fences, `pnpm verify`, and the sprint freshness gate.

## Evidence

`sessions/sprints/11-visual-alignment/EVIDENCE.md` section `11-1` with the
implementation commit SHA, command output, screenshot paths and the
mocked/configured/blocked distinctions.

## Stop conditions

- Any required gate cannot pass after three focused fixes.
- The change would enter the purchase shell's money path, an API, the database
  or Steps 2–5 internals.
- A target file materially diverges from the baseline.

## Completion response

Report only what was implemented, what passed, any remaining limitations, the
implementation and record commit SHAs, and the exact next Owner/audit action.
