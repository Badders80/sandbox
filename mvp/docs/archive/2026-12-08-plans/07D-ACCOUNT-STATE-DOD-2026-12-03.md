# 07D — Account state DoD

## Done

The live website candidate shows the correct signed-in state in the header and
the Get Started account dialog matches the account-flow reference on desktop and
mobile, using the existing Evolution Stables design tokens.

## Criteria

- Anonymous desktop and mobile navigation show `Get Started`.
- Authenticated desktop and mobile navigation show `Hi, <FirstName>` and a
  `Sign Out` control.
- First name comes from `accounts.first_name`, falling back to the first token of
  `accounts.full_name`; no email address is rendered as the display name.
- Sign Out clears the Supabase session and returns to `/login` with the existing
  signed-out notice.
- The Get Started dialog opens on Sign In without changing route, supports
  Create Account, Escape, backdrop click and a top-right X close control.
- Initial focus moves to the email field on Sign In and first-name field on Sign
  Up; focus returns to the opening control on close.
- Email and Google authentication return to the originating `next` path with a
  full server navigation.
- Inline errors distinguish invalid credentials, unconfirmed email, rate limiting,
  unavailable service and unavailable/cancelled Google sign-in.
- No legacy palette or raw colour values are introduced; `DESIGN.md` tokens remain
  authoritative.
- The implementation is deployed as a new no-domain candidate and verified on the
  cutover alias without moving `www` or apex.

## Out of scope

- Cosmetic sign-up redesign or legacy-card visual cloning.
- Auth provider configuration, database migrations, account deletion, purchase
  logic, Stripe mode, live payment and the launch walk.
- Moving `www`/apex to the new candidate before the independent audit.

## Buyer

- `baddeley0@gmail.com` is the approved live-walk buyer after 07D and 07C resume.

## Budget

- 90 minutes or 60 tool calls; stop at 120 minutes or 80 calls.

## Gates

- `pnpm verify`
- `bash scripts/assert-design-tokens.sh`
- Focused Vitest coverage for header state, modal keyboard/focus behavior and auth
  error copy.
- Browser checks at desktop and mobile widths for anonymous, signed-in, modal
  close paths, focus restoration and return path.
- New candidate inspection plus `cutover.evolutionstables.nz` prior → candidate →
  prior rehearsal; `www` and apex unchanged.
- `just -f sessions/sprints/justfile check-sprint 07-security-cutover`

## Assurance

**Tier A — auth and public surface.** The mergeable diff requires an independent
`kimi-k2.7-code` audit before `www` moves or the live walk resumes.

## Tools

- Gate: `pnpm verify`, design-token assertion and focused tests.
- Browser: desktop/mobile walk with screenshots and accessibility checks.
- Audit: independent `kimi-k2.7-code` run.
- Workspace: `/home/evo/evolution/engine_v2/website`.
