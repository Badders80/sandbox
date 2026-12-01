# CONTINUE — MVP

> Shape: **Next action · State · Ledger · Blocked**.

**Next action:** Run the independent Sprint 04 Slice B audit against implementation
`3a47db6`, Fly release v6, Preview `dpl_4jHoTQhkZYNoRVnoezrso9Yc4cib` and
`sessions/sprints/04-production-money-path/EVIDENCE.md`. Slice C remains prohibited
until the audit returns PASS and the Owner accepts it.

## State — 2026-12-01

- **Sprint 03 is COMPLETE — Round 7 closure audit PASS and Owner accepted.** All five
  slices, the fail-closed purchase boundary, real session/RLS proof and preview rollback
  are accepted. A dedicated preview alias moved to the previous known-good deployment
  and back; local `.env.local` and the cloud guard remained unchanged.

- **Sprint 04 PLAN v1.5 is Owner-accepted.** The plan owns the hosted
  declined-payment proof, executed-pack/recovery handoff and isolated test-stack
  strategy. v1.4 corrects Slice B to stop at complete legal acceptance with payment
  blocked at Identity-required; v1.5 adds the Slice C server-owned redirect-origin
  allowlist. Slice C owns the real Identity session and Pay step.

- **Sprint 04 Slice A is audit PASS and Owner-accepted.** Retired `evo-02-prod` was
  paused with Owner approval. Test project `bnxytinikttypaxixemw` is active/linked at
  schema `00035` with exact app-data parity and two test Auth users. Fly release v6
  points at it, and the dedicated Vercel Preview is healthy.

- **Sprint 04 Slice B is evidence-ready, audit pending.** Dedicated Preview
  `dpl_4jHoTQhkZYNoRVnoezrso9Yc4cib` has buying enabled only in its Preview scope.
  The authenticated test identity reached a real `162.50` initial / `32.50` monthly
  quote, compiled pack `1.0.4`, accepted PDS/SA plus all seven declarations, and
  correctly stopped with Start Identity enabled. No Identity, checkout or sale request
  was made; the test guard remains `00035 / 0 checkouts / 0 sales / 5.00 remaining`.

- **Credential rotation is deferred to the end of the work stream.** The Owner
  confirmed that exposed and test credentials rotate before the Sprint 06 security
  cutover. Rotation is mandatory but is not a Sprint 04 entry blocker.

- **Sprint 03 phase A is complete.** The accepted release baseline
  `purchase-journey-visual` at `632198d` was fast-forwarded to
  `origin/dsl-sidequest`. Local implementation has since advanced through the Fly
  deployment and protected operator console to `1f620e8`.

- **Sprint 02 is COMPLETE — Round 8 audit PASS.** Four refusals + ledger agreement;
  pilot ledger 5.00 = 0.50 sold + 4.50 remaining. Launch inventory remains a clean
  full-5.00 seed at the launch cutover; Sprint 03 verifies the zero-sale cloud
  baseline and performs no destructive reset.

- **Sprint 02 Slice C is audited PASS (Round 6).** Commit `90d8888` holds the
  sale walk: one real test-mode payment → sale `ES-DSL-2026-900020`, executed
  pack hash `d8c69bb7…`, idempotent replays, MyStable holding.
- **The MOCK-banner defect is resolved by Option A** (draft vs executed
  renderer); the historical pilot sale keeps its MOCK pack because `sales` is
  append-only.
- **The Round 6 governance note is closed.** `just check-sprint <sprint>` now
  exists in `sessions/sprints/justfile` (commit `644694a`) and passes.
- **Slice D is complete at `b76571e`** (audit pending): website session auth at
  source, one buying surface (`/invest`), MyStable contract id / executed hash /
  follow-up statuses and `/api/mystable/pack` (owner 200, non-owner 404), and the
  guarded operator pack-delivery procedure. Gates green.

## State — 2026-11-30

