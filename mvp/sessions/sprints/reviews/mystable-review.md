# MyStable review — legacy vs v2

**Opened:** 2026-12-10
**Status:** IN PROGRESS — direction locked; first-pass code comparison complete; founder visual walk pending
**Legacy:** `/home/evo/evolution/engine/website/apps/web/src/app/mystable/page.tsx` and
`components/mystable-dashboard.tsx`
**V2:** `/home/evo/evolution/engine_v2/website/website/src/app/mystable/page.tsx` and
`website/src/lib/mystable.ts`, code at `762b51e`

Legacy is a feature reference, not a visual authority. V2's `DESIGN.md` remains the
visual authority. Items that need data or backend work are marked **needs planning**.

## Founder direction — 2026-12-10

**MyStable is the owner's portfolio.**

- The top level shows the investor's horses.
- Selecting a horse opens its sections beneath it — documents, payments and the rest —
  as the legacy build did.
- Legacy is the feature and information-architecture reference; V2 tokens and
  `DESIGN.md` remain the visual authority.

The current V2 page is a flat sale receipt. It needs a portfolio layer and a per-horse
detail surface. The receipt content becomes the Documents/Payments detail inside a
horse, not the top-level page.

## Target information architecture

```text
/mystable
  account + identity status
  portfolio
    horse card — name / barn name, image, stake, status, monthly if known
    → horse detail
        overview
        documents — executed pack, PDS/SA per purchase, hashes
        payments  — initial paid, monthly terms, next due if known, manage later
        updates   — deferred
```

Whether the horse detail is a route (`/mystable/[horse]`) or an in-page expansion is an
open decision. A route gives back-button and deep-link behaviour; an expansion is
cheaper.

## Feature comparison

| Area | Legacy | V2 | Verdict |
|---|---|---|---|
| Entry | Redirects to `/login?next=/mystable` | Shows the page with a Sign in CTA; signed-in users get “Welcome, name” | Keep V2 |
| Identity status | Always shows a KYC chip; rejected state explains recovery | Shows a notice only when KYC failed | Required at portfolio level |
| Checkout return | Green “Welcome to the syndicate” banner from `?checkout=success` | Gold “pending confirmation” notice from `?session_id=` until the sale row exists | Keep V2; fix the colour |
| Portfolio summary | Active syndicates, float deposit, monthly payment, prize distribution | None | Required; data needs planning |
| Portfolio cards | Image, status, pedigree, barn name, stake, monthly, float, horse link | One flat sale card per purchase | Required as horse cards |
| Investor updates | Tab exists, empty placeholder | None | Defer |
| Legal documents | Per-purchase PDS/SA rows, hash and Download | Frozen PDS/SA inline as raw `<pre>`, hashes, executed-pack PDF | Required per horse; fix rendering |
| Payments | Per-purchase Stripe rows, next charge, card, Manage portal | None | Required per horse; management deferred |
| Multiple purchases | Grouped by holding, then purchase sequence | One card per sale | Group by horse; purchase history inside |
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

### M1 — Page job: **resolved 2026-12-10**

**Decision:** MyStable is the owner's portfolio, with a per-horse drill-down into
documents, payments and the rest. Legacy is the feature reference; V2 tokens remain the
visual authority.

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

### M4 — A payments section needs data the sale does not carry

**Where:** V2 card (`page.tsx:42-65`); legacy monthly and billing
(`mystable-dashboard.tsx:600-614`, `:827-829`).
**Now:** V2 shows the initial amount paid only. `sales` has no monthly-payment field.
**Outcome:** the horse detail has a Payments section showing the initial amount paid,
the monthly term and, if available, the next due date. Billing management follows when
monthly payments ship.
**Needs planning:** the monthly amount and schedule need a data source.

### M5 — The horse is only a printed name

**Where:** V2 card (`page.tsx:37`); legacy holding card (`mystable-dashboard.tsx:677-747`).
**Now:** the buyer cannot reach the horse page from the holding, and the portfolio card
has no horse identity beyond the printed name.
**Outcome:** portfolio cards and the horse detail show the horse's name, barn name and
image, and link to the horse profile.
**Needs planning:** resolve `dsl_id` to the published horse slug, name and image under
the read policies.

### M6 — Identity status disappears when verified

**Where:** V2 only renders the failed notice (`page.tsx:208-229`); legacy always shows
the KYC chip.
**Now:** a verified buyer sees no identity context; a pending buyer sees nothing.
**Outcome:** a compact verified/pending/failed identity row at the portfolio level,
using the same status language as the purchase flow.

