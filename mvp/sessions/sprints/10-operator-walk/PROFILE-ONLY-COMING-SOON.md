# Profile-only Coming Soon — 2026-12-08

Owner decision: a horse with a complete public profile may be listed as Coming
Soon without a DSL. Lady Ketchikan is the first and only current record.

## Production record

| Horse | Horse ID | Publication | Public route |
|---|---|---|---|
| Lady Ketchikan (NZ) | `afa51a15-5fc3-4b75-aab5-ec2aed5468a9` | `coming_soon`, published | `/marketplace/lady-ketchikan` |

There is no DSL row for Lady. The publication lives in
`public.horse_profile_publications` and creates no commercial terms, price,
inventory or buy path.

## Presentation

- Status: `COMING SOON`.
- Side rail keeps the Price and Return labels; numeric placeholders are blurred.
- CTA: `KEEP ME POSTED`, linked to the support email with a horse-specific subject.
- Marketplace card uses `Keep me posted` and links to the profile.

## Implementation

- Code: `4f84a95`.
- Migration: `00042_profile_only_coming_soon.sql`.
- Publish path: `engine/scripts/publish-horse-profile-coming-soon.ts`.
- Vercel production: `dpl_5Y91DD8a5xoJ2LMnpHLKvMn3FjZe`.
- Prod Supabase schema: `00042`.

## Verification

- `pnpm verify` exit 0; website `235` tests, engine `490` pass / `1` skip.
- `just verify-db` PASS; the probe proves profile-only publishing works without
  a DSL, republishing is idempotent, and a horse with a DSL is refused.
- Lady profile and Marketplace return `200`.
- Live HTML contains `COMING SOON`, `KEEP ME POSTED`, blurred placeholders and
  no ownership CTA.
- Mulan remains `AVAILABLE` at `4.90%` with the single pilot sale unchanged.