- **Sprint 02 plan and cast are locked.** `PLAN.md` v4 is owner-accepted; the
  2026-11-30 run cast is Owner Evo, Planner/Executor Codex, and Auditor Codex +
  Kimi 2.7 in a separate chat. Slices run A → E under the one-sale trust floor.
- **Slice A is complete and re-verified.** The MyStable pending read-model
  remains the Sprint 01 accepted surface and is re-verified without post-sale
  claims.
- **Slice B is complete and independently audited PASS.** Migration `00035`
  adds contract id plus executed pack bytes/hash to checkout rows and sales,
  creates the `sale_followups` outbox, and re-parameterises
  `record_sale_atomically` with an in-transaction sha256 re-check. Commits
  `99c10b7` + `bec7a3d` on `purchase-journey-visual`.
- **Slice B gates are green.** `pnpm verify` passes with 434 engine tests /
  1 skipped, 89 website tests and both builds; `just verify-db` passes at
  schema `00035` with 31/31 probes. Sales count remains 0.
- **Slice C is next.** It requires exactly one hosted Stripe test-mode
  checkout, webhook → one sale, replay evidence, and MyStable observation;
  `stripe listen` webhook secret handling stays in gitignored engine env.
- **Evidence law is explicit.** Nothing is assumed: every claim in `EVIDENCE.md`
  or `REVIEW.md` carries a command and output, a commit plus path, or a file
  from this run.

## State — 2026-11-27

- **Sprint 1 first execution attempt failed review.** The uncommitted Gemma3
  changes do not compile and are rejected in the sprint `REVIEW.md`. No further
  work should extend that diff; the worktree needs an explicit preserve/discard
  decision before Slice A restarts from `bcbdae1`.
- **Sprint execution is now gated by role-separated artifacts.** `EXECUTION.md`
  defines the current slice, `REVIEW.md` holds independent findings and
  `EVIDENCE.md` records only accepted proof.
- **Sprint map is now authoritative.** Sprint 0, authority reset, is complete.
  Sprint 1 is Purchase journey. Sale/MyStable, persistent website, production
  money path, recovery assurance and security cutover follow in that order.
- **Sprint memory is folder-based.** `sessions/sprints/` holds one durable
  folder per sprint; Sprint 1 has `PLAN.md`, `STATE.md`, `IDEAS.md` and
  `EVIDENCE.md`.
- **Post-launch work has an explicit parking lot.** `LAUNCH-DOD.md` records
  each deferred item, its manual launch treatment and the trigger for promotion.
- **Purchase-journey visual shell is implemented on `purchase-journey-visual`.**
  Commit `bcbdae1` adds a dedicated route with three investor stages, persistent
  summary, legal declarations, identity states, payment states and return states.
  It is fixture-backed only: no quote, identity or checkout call is wired yet.
- **Visual shell gate:** `pnpm verify` passes with 434 engine tests / 1 skipped
  and 78 website tests; both production builds pass. Desktop 1440×900 and mobile
  390×844 have no horizontal overflow, mobile keeps the bottom action, purchase
  controls meet the 44px floor and the Impeccable detector is clean.
- **Purchase contract:** active at
  `docs/plans/PURCHASE-JOURNEY-VISUAL-CONTRACT-2026-11-27.md`; it carries the
  implementation checkpoint and the fixture-versus-wired boundary.
- **The visual-polish branch is merged into the main V2 line.** Merge commit
  `4eef935` promotes the marketplace and horse-page components, complete
  `website/DESIGN.md` Rules 26–27, aperture styling and 73 website tests onto
  `dsl-sidequest`.
- **The verified clean merge passed every gate.** `pnpm verify` passed with 434
  engine tests / 1 skipped, 73 website tests and both production builds;
  `just verify-db` passed; home, marketplace and the Mulan page returned 200.
