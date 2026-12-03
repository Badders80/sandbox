# Sprint execution — 07-security-cutover — Slice A

Status: evidence ready — automated gates and Owner Access login PASS at implementation commit 0f59933; audit pending

## Baseline

- Branch: `purchase-journey-visual`
- Commit: `88aeecfe969bc06b869c01c06d73024678d5df2c`
- Worktree: dirty by design. Preserve `.gitignore`, `.21st/`, banner PDFs,
  `website/.gitignore` and `website/.impeccable/`. Slice A may change only:
  `website/.env.example`, `website/src/lib/engineClient.ts`,
  `website/tests/engine-client-auth.test.ts`, `website/tests/purchase-flow.test.ts`.
- Plan version: `PLAN.md` v1.4, accepted 2026-12-03.
- Review verdict: Sprint 06 Slices 0–E audit PASS; Owner accepted closure.
- Cast (`CAST.md`): executor = Codex current chat; independent auditor =
  `kimi-k2.7-code` per executed slice.

## Slice contract

- Slice: `07A` — Private engine protection and service binding
- Contract: `PLAN.md` § Slice A

## Read first

- `/home/evo/sandbox/mvp/CONTINUE.md`
- `/home/evo/sandbox/mvp/LAUNCH-DOD.md` § F
- This sprint's `CAST.md`, `STATE.md`, `PLAN.md` § Slice A and this file
- The four allowed source/test files above

## Run binding

- Executor harness/model: Codex current chat.
- Worktree: `/home/evo/evolution/engine_v2/website`.
- Target hostname: `engine.evolutionstables.nz`.
- Website values: `WEBSITE_ENGINE_ACCESS_CLIENT_ID` and
  `WEBSITE_ENGINE_ACCESS_CLIENT_SECRET`, server-only and never logged.
- Public aliases and `WEBSITE_BUY_ENABLED` remain unchanged.
- Cloudflare account: `4a90e0c2bf572bab73cb6fbb38d49577`.
- Cloudflare zone: `41001c1589095698e3fe5f60a49f5e96`.

## Bounds

- Source files allowed: `website/src/lib/engineClient.ts`,
  `website/.env.example`.
- Tests allowed: `website/tests/engine-client-auth.test.ts`,
  `website/tests/purchase-flow.test.ts`.
- Out of bounds: public aliases or DNS for `www`/apex, buy enabled, database
  writes, live payment, sale creation, launch inventory, credential rotation.

## Gates

- `pnpm --dir website exec vitest run tests/engine-client-auth.test.ts tests/purchase-flow.test.ts` → all pass.
- `pnpm --dir engine exec vitest run tests/service-auth.test.ts tests/stripe-webhook.test.ts` → all pass.
- `pnpm verify` → exit 0.
- `bash scripts/assert-purchase-fences.sh` → exit 0.
- Anonymous protected-host and quote probes → `302` or `403`.
- Access-only quote probe without the internal bearer → `401`.
- Both-auth quote probe with `{}` → `400` or `422`, never `401`, `403` or a redirect.
- Direct Fly `/api/health` → `200`; unsigned webhook probe → `400`.
- `git diff --check` and `just -f sessions/sprints/justfile check-sprint 07-security-cutover` → exit 0.

## Audit binding

- Preconditions: Cloudflare Access application and service token exist; values
  are read from the mode-0600 operator file, never printed.
- Auditor re-runs every gate above and checks the implementation commit boundary
  against the four allowed files.
- Required artifacts: `evidence/slice-a-access-matrix.log`,
  `evidence/slice-a-cloudflare-policy.redacted.txt`,
  `evidence/slice-a-engine-auth-tests.log`,
  `evidence/slice-a-env-names.txt`,
  `evidence/slice-a-fly-status.json`, plus the full-gate and boundary logs.

## Stop conditions

- Cloudflare Access cannot be enabled or verified.
- A public alias, buy flag, database or live-payment state would change.
- Either authentication layer is missing or bypassable.
- A required fix fails three times.

## Handoff

End with exactly one fenced code block:

```text
Next: run the audit on Slice A from /home/evo/sandbox/mvp/sessions/sprints/07-security-cutover against commit <sha> (see AUDITOR-PROMPT.md).
```
