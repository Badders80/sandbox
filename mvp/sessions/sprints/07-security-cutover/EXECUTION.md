# Sprint execution — 07-security-cutover — Slice A

Status: blocked — server binding PASS; Cloudflare zone and Access policy unavailable

## Baseline

- Branch: `purchase-journey-visual`
- Commit: `4e244bf946de4e13126c00ac1d2b3f326684a7be`
- Worktree must be clean: no — unrelated `.gitignore`, banner PDFs and
  `.impeccable/` files remain out of bounds.
- Plan version: historical run binding — `PLAN.md` v1.1, Owner-authorised
  2026-12-02; superseded by current `PLAN.md` v1.4 (IN REVIEW).
- Review verdict: Sprint 05 Slices A–C audit PASS; Owner accepted.
- Cast (`CAST.md`): executor = Codex; independent auditor = Owner-managed
  `kimi-k2.7-code`.

## Slice contract

- Slice: `A` — Private engine protection and service binding
- Contract: `PLAN.md` § Slice A

## Read first

- `/home/evo/sandbox/mvp/CONTINUE.md`
- This sprint's `CAST.md`, `STATE.md`, `PLAN.md` § Slice A
- `website/src/lib/engineClient.ts`
- `website/tests/engine-client-auth.test.ts`
- `website/tests/purchase-flow.test.ts`
- `website/.env.example`

## Bounds

- Source files allowed:
  - `website/src/lib/engineClient.ts`
  - `website/.env.example`
- Tests allowed:
  - `website/tests/engine-client-auth.test.ts`
  - `website/tests/purchase-flow.test.ts`
- Out of bounds:
  - production aliases/DNS, `www`/apex, buy enabled, database writes, live payment,
    sale creation, launch inventory, credential rotation

## Run binding

- Executor harness/model: Codex.
- Worktree and baseline commit: `/home/evo/evolution/engine_v2/website` at
  `4e244bf946de4e13126c00ac1d2b3f326684a7be`.
- Target hostname: `engine.evolutionstables.nz`.
- Server-only Access values: `WEBSITE_ENGINE_ACCESS_CLIENT_ID` and
  `WEBSITE_ENGINE_ACCESS_CLIENT_SECRET`; values never enter git or logs.
- Public aliases and `WEBSITE_BUY_ENABLED` must remain unchanged.

## Gates

- Targeted website auth tests.
- Engine internal-auth regression tests.
- `pnpm verify`.
- Purchase-fence script.
- Cloudflare Access anonymous/owner/service boundary probes.
- Direct Fly health 200 and unsigned webhook 400.
- `git diff --check` and `check-sprint`.

## Evidence

Record implementation tests, redacted Cloudflare policy, access matrix, env names,
Fly status and deployment boundary in `EVIDENCE.md`. Never record secret values.

## Stop conditions

- Cloudflare Access cannot be created or verified.
- A public alias, buy flag, database or live-payment state would change.
- Either authentication layer is missing or bypassable.
- A required fix fails three times.

## Handoff

End with exactly one fenced code block:

```text
Next: run the audit on Slice A from /home/evo/sandbox/mvp/sessions/sprints/07-security-cutover against commit <sha> (see AUDITOR-PROMPT.md).
```
