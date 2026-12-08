# Simplest Path to Visually Align the V2 Purchase Flow

**Date:** 2026-12-08  
**Companion audit:** [purchase-flow-three-way-audit.md](file:///home/evo/sandbox/mvp/sessions/sprints/reviews/purchase-flow-three-way-audit.md)  
**Target repo:** `/home/evo/evolution/engine_v2/website/website`

---

## Core Principle: Re-Compose in Place, Do Not Rebuild

The V2 engine calls, quote ladder, URL state sync, acceptance persistence, legal-name gate, and `globals.css` design tokens are **already working and fenced**. Replacing `PurchaseJourney.tsx` with ported HTML or legacy code would risk regressing live settlement and CI token checks.

The simplest path keeps **100% of V2's state machine and APIs intact** and changes only **composition and step JSX** in four small moves — expressed purely in existing `DESIGN.md` tokens so `scripts/assert-design-tokens.sh` stays green.

---

## Move 1 — Lock Purchase Sheet Rules in `DESIGN.md` (Zero Code Risk)

Add a **Purchase Modal & Step Sheet** subsection to `website/DESIGN.md` §8 before editing JSX. That gives Sprint 11 (and the later token walk) one written authority:

1. **Modal Sheet Anatomy (`max-w-[512px]` desktop, full-height sheet mobile):**
   - Outer shell uses `bg-surface` (not `bg-canvas`) with `rounded-lg border border-border shadow-[var(--shadow-panel),var(--shadow-bevel)]` and **never scrolls as a whole** (`overflow-hidden flex flex-col`).
   - **Pinned Header (`m-head`):** Single top row (`← Back` left / `✕` right, both `min-h-11`), single-line card/step title (`text-card-heading` or `text-2xl font-light`, `truncate` / `whitespace-nowrap` for horse name), micro eyebrow (`STEP X OF 5 · ...`), and a **5-segment `h-0.5` track** (`bg-status-active` for done, `bg-gold` for active, `bg-border` for upcoming). No 36px `<h1>` or 3-line subtitle inside the modal.
   - **Scrollable Body (`pane`):** `flex-1 min-h-0 overflow-y-auto`, transitions via `duration-step ease-enter`. No persistent `PurchaseSummary` banner on Steps 2–5.
   - **Pinned Footer (`m-foot`):** `shrink-0 border-t border-border bg-surface/95 backdrop-blur-md`, owns the single primary `ACTION_CLASS` CTA for Steps 1–4 (and ranked CTA pair on Step 5) plus 1-line micro fine print.
2. **Five Step Compositions (using existing tokens only):**
   - **Step 0 (Right Rail):** Add `shadow-[var(--shadow-panel),var(--shadow-bevel)]` and linked PDS/SA footnote.
   - **Step 1 (Terms):** 2-up top grid (`Price` + `Your stake`, `bg-surface` / `bg-raised`, `shadow-bevel`, `min-h-11` accessible stepper targets) + 4-row `<dl>` + `bg-raised` Governance trust card with shield icon.
   - **Step 2 (Documents):** Two-panel accordion (`PDS` then locked `SA`), intro hidden while a panel is open so `.legal-doc` flex-fills the pane, formatted HTML/tables inside `.legal-doc`, bottom `Scroll to read` hint bar (`bg-legal-surface-alt border-legal-border`), NZTR declarations inside SA before `"I, [Name], agree to be bound by this document"`, auto-advance PDS → SA.
   - **Step 3 & Step 4 (Gates):** Centered `.gate` layout (`flex-1 justify-center text-center`), compact `max-w-[340px]` commitment/identity card (`bg-raised rounded-md border-border shadow-bevel`), `status-pending` (amber) for failed KYC with `Contact` / `Back` exits, inline `Try again` on declined/cancelled payment. Never render listing `StatusBadge` (`available` / `completed`) on KYC.
   - **Step 5 (Confirmation):** Centered celebration header, `64px` green check halo (`border-status-active/40 bg-status-active/10 text-status-active` + `shadow-glow-success`), clean `Ownership Record` card (hide SHA-256 hashes behind an expandable `<details>` or omit from primary rows so 390px never wraps), ranked `Back to horse` + `View MyStable` exits (removed on `settling`).

---

## Move 2 — Flatten the Shell & Remove Sprawl (`PurchaseModalTrigger.tsx` + `PurchaseJourney.tsx`)

This single edit fixes the "tall webpage inside a box" feel across all 5 steps:

1. **`PurchaseModalTrigger.tsx`:** Change the dialog shell from `overflow-y-auto bg-canvas` to `flex flex-col overflow-hidden bg-surface shadow-[var(--shadow-panel),var(--shadow-bevel)]` (`sm:h-[min(860px,calc(100dvh-3rem))] sm:max-w-[512px] sm:rounded-lg`).
2. **`PurchaseJourney.tsx`:**
   - Replace the 36px 2-line `<h1>`, 3-line subtitle, duplicate `← Back` button, and `Sign out` header bloat with a compact pinned sheet header (`← Back` / `Close`, step title + eyebrow, 5-segment `h-0.5` bar with `bg-status-active` / `bg-gold`). Put `Sign out` cleanly as a subtle action or keep on `/invest` mobile bar only if needed.
   - **Delete `<PurchaseSummary />` from Steps 2–5** (Step 1 and Step 4 already show the exact figures).
   - **Collapse `NameConfirmation.tsx` when `nameReady === true`:** Render a single compact row (`Legal name: First Last` + `Edit` button) instead of the 260px form card; expand only when unconfirmed, mismatched, or `Edit` is clicked.
   - **Unify the sticky footer (`data-purchase-footer`)** across Steps 1–4 (and move Step 4's `Pay $XX` CTA into `action` so Step 4 stops hiding the footer). Remove the duplicate `Open MyStable` footer on Step 5 (`Step5Confirm` owns the ranked 2-button exit pair).

---

## Move 3 — Upgrade Step 1 & Step 2 to Match Prototype Beats

1. **`Step1Terms.tsx`:**
   - Remove the outer card wrapper (`bg-surface border p-5` — the sheet itself is `bg-surface`).
   - Render the **2-up card grid** (`grid-cols-2 gap-3`): Left = `Price` (`$X NZD`, `"Per month, for a X% stake"`); Right = `Your stake` (`min-h-11` `−`/`+` buttons beside the figure, `"Min X% · Max Y%"`). Keep quick-pick pills compact or optional below if helpful, and restore `NZD` + `text-status-active` on Investor Return in the 4-row `<dl>`.
   - Tighten `Syndicate governance` card with the shield header + `paymentModel` caption branch (Sprint 11 Slice B).
2. **`Step2Documents.tsx`:**
   - **Fix raw markdown rendering (zero-dependency or `marked`):** Parse headings (`##`, `###`, `####`), bold, lists, and `|---|---|` markdown tables into clean semantic HTML/JSX inside `.legal-doc` (`bg-legal-surface text-legal-ink` + `border-legal-border` table cells).
   - **3-stage accordion behavior:**
     - Default `openDocument` to `null` (shows 2-sentence horse intro + both compact panels: `1 Product Disclosure Statement [Review →]` and `2 Syndicate Agreement [🔒]`).
     - When `openDocument === 'pds'` or `'sa'`, hide the horse intro and collapse the other panel's body so the active `.legal-doc` flex-expands cleanly inside the pane (`min-h-0 flex-1`).
     - Add the bottom `"Scroll to read"` bar inside `.legal-doc` wrapper (`bg-legal-surface-alt border-t border-legal-border`) that jumps to the bottom and enables the checkbox.
     - Move NZTR Statutory Declarations inside the SA panel before the final SA checkbox, add `"I, [Confirmed Name], agree to be bound by this document"`, and auto-advance `pdsAccepted` → `setOpenDocument('sa')` → `saAccepted` → `setOpenDocument(null)`.

---

## Move 4 — Polish Steps 3–5 & Fold Into Sprint 11

All remaining items in `sessions/sprints/11-visual-alignment/PLAN.md` map 1:1 to this pass, so **do not run two separate visual passes** — absorb this audit directly into Sprint 11's slice contracts:

| Sprint 11 Slice | Files Touched | What Lands |
|---|---|---|
| **Prep (Doc lock)** | `website/DESIGN.md` | Add §8 Purchase Modal & Step Sheet composition spec |
| **Slice A (Shell + Step 0 + Name)** | `HorseConversion.tsx`, `PurchaseModalTrigger.tsx`, `PurchaseJourney.tsx`, `NameConfirmation.tsx`, `EntryGateModal.tsx` | Linked PDS/SA on Step 0 rail + `shadow-bevel`; pinned modal sheet (`m-head`, `pane`, `m-foot`); remove `PurchaseSummary`; compact confirmed-name pill; `EntryGateModal` default tab + soft name transition |
| **Slice B (Steps 1–2)** | `Step1Terms.tsx`, `Step2Documents.tsx` | 2-up `Price` + `Your stake` cards + governance shield + `paymentModel` branch; 3-stage collapsible doc accordion + markdown table parser + scroll-hint bar + `"I, <name>, ..."` signing + auto-advance |
| **Slice C (Steps 3–5)** | `Step3Kyc.tsx`, `Step4Checkout.tsx`, `Step5Confirm.tsx` | Centered `.gate` layout; amber failed-KYC (`status-pending`) with Contact/Back + remove listing `StatusBadge` + optional Identity QR; centered Step 4 commitment card + `Try again` on decline/cancel; Step 5 celebration halo + clean `Ownership Record` (390px safe, hashes collapsed) + ranked exits (drop `MyStable` on `settling`) |
| **Slice D (MyStable)** | `app/mystable/page.tsx` | `bg-gold` fix, KYC-failed banner, post-purchase greeting (as already scoped in Sprint 11) |

### Verification Before & After ("Token Walk" Ready)
1. Run `pnpm verify` (includes `scripts/assert-design-tokens.sh`, `scripts/assert-purchase-fences.sh`, typecheck, lint, unit tests, and build) after every slice.
2. Capture desktop (`1280×900` modal over horse page) and mobile (`390×844` `/invest` route) screenshots for Steps 0–5 (including Step 2 landing, PDS expanded, SA expanded, KYC failed, Payment declined, Confirm active/settling) to verify the flow matches the HTML prototype's density and beats before doing the final token walk.
