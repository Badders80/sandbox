# BACKLOG — post-cutover parking lot

Items deliberately outside the active sprint. Nothing enters a sprint without an
Owner scope decision.

## Queued candidates

| Item | Current state / treatment | Promote when / prerequisites |
|---|---|---|
| **Mulan go-live** | Mulan remains the sole live and sole buyable offer: `available`, `4.89%` of `5.00%` remaining. | Current go-live priority. |
| **Historical completed records** | **LIVE 2026-12-08:** **Prudentia** and **First Gear** are published `completed` records on `/marketplace/prudentia` and `/marketplace/first-gear`, with explicit historical provenance notes and no commercial terms. | Done (`3b2c72a`, migration `00041`). |
| **Lady Ketchikan** | **LIVE 2026-12-08:** published `COMING SOON` from her horse profile with no DSL, blurred terms and `KEEP ME POSTED`. | Done (`4f84a95`, migration `00042`). |
| **Other 2 horses** | **Hottathanafantasy** remains parked (potential `fully_allocated` / Sold Out); **I Stole A Manolo** remains parked. | Separate Owner scope decision. |
| **`upfront` public copy** | **DEFERRED 2026-12-08:** the current go-live and Sprint 11 support `subscription_float` only. Engine and DB support remains unchanged; `Step1Terms.tsx` copy stays truthful to `subscription_float`, and no `upfront` caption branch enters the visual sprint. | Before publishing any `upfront` (≤5-month) listing or changing the payment-model contract. |
| **Promotion DoD, tracking, campaign assets** | Deferred until the operator walk and visual pass settle. | After Sprints 10–11. |
| **Credential rotation** | Founder-managed; absolute last action. | Founder picks the window just before public promotion. |
| **Sprint 12 visual polish** | **OPEN 2026-12-10:** the founder visual review records D1–D7 locked decisions, A1 accepted Step 1 composition and T1–T21 desired outcomes, plus an execution-readiness brief. Sprint 11 accepted the deployed baseline; these items were not waived. | Promote as Sprint 12. The Sprint 12 `PLAN.md` must turn the review into ordered slice contracts with exact gates and evidence. |
| **Name-policy audit F1–F3** | **OPEN 2026-12-10:** F1, `00044` has no backfill or repair record for a pre-correction verified row; F2, the identity-confirmation path has no multi-token first-name/fallback test; F3, `verify-db.sh` discovers probes by glob, so a migration can land without a probe. | Separate schema/data, engine-test and gate-hardening scope; each needs an Owner decision before editing. |
| **Fly deployment latency** | **DEFERRED 2026-12-10:** engine releases spend about 4–5 minutes in Fly's remote image build and rollout. This is deployment time, not duplicated CI checking; no action is required now. | Revisit only if release latency becomes a practical friction point; options include a faster builder or prebuilt image path. |
| **Transactional email visual polish** | **PARTIAL 2026-12-10:** buyer sale-confirmation and KYC-failure emails now send branded HTML through Resend, using the founder's Gmail signature and monogram as inline CID images with the original plain-text fallback retained. Founder operational alerts remain intentionally plain text. Further template, content and cross-client polish is still deferred. | Separate Owner scope decision; engine email-template work plus delivery checks. |
| **Execution record** | **DEFERRED 2026-12-09:** the buyer accepts a preview pack whose contract id reads `DRAFT — NOT ASSIGNED`, and checkout recompiles with a real id, so the accepted hash is not the executed hash. Acceptance is recorded once at checkout, so an accepted-then-abandoned buyer leaves no trace. The SA refers to an "Application Form" that does not exist. Full scope and cost: `sessions/archive/2026-12-10-sprints/11-visual-alignment/PLAN.md` § Deferred beyond Sprint 11. | Separate Owner scope decision. Needs engine, database and possibly legal-text work; each item needs its own decision recorded before any edit. |
| **Private vault for accepted declarations** | **DEFERRED 2026-12-09:** `MODEL.md` requires a local private vault for accepted declarations and executed packs. The R2 pack archive exists; the declarations half does not. | Separate Owner scope decision. |
| **Operator lifecycle rehearsal + runbook sync** | **MOVED FROM SPRINT 10, 2026-12-10:** prove the local `/dsl/new` → publish → marketplace → take down → close lifecycle and refusal-after-close gates, then synchronise `engine/OPERATIONS.md` with the current Stripe, Resend, manual pack delivery, operator screens, readiness and hold-expiry behaviour. Original contracts: `sessions/archive/2026-12-10-sprints/10-operator-walk/PLAN.md`. | Promote as one operational sprint when operator onboarding or runbook accuracy becomes the next priority. No technical blocker; the rehearsal stays local to avoid permanent production DSL/sale state. |

## Closed sprint input — Sprint 11 (`11-visual-alignment`, archived)

The Sprint 11 outcomes below are retained for provenance. Sprint 11 closed on
2026-12-10; remaining visual-polish work is carried by the Sprint 12 roadmap row.

- `Step5Confirm.tsx` (390px): contract ref wraps; `VIEW MYSTABLE` stacks over `OPEN MYSTABLE →`.
- `Step3Documents.tsx`: `.legal-doc` renders raw `|` pipe tables and raw `##`/`**` Markdown. **Owned by Slice 3.**
- `Step1Terms.tsx`: caption branching on `paymentModel`.
- `mystable/page.tsx:74`: legacy `bg-gold` on `Download Investor Pack`.
- `EntryGateModal.tsx:53`: `GET STARTED` opens on `signin`; `NameConfirmation` hard-reloads.
- Six purchase-review nuggets: amber (not red) failed-KYC state with Contact/Back; `settling` drops the MyStable exit; PDS acceptance reads "I, <confirmed name>, …"; optional QR on Identity handoff; declined-payment alert carries Try again; MyStable KYC-failed banner and post-purchase greeting.
- `website/DESIGN.md` §§7–8 and Rules 29–31 still describe the pre-identity-first step order. **Owned by Slice 3.**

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
