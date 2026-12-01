# Sprint execution — 03-persistent-website — Slice D

Status: EVIDENCE READY — Slice D complete; independent audit pending

## Baseline

- Implementation branch: `purchase-journey-visual`
- Starting implementation commit: `8240828`
- Accepted preview deployment: `dpl_CLg6xKSyDbZ971KLmra6DPaskYaq`
- Preview origin:
  `https://evolution-3-0-preview-lwne01uf6-baddeley0-2132s-projects.vercel.app`
- Cloud Auth project: `sjzhbssggonojtodcuzb`, schema `00035`
- Plan: `PLAN.md` version 7
- Review: Slice C Round 5 PASS accepted by Owner Evo on 2026-12-01
- Slice D fix commit: `1a34b78`
- Final preview: `dpl_9fmG9QWsPi1srw9q9ckxkawJ26Fj`, target `preview`, READY
- Final preview URL: `https://evolution-3-0-preview-b6clv8vp5-baddeley0-2132s-projects.vercel.app`

## Slice contract

- Slice name: D — Real sessions, cookies and RLS proof
- Serves: LAUNCH-DOD B steps 4–5 and the Sprint 3 auth/RLS exit
- Entry state: Slice C accepted; public preview reachable; cloud schema `00035`
- Build: set cloud Auth site URL and callback allow-list; create only two approved
  test identities; prove email/password login, cookie persistence across reload,
  own-row visibility, cross-user denial, anonymous denial and public reads
- Pass condition: live browser session uses real Supabase SSR cookies; own account
  visible; other account and anonymous private reads denied; public Mulan remains live
- Evidence: `evidence/slice-d-auth-rls.log`, cookie metadata JSON, RLS response files,
  screenshots and redacted user IDs
- Hands to next slice: authenticated preview sessions and RLS proven against cloud

## Bounds

- Cloud writes allowed: Auth site/callback configuration and exactly two test identities.
- Application changes: none unless the walk exposes a source defect.
- Out of bounds: sales, checkouts, content, inventory, engine hosting, purchase,
  Stripe, production auth settings, service role in the website and unrelated users.

## Test identities

Create two email-confirmed Accounts through the Supabase Admin API with explicit
`full_name` metadata:

- Sprint 03 Owner Test
- Sprint 03 Other Test

Use reserved `example.com` addresses with a Sprint 03 prefix. Store emails, passwords
and user IDs in `/home/evo/.supabase/pilots/sprint03-auth.env`, mode `0600`. Do not
print or commit passwords. Evidence may contain user IDs and redacted email masks only.

## Auth configuration

Set cloud Auth `site_url` to the preview origin and allow-list the exact preview
callback plus local development callback:

```text
https://evolution-3-0-preview-lwne01uf6-baddeley0-2132s-projects.vercel.app/**
http://localhost:3000/**
http://127.0.0.1:3000/**
```

Google OAuth remains disabled and out of scope for this slice.

## RLS probes

Using the cloud publishable key and real user JWTs from password grants:

1. User A queries its own `public.accounts` row by A's user ID → one row.
2. User A queries B's `public.accounts` row by B's user ID → empty.
3. Anonymous publishable-key query of `public.accounts` → empty or denial.
4. Anonymous publishable-key query of published `public.dsls` → Mulan visible.
5. Public marketplace pages still return 200 after auth changes.

## Browser gates

Using `agent-browser` from the Sprint root with browser runtime state under `/tmp`:

- Open `/login?next=/mystable`, sign in with test identity A through the visible form.
- Confirm redirect to `/mystable` and authenticated page content.
- Capture cookie names/flags only, never values.
- Reload and confirm the same signed-in URL/session.
- Save screenshot and redacted cookie metadata.

## Code gates

From `/home/evo/evolution/engine_v2/website`:

- `pnpm -C website test -- auth-entry` → exit 0
- `pnpm -C website build` → exit 0
- `pnpm verify` → exit 0
- `git diff --check` → exit 0

From `/home/evo/sandbox/mvp`:

- `just -f sessions/sprints/justfile check-sprint 03-persistent-website` → exit 0

## Stop conditions

- Any user other than the two approved identities is created, changed or removed.
- Auth credentials/cookies/tokens appear in evidence.
- Cross-user or anonymous private reads return data.
- Public reads regress.
- A source defect is required outside Slice D scope.

## Standard handoff line

```text
Next: run the audit on Slice D from /home/evo/sandbox/mvp/sessions/sprints/03-persistent-website against preview dpl_9fmG9QWsPi1srw9q9ckxkawJ26Fj, implementation commit 1a34b78 and evidence/slice-d-auth-rls.log (see AUDITOR-PROMPT.md).
```
