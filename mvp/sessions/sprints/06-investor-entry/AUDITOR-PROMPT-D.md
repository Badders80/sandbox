> Historical record only. Do not use this file to start an audit.
> The permanent audit prompt is `../AUDITOR-PROMPT.md`.

# Independent audit — Sprint 06 Slice D

## Assignment

Audit only Slice D — the horse-page purchase modal — against:

- baseline commit: `03fbc1e`
- implementation commit: `e63c3ac1b37c9798bbf8724b5c99c2a203474797`

Do not modify application code or accepted evidence. Do not start Slice E.
Record the verdict in `REVIEW.md` as Round 5.

## Clean worktree

```bash
git -C /home/evo/evolution/engine_v2/website worktree add --detach   /tmp/sprint06-slice-d-e63c3ac e63c3ac
```

Copy `website/.env.local` and `engine/.env.local` from the live worktree into the
clean worktree before running gates, then run `pnpm install --frozen-lockfile`
from its root. Missing `website/.env.local` makes the clean gate fail with ENOENT.

## Commit boundary

Confirm exactly six files changed from `03fbc1e`:

- `website/src/app/marketplace/[slug]/page.tsx`
- `website/src/components/HorseConversion.tsx`
- `website/src/components/purchase/PurchaseJourney.tsx`
- `website/src/components/purchase/PurchaseModalTrigger.tsx`
- `website/src/lib/purchaseModal.ts`
- `website/tests/purchase-modal.test.ts`

Confirm no purchase/pricing/document/webhook replacement and no Sprint 07
access-binding changes were added.

## Gates

From `/home/evo/sandbox/mvp`:

```bash
just -f sessions/sprints/justfile check-sprint 06-investor-entry
```

From the clean worktree:

```bash
pnpm --dir website exec vitest run tests/purchase-modal.test.ts   tests/purchase-journey-visual.test.ts tests/name-confirm.test.ts   tests/kyc-mismatch.test.ts tests/purchase-origin.test.ts tests/entry-gate.test.ts
pnpm verify
git diff --check 03fbc1e..e63c3ac
```

Expected clean result:

- focused suite: 61 passed across 6 files;
- website: 165 passed;
- engine: 482 passed, 1 skipped;
- both builds complete.

The dirty worktree reports 168 website tests because it includes three preserved
Sprint 07 tests. `168` is not the clean Slice D count.

## Evidence

Verify:

- desktop 1440×1000 and mobile 390×844 screenshots have no horizontal overflow;
- the mobile dialog is full-screen and independently scrollable;
- focus trap ignores hidden responsive duplicates and wraps inside the dialog;
- Escape, close button and overlay close remove `inert`, unlock body scroll and
  restore trigger focus;
- Back/Forward, refresh and a direct authenticated `?buy=1` open/close correctly;
- unauthenticated Buy Now returns through GET STARTED and reopens the modal;
- `/marketplace/[slug]/invest` remains the full-page fallback and Stripe return;
- 21st review has zero findings and axe has zero violations;
- `slice-d-walk.log` records one Stripe test-mode sale with no live keys;
- no real-person payment or identity data appears in Slice D evidence.

Do not create a second sale during the audit. Read back the recorded test sale
ID if the local database is available.

## Review output

Write Round 5 with current gate output, commit-boundary result, evidence checks,
findings, and an explicit PASS, WARN or FAIL decision.
