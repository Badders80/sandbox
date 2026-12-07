# Sprint 11 — Visual alignment

Scope source: `BACKLOG.md` "Deferred to Sprint 11". Code repo:
`/home/evo/evolution/engine_v2/website`. Record repo: `/home/evo/sandbox/mvp`.

## Goal

One Impeccable pass over the purchase surface so it matches the home page and
marketplace, governed by `website/DESIGN.md` §7–§8. Owner taste decides.

## Inputs

- `website/DESIGN.md` §7–§8 (the single style authority).
- `/home/evo/audit/website/purchase-workflow-review.md` (locked six-step visual brief).
- `BACKLOG.md` "Deferred to Sprint 11" list, including the six purchase-review
  nuggets.

## Out of scope

Pricing, legal templates, money path, any behaviour change beyond the listed
items, the 5 parked horses, promotion.

## Slices (contracts to be completed at plan review)

| Slice | Surface | Items |
|---|---|---|
| A | Entry gate and name step | `EntryGateModal.tsx:53` default tab; `NameConfirmation` soft transition |
| B | Steps 1–2 | `Step1Terms.tsx` caption branch on `paymentModel` (needs `MODEL.md` ruling on `upfront`); `Step2Documents.tsx` table rendering; PDS acceptance "I, <confirmed name>, …" |
| C | Steps 3–5 | Amber failed-KYC state with Contact/Back; optional Identity QR; declined-payment Try again; `Step5Confirm.tsx` 390px wrap and stacked CTAs; `settling` drops MyStable exit |
| D | MyStable | `mystable/page.tsx:74` `bg-gold` token; KYC-failed banner; post-purchase greeting |

Each slice contract (Serves, Entry state, Build, Pass condition, Gates,
Evidence artifact, Manual or external step, Out of bounds, Hands to next) is
written when the Owner moves this sprint to review. Common gates: `pnpm verify`
exit 0; desktop and 390px mobile captures; the design-token detector.
