# Sprint execution — Sprint 11 — Slice 0

Status: EVIDENCE READY

## Baseline

- Branch: `main`
- Commit: `245a65e852c18bbc0704df0adf2ef6154664022b`
- Worktree: clean before execution; `website/.21st/` is generated design-context
  tooling and is not a slice product change.
- Plan version/commit: `3400457` or later
- Implementation commit: `86be6fd`
- Review verdict: Owner accepted the six-slice plan in chat, 2026-12-08; Slice 0 audit pending
- Cast (`CAST.md`): executor = Codex desktop agent; auditor = Claude separate chat/tab

## Read first

- `/home/evo/sandbox/mvp/CONTINUE.md`
- `sessions/sprints/11-visual-alignment/CAST.md`
- `sessions/sprints/11-visual-alignment/STATE.md`
- `sessions/sprints/11-visual-alignment/PLAN.md`
- `sessions/sprints/11-visual-alignment/EXECUTION.md`
- Every target source and test file for Slice 0

## Slice contract

- Slice: `11-0` — Horse page and entry gate
- Contract: `PLAN.md` § Slice 0

## Run binding

- Executor harness/model: Codex desktop agent
- Worktree and baseline commit: `/home/evo/evolution/engine_v2/website`,
  `main` at `245a65e`
- Environment: local Next.js development server and local website data
- Commands to reproduce: named below and in the Slice 0 contract

## Bounds

- Source files allowed:
  - `website/src/components/HorseConversion.tsx`
  - `website/src/components/auth/EntryGateModal.tsx`
  - `website/src/components/NavBar.tsx` for entry-mode wiring only
  - `website/src/components/purchase/PurchaseModalTrigger.tsx` for
    `open-entry-gate` mode wiring only
  - `website/src/app/marketplace/[slug]/page.tsx` only if existing listing data
    can supply PDS/SA links without a backend change
  - `.21st/` generated design-context metadata, only if retained by the UI-build
    workflow
- Tests allowed:
  - `website/tests/purchase-modal.test.ts`
  - `website/tests/auth-entry.test.ts`
  - `website/tests/entry-gate.test.ts`
- Files explicitly out of bounds: APIs, auth actions, database, migrations,
  legal templates, purchase shell, Steps 1–5 and money-path code.

## Implementation contract

- Existing behaviour to preserve: live buy trigger, signed-in direct entry,
  anonymous inline authentication, mobile handoff, modal URL state, keyboard and
  focus trap, listing statuses.
- Framework/library constraints: Next.js 15, React 19, Tailwind v4 and named
  design tokens only.
- Data authority: existing listing and account projections.
- Placeholder policy: never fake live listing or auth state; use existing local
  data or preview fixtures.
- Prohibited shortcuts: no raw palette values, no backend additions, no legacy
  component port, no second CTA pattern.

## Gates

- `pnpm --filter website test -- tests/purchase-modal.test.ts tests/auth-entry.test.ts tests/entry-gate.test.ts`
  → exit 0.
- `pnpm run test:design` → clean.
- `pnpm run test:purchase-fences` → PASS.
- `pnpm verify` → exit 0.
- Desktop 1280×900 and mobile 390×844 captures for the horse page.
- Entry gate captured in sign-up mode.
- `just -f sessions/sprints/justfile check-sprint 11-visual-alignment` → PASS.

## Audit binding

- Environment/preconditions: local dev server; screenshots must identify the
  implementation commit.
- Commands the auditor must reproduce: the targeted test command, design and
  purchase fences, `pnpm verify`, and the sprint freshness gate.

## Evidence

Update `sessions/sprints/11-visual-alignment/EVIDENCE.md` with the implementation
commit SHA, record commit SHA(s), command output, screenshot paths and any
mocked/configured/blocked distinctions.

## Stop conditions

- Any required gate cannot pass after three focused fixes.
- PDS/SA links require a backend or projection change.
- The change would enter the purchase shell or Steps 1–5.
- A target file materially diverges from the baseline.

## Completion response

Report only what was implemented, what passed, any remaining limitations, the
implementation and record commit SHAs, and the exact next Owner/audit action.
