# Purchase journey visual evidence

Date: 2026-11-27

Branch: `purchase-journey-visual`

Commit: `bcbdae1`

Route: `/marketplace/mulan-the-brave/invest`

## What this proves

- A dedicated purchase route replaces the incumbent five-screen modal as the
  visual target.
- The page carries three investor stages: terms, verify and sign, payment.
- A persistent desktop summary and mobile bottom action keep the active stake,
  due-today amount and monthly amount visible.
- Legal review, all seven statutory declarations and typed signature are visible
  in one stage before identity.
- Identity required, verification pending, failed, verified, payment ready,
  declined, cancelled, confirming, complete and paid-but-unresolved states are
  represented.
- Real Mulan pilot terms are used as preview data.

## Gates

- `pnpm verify`: PASS.
- Engine tests: 434 passed / 1 skipped.
- Website tests: 78 passed in 10 files.
- Production builds: PASS.
- Desktop: 1440×900, no horizontal overflow.
- Mobile: 390×844, no horizontal overflow, persistent bottom action present.
- Purchase controls: inside 44px or larger targets.
- Impeccable detector: no findings.

## Screenshots

- `terms-desktop.png`
- `terms-mobile.png`
- `verify-desktop.png`
- `verify-mobile.png`
- `pay-desktop.png`
- `pay-mobile.png`
- `complete-desktop.png`
- `exception-desktop.png`

## Boundary

This is a fixture-backed visual shell. No engine quote, document, identity or
checkout request is made. Engine wiring starts with the quote adapter; the fixture
amounts must not be treated as a second pricing authority.
