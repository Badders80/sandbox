# Independent audit — Sprint 06 Slice A

## Assignment

Audit only Slice A of Sprint 06 against:

- audit baseline: `4e244bf946de4e13126c00ac1d2b3f326684a7be`
- implementation commit: `04bdcd11ec2d0eccc278e3ec117c4a75e017ef75`

Do not modify application code, plan scope, or accepted evidence during the
audit. Do not start Slice B. Do not audit or execute Sprint 07.

The Owner is the independent Auditor. Record the verdict and evidence in
`REVIEW.md` as a new round.

## Read first

- `/home/evo/sandbox/mvp/CONTINUE.md`
- `CAST.md`, `STATE.md`, and `REVIEW.md`
- `PLAN.md` § Slice A
- `EXECUTION.md`
- `EVIDENCE.md` Slice A
- the commit diff and every changed file named below

## Clean worktree

The shared worktree contains preserved, unrelated Sprint 07 Slice A changes. Do
not use it for a clean-commit gate replay.

Create a detached worktree in the engine repository:

```bash
git -C /home/evo/evolution/engine_v2/website worktree add --detach \
  /tmp/sprint06-slice-a-04bdcd1 \
  04bdcd11ec2d0eccc278e3ec117c4a75e017ef75
```

Copy the existing local environment file before running gates:

```bash
cp /home/evo/evolution/engine_v2/website/website/.env.local \
  /tmp/sprint06-slice-a-04bdcd1/website/.env.local
```

The copied file must remain untracked and its values must not enter chat, logs or
git. Run all implementation gates from
`/tmp/sprint06-slice-a-04bdcd1`.

## Commit boundary

Inspect:

```bash
git show --stat --oneline 04bdcd11ec2d0eccc278e3ec117c4a75e017ef75
git diff --stat 4e244bf946de4e13126c00ac1d2b3f326684a7be..04bdcd11ec2d0eccc278e3ec117c4a75e017ef75
git diff --check 4e244bf946de4e13126c00ac1d2b3f326684a7be..04bdcd11ec2d0eccc278e3ec117c4a75e017ef75
```

Confirm that exactly these five files are in the commit:

- `scripts/probe-00036.sql`
- `scripts/verify-db.sh`
- `supabase/migrations/00036_account_names.sql`
- `website/tests/auth-entry.test.ts`
- `website/tests/name-model.test.ts`

Review the diff against the Slice A contract. Reject scope creep or changes that
can infer a legal name from email or Google display `name`.

## Gates

From `/home/evo/sandbox/mvp`, re-run:

```bash
just -f sessions/sprints/justfile check-sprint 06-investor-entry
```

From the clean implementation worktree, re-run the Slice A gates:

```bash
pnpm --dir website exec vitest run tests/name-model.test.ts
supabase migration up --local
just verify-db
pnpm verify
git diff --check
```

Expected clean-commit result:

- targeted name-model tests: 5 passed;
- local schema: `00036`;
- database probes: all pass;
- engine: 482 passed, 1 skipped;
- website: 144 passed;
- both builds complete.

The dirty shared-worktree log reports 149 website tests because it includes five
uncommitted Sprint 07 `engine-client-auth.test.ts` tests. That count is not clean
`04bdcd1` evidence.

## Review output

Write a new `REVIEW.md` round that includes:

- reviewed plan version and both commit SHAs;
- the auditor and harness;
- the governance gate result;
- each re-run gate with current raw result and whether it matches `EVIDENCE.md`;
- the five-file diff boundary result;
- findings with severity, file and line evidence, and required action;
- an explicit `PASS`, `WARN`, or `FAIL` decision;
- confirmation that no application code was modified.

A `PASS` is valid only if the clean worktree, commit boundary, evidence and all
Slice A gates agree.
