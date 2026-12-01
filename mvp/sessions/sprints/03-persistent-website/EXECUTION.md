# Sprint execution — 03-persistent-website — Slice A

Status: AUDITED PASS — Slice A accepted; no further action

## Baseline

- Implementation branch: `purchase-journey-visual`
- Baseline commit: `632198d`
- Slice A implementation commit: `1b48d35`
- Implementation worktree: no tracked modifications; existing untracked
  `evidence/banner/*.pdf` and `website/.impeccable/` must be preserved
- Plan: `PLAN.md` version 3
- Plan approval commit: sandbox `49c7844`
- Review verdict: Round 3 Slice A PASS accepted by Owner Evo on 2026-12-01
- Cast: Planner/Executor = Codex in this chat; Auditor = separate Owner-operated chat

## Read first

- `/home/evo/sandbox/mvp/LAUNCH-DOD.md`
- `/home/evo/sandbox/mvp/DOD.md`
- `/home/evo/sandbox/mvp/CONTINUE.md`
- `/home/evo/sandbox/mvp/sessions/sprints/README.md`
- This sprint's `CAST.md`, `STATE.md`, `PLAN.md`, `REVIEW.md` and `EVIDENCE.md`
- `website/.env.example` in full before editing

The absolute entry path is `/home/evo/sandbox/mvp/CONTINUE.md`. Implementation
commands run from `/home/evo/evolution/engine_v2/website`; sprint-governance
commands run from `/home/evo/sandbox/mvp`.

## Slice contract

- Slice name: A — Environment and rollback contract
- Serves: LAUNCH-DOD B step 6 and the deployment preconditions for steps 4–5
- Entry state: accepted implementation baseline `632198d`; cloud read-only at
  `00033`; no preview deployment or rollback documentation
- Build: add `website/docs/PREVIEW-DEPLOYMENT.md` and
  `website/docs/CLOUD-LOCAL-ROLLBACK.md`; clarify `website/.env.example` with an
  explicit local/preview contract; document secrets, commands, stop conditions,
  expected observations and evidence
- Pass condition: an operator can configure local and Vercel preview independently
  and execute deployment/local rollback from the written procedure
- Evidence artifact: `evidence/slice-a-env-contract.log`
- Hands to next slice: an approved environment/rollback contract with no secret values

## Bounds

- Source files allowed: `website/.env.example`, `website/docs/PREVIEW-DEPLOYMENT.md`,
  `website/docs/CLOUD-LOCAL-ROLLBACK.md`
- Tests allowed: none; documentation-only source slice
- Files explicitly out of bounds: all `website/src`, `website/tests`, `engine/src`,
  `supabase`, deployment configuration, `.env.local`, cloud data and auth users

## Implementation contract

- Existing behavior to preserve: no application runtime changes; local development
  remains local; preview buying remains disabled and fail-closed in later Slice C work
- Framework/library constraints: no dependency or deployment-config changes
- Data authority: cloud pilot `sjzhbssggonojtodcuzb` for preview; local Supabase for
  local development
- Placeholder policy: variable names and examples only; never values or credentials
- Prohibited shortcuts: copying `.env.local`, printing keys, reusing local values in
  preview, using a service-role key in the website or claiming deployment/rollback ran
- Documentation must state: code commands run from the implementation root; sprint
  gates run from the MVP root; preview evidence runs from the Sprint root

## Gates

From `/home/evo/evolution/engine_v2/website`:

- `pnpm -C website test` → exit 0
- `pnpm -C website build` → exit 0
- `pnpm verify` → exit 0
- `git diff --check` → exit 0
- `test -s website/docs/PREVIEW-DEPLOYMENT.md` → exit 0
- `test -s website/docs/CLOUD-LOCAL-ROLLBACK.md` → exit 0
- `rg -n 'SUPABASE_SERVICE_ROLE_KEY|STRIPE_SECRET_KEY' website/src website/.env.example`
  → no matches (exit 1 from `rg` is the expected no-match result)

From `/home/evo/sandbox/mvp/sessions/sprints/03-persistent-website`:

- Record the redacted environment matrix and all above command/output pairs in
  `evidence/slice-a-env-contract.log`

From `/home/evo/sandbox/mvp`:

- `just -f sessions/sprints/justfile check-sprint 03-persistent-website` → exit 0
  after `EVIDENCE.md` and `STATE.md` are updated

## Audit binding

- Auditor must re-run every gate from the stated root.
- The secret scan is expected to find no matches from the implementation root.
- Sprint governance commands are expected from the MVP root.
- No deployment, cloud migration or browser walk is part of Slice A.

## Evidence

`EVIDENCE.md` must record:

- implementation branch and commit with any uncommitted documentation paths;
- current command output from every gate;
- the exact files changed;
- a redacted local/preview environment-variable matrix;
- docs existence and secret-scan results;
- mocked/configured/blocked distinctions and residual risks.

## Stop conditions

- Any tracked implementation file outside the three allowed paths changes.
- A gate fails after three focused fixes.
- Documentation requires a credential or live deployment to prove its content.
- Any task would begin Slice B, cloud migration or deployment.

## Completion response

Report only what was implemented, commands that verified it, remaining
configured/blocked items and the exact next audit. Do not claim Sprint 03 complete.

## Standard handoff line

```text
Completed: The audit on Slice A of /home/evo/sandbox/mvp/sessions/sprints/03-persistent-website (commit 1b48d35) was run and PASS; Next: rotate the exposed cloud database password and prepare Slice B execution.
```
