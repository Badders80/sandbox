# Sprint execution — 06-investor-entry — Slice A

Status: evidence ready — Slice A executed; independent audit pending

## Baseline

- Branch: `purchase-journey-visual`
- Commit: `4e244bf946de4e13126c00ac1d2b3f326684a7be`
- Implementation commit: `04bdcd11ec2d0eccc278e3ec117c4a75e017ef75`
- Slice 0: audit PASS, `REVIEW.md` Round 1.
- Plan version: `PLAN.md` v0.8.
- Worktree: preserve the pre-existing five modified files, banner PDFs and
  `website/.impeccable/`.
- Cast: executor = Codex (GPT-5); auditor = Owner-run independent chat.

## Slice contract

- Slice: `A` — Name model
- Contract: `PLAN.md` § Slice A

## Read first

- `supabase/migrations/00006_accounts.sql`
- `supabase/migrations/00012_accounts_signup.sql`
- `supabase/migrations/00034_legal_name_confirmation.sql`
- `website/tests/auth-entry.test.ts`
- `website/tests/purchase-flow.test.ts`
- `website/src/lib/auth.ts`
- `scripts/verify-db.sh`
- existing `scripts/probe-*.sql`

## Bounds

- Source allowed: `supabase/migrations/00036_account_names.sql`.
- Tests allowed: `website/tests/name-model.test.ts`,
  `website/tests/auth-entry.test.ts`, `scripts/probe-00036.sql`.
- Test binding allowed: `scripts/verify-db.sh` schema version.
- Out of bounds: sales, executed packs, purchase UI, entry-gate modal, live
  credentials and destructive rewrites of legacy `full_name`.

## Gates

- Targeted `tests/name-model.test.ts`.
- `supabase migration up --local` reaches schema `00036`.
- `just verify-db` passes, including the name-model probe.
- DB probe proves no-name signup succeeds and leaves legal confirmation null.
- `pnpm verify` passes.
- `git diff --check` and `check-sprint` pass.

## Evidence

Write current outputs to `EVIDENCE.md` and `evidence/slice-a-*`.
No row-level personal data or credentials enter evidence.

## Completion

Report implementation, verification, deviations and the Slice A auditor prompt.
Do not start Slice B.
