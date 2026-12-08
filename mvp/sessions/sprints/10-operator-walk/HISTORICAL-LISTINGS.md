# Historical completed listings — 2026-12-08

Owner decision: publish Prudentia and First Gear as completed historical records
even though neither had a DSL. Lady Ketchikan was explicitly excluded.

## Production records

| Horse | DSL ID | State | Public route |
|---|---|---|---|
| Prudentia (NZ) | `53653eec-085b-445a-baed-65a681b5c145` | `completed`, published, closed, historical note present | `/marketplace/prudentia` |
| First Gear (NZ) | `70a53da0-ef84-4807-b5f3-2a93bc2dee55` | `completed`, published, closed, historical note present | `/marketplace/first-gear` |

Both rows carry:

> Historical completed listing: [horse] raced and was retired before the DSL
> catalogue existed. Imported by the Owner on 2026-12-08 as a completed public
> record without commercial terms or an executed DSL.

Commercial fields are null. The rows create no offer, no price, no buy control and
no sale.

## Implementation

- Code: `3b2c72a` — historical completed listing exception and public rendering.
- Migration: `00041_historical_completed_listing.sql`.
- Import path: `engine/scripts/create-historical-completed-listing.ts`.
- Vercel production: `dpl_BPuodF5WhN3dcNjnNHhbCvh8hBRy`.
- Prod Supabase schema: `00041`.

## Verification

- `pnpm verify` exit 0; website `234` tests, engine `490` pass / `1` skip.
- `just verify-db` PASS; the probe proves the completed record is published,
  refuses a duplicate import, and refuses a completed row without provenance.
- Marketplace, Prudentia and First Gear return `200`.
- Prudentia and First Gear render `COMPLETED`, “Historical completed record” and
  “No ownership stake available”, with no `$null` or Buy control.
- Mulan remains `available` at `4.90%`; the single pilot sale is unchanged.
- Lady Ketchikan remains unpublished and returns `404`.
