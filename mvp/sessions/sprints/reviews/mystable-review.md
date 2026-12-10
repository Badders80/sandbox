# MyStable review — legacy vs v2

**Opened:** 2026-12-10
**Status:** IN PROGRESS — code comparison complete; founder visual walk pending
**Legacy:** `/home/evo/evolution/engine/website/apps/web/src/app/mystable/page.tsx` and
`components/mystable-dashboard.tsx`
**V2:** `/home/evo/evolution/engine_v2/website/website/src/app/mystable/page.tsx` and
`website/src/lib/mystable.ts`, code at `762b51e`

Legacy is a feature reference, not a visual authority. V2's `DESIGN.md` remains the
visual authority. Items that need data or backend work are marked **needs planning**.

## Short verdict

The two pages do different jobs:

- **Legacy is an investor dashboard** — portfolio totals, holdings, updates, a legal
  vault and Stripe billing management.
- **V2 is a sale receipt** — one card per recorded sale, with the frozen legal pack,
  hashes, executed PDF and delivery follow-up rows.

V2 is cleaner, server-rendered and truthful about pending settlement. But it exposes
internal operations data, renders raw Markdown, and drops the portfolio and payment
context a buyer may expect. The first decision is what MyStable is for at go-live.

## Feature comparison

| Area | Legacy | V2 | Verdict |
|---|---|---|---|
| Entry | Redirects to `/login?next=/mystable` | Shows the page with a Sign in CTA; signed-in users get “Welcome, name” | Keep V2 |
| Identity status | Always shows a KYC chip; rejected state explains recovery | Shows a notice only when KYC failed | Add the verified/pending context |
| Checkout return | Green “Welcome to the syndicate” banner from `?checkout=success` | Gold “pending confirmation” notice from `?session_id=` until the sale row exists | Keep V2; fix the colour |
| Portfolio summary | Active syndicates, float deposit, monthly payment, prize distribution | None | Decide; monthly/float need planning |
| Holdings | Image, status, pedigree, barn name, stake, monthly, float, horse link | Sale card with printed name, stake and amount paid | Decide; V2 is receipt-shaped |
| Investor updates | Tab exists, empty placeholder | None | Defer |
| Legal documents | Per-purchase PDS/SA rows, hash and Download | Frozen PDS/SA inline as raw `<pre>`, hashes, executed-pack PDF | Keep V2 data; fix rendering |
| Billing | Per-purchase Stripe rows, next charge, card, Manage portal | None | Defer until monthly billing ships |
| Multiple purchases | Grouped by holding, then purchase sequence | One card per sale | Decide; consider grouping by horse |
| Empty state | Compact “No syndicate holdings” + marketplace CTA | “No recorded syndicate stakes yet” + marketplace link | Keep V2 |
| Visual language | `max-w-7xl`, `bg-card`, `text-accent`, `font-semibold`, `text-purple-400`, many mono labels | Current `DESIGN.md` tokens, `max-w-6xl` | Keep V2; do not port legacy styles |

## What V2 does better

- Server-rendered (`force-dynamic`), no client tabs or fetches for the core record.
- Never claims ownership while settlement is pending
  (`page.tsx:195-206`, `lib/mystable.ts:221-227`).
- Stores and shows the frozen PDS/SA and the executed-pack hash, not a mutable pack.
- Uses the current token system; no raw palette utilities.
- Does not invent a prize or distribution figure. Legacy shows `$0.00` / “First race
  pending” (`mystable-dashboard.tsx:616-628`), which is a placeholder, not a fact.

## What legacy does better

- Always tells the buyer their identity state, and gives a recovery route when it
  fails (`mystable-dashboard.tsx:492-516`).
- Gives portfolio context: active syndicates, float held, monthly payment
  (`:558-631`).
- A holding card that identifies the horse — image, pedigree, barn name, profile link
  (`:677-747`).
- Groups documents by holding and purchase sequence, and offers per-document download
  (`:759-825`).
- Formats dates; V2 prints `sale.createdAt` raw (`page.tsx:63`).

## Findings

### M1 — Decide the page's job before porting features

**Where:** both pages.
**Now:** legacy is a portfolio; V2 is a receipt. Porting legacy sections without that
decision will rebuild a dashboard on a sales table that cannot feed it.
**Outcome:** MyStable has one stated job for go-live. Recommendation: receipt-first,
with a compact portfolio header only where the data already exists.

### M2 — Internal operations data is visible to the buyer

**Where:** `website/src/app/mystable/page.tsx:82-111`.
**Now:** the buyer sees `resendMessageId`, `operator` and `evidencePath` for each
delivery follow-up.
**Outcome:** buyer-facing rows say what happened (“Welcome email sent”, “Investor pack
delivered”); message IDs, operator names and evidence paths move to an operator view.
**Needs planning:** a public projection of `sale_followups`, or a server-side mapping
that omits the internal columns.

