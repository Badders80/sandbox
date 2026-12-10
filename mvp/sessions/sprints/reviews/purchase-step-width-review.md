# Purchase step width review — Steps 1–5

**Opened:** 2026-12-10
**Status:** IN PROGRESS — measurement complete; Owner decision pending
**Surface:** the purchase sheet in `/home/evo/evolution/engine_v2/website`
**Related live defect:** the Step 3 document scroll P0 is recorded separately in
`sessions/sprints/12-visual-polish/REVIEW.md`; it is not changed by this review.

## Scope

This compares the horizontal rhythm of the five sheet steps. Step 0 is the horse-page
offer rail, outside the sheet, so it is not part of this width system.

If “step 2 to 6” means the six purchase states in human order, the mapping is:
Step 0 offer rail → outside the sheet; sheet Steps 1–5 → this review.

## What is live now

Measured with Playwright at 1280×900. The sheet is 512px with 24px pane padding, so the
usable content width is 464px.

| Step | Content width | Margin each side | Notes |
|---|---|---|---|
| 1 — Terms | **464px** | **24px** | two-up cards 226px each |
| 2 — Identity | 360px | 76px | centred gate |
| 3 — Documents list | 360px | 76px | centred list |
| 3 — Document open | 464px | 24px | full-width reader |
| 4 — Payment | 360px | 76px | centred gate |
| 5 — Complete | 360px | 76px | centred completion |

At 390px mobile the pane gives 358px, so the 360px and 464px caps do not bind: every step
is **358px with 16px gutters**. The inconsistency is desktop-only.

## Finding

The founder's read is correct. The sheet swings between two rhythms:

- **Step 1 and the open document:** 24px margins.
- **Steps 2–5:** 76px margins.

That is a **104px swing, 52px each side**. Step 1 looks tight; Step 3 looks over-padded.
The open document is a deliberate mode change, but the list and gate steps should not
look like a different sheet.

## Recommendation — one shared 416px content width

Use **416px** for Steps 1–5, including the Step 1 two-up grid. Keep the open legal
document at the full 464px.

Measured at 416px:

| Check | Result |
|---|---|
| Section width | 416px |
| Margin each side | **48px** |
| Step 1 card width | 202px each |
| Step 1 horizontal overflow | None (`scrollWidth 200 = clientWidth 200`) |
| Mobile | unchanged at 358px |

416 is the 8px-grid midpoint: it narrows Step 1 by 24px each side and widens the
360px steps by 28px each side. It sits almost exactly between the two current extremes.

Why not 420: 416 gives a clean 48px margin on the 8px grid and leaves the Step 1 cards
with 2px of slack in the measured content box. 420 is visually similar but off-grid.

## What has to change

1. **Owner decision:** this revises D2, which currently says 360px single-column and
   Step 1 at full width. The decision record needs a new line.
2. **`DESIGN.md`:** record 416px for the sheet's single-column and two-up rhythm; keep
   the open document at 464px.
3. **Code:** replace `max-w-[360px]` with `max-w-[416px]` on Steps 2–5; add the same
   centred cap to Step 1; leave the open reader at full width.
4. **Re-capture:** Steps 1–5 at 1280×900 and 390×844.

## Caveats

- **The Step 5 footer pair is outside this width.** The footer spans the sheet, so the
  `Return to Marketplace` wrap is a separate P2 already recorded in `REVIEW.md`.
- **Step 1 cards get narrower.** 202px is workable at 1280, but test the stepper at the
  narrowest desktop breakpoint before shipping.
- **Step 3 open remains 464px.** The list-to-document jump is intentional; it reads as
  opening a document, not as a layout error.
- **Wider gates may feel less intimate.** 416px gives Steps 2 and 4 more room; confirm
  the founder prefers that over the current 360px gate.

## Evidence

- `sessions/sprints/12-visual-polish/evidence/12-width-probe-step1-416.png`
- `sessions/sprints/12-visual-polish/evidence/12-width-probe-step3-416.png`

Both were captured by injecting a 416px cap into the live page; no code was changed.

## Decision

**Adopt 416px for Steps 1–5, with the open document at 464px and mobile unchanged?**

- **Yes** — one rhythm, 48px margins, Step 1 narrows and Step 3 widens.
- **No, keep 360 / full-width Step 1** — accept the 104px swing.
- **Other** — name the width; 400 or 440 are the nearest alternatives.
