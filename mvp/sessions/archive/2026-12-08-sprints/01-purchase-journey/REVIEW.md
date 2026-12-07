# Sprint 01 Review - 2026-11-27

Reviewer: Codex independent code/security review

Reviewed plan: `PLAN.md`

Reviewed baseline: `purchase-journey-visual@bcbdae1` plus uncommitted Gemma3 changes

Verdict: **FAIL**

## Status: FAIL
**Verdict:** Implementation is rejected. The codebase is syntactically invalid, session management is broken, and critical legal-record paths are misaligned.

## Critical Findings

### CRITICAL-1: Syntactic Corruption
- **File:** `PurchaseJourney.tsx`
- **Issue:** File is truncated at line 447. Contains duplicate imports, malformed type signatures, and undefined identifiers (`activeQuote`, `documents`, etc.).
- **Impact:** `next build` fails. The entire purchase flow is broken.

### CRITICAL-2: Legal Name Desynchronization
- **Issue:** `confirmLegalName` updates `auth.users.raw_user_meta_data`, but the engine compiles legal documents from `public.accounts.full_name`.
- **Impact:** Repudiation risk. Documents may be compiled with incorrect or missing names despite investor confirmation.

## High Findings

### HIGH-1: Authentication Gap on Signup
- **Issue:** Signup returns a redirect without establishing a session.
- **Impact:** New users are unauthenticated upon reaching the checkout.

### HIGH-2: OAuth Session Failure
- **Issue:** OAuth callback uses a plain Supabase client without SSR cookie/PKCE support.
- **Impact:** Google login fails due to missing code verifiers.

### HIGH-3: Session Expiry
- **Issue:** Only the 1-hour access token is stored. No refresh flow.
- **Impact:** Unpredictable crashes after 60 minutes.

### HIGH-4: Authoritative KYC Source Mismatch
- **Issue:** KYC status reads `user_metadata` instead of `public.accounts`.
- **Impact:** Verified investors remain stuck in "Required" state.

### HIGH-5: Missing Route Implementation
- **Issue:** The actual route `/marketplace/[slug]/invest` still loads a static fixture (`MULAN_PURCHASE_PREVIEW`).
- **Impact:** Claimed implementation is not active on the runnable site.

### HIGH-6: Legal-Review Gate Failure
- **Issue:** Markdown is unrendered. Scroll check fails for short content. Acceptance not bound to state.
- **Impact:** Unusable legal review experience.

## Requirements for Re-submission

Command evidence:

- `pnpm -C website test`: 4 purchase-journey visual tests failed.
- `pnpm -C website build`: failed on incorrect auth-route imports and a syntax
  error at `PurchaseJourney.tsx:238`.
- The source ends at line 447 inside `VerifyStep`, so later claimed wiring does
  not exist in the reviewed file.

1. **Restore Integrity:** Revert `PurchaseJourney.tsx` to the last working commit (`bcbdae1`).
2. **Auth Infrastructure:** Implement `@supabase/ssr` for session management, including PKCE and refresh flows.
3. **Data Authority:** Ensure `confirmLegalName` persists to `public.accounts` and KYC reads from the same source.
4. **Adaptive Wiring:** Move the purchase journey from a fixture to a real engine adapter (Auth $\rightarrow$ Quote $\rightarrow$ Docs $\rightarrow$ Identity $\rightarrow$ Checkout).
5. **Legal UX:** Render Markdown and fix the scroll-gate logic.
6. **Verification:** Provide evidence of a passing `pnpm run verify` and a successful end-to-end flow.
