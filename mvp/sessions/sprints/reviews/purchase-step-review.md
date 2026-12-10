# Purchase step review — Steps 1–5

**Opened:** 2026-12-10
**Status:** IN PROGRESS — every sheet step captured and measured; decisions pending
**Surface:** production preview at `www.evolutionstables.nz`, code `36dcbf1`
**Out of scope:** Step 0, the horse-page offer rail, is accepted as-is.

The preview-only state selector was removed from the DOM before capture so the
screenshots reflect the live flow.

## Summary

Two systemic issues explain most of the visual drift:

1. **Horizontal rhythm:** Step 1 and the open document use 464px; Steps 2–5 use
   360px. The sheet swings 52px each side.
2. **Vertical rhythm:** the height chain is broken. `min-h-full` and
   `justify-center` are inert on Steps 2 and 5, so gates that should centre sit at
   the top. The same broken chain makes the open Step 3 document unscrollable.

The open Step 3 document is a **P0** blocker: the buyer cannot read to the
acceptance gate.

## Measurements

At 1280×900. The sheet is 512px with 24px pane padding, so the usable width is 464px.

| Step | Content width | Margin each side | Vertical | Verdict |
|---|---|---|---|---|
| 1 — Terms | 464px | 24px | content 646 > pane 560; top-aligned and scrolls | width off; vertical correct |
| 2 — Identity | 360px | 76px | content 477 < pane 560; top 16px, **not centred** | width + centring |
| 3 — Documents list | 360px | 76px | top-aligned and scrolls | width |
| 3 — Document open | 464px | 24px | pane 504, panel 959, scroller 911/911 — **cannot scroll** | **P0** |
| 4 — Payment | 360px | 76px | content 774 > pane 560; top-aligned and scrolls | width; centring on tall screens |
| 5 — Complete | 360px | 76px | content 530 < pane 584; top 16px, **not centred** | width + centring |

At 390px mobile every step uses the full 358px pane, so the horizontal caps do not
bind. Mobile is consistent; both problems are desktop/tall-screen problems.

## Step-by-step

### Step 1 — Terms

- Two-up cards are 226px each inside the full-width 464px section.
- Content is taller than the pane, so top-align and scroll is correct.
- The card grid, weight-500 labels and governance card read well.
- **Issue:** 24px margins are noticeably tighter than every later step. This is the
  founder’s “margins not big enough” observation.

### Step 2 — Identity

- Centred 360px gate; provider block and state panel are the two bordered surfaces.
- The provider block disappears on verified/failed; the heading changes to
  `Identity verified`; failed is amber with a support link.
- **Issue:** the section is 477px tall inside a 560px pane and starts at 16px, so the
  intended `justify-center` never resolves. On a taller viewport the gap grows.

### Step 3 — Documents

- List is 360px; rows read `Review` / `Locked` / `Complete`, and the completed
  secondary line now reads `Accepted`.
- Hover, arrow nudge and one-shot shimmer are present; the locked SA row does not
  respond.
- **Issue:** the list’s 76px margins are the founder’s “too much” observation.
- **P0:** opening a document replaces the list with a panel 959px tall inside a
  504px pane. The inner scroller is 911/911 and the pane is `overflow: hidden`, so
  the document cannot scroll and the read-to-end gate cannot be reached. See
  `12-visual-polish/REVIEW.md` § Post-merge live finding.

### Step 4 — Payment

- Centred 360px gate with the summary card and Stripe provider block.
- At 900px viewport the content is 774px tall, so top-align and scroll is correct.
- **Issue:** on a taller viewport the content would fit but the same inert
  `justify-center` would leave it at the top. The centring fix must cover Step 4 too.

### Step 5 — Complete

- Centred 360px card; tick, ownership record and collapsed hashes.
- The footer pair now reads `View MyStable` + `Return to Marketplace`, single-line at
  both viewports. That earlier wrap is fixed.
- **Issue:** content is 530px inside a 584px pane and starts at 16px; it should be
  centred. The existing `flex min-h-full` wrapper is not enough because the pane and
  stage wrapper do not form a resolved flex height chain.

## What is already fixed

- Step 5 footer labels: single-line at 1280 and 390.
- Step 3 complete rows: secondary line reads `Accepted`, not “Read to the end to
  accept.”
- Step 2 authority: DESIGN.md now names the provider block and state panel as the two
  bordered surfaces.
- Step 2 provider visibility: required/pending only.
- Mono boundary: figures use the UI face with tabular numerals; only machine strings
  and legal tables stay mono.

## Recommendation

### Horizontal — one shared 416px content width

Use **416px** for Steps 1–5, including the Step 1 two-up grid. Keep the open legal
document at 464px.

Measured at 416:

| Check | Result |
|---|---|
| Margin each side | **48px** |
| Step 1 card width | 202px each |
| Step 1 horizontal overflow | None (`scrollWidth 200 = clientWidth 200`) |
| Mobile | unchanged at 358px |

416 is the 8px-grid midpoint: Step 1 narrows 24px each side; Steps 2–5 widen 28px
each side. Define it once as a named step-column utility rather than repeating
`max-w-[416px]`, so the rhythm cannot drift again.

### Vertical — fix the height chain once

The centring bug and the Step 3 scroll P0 share one root. The pane and stage wrapper
do not form a resolved flex height chain, so percentage heights and `justify-center`
do nothing.

Proposed structure:

- **Pane:** always `flex min-h-0 flex-1 flex-col`; `overflow-y-auto` in list mode,
  `overflow-hidden` in document mode.
- **Stage wrapper:** always `flex min-h-0 flex-1 flex-col`.
- **Step 3 open section:** `min-h-0 flex-1`, so the panel and scroller are bounded.
- **Steps 2, 4, 5:** keep `min-h-full justify-center`; they now centre when content
  fits and top-align when it overflows.
- **Steps 1 and 3 list:** keep content top-aligned; they should not centre.

Verified in the live DOM:

- Step 5 with the injected chain: section fills the 584px pane (16 + 552 + 16) and
  the content centres.
- Step 3 open with the chain: pane 504/504, scroller 424/911, `scrollTop = 487`
  after setting 600 (preview selector removed).

The centring fix must be tested against a taller viewport (e.g. 1280×1200) so Step 4
centres when it fits and still top-aligns when it does not.

## Decisions

1. **Adopt 416px** as the shared content width for Steps 1–5, with the open document
   at 464px and mobile unchanged.
2. **Adopt the unified pane/stage flex height chain** to fix Step 2/5 centring and the
   Step 3 scroll P0 in one change.
3. **Define the width once** as a named step-column utility, not a repeated arbitrary
   value.
4. **Keep Step 1 two-up;** verify the 202px cards at the narrowest desktop width.
5. **Treat the Step 3 scroll P0 as the first fix;** the centring change can ship with
   it, but the scroll must be independently re-verified with a real scroll assertion.

## Evidence

Desktop and mobile captures:
`12-visual-polish/evidence/12-review-step{1..5}-{desktop,mobile}.png`.

Supporting probes:
`12-width-probe-step1-416.png`, `12-width-probe-step3-416.png`,
`12-review-step5-centered-probe.png`, `12-live-step3-scroll-bug-mobile.png`.
