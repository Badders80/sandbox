# Sprint 01 execution — Slice A: Auth and legal-name entry

Status: blocked — failed attempt requires disposition before execution

## Baseline

- Repository: `/home/evo/evolution/engine_v2/website`
- Branch: `purchase-journey-visual`
- Last accepted commit: `bcbdae1`
- Plan: `PLAN.md`
- Failed review: `REVIEW.md`
- The current worktree contains an uncommitted, non-compiling attempt. Do not
  continue editing it. First preserve or discard that attempt with explicit
  owner approval, then return to a clean worktree at `bcbdae1`.

## Slice A outcome

An investor can create or use an email/Google account, establish a confirmed
full legal name, and return safely to the purchase journey. No quote, document,
KYC or checkout wiring belongs in this slice.

## Read first

- `/home/evo/sandbox/mvp/LAUNCH-DOD.md`
- `/home/evo/sandbox/mvp/DOD.md`
- `/home/evo/sandbox/mvp/CONTINUE.md`
- `../README.md`
- `STATE.md`, `PLAN.md`, `REVIEW.md`, `EVIDENCE.md`
- `/home/evo/evolution/engine_v2/website/website/src/lib/auth.ts`
- `/home/evo/evolution/engine_v2/website/website/src/app/login/page.tsx`
- `/home/evo/evolution/engine_v2/website/website/src/lib/supabaseRead.ts`
- `/home/evo/evolution/engine_v2/website/supabase/migrations/00012_accounts_signup.sql`
- `/home/evo/evolution/engine_v2/website/engine/src/lib/purchase.ts`

## Allowed source scope

- `website/src/lib/auth.ts`
- `website/src/app/login/**`
- a Supabase SSR server/browser helper under `website/src/utils/supabase/**`
- `website/src/middleware.ts`, only if required for session refresh
- `website/src/app/auth/callback/route.ts`
- `website/src/app/api/auth/session/route.ts`, if the UI needs it
- the investment page/journey guard needed to enter Verify and Sign
- auth-focused tests

## Out of bounds

- quote rendering or stake pricing
- PDS/SA document loading
- legal acceptance UI
- Stripe Identity
- Stripe Checkout
- sale writes or MyStable
- production deployment
- package upgrades unrelated to Supabase auth

## Implementation contract

- Use `@supabase/ssr` for the browser/server session boundary.
- Do not store a bare access token in a custom cookie.
- Email signup must establish a usable authenticated state or route through an
  explicit confirmation step.
- Google OAuth must preserve the PKCE verifier through the callback.
- The confirmed legal name must be written to `public.accounts.full_name`.
- Add an explicit confirmation marker so a Google profile name is not confused
  with a confirmed legal name.
- The protected transition is entry into Verify and Sign. Terms remain public.
- Preserve the original `next` path and selected horse/stake.
- Do not invent `test-account`. External configuration gaps are blockers.

## Required tests

- Valid and invalid return paths.
- Email signup success and failure.
- Email sign-in establishes a refreshable session.
- Google callback exchanges a code through the SSR client.
- Missing legal name forces confirmation.
- Google-provided profile name does not satisfy legal-name confirmation.
- Confirming a name updates `accounts.full_name` and the confirmation marker.
- Unauthenticated Verify and Sign redirects to login and returns to the same
  investment stage.

## Gates

Run from `/home/evo/evolution/engine_v2/website`:

```bash
pnpm -C website test
pnpm -C website build
pnpm verify
git diff --check
```

Browser checks:

- email account creation;
- email sign-out/sign-in;
- Google callback when configured;
- missing-name confirmation;
- unauthenticated deep link → auth → same purchase stage;
- desktop 1440×900 and mobile 390×844.

## Stop conditions

- Google credentials are unavailable: complete/test the interface with mocks,
  mark live OAuth blocked, do not invent a session.
- A required build or test remains red after three focused fixes: stop.
- The auth design needs changes to quote/document/KYC/checkout code: stop.
- A target file is already truncated or materially corrupted: stop and report.

## Evidence to update

Update `EVIDENCE.md` with branch, commit, command output, browser observations and
the exact Google configuration blocker. Then update `STATE.md` to one of:

```text
EXECUTING — Slice A complete, Slice B not started
BLOCKED — <exact missing credential or failed gate>
```

Do not claim Sprint 1 complete.