- **Active checkout surface is now singular.** All project worktrees and the
  stale dispatch worktrees are retired. Historical branches are preserved as
  `archive/*` tags, while only `dsl-sidequest` and `main` remain as local branch
  names.
- **`sandbox/v2` is retired.** Its historical planning tree moved to
  `sandbox/archive/v2-retired-2026-11-27`; the commercial rulebook moved to
  `sandbox/rulebook` and the R2 reference moved under `mvp/reference/r2-config`.
- **The MVP authority is split deliberately.** `DOD.md` remains the commercial
  trust floor; the new `LAUNCH-DOD.md` owns the nine-step production handoff.
- **Release is not pushed.** `dsl-sidequest` is four verified commits ahead of
  origin. The SSR/middleware work remains uncommitted Track B work and is also
  preserved in `stash@{0}`.

## State — 2026-11-26

- **V2 DSL Engine cloud handoff is complete with an accepted operational warning.**
  The engine database and runtime connection are accepted as the cloud SSOT.
  Verification, local database gate and cloud-to-local rollback pass; website
  plumbing and hosted engine deployment remain deferred.
- **Cloud V2 DSL Engine database is accepted as the engine SSOT.** Chunk 6
  passes 89/89 durability checks on pilot `sjzhbssggonojtodcuzb`: isolated
  restore, verified integrity, reset plus 33 migrations, two idempotent seed
  runs, matching parity and RLS, and pilot recovery. Counts are 6 horses, 4
  parties, 5 roles, 1 DSL, 1 Published DSL, 0 sales and 0 checkouts.
- **Hosted engine deployment is separate from the SSOT move.** Chunk 7 accepts
  the engine cloud runtime connection and database; remote engine hosting remains
  deferred.
- **Website connection is not accepted as part of this milestone.** Chunk 5's
  website walk used temporary runtime variables. Permanent V2 Website plumbing
  and deployment start only after the engine cloud handoff closes.

## State — 2026-11-25

- **Cloud pilot accepted through Chunk 5.** Active pilot
  `sjzhbssggonojtodcuzb` is healthy with 6 horses, 4 parties, 5 roles, 1
  Published DSL, 0 sales and 0 checkouts. Chunk 4 passes 18/18 checks; Chunk 5
  passes 27/27 including browser smoke, Mulan-only visibility, private-row denial,
  disabled buying and a draft Investor Pack PDF.
- **Chunk 6 is the current gate.** PITR and preview branches are unavailable on
  the free plan, so the runner uses a logical data backup plus disposable project
  `bnxytinikttypaxixemw`. The session was wrapped mid-proof; the pilot was
  recovered and relinked, and the disposable project is paused.
- Evidence and exact resume state:
  `/home/evo/evolution/engine_v2/website/audits/cloud-supabase-pilot-2026-11-24/`.
  Protected local checksum remains unchanged.

## State — 2026-11-24

- **V2 website visual alignment committed & pushed on `origin/website-visual-polish`**
  (`63ff803`, wrap `aeedb15`, worktree
  `/home/evo/evolution/engine_v2-worktrees/website-visual-polish`):
  `/marketplace` and `/marketplace/[slug]` now render production visual parity
  on live `dsls` -> `horses!inner` reads (`.listing-aperture` /
  `.listing-aperture-stage` fluid-width fixed-height card window, zero-to-four
  `rounded-pill` highlight tags, `shadow-card-hover` lift, stretched
  single-anchor click-through, `HorseGallery` with brightness-only active
  thumbnails, untruncated 5-fact strip, live 15-node 4-gen `PedigreeTree`, live
  `race_record`, reactive `flex-wrap` detail tabs with zero scrollbars, sticky
  desktop `HorseOfferRail`, and fixed mobile conversion bar). Gate:
  `pnpm run verify` exit 0 (all 8 assert scripts, 73 website tests, both builds).
  Zero `supabase/` or `engine/` changes; zero conflicts with `dsl-sidequest`.
