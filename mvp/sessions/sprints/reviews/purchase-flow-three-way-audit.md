# Purchase Flow Three-Way Audit & Gap Analysis

**Date:** 2026-12-08  
**Folder:** `/home/evo/sandbox/mvp/sessions/sprints/reviews/`  
**Scope:** Visual beats, flow architecture, and composition gaps across the HTML prototype, legacy build, and current v2 build.

---

## Surfaces Compared

| Surface | Authority / Role | Primary Files |
|---|---|---|
| **HTML Target** | Visual beats & sheet feel | `/home/evo/sandbox/rebuild/purchase-flow-v2-with-deck.html` (plus `README.md`, `CONTINUE.md`, `POLISH-LOSS-AUDIT-REPORT.md`) |
| **Legacy Build** | Shipped production beats (pre-v2) | `/home/evo/evolution/engine/website/apps/web/src/components/horse/right-rail.tsx`, `purchase-flow-modal.tsx` |
| **Current V2 Build** | Functional 0–5 engine-backed flow | `/home/evo/evolution/engine_v2/website/website/src/components/HorseConversion.tsx`, `src/components/purchase/{PurchaseModalTrigger,PurchaseJourney,NameConfirmation,Step1Terms,Step2Documents,Step3Kyc,Step4Checkout,Step5Confirm,purchaseUi}.tsx` |
| **Style Authority** | Token & surface rules | `/home/evo/evolution/engine_v2/website/website/DESIGN.md`, `src/app/globals.css`, `scripts/assert-design-tokens.sh` |

> [!NOTE]
> **Why V2 feels off even though tokens match:** `DESIGN.md` and `globals.css` already match the live `/marketplace` and home pages (`#030303` canvas, `#0a0a0a` surface, `#111111` raised, `#d4a964` gold, 8/16/24px radii). Zero raw hexes or arbitrary values exist in `components/purchase/*`. The visual gap exists because `DESIGN.md` §8 locks 9 page/card primitives (`Listing card`, `Status badge`, `Navigation`, `Footer`, etc.) and **does not define the purchase modal sheet or its 5 step compositions**. V2 was built as stacked webpage cards inside a scrollable dialog rather than the compact modal sheet from the HTML/Legacy builds. Also note `/home/evo/audit/website/purchase-workflow-review.md` (2026-12-04) predates the 2026-12-07 V2 refactor (`8917776`–`40f3007`) that already restored the modal-over-horse-page, Step 3 KYC gate, Step 4 checkout gate, and Step 5 confirmation.

---

## 1. High-Level Summary: What V2 Kept Right vs. What Feels Off

### Keep Untouched (V2 Behavioral & Architectural Wins)
- **Live Engine Authority & Fences:** Quote ladder (`/api/purchase/quote`), compiled Investor Pack (`/api/purchase/documents`), identity session (`/api/purchase/identity`), checkout (`/api/purchase/checkout`), and settlement status (`/api/purchase/status`).
- **URL & Session Resilience:** `?buy=1&view=...&stake=...&session_id=...` sync across desktop modal and mobile `/invest` route, plus `localStorage` acceptance snapshot (`PurchaseJourney.tsx:119-210`).
- **Legal Name Gate (`NameConfirmation`):** Confirming first/last name before pack compilation (`PurchaseJourney.tsx:512-524`) eliminates typed-signature drift.
- **No Artificial Timers:** Legacy's `MIN_BEAT_MS = 1400` (`purchase-flow-modal.tsx:146`) is gone, complying with `DESIGN.md` §9 ("never hold the user hostage").
- **Design-Token Compliance:** Strict adherence to `globals.css` tokens verified by `scripts/assert-design-tokens.sh`.

### Why V2 Looks & Feels Wrong
1. **Page-inside-modal sprawl:** `PurchaseJourney.tsx` renders a full webpage header (`text-section-heading` 36px `<h1>` + 3-line subtitle + duplicate `← Back` row) plus a persistent `PurchaseSummary` horse-photo card on Steps 2–5, pushing actual step work below the fold.
2. **Card-inside-card nesting:** Every step wraps itself in `rounded-lg border bg-surface p-5` inside a `bg-canvas` shell, with more `bg-raised` boxes inside.
3. **No pinned sheet anatomy:** Desktop (`PurchaseModalTrigger.tsx:315`) scrolls the entire outer container instead of pinning a compact header (`.m-head`) and sticky footer (`.m-foot`) around a `flex-1` scrolling body (`.pane`).
4. **Step 2 sprawl + raw markdown bug:** `Step2Documents.tsx` starts with PDS open, leaves `NameConfirmation` expanded above it even when confirmed, leaves asset intro visible, places declarations outside SA, and renders raw `##` / `|---|` markdown via `whitespace-pre-wrap` (`Step2Documents.tsx:75`).
5. **Flat clinical Step 3–5 beats:** Step 3 uses red `destructive` for failed KYC and listing `StatusBadge` (`available`/`completed`) for identity; Step 4's CTA lives outside the shared footer; Step 5 shows 3 raw wrapping SHA-256 hex rows with no celebration halo and duplicates the `MyStable` CTA in both the card and sticky footer.

