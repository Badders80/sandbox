# Sprint 03 — Persistent website

Status: executing — phase A released; cloud preview wiring next

## Goal

Move the locally proven journey to a persistent preview deployment using the
accepted cloud Supabase pilot, secure auth cookies, RLS and rollback.

## Next action

Phase A is complete: `origin/dsl-sidequest` is at `632198d` (local HEAD).
Next is B: point the persistent website configuration at the accepted cloud
pilot without changing the local-development path, add deployment config/env
documentation and a cloud/local rollback procedure.

## Entry condition

- Sprint 01 purchase journey reaches Stripe test checkout;
- Sprint 02 proves the completed sale path locally;
- SSR/middleware work is re-applied from the preserved stash.
- Launch inventory starts at the full offered stake (Mulan 5.00%, zero sales). Old production test trades and the local pilot sale are not imported as launch inventory; the pilot to launch reset is a clean seed, never an update/delete of append-only sales.
- Website auth remains repaired from Slice D before preview work: marketplace/MyStable use the Supabase SSR session (no legacy `evo_access_token` reads), and `/invest` is the only buying surface. Slice D owns the fix; Sprint 3 must prove it did not regress under preview/cloud wiring.
