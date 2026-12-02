> Historical record only. Do not use this file to start an audit.
> The permanent audit prompt is `../AUDITOR-PROMPT.md`.

# Independent audit — Sprint 06 Slice B

## Assignment

Audit only Slice B — Entry gate modal — against:

- baseline commit: `a3797c58832f107c55c748f07a87679cd77d181b`
- implementation commit: `7a3188f`

Do not modify application code or accepted evidence. Do not start Slice C.
Record the verdict in `REVIEW.md` as Round 3.

## Clean worktree

Create a detached worktree from the engine repository:

```bash
git -C /home/evo/evolution/engine_v2/website worktree add --detach \
  /tmp/sprint06-slice-b-7a3188f 7a3188f
```

Copy `/home/evo/evolution/engine_v2/website/website/.env.local` into the clean
worktree's `website/.env.local`, then run `pnpm install --frozen-lockfile` from the
worktree root. Do not commit the environment file.

## Commit boundary

Confirm the commit contains exactly these 17 files:

- `supabase/config.toml`
- `website/src/app/auth/callback/route.ts`
- `website/src/app/auth/recovery/route.ts`
- `website/src/app/login/ForgotPasswordForm.tsx`
- `website/src/app/login/LoginForm.tsx`
- `website/src/app/login/ResetPasswordForm.tsx`
- `website/src/app/login/actions.ts`
- `website/src/app/login/authFormStyles.ts`
- `website/src/app/login/forgot-password/page.tsx`
- `website/src/app/login/page.tsx`
- `website/src/app/login/reset-password/page.tsx`
- `website/src/components/NavBar.tsx`
- `website/src/components/auth/EntryGateModal.tsx`
- `website/src/lib/auth.ts`
- `website/tests/auth-entry.test.ts`
- `website/tests/entry-gate.test.ts`
- `website/tests/purchase-flow.test.ts`

Confirm `supabase/config.toml` uses environment substitution for the Google
client ID/secret and contains no credential value.

## Gates

From `/home/evo/sandbox/mvp`:

```bash
just -f sessions/sprints/justfile check-sprint 06-investor-entry
```

From the clean worktree:

```bash
pnpm --dir website exec vitest run tests/entry-gate.test.ts tests/auth-entry.test.ts
pnpm verify
git diff --check
```

Expected clean result:

- targeted tests: 16 passed;
- website: 151 passed;
- engine: 482 passed, 1 skipped;
- both builds complete;
- whitespace clean.

## Provider and walk evidence

Verify:

- local `/auth/v1/settings` reports `external.google=true` and `external.email=true`;
- `evidence/slice-b-google-walk-result.json` reports one Google identity, one
  account row, `full_name_present=true` and `legal_name_confirmed=false`;
- `evidence/slice-b-google-walk.log` returns to
  `/marketplace?google-walk=success`;
- `evidence/slice-b-google-walk.png` shows the returned marketplace page;
- email signup and password recovery evidence remain present.

Do not print raw account email addresses or credentials.

## Review output

Write Round 3 in `REVIEW.md` with current gate output, boundary findings,
provider/walk verification, severity and required actions, and an explicit PASS,
WARN or FAIL decision.