- **Single global `DESIGN.md` seam locked:**
  `/home/evo/evolution/engine_v2/website/website/DESIGN.md` (updated through
  Rules 26–27 on `website-visual-polish`) is the **sole** V2 design authority.
  Do not create duplicate `DESIGN.md` files or copy from reference-only
  `/home/evo/audit/website/`. Global visual behaviours live in `website/DESIGN.md`
  and `website/src/app/globals.css`, and are pinned in
  `website/tests/page-foundation.test.ts`.
- Hottathanafantasy's three soft-content blocks are founder-approved and saved
  in the local V2 database. The saved fields match the approved source hashes.
- The other five horses have soft content. Totals remain six horses, three
  trainer roles, two owner roles, one Published DSL and zero sales.

## State — 2026-11-23

- The local V2 database now holds all six production horses: First Gear,
  Hottathanafantasy, I Stole A Manolo, Lady Ketchikan, Mulan The Brave and
  Prudentia.
- Current role and listing counts: three trainer roles, two owner roles across
  four party rows, one **Published DSL** (Mulan), zero sales and zero checkouts.
- First Gear's and Manolo's three soft-content paragraphs are founder-approved
  and saved. Hottathanafantasy still needs soft content; both Manolo and
  Hottathanafantasy still need DSLs.
- Every horse's R2 image `01` is byte-identical to the production cover in
  `evolution/engine/website/apps/web/public/images/content/horses`; gallery
  counts and order are stored on the horse rows.
- The pilot operating rule is **one horse, one DSL**. No schema constraint is
  being added for the deferred multi-owner case.

## State — 2026-11-22

- Mulan DSL `ff316bf4-dce2-4160-b502-c89b58adf632` is compiled locally
  with Stephen Gray Racing as both trainer and owner.
- Operator lifecycle terminology is locked: **DSL** is the assembled,
  unpublished offer; **Published DSL** is live on the website; **Executed DSL**
  means at least one completed investment has written a sale for that DSL.
- Current locked Mulan terms: $60 wholesale / $65 retail per 1% per month, 5%
  listed, 0.5% minimum, 0.5% step, 75% investor split, Subscription Float,
  quarterly distributions, 14-day close style and Jun 2027 expiry.
- The legal preview now renders a real 15-page Investor Pack PDF with cover,
  indexed contents, PDS, SA and declarations. It displays the exact PDF hash,
  page count and draft download; it writes no sale and stores no document.
- Implementation lives in `engine_v2/website` at commit `8efdbeb`.

## State — 2026-11-13

- **Investor Pack = PDS + SA** is locked terminology. The Investor Pack is the
  single investor-facing PDF artifact; PDS and SA remain its two legal
  components with separate acceptance controls.
- Formal assembly is locked: cover page, one contents page indexing both sections
  and all subsections, then the PDS and SA on separate fresh pages. The current
  Mulan saved-record proof is `out/legal/ES-DSL-2026-900018/contract.pdf`: 15
  pages, legal pack 1.0.4, PDS page 3, SA page 10 and 54 indexed headings.
- The V2 landing page is visually aligned to production and is merged/pushed on
  `dsl-sidequest` at `03ea397`; the founder accepted desktop and mobile.
- The shared page foundation is locked/pushed at `ade0cc3`: global scroll reveal,
  `--duration-reveal: 750ms`, shared page primitives, no page-level separator
  rule and client-navigation-safe reveal re-arming.
- The Marketplace plan remains active at
  `sessions/active/2026-11-13-marketplace-mystable.md`. The next focused session
  is `sessions/active/2026-11-13-checkout-scroll-mapping.md`, which maps the
  checkout prototype and scroll locks to the persisted acceptance contract.
- **Checkout source boundary is locked:** legacy production and
  `sandbox/rebuild` are reference-only after
  `audits/CHECKOUT-SOURCE-AUDIT-2026-11-13.md`. New checkout work starts from
  that audit plus the current V2 contracts; no old component, legal copy,
  fixture, price model or migration instruction is carried forward as debt.
