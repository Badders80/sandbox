# Security Review — Slice E public trainer profile

## Summary

No blocking security finding. The public path is published-DSL-only and the database
grants only approved columns, so `contact` and `other` remain inaccessible even when
the page is bypassed. Official URLs are restricted to HTTP(S) before rendering.

## Findings

### INFO-1: Free-text bio or achievements can contain private contact data

**Location:** `supabase/migrations/00038_public_trainer_profile.sql:29`
**Category:** Information disclosure
**Exploit:** An operator who pastes a private phone number or email into `bio` or
`achievements` would publish it, even though the structured `contact` and `other`
columns remain denied.
**Reachability:** Public, after an operator publishes the trainer and DSL.
**Impact:** Editorial disclosure of information already entered into a public prose field.
**Remediation:** Keep the current editorial review of public prose. Do not weaken the
column boundary to compensate for source-text mistakes.

### INFO-2: The public predicate reveals whether a UUID is a published trainer

**Location:** `supabase/migrations/00038_public_trainer_profile.sql:5`
**Category:** Information disclosure
**Exploit:** An anon caller can invoke `is_public_trainer(uuid)` for a guessed UUID and
learn whether it belongs to a published trainer.
**Reachability:** Remote unauthenticated.
**Impact:** Negligible; UUIDs are not enumerable and the public campaign already reveals
the trainer profile.
**Remediation:** None required for the MVP. Revisit only if party IDs become sensitive.

## Non-findings considered

- `contact` and `other` are absent from the anon column grant at
  `supabase/migrations/00038_public_trainer_profile.sql:29`; live REST requests return
  `401/42501` for both.
- The RLS policy is limited to parties attached to a published DSL by
  `public.is_public_trainer`; it is not a blanket `parties` read policy.
- The helper function is `security definer`, uses an empty `search_path`, and fully
  qualifies `public.dsls`, defeating search-path substitution.
- `safeHttpUrl` in `website/src/lib/listings.ts:213` admits only `http:` and `https:`;
  `javascript:`, malformed and non-URL entries are dropped before React receives them.
- React escapes trainer prose and link labels, so stored HTML is not interpreted.
- Slice E adds no write path, auth path, cookie, webhook or CSRF surface.

## Out of scope

Sprint 07 Access/DNS, purchase and payment logic, operator write authorization and the
quality of seeded public prose.