---

## 2. Step-by-Step 3-Way Comparison

### Shell, Header & Progress Track

| Aspect | HTML Target (`purchase-flow-v2-with-deck.html`) | Legacy (`purchase-flow-modal.tsx`) | Current V2 (`PurchaseModalTrigger.tsx` + `PurchaseJourney.tsx`) | Gap |
|---|---|---|---|---|
| **Desktop container** | Fixed `512px` card (`--radius-modal: 28px`), flex column, never outer-scrolls; sticky blurred `.m-head` & `.m-foot` | `max-w-lg` (512px), `h-[900px] max-h-[calc(100dvh-3rem)]`, `overflow-hidden flex-col rounded-3xl bg-surface`, bevel + panel shadow | `sm:max-w-[512px] sm:rounded-lg bg-canvas shadow-modal`, `overflow-y-auto` on outer dialog (`PurchaseModalTrigger.tsx:315-317`) | **HIGH** — V2 scrolls the whole dialog, uses `bg-canvas` instead of `bg-surface`, and lacks inner sticky header / pinned sheet layout |
| **Mobile container** | Bottom-sheet drawer (`94%` height, drag handle, slide-up, sticky header/footer) | Responsive modal (`max-h-[calc(100dvh-2rem)]`) | Dedicated `/marketplace/[slug]/invest` route (`PurchaseJourney.tsx:1294-1301`) with `pt-28 pb-24` | **MEDIUM** — `/invest` route works and is locked; needs compact sheet header & pinned footer without `pt-28` sprawl |
| **Header & Back/Close** | Compact `.m-head`: `← Back` + `✕` top row, 26px title (`Mulan The Brave (NZ)` or step title), micro eyebrow (`STEP X OF 5 · ...`) | `ModalShell` single row (`← Back` left, `✕` right), then step eyebrow + 22px title | Top bar (`← Close purchase` + `Sign out`), then 36px 2-line `<h1>` (`Your stake in Mulan The Brave (NZ)`), 3-line prose, progress bar, AND second `← Back to ...` button (`PurchaseJourney.tsx:1302-1398`) | **HIGH** — ~220px of duplicate/oversized chrome pushes content down on every step |
| **Progress track** | 5-segment `2px` hairline bar (`gap: 4px`): `.done` green, `.active` gold | None | 5-segment `4px` (`h-1`) bar where both complete and active are `bg-heading` (white), caption below (`PurchaseJourney.tsx:309-340`) | **LOW** — Cannot distinguish completed vs active segments by color; should be `2px` (`h-0.5`) with `bg-status-active` (done) / `bg-gold` (active) |
| **Summary card on Steps 2–5** | None (Step 4 owns its own `.commit` card) | None (Step 5 owns its own commitment card) | `PurchaseSummary` (`PurchaseJourney.tsx:342-408`) with 56px horse photo + 3-col metrics + note rendered on **every** step 2–5 | **HIGH** — Duplicates Step 1/4 numbers and steals ~200px vertical height from Steps 2–5 |
| **Step motion** | `stepEnter` 220ms fade + `6px` Y-rise; `num-roll` on quote changes | Instant swap | `transition duration-step starting:opacity-0` (`PurchaseJourney.tsx:1410`) — note `key={stage}` works on mount | **LOW** — Subtle `translate-y` / `duration-step` align with `DESIGN.md` tokens |

---

### Step 0: Horse Page Right Rail

