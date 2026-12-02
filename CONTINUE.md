# CONTINUE — sandbox

> Shape (LOCKED): **Next action · State · Ledger · Blocked**. Chat is not storage.

**Next action:** open `/home/evo/sandbox/mvp/sessions/sprints/06-investor-entry/STATE.md`
and run the independent Slice A audit at commit `04bdcd11ec2d0eccc278e3ec117c4a75e017ef75`.

## State — 2026-12-02

- **MVP Sprint 06 Slice 0 PASS.** The legacy account export is encrypted, hashed
  and retained; `evo-02-prod` is back to `INACTIVE`.
- **MVP Sprint 06 Slice A is evidence-ready.** Migration `00036` adds first/last
  capture, relaxes `full_name`, preserves legacy names and leaves legal-name
  confirmation to the documents step.
- Slice A implementation is committed at
  `04bdcd11ec2d0eccc278e3ec117c4a75e017ef75`.
- `pnpm verify` passes with 149 website tests and 482 engine tests (1 skipped);
  `just verify-db` passes at schema `00036`; both builds pass.
- Slice B remains gated on the Slice A audit and Google OAuth credentials. Sprint
  07 remains parked on Cloudflare DNS/Access.

## State — 2026-11-13

- **Landing parity is merged and pushed** on `dsl-sidequest` at `03ea397`; the
  founder accepted the result at desktop and mobile widths.
- **Shared page foundation is locked and pushed** at `ade0cc3`: global
  `ScrollReveal`, `--duration-reveal: 750ms`, `PageShell`, `PageContainer`,
  `PageIntro`, `PageSection`, no page-level separator rule, and pathname-scoped
  reveal re-arming.
- Marketplace, Marketplace horse page and MyStable consume the shared
  primitives. The next job is the production Marketplace audit and visual lock,
  not implementation of the later surfaces.
- Integrated gate: **402 engine passed / 1 skipped, 63 website passed**, both
  builds.
- Unrelated legal/checkout work remains uncommitted in the shared website
  checkout. New website work must use an isolated worktree.

## State — 2026-11-12

- **Landing parity is built and pushed** on `landing-parity-2026-11-12`
  (code `5726a51`):
  production-matched landing structure, hero restored, wordmark-only nav,
  blended glass fade and measured FAQ motion. Gate green; worktree clean; not
  merged pending the founder visual walk.
- Motion audit captured at
  `mvp/audits/EVOLUTION-STABLES-MOTION-AUDIT-2026-11-12.html` (1 Critical,
  4 Important, 6 Opportunities).
- **All four chunks are closed** on `dsl-sidequest` in `engine_v2/website`;
  branch tip `81b5f5d`; `main` untouched; nothing pushed or merged.
- Gate `pnpm verify` **393 engine / 1 skipped, 54 website**; `just verify-db`
  **27 + 7 + 2 + 3 + 5 probes**, `check-db` 6/6. CI runs both on every PR and
  branch push.
- Follow-ons landed this session: `00026` paid_unfulfilled resolution,
  `just verify-db`, `00027` draft archive-in-place, `00028` dateless index,
  `00029` closed-row immutability.
- Hosted `evolution-engine`: **29 migrations**, 1 Mulan draft (narrative
  approved, unpublished), 0 sales, 1 horse, 1 party.
- The rulebook `v2/rulebook/` is committed: **43 rules**, enforcement map and
  gap register. Ruling 35 numbers the dropped 100-point cap.
- Handoff: `v2/dsl-sidequest/HANDOFF-2026-11-11.md`. Live state: `STATE.md`.

## Ledger

| date | what | repo | commit | state |
|---|---|---|---|---|
| 2026-12-02 | MVP Sprint 06 Slice 0 PASS; Slice A name model evidence ready | sandbox / engine_v2/website | `04bdcd1`, this wrap | Slice A audit pending |
| 2026-11-13 | Landing merged; shared page foundation locked; next-session plan created | engine_v2/website / sandbox | `03ea397`, `ade0cc3`, this commit | done; pushed |
| 2026-11-12 | V2 landing parity + final visual refinements | engine_v2/website | `c1ca04e`…`5726a51` | done; founder walk pending |
| 2026-11-12 | wrap notes and branch publication | engine_v2/website | — | pushed |
| 2026-11-11 | Images — checkout unblocked; placeholder dropped | engine_v2/website | `81b5f5d` | done |
| 2026-11-11 | DSL chunk 4 + follow-ons + SQL gate + CI + rulebook | engine_v2/website / sandbox | `482b6d6` / `0163348` | done |
| 2026-11-09 | DSL side quest 1 / 1b / 1c + target Supabase | engine_v2/website | `8b6baf4`,`e30e50c`,`82a702d` | done |
| 2026-11-09 | Wrap, docs committed to this repo | sandbox | — | done |

## Blocked

- **Slice A independent audit** — Owner-run audit must PASS before Slice B.
- **Slice B Google OAuth** — client ID/secret and redirect URIs are still Owner
  supplied.
- **Sprint 07 Cloudflare** — parked until Sprint 06 completes and the DNS/Access
  prerequisite exists.
- **Hosted schema** — `00036` is local-only; no hosted migration is authorised
  by this wrap.