### M7 — Machine strings and raw dates lead the card

**Where:** `page.tsx:39` (session label), `:63` (raw `createdAt`).
**Now:** the session ID is as prominent as the horse name; the date is unformatted.
**Outcome:** format the date for en-NZ; keep session/hash strings inside the documents
or secondary detail, not the portfolio card header.

### M8 — Group by horse and drill down

**Where:** V2 maps every sale flat (`page.tsx:243-245`); legacy groups by holding then
purchase sequence (`mystable-dashboard.tsx:759-825`).
**Now:** a buyer with two purchases in one horse sees two near-identical cards.
**Outcome:** the portfolio lists one card per horse. Selecting it opens the detail;
purchase history sits inside Documents and Payments.

### M9 — Status colours disagree with the purchase flow

**Where:** V2 pending notice uses `border-gold` (`page.tsx:198`); the failed KYC notice
uses `border-gold/40` (`:211`); legacy uses destructive red for rejected KYC
(`mystable-dashboard.tsx:493`).
**Now:** three surfaces show three different treatments for the same state family.
**Outcome:** pending and recoverable identity failure use the calm amber
`status-pending` treatment established for Step 2 (T21); never destructive red.

### M10 — No route back to the marketplace from a holding

**Where:** the page header has a Marketplace link; the sale card has none.
**Outcome:** the portfolio card and horse detail offer a secondary route to the horse or
marketplace, matching the exit-label rule in T15.

### M11 — Do not port legacy visual debt

**Where:** legacy `max-w-7xl` (`mystable-dashboard.tsx:454`), `bg-card`, `text-accent`,
`font-semibold`, `text-purple-400` (`:730`), arbitrary `[12px]` sizes and many mono
labels.
**Now:** these conflict with V2's tokens and the D1 mono boundary.
**Outcome:** legacy contributes features and information architecture only; every
surface is rebuilt with V2 tokens.

### M12 — The portfolio needs a holdings aggregate

**Where:** V2 reads `sales` only (`lib/mystable.ts:283-347`); legacy reads `holdings`
and campaigns (`apps/web/src/app/mystable/page.tsx:25-34`).
**Now:** `sales` can be grouped by `dsl_id`, but it carries no horse name, slug, image,
float, status or monthly payment.
**Outcome:** one horse card per `dsl_id`, with the stake aggregated from its sales and
the horse identity resolved from the published listing.
**Needs planning:** the join and the aggregate shape.

### M13 — Decide the horse-detail surface

**Where:** new surface.
**Options:** a route (`/mystable/[horse]`) or an in-page expansion.
**Outcome:** one choice, with back-button and deep-link behaviour defined. A route is
the better long-term shape; an expansion is cheaper.
**Needs planning:** route protection and slug resolution.

### M14 — Payments at go-live: terms, not management

**Where:** new Payments section.
**Now:** monthly billing is deferred; the initial checkout is live.
**Outcome:** at go-live the section shows the initial amount paid and the monthly term,
and says clearly when management will be available. Stripe management follows with
monthly billing.
**Needs planning:** the monthly amount source; the billing portal is out of scope.

## Data and backend implications

- V2 reads `accounts`, `sales` and `sale_followups` (`lib/mystable.ts:283-347`).
  It does not read holdings, campaigns, billing or float balances.
- Portfolio grouping can use `sales.dsl_id`; horse name, slug and image need the
  published listing.
- Monthly payment, float, billing portal, prize distribution and investor updates are
  not in the V2 data path. Each is **needs planning** before it can appear.
- The executed pack PDF is already downloadable (`/api/mystable/pack?session_id=`).
  Per-document PDS/SA downloads would be a new route.
- The go-live scope is the initial checkout rail only; monthly billing is deferred. That
  makes full billing management a later surface, not a go-live requirement.

## Open questions for the founder

1. Horse detail: a route or an in-page expansion? My pick is a route.
2. Which sections ship at go-live — Overview, Documents, Payments; Updates deferred?
3. Payments: show the monthly obligation and next due, or only the initial payment until
   billing ships?
4. Documents: executed pack only, or individual PDS/SA downloads too?
5. Should buyers see delivery/email status, or only a simple “documents sent” line?
6. Is the identity status chip always visible, or only when it needs attention?

## Next

- Settle M12–M14 and the horse-detail route.
- Walk the legacy dashboard and the signed-in V2 MyStable with a real sale.
- Convert the chosen M items into outcome rows with IDs for the next planning pass.
- Do not copy legacy visuals; use the feature and information inventory only.