| Aspect | HTML Target (`.rail`) | Legacy (`right-rail.tsx`) | Current V2 (`HorseConversion.tsx`) | Gap |
|---|---|---|---|---|
| **Width & card** | Sticky `300px`, `--radius-card: 24px`, bevel + drop shadow | Sticky `300px`, `rounded-3xl bg-surface px-6 py-9`, `shadow-panel` + `shadow-bevel` | Sticky `lg:w-[300px]`, `rounded-lg bg-surface p-6 md:p-7 shadow-panel` (`HorseConversion.tsx:61`) | **LOW** — Missing `shadow-bevel` (`shadow-[var(--shadow-panel),var(--shadow-bevel)]`) |
| **Header & stats** | `Digital Syndication` + `Own The Experience` + rule + Price (`$X per month / per 0.1%`) + Return (`75% return`) | `Digital Syndication` + `Own The Experience` + `pl-[38px]` indented `StatRow` (`Price` `$X per month per 1%`, `Return` `75% return on stake won*`) | `Digital syndication` + `StatusBadge` + `Own The Experience` + flush-left `Price` (`per month per 1.0%`) + `Return` (`75% return on stake won*`) | **LOW** — Visually very close; flush-left vs `pl-[38px]` is minor |
| **Feature rows** | `Stable Access` + `Real-time Updates` (Stephen Gray) | `Stable Access` + `Real-time Updates` (`from the trainer`) | `Stable Access` + `Real-time Updates` (`from trainer Stephen Gray` hardcoded at `HorseConversion.tsx:134`) | **LOW** — Trainer name hardcoded in V2 |
| **Fine print links** | Linked `Product Disclosure Statement` and `Syndicate Agreement` | Linked `/api/legal/download?...` for PDS and SA (`right-rail.tsx:327-335`) | Static plain text (`HorseConversion.tsx:153-155`), no links | **LOW** — Restoring download/preview links improves pre-purchase trust |

---

### Step 1: Terms & Stake Stepper

| Aspect | HTML Target (Step 1) | Legacy (`Step2TermSheet`) | Current V2 (`Step1Terms.tsx`) | Gap |
|---|---|---|---|---|
| **Top selector** | **2-up card grid (`.stats`)**: Left = `Price` (`$7 NZD`, `Per month, for a 0.10% stake`); Right = `Your stake` (`+`/`−` compact vertical buttons beside `0.10%`, `Min · Max`) | **2-up card grid** (`sm:grid-cols-2`): Left = `Price` (`$X NZD`); Right = `Your stake` (`−` / editable `%` / `+`, `Min · Max`) | Single full-width centered `text-display` (64px) `0.5%` with wide `−` / `+` pills + 4 quick-pick pills (`0.5%`, `1%`, `2.5%`, `3.5%`) (`Step1Terms.tsx:66-119`), **no top Price card** | **HIGH** — Buyer doesn't see monthly price beside stake at top; 64px display + quick-picks inflate height |
| **4-row summary** | `Initial Payment` (`$35 NZD`), `Monthly thereafter` (`$7 NZD`), `Lease Term` (`Jun 2028`), `Investor Return` (green `75% Gross Stakes`) | `Initial Payment` (`$X NZD`), `Monthly thereafter` (`$X NZD`), `Lease Term`, `Investor Return` (green `75% Gross Stakes`) | `Initial payment` (no `NZD`), `Monthly thereafter` (no `NZD`), `Lease period`, `Distribution share` (white, not green) (`Step1Terms.tsx:121-157`) | **LOW** — Missing `NZD` currency label & `text-status-active` emphasis on return; caption at `:129` needs Sprint 11 `paymentModel` branch |
| **Syndicate Governance card** | Raised inset card (`bg-raised`, bevel shadow), shield icon + `SYNDICATE GOVERNANCE`, single plain paragraph | `rounded-2xl bg-raised p-4`, shield icon + `SYNDICATE GOVERNANCE`, plain paragraph | `rounded-lg bg-raised p-5`, no shield icon, `Syndicate governance` eyebrow + 4 separate text blocks (`Step1Terms.tsx:159-173`) | **LOW** — Shield header & tighter copy read cleaner |
| **Footer CTA & note** | `INVESTMENT TERMS & CONDITIONS` + linked PDS/SA footnote | `Investment Terms & Conditions` + linked PDS/SA footnote | `Review and sign →` + `"Legal pack 1.0.4 · Your acceptance is recorded before payment."` | **LOW** — Copy alignment preference |

---

### Step 2: Legal Disclosures — PDS & SA

