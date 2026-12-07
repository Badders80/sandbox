# BACKLOG — post-cutover parking lot

Items deliberately outside the active sprint. Nothing enters a sprint without an
Owner scope decision.

## Queued candidates

| Item | Current state / treatment | Promote when / prerequisites |
|---|---|---|
| **Mulan go-live** | Mulan remains the sole live and sole buyable offer: `available`, `4.90%` of `5.00%` remaining. Adding further horses may wait. | Current go-live priority. |
| **Approved non-buyable roster additions** | Owner approved **Lady Ketchikan** as `coming_soon`, and **Prudentia** / **First Gear** as `completed` / Retired. All 3 remain unpublished and have no DSL rows in prod. | After Mulan go-live. Requires non-`available` publishing in `engine/src/app/dsl/actions.ts`; non-buyable page/rail handling in `website/src/app/marketplace/[slug]/page.tsx` and `HorseConversion.tsx`; and a historical completed-listing path, because the current status machine refuses starting at `completed`. |
| **Other 2 horses** | **Hottathanafantasy** remains parked (potential `fully_allocated` / Sold Out); **I Stole A Manolo** remains parked. | Separate Owner scope decision after the approved roster additions. |
| **`upfront` public copy** | Engine and DB support `upfront`; `Step1Terms.tsx` sub-captions are hardcoded to `subscription_float`. `MODEL.md` still says both models are required for the first sale; only `subscription_float` has run. | Before publishing any `upfront` (≤5-month) listing, or in Sprint 11 if the Owner rules on `MODEL.md`. |
| **Promotion DoD, tracking, campaign assets** | Deferred until the operator walk and visual pass settle. | After Sprints 10–11. |
| **Credential rotation** | Founder-managed; absolute last action. | Founder picks the window just before public promotion. |

## Deferred to Sprint 11 (`11-visual-alignment`)

- `Step5Confirm.tsx` (390px): contract ref wraps; `VIEW MYSTABLE` stacks over `OPEN MYSTABLE →`.
- `Step2Documents.tsx`: `.legal-doc` renders raw `|` pipe tables.
- `Step1Terms.tsx`: caption branching on `paymentModel`.
- `mystable/page.tsx:74`: legacy `bg-gold` on `Download Investor Pack`.
- `EntryGateModal.tsx:53`: `GET STARTED` opens on `signin`; `NameConfirmation` hard-reloads.
- Six purchase-review nuggets: amber (not red) failed-KYC state with Contact/Back; `settling` drops the MyStable exit; PDS acceptance reads "I, <confirmed name>, …"; optional QR on Identity handoff; declined-payment alert carries Try again; MyStable KYC-failed banner and post-purchase greeting.

## Operational parking lot (manual by design)

| Item | Treatment now | Promote when |
|---|---|---|
| Investor Pack PDF email | Buyer confirmation and founder sale emails automated via Resend (Fly `v31`); PDF attachment and `record-pack-delivery.ts` manual | Manual sending stops being reliable |
| Proof-of-address requests | Manual request and verification; `proof_of_address` stays `pending` | Follow-up volume or missed evidence becomes material |
| Billing portal, cancel, lookup APIs | Manual in Stripe Dashboard | Recurring collection or cancellations become risky |
| Monthly billing, dunning, payouts, tax | Manual outside the app | Manual recurring ops become a control risk |
| Content intake / operator script | Engine operator app (`/horses`, `/owners`, `/trainers`, `/dsl`, `/sales`) + loveracing.nz loader | Onboarding volume becomes the constraint |
| Notifications and investor updates | Manual email | A regular update cadence begins |
| Richer MyStable, cap table, data room | Minimal holding view + executed PDF download | Investors need broader portfolio features |
| Owner-to-Evolution authority workflow | Recorded external check before publish | Evolution operates for third-party owners |
| Design lab / component playground | None; `DESIGN.md` governs directly | Multiple frontend contributors need a gallery |
| Video / Racing Weekly | Deferred | Content stream resumes |
| Event claim and terms disclosure | Not required by current legal gates | Counsel requires them |
