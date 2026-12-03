# Sprint 07 — Security cutover

Status: EVIDENCE READY — 07A automated gates PASS at implementation commit 0f59933; Owner login confirmation and independent audit pending (2026-12-03)

## Next action

Owner opens `https://engine.evolutionstables.nz/`, authenticates through Access
and confirms the gate is passed. Then revoke or rotate the exposed management
token and run the independent `kimi-k2.7-code` audit on `0f59933`.

## Position in the build

- **LAUNCH-DOD step:** F. Security and cutover, steps 16–17.
- **Depends on:** Sprint 05 and Sprint 06, both complete.
- **Feeds:** Slices 07B and 07C, production launch acceptance and the operating
  handoff.

## Current position

- `PLAN.md` v1.4 is accepted and the current-chat cast is confirmed.
- 07A is implemented at `0f59933` on `purchase-journey-visual`: four intended
  files only.
- Targeted website auth tests, engine service-auth/webhook tests, full
  `pnpm verify`, purchase fences, bundle leak scan and whitespace checks pass.
- Cloudflare Access organization, self-hosted application, Owner policy,
  service-token policy and forever service token are provisioned. Credentials
  are stored outside the repository at mode `0600`.
- The proxied `engine` CNAME and Fly certificate are live. Anonymous requests
  receive Access `302`; Access-only receives engine `401`; both auth layers reach
  application validation `400`.
- Direct Fly health remains `200` and unsigned webhook remains `400`.
- No public alias, buy flag, database, sale, payment or production traffic state
  has changed.

## Decisions

- Plan and cast accepted on 2026-12-03; Codex executes 07A in this chat, with an
  independent `kimi-k2.7-code` audit before 07B.
- DNS cutover is complete; DNS is no longer a Sprint 07 blocker.
- Cloudflare's API created the Access organization, one self-hosted application,
  separate Owner `allow` and service-token `non_identity` policies, the DNS
  records and the forever service token.
- The management API token was exposed in chat and must be revoked or rotated
  after provisioning. The service-token secret remains only in the mode-0600
  operator file.
- Credential rotation remains founder-managed and outside Sprint 07.
- Public traffic moves only after a production candidate and rollback path pass.
- Buying stays disabled during the traffic cutover; enabled only for the
  Owner-approved final launch walk.

## Artifacts

- Cast: `CAST.md` — current chat confirmed
- Plan: `PLAN.md` v1.4 — accepted
- Execution: `EXECUTION.md` — v1.4 07A run binding
- Evidence: `EVIDENCE.md` — historical v1.1 section retained; 07A v1.4 run pending
- Review: not yet created; independent audit follows execution

## Blockers

- Owner Access-login confirmation and independent Slice A audit.
- The exposed management token must be revoked or rotated after provisioning.