| Aspect | HTML Target (Step 2) | Legacy (`Step3SAAcceptance`) | Current V2 (`NameConfirmation.tsx` + `Step2Documents.tsx`) | Gap |
|---|---|---|---|---|
| **Name confirmation** | Name pulled from signed-in account; inline edit in accept block | `user?.displayName` | Full `NameConfirmation` card (`p-6 md:p-8`, 2 inputs, submit button) stays rendered above `Step2Documents` **even after confirmation** (`PurchaseJourney.tsx:1425`) | **HIGH** — Eats ~260px on every visit when already confirmed; should collapse to a 1-line verified chip with `Edit` toggle once `nameReady === true` |
| **Landing layout** | Intro (2 sentences) + 2 compact equal-height panel rows (`1 Product Disclosure Statement [Review →]`, `2 Syndicate Agreement [🔒]`). Neither expanded on load | `'asset'` panel (2-sentence story + prompt) + 2 equal-height doc panels (`Review →` / `🔒`), neither expanded on load | Asset card (`bg-raised`) + **PDS already expanded (`openDocument = 'pds'`)** + SA row + **7 Statutory Declarations all expanded below** (`Step2Documents.tsx:106-271`) | **HIGH** — Everything is open at once ("one massive sprawling section") |
| **Focus while reading** | Opening PDS or SA **hides the asset intro** and flex-expands `.doc-wrap` to fill the modal pane | Opening PDS or SA **hides the asset intro** (`openPanel === 'asset'`) and flex-expands `.doc` to fill the pane | Asset intro stays above; `.legal-doc` capped at `max-h-[22rem]`; SA/declarations remain visible below | **HIGH** — Reader feels cramped while the page behind/below sprawls |
| **Markdown & tables** | Formatted HTML (`<h4>`, `<p>`) inside warm parchment `#f6f5f0` | `marked.parse(...)` HTML styled by `.legal-doc` (`purchase-flow-modal.tsx:767-774`) | Raw `{markdown}` in `<div className="whitespace-pre-wrap">` (`Step2Documents.tsx:75`) — renders `##` and `|---|` pipe tables as raw text | **HIGH (BUG)** — Directly observed in `evidence/shots/11-verify-signed.png` & Sprint 11 backlog |
| **Scroll-to-read UX** | `.doc-hint` bottom bar inside reader (`✓ Accept & Complete Section`) | `"Scroll to read"` footer bar inside white box jumps to bottom and unlocks tick (`purchase-flow-modal.tsx:915-940`) | Silent scroll-to-4px unlock (`Step2Documents.tsx:57`) with **no hint bar or jump button**; checkbox sits outside white paper box and looks inexplicably disabled | **MEDIUM** — Users get stuck not knowing why the checkbox won't tick |
| **Acceptance & declarations** | Auto-collapse PDS → auto-open SA on sign; declarations live inside SA flow | Auto-collapse PDS → auto-open SA; 4 NZTR declarations inside SA before `"I, [Name], agree to be bound by this document"` | Generic `"I have read and accept..."` (`Step2Documents.tsx:180,230`); PDS stays open after ticking; declarations sit outside SA at bottom | **MEDIUM** — Missing auto-advance beat and name-bound `"I, <confirmed name>, ..."` wording |

---

### Step 3: Identity Gate (KYC)

| Aspect | HTML Target (Step 3) | Legacy (Step 4 `step === 'kyc'`) | Current V2 (`Step3Kyc.tsx`) | Gap |
|---|---|---|---|---|
| **Layout & hierarchy** | Centered `.gate`: icon/spinner top, 1-line `.lead`, 2-line `.sub`, centered `.commit` card (`Name`, `Allocation`, `Security Check / Hash`, `Status`) | Centered `flex-1 justify-center text-center`: glyph/spinner, headline, subcopy, rounded card | Left-aligned `bg-surface` box with nested `bg-raised` box under `PurchaseSummary` (`Step3Kyc.tsx:31-140`) | **MEDIUM** — Reads like a settings panel instead of a calm gate |
| **Status badge** | Inline pill inside card / Stripe Identity pill | Stripe Identity pill (used off-brand purple) | Renders `<StatusBadge status="completed" />` / `<StatusBadge status="available" />` (`Step3Kyc.tsx:41-42`) | **MEDIUM** — Listing status badges (`AVAILABLE` / `COMPLETED`) do not belong on KYC |
| **Failed state** | **Amber** (`status-pending`) circle icon + calm copy + `Retry` & `Contact Compliance` | **Amber** (`border-status-pending text-status-pending`), calm copy ("not the buyer's fault"), `Back to marketplace` | **Red** (`border-destructive/40 bg-destructive/10 text-destructive`) box + only `Check status` in footer (`Step3Kyc.tsx:66-77`) | **HIGH** — Red blames the buyer; lacks Contact/Back exits (also in Sprint 11) |
| **Handoff / QR** | Landing gate → spinner / QR handoff | Landing gate → redirecting spinner → return check | Shows raw `verificationUrl` string (`break-all`) + `Open Stripe Identity ↗` button (`Step3Kyc.tsx:80-104`); no QR | **LOW** — Optional QR + cleaner card instead of raw URL dump |
| **Returning verified** | Verified check + confirmation | Verified glyph + `"You've already completed your identity check"` + `"Confirm this is [Name]"` checkbox | Passive `"Your identity is verified on this account"` (`Step3Kyc.tsx:55-63`) | **LOW** — V2 already confirms legal name on Step 2; surface confirmed name cleanly here |

