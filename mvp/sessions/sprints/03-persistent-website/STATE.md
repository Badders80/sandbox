# Sprint 03 — Persistent website

Status: ready — Sprint 01 and Sprint 02 complete (Round 5 / Round 8)

## Goal

Move the locally proven journey to a persistent preview deployment using the
accepted cloud Supabase pilot, secure auth cookies, RLS and rollback.

## Next action

Phase A.1: review and release the accepted baseline. The branch is ahead of
`origin/dsl-sidequest`; after the push, move to B: point the persistent website
at the accepted cloud pilot with rollback evidence.

## Entry condition

- Sprint 01 purchase journey reaches Stripe test checkout;
- Sprint 02 proves the completed sale path locally;
- SSR/middleware work is re-applied from the preserved stash.
- Launch inventory starts at the full offered stake (Mulan 5.00%, zero sales). Old production test trades and the local pilot sale are not imported as launch inventory; the pilot to launch reset is a clean seed, never an update/delete of append-only sales.
- Website auth remains repaired from Slice D before preview work: marketplace/MyStable use the Supabase SSR session (no legacy `evo_access_token` reads), and `/invest` is the only buying surface. Slice D owns the fix; Sprint 3 must prove it did not regress under preview/cloud wiring.
