# ARCHIVED — superseded 2026-11-27

This plan predates the visual-polish merge and the launch-DoD split. The active
authority is now [`../../LAUNCH-DOD.md`](../../LAUNCH-DOD.md); the purchase flow
is being redefined around a state-complete visual contract rather than this
five-screen modal implementation plan.

---

# DoD — MVP Integration: One Horse, One Offer, One Sale

**Status:** ARCHIVED — not active
**Created:** 2026-11-19
**Scope:** Wire the complete end-to-end purchase flow on v2 website using Mulan as the single pilot horse.

---

## One Sentence of Done

A stranger can visit `localhost:3000`, find Mulan on the marketplace, complete the 5-screen checkout (Terms → Documents → Identity → Pay → Return), pay via Stripe test mode, and receive a frozen Investor Pack PDF attachment whose hashes match the sale row and MyStable display — while the ledger agrees with the money.

---

## Criteria That Make It True (The 7-Step Walk from DOD.md)

| # | Act | Pass Condition | Evidence Required |
|---|-----|----------------|-------------------|
| 1 | Open public site, find horse | Marketplace renders Mulan card from engine state | Screenshot + console log |
| 2 | Open offer | Stake, price, split, expiry match engine row exactly | JSON comparison |
| 3 | Start checkout | Stake reserved; `stakeRemaining` decrements | DB query showing hold |
| 4 | Pay (Stripe test) | Exactly one `sales` row written | Sale row export |
| 5 | Read MyStable | Frozen PDS+SA served; hash matches sale row | Screenshot + hash diff |
| 6 | Check inbox | PDF attachment arrived; both hashes in body match sale | Email capture + hash diff |
| 7 | Read ledger | Sold, remaining, revenue, term end agree with sale | Ledger view export |

## Four Refusals (Must Also Pass)

| # | Refusal | Enforced By | Evidence |
|---|---------|-------------|----------|
| 1 | Buying more than remains | `R-ALLOC-02` | Second checkout refused |
| 2 | Duplicate payment → second sale | `R-SALE-02` idempotency | Replayed webhook = same sale |
| 3 | Edit/delete sale | `R-SALE-01` | All refused |
| 4 | Close term with money in flight | `R-SALE-05` | Close refused |

---

## Work Breakdown (5 Phases)

### Phase 1: Code Merge & Verify (30 min)
- [ ] Merge `dsl-sidequest` → `main` in `/home/evo/evolution/engine_v2/website`
- [ ] `pnpm verify` green on `main` (engine 402/1, website 64, both builds)
- [ ] No merge conflicts in purchase flow, legal templates, migrations

### Phase 2: Mulan Operator Walk (30 min)
- [ ] Start local stack: `supabase start`, `pnpm --filter engine dev` (:3001), `pnpm --filter website dev` (:3000)
- [ ] Create Mulan DSL via `http://localhost:3001/dsl/new` (per `PILOT-MULAN-2026-10-23.md`)
  - Horse facts, trainer (Stephen Gray), owner (Stephen Gray Racing)
  - Wholesale $60, 5% stake, 75% split, Jun 2027 expiry, subscription_float
  - Upload 3 images (hero + gallery)
  - Set status = `available`, `published = true`
- [ ] Verify: marketplace shows card, horse page renders, quote API returns $65/1%

### Phase 3: Step 0 Offer Rail on Horse Page (1–2 hrs)
- [ ] In `/marketplace/[slug]/page.tsx`, enhance `DslBlock` to render offer rail (5 states)
- [ ] States: `available` → Buy Now CTA, `coming_soon` → Stay Informed, `fully_allocated` → Stay Informed, `closed` → back to marketplace, `failed` → retry/support
- [ ] CTA opens `BuyFlowModal` with correct `initialQuote` and `accountId` handling
- [ ] Reuse existing `canRenderBuyNow`, `fetchEngineQuote`, `BuyFlowModal` props
- [ ] Gate: `pnpm verify` green, manual test on horse page

### Phase 4: Scroll-Gating in BuyFlowModal (2–3 hrs)
**Per locked spec in `2026-11-16-checkout-scroll-mapping-STATE.md`:**
- [ ] Section 1 (PDS): IntersectionObserver on `<pre>` → enables "I, [Name], have read and accept the PDS" checkbox
- [ ] Section 2 (SA): Locked until PDS accepted → scroll → enables "I, [Name], have read and accept the SA" checkbox
- [ ] Section 3 (Declarations): Locked until SA accepted → scroll → enables 3 declaration checkboxes + final "I, [Name], confirm my full legal name..." checkbox
- [ ] Keyboard/touch/reduced-motion paths work (no scroll trap)
- [ ] Short content (< viewport) treated as pre-scrolled
- [ ] Acceptance recorded only on final signing action (not on scroll)
- [ ] Gate: `pnpm verify` green, manual test desktop + mobile