---

### Step 4: Payment Gate (Checkout)

| Aspect | HTML Target (Step 4) | Legacy (Step 5 `step === 'checkout'`) | Current V2 (`Step4Checkout.tsx`) | Gap |
|---|---|---|---|---|
| **Layout & commitment card** | Centered `.gate`, `.commit` breakdown (`Initial Float`, `Recurring Keep`, `Stripe Fee: Covered`, large `Total Due Today`) + `Secure Checkout by Stripe` trust card | Centered `.gate`, compact `max-w-[300px]` commitment card (`Stake`, `Initial payment` 36px, `Then monthly`, `Term ends`) + Stripe badge | Left-aligned `surface` card under `PurchaseSummary`, `<dl>` breakdown (36px `Initial payment`), refund sentence, `Secure Checkout by Stripe` card, lock note (`Step4Checkout.tsx:45-174`) | **MEDIUM** — Duplicate figures from `PurchaseSummary`; left-aligned card stack vs centered commitment gate |
| **Declined / Cancelled** | Red/amber alert card + explicit `Retry Payment ↗`, `Contact Support` | Amber alert + `Try a different card`, `Having trouble? Get in touch`, `Back to marketplace` | `destructive` alert (`Step4Checkout.tsx:76-91`) with **no inline `Try again` button** (unlike `stalled`, which has `Retry checkout`) | **MEDIUM** — Add explicit `Try again` CTA inside declined/cancelled alert (Sprint 11) |
| **CTA placement** | In `.m-foot` (`🔒 Pay $XX with Stripe →`) | Inside step centered layout | Inside `Step4Checkout.tsx:166-173`, while `PurchaseJourney.tsx:1546` hides sticky footer on `stage === 'pay'` | **LOW** — Unifying CTA into the sticky sheet footer makes Steps 1–4 consistent |

---

### Step 5: Confirmation

| Aspect | HTML Target (Step 5) | Legacy (Step 6 `step === 'confirm'`) | Current V2 (`Step5Confirm.tsx`) | Gap |
|---|---|---|---|---|
| **Celebration & tone** | Centered header (`Welcome to Ownership.`), `ambient-halo` glow + 64px green check, warm lead + `Ownership Record` card (`Contract Ref`, `Syndicate ID`, `Stripe Identity Verified`, `Confirmed via Stripe`, `Logged & Active`) | Centered header (`Welcome to the [Horse] syndicate.`), 64px green check, `"You're in."`, calm copy, no bank-statement hash clutter | Left-aligned `"Your stake is recorded"`, no celebration icon/halo, dumps **3 wrapping `break-all` SHA-256 hash rows** (`pdsHash`, `saHash`, `executedPackPdfHash`) in main `<dl>` (`Step5Confirm.tsx:86-123`) | **HIGH** — Feels like a debug/audit log instead of an ownership welcome; hashes break cleanly at 390px only if hidden/collapsed |
| **Exits & footer** | Ranked 2-button row in `.m-foot`: secondary (`Return to marketplace`) + primary (`View MyStable →`) | 2-button grid (`Marketplace` outline + `MyStable` solid) | `Step5Confirm` renders `View MyStable` + `Back to horse` (`:52-66`), AND `PurchaseJourney` sticky footer **renders a second `Open MyStable` button below it** (`:1205, 1552`) | **HIGH** — Duplicate primary CTA on desktop & mobile |
| **Settling state** | Amber clock glyph, `"Settlement Pending"`, `Refresh status` + `Contact support`, **no MyStable exit** | N/A | Shows `{exits}` including `View MyStable` (`Step5Confirm.tsx:167`) even though holding does not exist yet | **MEDIUM** — Drop `MyStable` exit from `settling` (already in Sprint 11) |