- **Marketplace Session 1 visual proof is built** on
  `marketplace-parity-2026-11-14` from `origin/dsl-sidequest` at `e74b725`.
  Mulan is the available lead card in a local six-card fixture; nothing was
  published and no Marketplace data was written. Evidence is in
  `audits/marketplace-parity-2026-11-14/`. Gate: engine 401 passed / 1 skipped,
  website 66 passed, both builds; desktop and mobile axe reports have zero
  violations. Founder visual walk **accepted**.
- **Marketplace horse-page Session 2 visual proof is built** on
  `horse-page-parity-2026-11-14` from accepted Marketplace commit `ec725c1`.
  Mulan is a local fixture with a three-image gallery, campaign story, five
  detail tabs, public offer rail and fixed mobile ownership action. Evidence is
  in `audits/horse-page-parity-2026-11-14/`. Gate: engine 401 passed / 1 skipped,
  website 69 passed, both builds; desktop and mobile axe reports have zero
  violations. Founder visual walk **accepted**.
- Final landing refinements: monogram nav, gold wordmark hero aligned to the
  copy edge, masked glass fade, mobile drawer lifecycle motion, 750ms
  reveal-once scroll motion, no page-level separator lines and reduced-motion
  fallbacks.
- Gate after the shared foundation: `just check` exit 0, **402 engine passed /
  1 skipped, 63 website**, both builds.
- Paired final screenshots and audit artifacts are in
  `audits/landing-parity-2026-11-12/`.
- Motion review saved at `audits/EVOLUTION-STABLES-MOTION-AUDIT-2026-11-12.html`:
  1 Critical, 4 Important, 6 Opportunities. Best carry-forwards are the nav
  underline, accent-line growth, capped scroll reveals, FAQ expansion and
  footer reveal.
- `MODEL.md` is locked.
- Price, duration and investor return are the three commercial levers.
- Price is retail per 1 horse point per month, with the 5% Evolution margin and
  3% platform fee included.
- Investor return is `eligible gross stakes × investor split × horse points /
  100`; split is explicitly selected from 50–85%.
- Final credited returns and reporting use ceiling rounding to whole NZD.
- Both Upfront and Subscription Float Model are required. Monthly is tested
  first because it carries the deposit, advance, draw-down and default logic.
- The purchase month is pro-rated; subsequent months are whole calendar months.
  Date references use `Mon YYYY`.
- Contract ID is `ES-DSL-YYYY-NNNNNN`.
- The Investor Pack is one immutable combined PDS + SA PDF with an exact-byte
  SHA-256 hash, immutable storage, email attachment, frozen MyStable display and
  a six-field external manifest.
- **Legal authority boundary:** Owner-to-Evolution authority is assumed, managed
  outside the MVP and recorded manually before publish. Evolution-to-Investor
  offer, acceptance, KYC, sale, Investor Pack and ledger execution remain in
  system. The Investor Pack does not claim to prove the upstream lease or title.
- **F1 acceptance persistence — done:** checkout sessions store PDS/SA acceptance
  timestamps, the canonical declaration snapshot, typed signature and recording
  time. The declaration and signature evidence is immutable, and Stripe cannot
  bind a checkout until acceptance is recorded. The sale remains linked through
  `checkout_session_id`.
- Supabase owns structured state; Stripe supplies payment/KYC signals; the local
  private vault stores retained investor/KYC/legal evidence; a second immutable
  copy provides durability; email is delivery only.

### Checkpoint — 2026-11-13

The Investor Pack presentation baseline is current at legal pack `1.0.4`:
terminology, legal copy, cover, contents, hierarchy, pagination, tables,
grayscale styling, signatures, aligned declarations and the 15-page saved-record
proof are complete and gate-verified. Proof of address remains pending and is
handled manually. This is a presentation checkpoint, not legal authority or a
production-sale approval. Upstream owner authority is a recorded external
assumption. Current Rules verification, Evolution-to-Investor legal sign-off,
KYC evidence and the full checkout/sale chain remain open.