### M3 — Frozen documents render as raw Markdown

**Where:** `page.tsx:114-146`.
**Now:** `pdsMarkdown` and `saMarkdown` are printed inside `<pre>` with
`whitespace-pre-wrap`, so `#` headings and `|` tables reach the buyer.
**Outcome:** the frozen documents render through the existing legal Markdown reader, or
are download-only. The hash stays as the integrity record.

### M4 — No monthly obligation or payment context

**Where:** V2 sale card (`page.tsx:42-65`); legacy shows monthly payment and billing
(`mystable-dashboard.tsx:600-614`, `:827-829`).
**Now:** V2 shows the initial amount paid only.
**Outcome:** decide what a buyer must see at go-live. Recommendation: show the monthly
amount as a term if the sale can carry it; defer management until monthly billing
ships.
**Needs planning:** `sales` has no monthly-payment field; this needs data/backend work.

### M5 — The horse is only a printed name

**Where:** V2 card (`page.tsx:37`); legacy holding card (`mystable-dashboard.tsx:677-747`).
**Now:** the buyer cannot reach the horse page from the sale.
**Outcome:** the sale card links to the horse profile and shows the barn name; the
image is optional.
**Needs planning:** resolve `dsl_id` to the published horse slug under the read
policies.

### M6 — Identity status disappears when verified

**Where:** V2 only renders the failed notice (`page.tsx:208-229`); legacy always shows
the KYC chip.
**Now:** a verified buyer sees no identity context; a pending buyer sees nothing.
**Outcome:** a compact verified/pending/failed identity row near the account name,
using the same status language as the purchase flow.

### M7 — Machine strings and raw dates lead the card

**Where:** `page.tsx:39` (session label), `:63` (raw `createdAt`).
**Now:** the session ID is as prominent as the horse name; the date is unformatted.
**Outcome:** format the date for en-NZ; keep session/hash strings in the legal block or
secondary detail, not the card header.

### M8 — Multiple purchases are flat cards

**Where:** `page.tsx:243-245` maps every sale; legacy groups by holding then purchase
sequence (`mystable-dashboard.tsx:759-825`).
**Now:** a buyer with two purchases in one horse sees two near-identical cards.
**Outcome:** decide whether to group by horse with a purchase history beneath, or keep
one card per purchase. Grouping is the better receipt-plus-portfolio shape.

### M9 — Status colours disagree with the purchase flow

**Where:** V2 pending notice uses `border-gold` (`page.tsx:198`); the failed KYC notice
uses `border-gold/40` (`:211`); legacy uses destructive red for rejected KYC
(`mystable-dashboard.tsx:493`).
**Now:** three surfaces show three different treatments for the same state family.
**Outcome:** pending and recoverable identity failure use the calm amber
`status-pending` treatment established for Step 2 (T21); never destructive red.

### M10 — No route back to the marketplace from a sale

**Where:** the page header has a Marketplace link; the sale card has none.
**Outcome:** the card offers a secondary route to the horse or marketplace, matching
the exit-label rule in T15.

### M11 — Do not port legacy visual debt

**Where:** legacy `max-w-7xl` (`mystable-dashboard.tsx:454`), `bg-card`, `text-accent`,
`font-semibold`, `text-purple-400` (`:730`), arbitrary `[12px]` sizes and many mono
labels.
**Now:** these conflict with V2's tokens and the D1 mono boundary.
**Outcome:** legacy contributes features and information architecture only; every
surface is rebuilt with V2 tokens.

## Data and backend implications

- V2 reads `accounts`, `sales` and `sale_followups` (`lib/mystable.ts:283-347`).
  It does not read holdings, campaigns, billing or float balances.
- Monthly payment, float, billing portal, horse image and prize distribution are not in
  the V2 data path. Each is **needs planning** before it can appear.
- The go-live scope is the initial checkout rail only; monthly billing is deferred. That
  makes full billing management a later surface, not a go-live requirement — but the
  monthly obligation may still need to be stated.
- The executed pack PDF is already downloadable (`/api/mystable/pack?session_id=`).
  Per-document PDS/SA downloads from the legacy vault would be a new route.

## Open questions for the founder

1. At go-live, is MyStable a **receipt** or a **portfolio**?
2. Must it show the monthly obligation before billing management exists?
3. Should buyers see delivery/email status at all, or only a simple “documents sent”
   confirmation?
4. One card per purchase, or grouped by horse with a purchase history?
5. Is the executed pack PDF the primary artifact, or do buyers need individual PDS/SA
   downloads?
6. Do we carry the identity status chip for verified buyers?

## Next

- Walk the legacy dashboard and the signed-in V2 MyStable with a real sale.
- Settle M1; then convert the chosen M items into outcome rows with IDs for the next
  planning pass.
- Do not copy legacy visuals; use the feature and information inventory only.