### Phase 5: Post-Sale Executed Pack + Email Attachment (2–3 hrs)
- [ ] Webhook (`recordWebhookEvent`) → after `sale_written`, compile executed Investor Pack PDF
- [ ] Store PDF in immutable location (local vault + second copy), record object key on sale
- [ ] Email `buyer_sale_written` sends PDF **attachment** (not link) with both hashes in body
- [ ] MyStable serves frozen bytes from `sales.pds_markdown` / `sales.sa_markdown` (already works)
- [ ] Proof-of-address status = `pending` in email + MyStable notice
- [ ] Gate: `pnpm verify` green, DoD walk steps 5–7 pass manually

### Phase 6: DoD Walk Automation & Evidence Capture (1.5 hrs)
- [ ] Script the 7-step walk using `agent-browser` skill
- [ ] Capture: screenshots, console logs, sale row export, ledger export, email capture, hash verification
- [ ] Run all 4 refusal tests
- [ ] Evidence package committed to `sandbox/mvp/audits/dod-walk-<date>/`

---

## Explicit Out of Scope

- Multiple horses / owners / trainers
- Archive automation, backup recovery drills
- Media/studio pipeline, image generation
- Public self-service beyond buying
- Automated monthly billing, dunning, payouts
- Live Stripe keys, production DNS, production Supabase
- Legal sign-off, Rules of Racing verification (manual controls)

---

## Budget

| Phase | Estimate | Hard Cap |
|-------|----------|----------|
| 1. Merge & Verify | 30 min | 45 min |
| 2. Mulan Operator Walk | 30 min | 45 min |
| 3. Step 0 Offer Rail | 1.5 hrs | 2 hrs |
| 4. Scroll-Gating | 2.5 hrs | 3 hrs |
| 5. Executed Pack + Email | 2.5 hrs | 3 hrs |
| 6. DoD Walk Automation | 1.5 hrs | 2 hrs |
| **Total** | **~9 hrs** | **~12 hrs** (≈ 3 sessions × 4 hrs) |

---

## Assurance

**Tier A — Money path, data writes, public surface, schema-dependent.**

- **Default assurance:** `kimi-code-audit` on the mergeable diff for each phase that touches purchase flow, legal compiler, webhook, or DB schema (Phases 1, 3, 4, 5).
- **Gate command:** `pnpm verify` (typecheck + lint + tests + all assertion scripts) + builds pass.
- **Browser evidence:** `agent-browser` automated DoD walk (Phase 6) — screenshots + console + DB exports.
- **What would move to Tier B:** If we skip the kimi audit on any phase. Not acceptable for money-path code.

---

## Tools

| Tool | Purpose |
|------|---------|
| `pnpm verify` | Gate command (typecheck, lint, tests, assertions) |
| `kimi-code-audit` | Independent audit on staged diffs (Phases 1, 3, 4, 5) |
| `agent-browser` | Automated DoD walk, screenshots, evidence capture (Phase 6) |
| `supabase start` | Local DB for operator walk and testing |
| `just verify-db` | SQL probe gate (migrations, triggers, RLS) |
| Git worktree | Clean isolation per phase |

---

## Locked: Destination, Where, Budget, Gates, Assurance, Tools

**Destination:** `/home/evo/sandbox/mvp/docs/plans/INTEGRATION-MVP-DOD-2026-11-19.md`
**Where:** `/home/evo/evolution/engine_v2/website` (main repo), local Supabase stack
**Budget:** ~9 hrs estimated, 12 hrs hard cap (3 sessions)
**Gates:** `pnpm verify` + `kimi-code-audit` per phase, DoD walk evidence package
**Assurance:** Tier A — kimi audit on money-path diffs, browser-automated DoD walk
**Tools:** pnpm, supabase, kimi-code, agent-browser, git worktree

---

## Questions for Founder (Max 5, One at a Time)

**Q1: Operator Walk** — You'll create Mulan via the engine UI at `localhost:3001/dsl/new` after I merge and start the stack. Confirm you'll do this step, or should I script it via API calls?

**Q2: Stripe Test Mode** — The webhook needs `STRIPE_WEBHOOK_SECRET`, `STRIPE_SECRET_KEY` in `engine/.env.local`. Are these already set for test mode, or do I need to pull them from Stripe CLI?

**Q3: Email Sender** — `buyer_sale_written` email needs `ENGINE_EMAIL_API_URL`, `ENGINE_EMAIL_API_KEY`, `ENGINE_EMAIL_FROM`, `ENGINE_FOUNDER_EMAIL` in `engine/.env.local`. Are these configured for test, or should I use the in-memory sender (captures to array, no real send)?

**Q4: PDF Generation** — Executed Investor Pack PDF: the engine compiles Markdown. Do we have a Markdown→PDF pipeline (e.g., `@vercel/og`, `puppeteer`, `pandoc`) in the engine deps, or do I need to add one?

**Q5: Session Structure** — Three ~4-hour sessions (one per two phases), or one long ~9-hour session? The 150-tool/7-chunk flush gate applies either way.

---

**Ready. Say go.**
