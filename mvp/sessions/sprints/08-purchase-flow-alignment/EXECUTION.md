# Sprint 08 — Execution (Legacy Beats)

## Status: SLICES D, E, F COMPLETE — Ready for Slice G (2026-12-05)

## Slice log

| Slice | Step | State | Commit | Notes |
|-------|------|-------|--------|-------|
| A — Right Rail + Modal Open | Step 0 | PASS | local | Rail: $65/mo per 1%, AVAILABLE badge, BECOME AN OWNER CTA, 300px sticky desktop, mobile conversion bar. Modal opens over horse page (desktop) / `/invest` route (mobile). Beat hold on open (MIN_BEAT_MS=1400). pnpm verify PASS, just verify-db PASS. |
| B — Term Sheet | Step 2 | PASS | local | "Your Investment Explained" eyebrow + horse name (22px), stake stepper (▲/▼, editable, 0.10% steps, live pricing), 4-row summary (Initial Payment, Monthly thereafter, Lease Term, Distribution GREEN), governance card, CTA "INVESTMENT TERMS & CONDITIONS". Beat hold on entry and CTA click (MIN_BEAT_MS=1400). pnpm verify PASS, just verify-db PASS. |
| C — Documents (PDS/SA + Asset Story) | Step 3 | PASS | local | Asset story (Zone 3/4), PDS/SA accordion with scroll-to-end unlock, 4 NZTR declarations with select-all, name-bound signing ("I [FirstName] [LastName]..."), SA locked until PDS done, auto-advance PDS→SA, CTA "Next (KYC)" gated. Beat hold on entry (MIN_BEAT_MS=1400). pnpm verify PASS, just verify-db PASS. |
| D — KYC | Step 4 | PASS | local | KYC landing gate, QR handoff + return-to-origin, returning investor confirmation, failed state. Beat hold on entry (MIN_BEAT_MS=1400). pnpm verify PASS, just verify-db PASS. |
| E — Checkout | Step 5 | PASS | local | Payment gate with commitment card, Stripe badge, 3 recovery options, REDIRECT_GRACE_MS=8000ms. pnpm verify PASS, just verify-db PASS. |
| F — Confirm | Step 6 | PASS | local | Celebration, ownership record, 2 exits, pending state. pnpm verify PASS, just verify-db PASS. |
| G — Live Walk + Evidence | — | — | — | — |

## Gates

- `pnpm verify` (engine + website)
- `just verify-db`
- Beat timing evidence per slice (MIN_BEAT_MS hold)
- REDIRECT_GRACE_MS evidence (Slice E)
- Live walk evidence per slice

## Evidence root

`/home/evo/sandbox/mvp/sessions/sprints/08-purchase-flow-alignment/evidence/`

## Slice A evidence

- `evidence/08A-rail-desktop.png` — desktop rail with AVAILABLE badge, BECOME AN OWNER CTA
- `evidence/08A-rail-mobile.png` — mobile conversion bar
- `evidence/08A-modal-open.gif` — modal open beat hold
- `evidence/08A-verify.txt` — pnpm verify + just verify-db output

## Slice B evidence

- `evidence/08B-terms-desktop.png`
- `evidence/08B-terms-mobile.png`
- `evidence/08B-stepper-live.gif`
- `evidence/08B-beat-entry.gif`
- `evidence/08B-verify.txt`

## Slice C evidence

- `evidence/08C-asset-story.png`
- `evidence/08C-pds-signing.png`
- `evidence/08C-sa-declarations.png`
- `evidence/08C-beat-entry.gif`
- `evidence/08C-verify.txt`

## Slice D evidence

- `evidence/08D-kyc-landing.png` — KYC landing gate
- `evidence/08D-kyc-qr.png` — QR handoff
- `evidence/08D-kyc-returning.png` — returning investor confirmation
- `evidence/08D-kyc-failed.png` — failed state
- `evidence/08D-beat-entry.gif` — beat hold on entry
- `evidence/08D-verify.txt` — pnpm verify + just verify-db output

## Slice E evidence

- `evidence/08E-payment-gate.png` — payment gate with commitment card + Stripe badge
- `evidence/08E-payment-declined.png` — declined/cancelled recovery paths
- `evidence/08E-beat-entry.gif` — beat hold on entry
- `evidence/08E-verify.txt` — pnpm verify + just verify-db output

## Slice F evidence

- `evidence/08F-confirmation.png` — celebration screen
- `evidence/08F-confirmation-pending.png` — pending state
- `evidence/08F-beat-entry.gif` — beat hold on entry
- `evidence/08F-verify.txt` — pnpm verify + just verify-db output