## Work queue

1. Lock the Marketplace initial page from the production audit and shared V2
   foundation; do not publish Mulan or write Marketplace data in this phase.
2. Rebuild the Marketplace horse page.
3. Replace the horse-page checkout with the locked five-screen flow: Terms,
   Documents, Identity, Pay, Return. Keep one stable modal footprint and design
   mobile-first.
4. Rebuild MyStable across signed-out, empty, pending, recorded-sale and frozen
   Investor Pack states.
5. Complete F1:
   - persist the contract ID through checkout and sale storage;
   - keep the executed date separate from the selected term start;
   - carry the selected whole-month start through quote, Investor Pack, checkout
     and the frozen sale snapshot;
   - require the PDS to be scrolled through before acceptance;
   - require the SA to be scrolled through, its declarations to be ticked, and a
     typed full legal name before signing;
   - keep declarations inside the SA signing flow; do not create a third document;
   - freeze an unsigned review Investor Pack before signing, then generate the
     executed Investor Pack only after payment writes the sale;
   - persist PDS/SA hashes and acceptance times, the declaration snapshot, typed
     signature, review-pack hash, executed-pack hash, checkout ID and sale ID;
   - set proof-of-address status to `pending` when the executed Investor Pack is
     emailed; proof of address is verified manually outside the workflow, with no
     upload or automated request step in this phase;
   - run the investor sequence in this order: review and sign the Investor Pack,
     complete KYC, complete payment, write the sale, email the executed Investor
     Pack confirming ownership and requesting proof of address, then keep proof of
     address `pending` while it is monitored manually.
6. Add the listing-publish control that records the upstream Owner-to-Evolution
   authority check, operator, date and internal reference.
7. Update the PDS/SA legal copy to match the locked model:
   - full-horse return formula;
   - pro-rata purchase month and `Mon YYYY` references;
   - Subscription Float initial payment and final four-month draw-down;
   - aligned investor declarations;
   - contract ID.
8. Retrieve and verify the current Rules of Racing, including KYC, age,
   declarations, proof-of-address and eligibility requirements.
9. Implement email attachment delivery, frozen MyStable display and the second
   immutable copy.
10. Prove the Subscription Float Model end-to-end first, then the upfront control
   path.
11. Run the seven-step MVP DoD walk and retain the required evidence.

## Review backlog

- [x] Compare the proposed v2 website with production
  `https://evolutionstables.nz/`. Result:
  `audits/V2-VS-PRODUCTION-2026-11-11.md`. Revisit the horse-detail and checkout
  half once one V2 listing is published.
- [x] Review the five-step purchase-flow prototype at
  `sandbox/rebuild/purchase-flow-v2-with-deck.html`. Result:
  `audits/PURCHASE-FLOW-V2-PROTOTYPE-2026-11-11.md`.
- [x] Build the V2 landing parity branch and refine nav, hero and FAQ motion.
  Result: `audits/landing-parity-2026-11-12/EVIDENCE.md`.
- [x] Audit production motion. Result:
  `audits/EVOLUTION-STABLES-MOTION-AUDIT-2026-11-12.html`.
- [x] Audit and implement the Marketplace initial page as a local visual proof.
  Result: `audits/marketplace-parity-2026-11-14/EVIDENCE.md`.
- [x] Audit and implement the Marketplace horse page as a local visual proof.
  Result: `audits/horse-page-parity-2026-11-14/EVIDENCE.md`.
- [x] Audit legacy production checkout and `sandbox/rebuild`, extract only the
  reusable behaviours, and freeze both old builds as reference-only. Result:
  `audits/CHECKOUT-SOURCE-AUDIT-2026-11-13.md`.

