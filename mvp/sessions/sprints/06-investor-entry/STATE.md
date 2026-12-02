# Sprint 06 — Investor entry and purchase surface

Status: COMPLETE — Slices 0–E audit PASS; Owner accepted closure (2026-12-03)

## Next action

Owner reviews and accepts `sessions/sprints/07-security-cutover/PLAN.md` v1.4,
then activates Sprint 07 when Cloudflare zone/Access is available. DNS remains at
Metaname until the Owner's external cutover step.

## Position in the build

- **LAUNCH-DOD step:** F. Security and cutover — product surface before the public
  launch walk.
- **Depends on:** Sprint 05; complete.
- **Feeds:** Sprint 07 Slices B and C.
- **Execution order:** Sprint 06 complete → activate Sprint 07 → 07-A → 07-B → 07-C.

## Current position

- Slices 0–E all passed independent audit; `REVIEW.md` holds Rounds 1–6.
- Slice A: `04bdcd1`; Slice B: `7a3188f`; Slice C: `03fbc1e`; Slice D:
  `e63c3ac`; Slice E: `7775a39`.
- The investor surface covers Google/email entry, legal-name confirmation, the
  accessible six-step purchase modal, fallback `/invest` journey, and the public
  trainer read.
- Clean Slice E gate: website 169, engine 482 passed / 1 skipped, both builds.
  Local schema `00038`; `verify-db` passes.
- The full Stripe test-mode walk created one sale:
  `72749bcf-8185-49a6-8d37-6c25d4dd3e93`.
- Public trainer reads expose approved profile fields and official links while
  `contact` and `other` return `401/42501`.
- The 06E audit accepted one axe best-practice `heading-order` note. It is not a
  WCAG failure, functional defect or security blocker; EVIDENCE records it
  explicitly.

## Decisions

- **Plan acceptance:** Owner Evo confirmed Codex as Planner/Executor and the Owner
  as independent Auditor.
- **Slice E privacy boundary:** trainer-only, published-DSL-only database policy
  plus column-limited grants for approved fields.
- **Slice E accessibility:** the single `heading-order` best-practice note is
  accepted for Sprint 06; no code or re-audit follows that acceptance.
- **Visual alignment:** 06F remains withdrawn and returns post-launch from
  `../founder-review/README.md`.
- **Sprint close:** all 06 build notes now point to COMPLETE; Sprint 07 has not
  been activated.

## Artifacts

- Cast: `CAST.md`
- Plan: `PLAN.md` v0.13 — COMPLETE
- Execution: `EXECUTION.md` — 06E complete
- Review: Rounds 1–6 PASS
- Evidence: `EVIDENCE.md` — Slices 0–E audit PASS
- Next sprint resume: `../07-security-cutover/STATE.md`

## Blockers

- None for Sprint 06.
- Sprint 07 remains BLOCKED on Cloudflare zone/Access and the Metaname DNS move.
  Its PLAN v1.4 still awaits Owner acceptance.
