> Historical record only. Do not use this file to start an audit.
> The permanent audit prompt is `../AUDITOR-PROMPT.md`.

# Independent audit — Sprint 06 Slice C

## Assignment

Audit only Slice C — inline legal-name confirmation and the KYC mismatch loop —
against:

- baseline commit: `7a3188f`
- implementation commit: `03fbc1e`

Do not modify application code or accepted evidence. Do not start Slice D.
Record the verdict in `REVIEW.md` as Round 4.

## Clean worktree

```bash
git -C /home/evo/evolution/engine_v2/website worktree add --detach \
  /tmp/sprint06-slice-c-03fbc1e 03fbc1e
```

Copy `/home/evo/evolution/engine_v2/website/website/.env.local` into the clean
worktree and run `pnpm install --frozen-lockfile` from its root.

## Commit boundary

Confirm 27 files, exactly the Slice C migration, engine/website code, tests and
probe. Confirm no Sprint 07 access-binding files were added.

Confirm migration `00037_verified_name.sql` contains no credential and the RPC
uses `auth.uid()` plus a verified-name comparison.

## Gates

From `/home/evo/sandbox/mvp`:

```bash
just -f sessions/sprints/justfile check-sprint 06-investor-entry
```

From the clean worktree:

```bash
pnpm --dir website exec vitest run tests/name-confirm.test.ts tests/kyc-mismatch.test.ts
pnpm --dir engine exec vitest run tests/purchase.test.ts tests/stripe-webhook.test.ts
pnpm verify
git diff --check
```

Expected clean result:

- Slice C targeted website tests: 9 passed;
- targeted engine tests: 21 passed;
- website: 160 passed;
- engine: 482 passed, 1 skipped;
- both builds complete.

From `/home/evo/evolution/engine_v2/website`:

```bash
supabase migration up --local
VERIFY_DB_URL='postgresql://postgres:postgres@127.0.0.1:54422/postgres' just verify-db
```

Expected schema: `00037`; all probes pass.

## Evidence

Verify:

- inline Step 2 locks the pack until confirmation;
- the synthetic account confirms Aroha Williams and unlocks the pack;
- unauthenticated deep link opens GET STARTED with the verify-stage return path;
- Stripe test mode reached `verified`;
- signed mismatch webhook `Aroha Wilson` locks the pack and requests re-sign;
- matching webhook `Aroha Williams` unlocks it with the signature still empty;
- 21st review has zero findings and axe has zero violations;
- no raw real-person data or credentials appear in Slice C evidence.

## Review output

Write Round 4 with current gate output, commit-boundary result, evidence checks,
findings, and an explicit PASS, WARN or FAIL decision.
