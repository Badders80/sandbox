# Sprint 07 — Security cutover

Status: BLOCKED — 07A Access resources provisioned; engine DNS record and live matrix pending (2026-12-03)

## Next action

Add `Zone → DNS → Edit` for `evolutionstables.nz` to the scoped Cloudflare API
token, then create the proxied `engine` CNAME to
`engine-curious-dew-5954.fly.dev`. Run the live Access matrix and finish 07A.
After provisioning, revoke or rotate the exposed management token.

## Position in the build

- **LAUNCH-DOD step:** F. Security and cutover, steps 16–17.
- **Depends on:** Sprint 05 and Sprint 06, both complete.
- **Feeds:** Slices 07B and 07C, production launch acceptance and the operating
  handoff.

## Current position

- `PLAN.md` v1.4 is accepted and the current-chat cast is confirmed.
- 07A server-binding code exists uncommitted on `purchase-journey-visual` at
  `88aeecf`. The four intended files are `website/.env.example`,
  `website/src/lib/engineClient.ts` and the two Slice A test files.
- Targeted website auth tests, engine service-auth/webhook tests, full
  `pnpm verify`, purchase fences and whitespace checks pass.
- Cloudflare Access organization, self-hosted application, Owner policy,
  service-token policy and forever service token are provisioned. Credentials
  are stored outside the repository at mode `0600`.
- Cloudflare DNS is delegated and serving from `betty` and `ken`, but the
  `engine` CNAME is absent. The management token lacks Zone DNS Edit, so the live
  Access matrix cannot run yet.
- No public alias, buy flag, database, sale, payment or production traffic state
  has changed.

## Decisions

- Plan and cast accepted on 2026-12-03; Codex executes 07A in this chat, with an
  independent `kimi-k2.7-code` audit before 07B.
- DNS cutover is complete; DNS is no longer a Sprint 07 blocker.
- Cloudflare's API created the Access organization and one self-hosted
  application. Cloudflare requires separate Owner `allow` and service-token
  `non_identity` policies; both now exist.
- The management API token was exposed in chat and must be revoked or rotated
  after DNS provisioning. The service-token secret remains only in the mode-0600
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

- The management token needs `Zone → DNS → Edit` for `evolutionstables.nz`, or
  the Owner must add the proxied `engine` CNAME manually.
- After DNS resolves, the anonymous, Access-only and both-auth matrix must pass.
- The exposed management token must be revoked or rotated after provisioning.
