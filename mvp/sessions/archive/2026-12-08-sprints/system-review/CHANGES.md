# Proposed changes — nothing applied

Every item is a document edit, not code. Owner accepts or rejects each.

## 1. `CONTINUE.md`

- Pointers: replace "Next resume point: `09-purchase-flow-completion/STATE.md`"
  with "Current state: live operation; document review in
  `sessions/sprints/system-review/FINDINGS.md`."
- Optional: one line under Blockers recording that the pilot launched
  `subscription_float` only.

## 2. `LAUNCH-DOD.md`

- Sprint 7 row: change `v30` → `v31`, `4c4537b` → `c9d5fc1`, closed 2026-12-08,
  so it agrees with the Phase F row above it.
- Parking-lot row "Automated Investor Pack email": change the treatment to
  "Buyer confirmation and founder sale emails automated via Resend (Fly `v31`);
  pack attachment and delivery record manual."

## 3. `SCOPE.md`

- Status line: `first pass` → `current; decisions 2–4 resolved at launch
  (2026-12-08)`.
- Open decisions 2, 3, 4: mark resolved with one line each — Stripe Identity
  mandatory; public-site sale; archive manual and completed for `900020`.

## 4. `MODEL.md`

- Add one line to Review decisions: either "upfront remains required for the
  next listing" or "pilot launched `subscription_float` only; upfront deferred".
  Founder names which.

## 5. `sessions/sprints/README.md`

- Extend the index with 08, 09, founder-review, system-review.

## 6. Optional one-line quick wins (separate decision, no visual pass)

- `website/src/app/mystable/page.tsx:74` — `bg-gold` to the current CTA token.
- `website/src/components/auth/EntryGateModal.tsx:53` — initial view
  `signin` → `signup` if `GET STARTED` should open on create-account.

## Explicitly not proposed

- Sprint `STATE.md`/`REVIEW.md` status changes.
- Step 2 table rendering and Step 5 mobile wrap (visual pass).
- Promotion DoD, assets, tracking, campaigns.
- Key rotation.