## Ledger

| date | what | state |
|---|---|---|
| 2026-11-27 | Sprint 1 execution attempt failed independent review | Worktree is dirty and non-compiling; see sprint `REVIEW.md`; clean Slice A re-run required |
| 2026-11-27 | Sprint folders created and Sprint 1 execution plan written | `sessions/sprints/01-purchase-journey/PLAN.md` is ready to execute |
| 2026-11-27 | Post-launch parking lot added with manual treatment and promotion triggers | `LAUNCH-DOD.md` makes deferred scope explicit |
| 2026-11-27 | Sprint map added; Sprint 0 complete and Sprint 1 Purchase journey active | `LAUNCH-DOD.md` is the sprint authority |
| 2026-11-27 | Fixture-backed three-stage purchase journey implemented | `purchase-journey-visual@bcbdae1`; route, all major states, 78 website tests, both builds, responsive checks and design detector pass; engine wiring pending |
| 2026-11-27 | Purchase-journey visual and state contract created | active in `docs/plans/PURCHASE-JOURNEY-VISUAL-CONTRACT-2026-11-27.md`; three investor stages, dedicated route, carry-forward state inventory |
| 2026-11-27 | Documentation authority reset: retire V2, create launch DoD and preserve the live rulebook/R2 references | done; MVP is the single active planning authority |
| 2026-11-27 | Visual-polish promoted to `dsl-sidequest` | done; merge `4eef935`; 73 website tests, full verify and DB gate passed |
| 2026-11-27 | Worktree and local-branch cleanup | done; historical refs preserved under `archive/*`; only `dsl-sidequest` and `main` remain |
| 2026-11-26 | V2 DSL Engine cloud SSOT handoff accepted | Chunk 7 PASS with accepted warning; gates and rollback pass; website plumbing and engine hosting deferred |
| 2026-11-26 | Cloud V2 DSL Engine DB accepted as engine SSOT | Chunk 6 PASS 89/89; durability restore/reset proven; pilot healthy; website plumbing deferred |
| 2026-11-25 | Cloud pilot Chunks 4–5 accepted; Chunk 6 durability proof wrapped mid-run | Chunk 5 PASS 27/27; pilot healthy; Chunk 6 blocked pending rerun; engine-v2 handoff `bb242a5` |
| 2026-11-24 | V2 Marketplace & horse-page production visual alignment, 4-gen pedigree tree, global `DESIGN.md` Rules 26–27 & `.listing-aperture` | done; `origin/website-visual-polish` (`63ff803`, `aeedb15`); merged at `4eef935` |
| 2026-11-24 | Hottathanafantasy soft content founder-approved and saved | done locally; 105 / 127 / 58 words; hosted replay pending |
| 2026-11-24 | Wrap after interrupted Hottathanafantasy soft-content save | approved copy preserved; DB remains unfilled |
| 2026-11-23 | I Stole A Manolo soft content approved and saved | done; 112 / 139 / 52 words |
| 2026-11-23 | Six-horse local seed, canonical covers and approved First Gear soft content | done; one published DSL, zero sales; cloud replay pending |
| 2026-11-23 | DSL lifecycle terminology wired through DSL list, term sheet, horse profile and sales ledger | done; `pnpm verify` passed, 434 engine tests / 1 skipped, 66 website tests, both builds |
| 2026-11-22 | Mulan DSL, owner/trainer content and real Investor Pack PDF preview completed locally | done; `engine_v2/website@8efdbeb`; terms now 0.5% minimum and Jun 2027 expiry |
| 2026-11-13 | Landing merged; shared V2 page foundation locked; Marketplace→MyStable next-session plan created | done; pushed (`03ea397`, `ade0cc3`) |
| 2026-11-11 | MVP scope and DoD created | done |
| 2026-11-11 | `MODEL.md` commercial/legal model locked | done |
| 2026-11-11 | Durable sale-record model locked | done |
| 2026-11-11 | Proposed v2 website design review captured | done |
| 2026-11-12 | [PDS/SA document-package session DoD](sessions/archive/2026-11-12-pds-sa-package.md) locked | done |
| 2026-11-12 | Headless PDS/SA package gate implemented and verified | done |
| 2026-11-12 | Additive expense pricing locked as `ceil(wholesale × 1.08)` | done |
| 2026-11-12 | Voluntary exit, default notice and automatic wind-up restored | done |
| 2026-11-12 | Final Mulan commercials rendered to `ES-DSL-2026-900006` | done |
| 2026-11-12 | wrap — model, legal package and audit evidence committed | done |
| 2026-11-12 | V2 landing parity built, refined, gated and audited (`5726a51`) | done; founder walk pending |
| 2026-11-12 | Production motion audit captured (1 Critical / 4 Important / 6 Opportunities) | done |
| 2026-11-12 | wrap notes committed and branch published | done |
| 2026-11-13 | Investor Pack terminology locked as PDS + SA | done |
| 2026-11-13 | Formal cover, indexed contents and fresh-page PDS/SA assembly | done |
| 2026-11-13 | Legal-document typography polish and running page furniture | done |
| 2026-11-13 | Body prose corrected to true justified alignment | done |
| 2026-11-13 | Legal pack 1.0.3 redlines, Investor terminology and grayscale polish | done |
| 2026-11-13 | Structural layout pass: break control, clause hierarchy and schedule tables | done |
| 2026-11-13 | Contents page refined to whitespace-aligned hierarchy without dot leaders | done |
| 2026-11-13 | Final density pass: compact type, uppercase subsections and signature grids | done |
| 2026-11-13 | Investor Pack presentation baseline checkpointed at legal pack 1.0.3 | done |
| 2026-11-13 | Legal pack 1.0.4 aligned SA and checkout declarations; KYC and proof of address deferred as future obligations | done |
| 2026-11-13 | Legal authority boundary locked: upstream authority external and recorded at publish; Evolution-to-Investor in system | done |
| 2026-11-13 | F1 acceptance persistence: immutable PDS/SA declarations, typed signature and checkout binding | done |
| 2026-11-13 | Checkout scroll-mapping next-session plan created | ready |
| 2026-11-13 | Checkout source audit and legacy/rebuild freeze created | done |
| 2026-11-14 | Marketplace production audit and V2 local-fixture implementation | done; founder accepted |
| 2026-11-14 | Marketplace horse-page audit and V2 Mulan fixture implementation | done; founder accepted |
| next | F1: contract ID plus executed date / selectable term-start mapping | ready |

## Blocked

- **Release push and Track B baseline are outstanding.** Review the four local
  commits, push them, then decide how to commit the SSR/middleware slice without
  mixing it into the accepted visual/engine baseline.
- **The purchase-journey visual contract is next.** The old five-screen modal
  is implementation evidence, not the target flow.
- **V2 Website cloud plumbing is next, not in this milestone.** Permanent
  Supabase configuration, SSR/middleware wiring, deployment and the live Trainer
  tab require a separately scoped website integration plan. Chunk 5 proves the
  temporary route only.
- **Hosted engine deployment remains deferred.** The accepted endpoint proves the
  engine runtime connection and cloud database, not a remote engine deployment.
- **Commercial terms:** final Mulan values are saved: $60 wholesale / $65 retail
  per 1% per month, 75% investor return, 5% listed, 0.5% minimum, 0.5% steps,
  subscription float, 14-day break, quarterly distributions and Jun 2027 expiry.
- **Legally final documents:** current Rules source is not verified locally and
  the documents still require legal sign-off.
- **KYC evidence:** proof-of-address and NZTR eligibility evidence are not yet
  proven against the current provider flow.
- **Production sale:** durable document path and current legal-copy alignment
  are not implemented.
