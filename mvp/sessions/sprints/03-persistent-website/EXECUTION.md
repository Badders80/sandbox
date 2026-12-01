# Sprint execution — 03-persistent-website — Slice C

Status: EVIDENCE READY — Slice C complete; independent audit pending

## Baseline

- Implementation branch: `purchase-journey-visual`
- Slice B accepted cloud schema: `00035`
- Slice C starting commit: `1b48d35`
- Plan: `PLAN.md` version 6
- Review: Slice B Round 4 PASS accepted by Owner Evo on 2026-12-01
- Cast: Planner/Executor = Codex in this chat; Slice C Auditor = separate chat required
- Implementation commit: `8240828`
- Preview deployment: `dpl_CLg6xKSyDbZ971KLmra6DPaskYaq` — target `preview`, READY
- Preview URL: `https://evolution-3-0-preview-lwne01uf6-baddeley0-2132s-projects.vercel.app`

## Slice contract

- Slice name: C — Persistent preview and public reads
- Serves: LAUNCH-DOD B steps 4–6, public reads, and the fail-closed purchase boundary
- Entry state: cloud at `00035`; no preview project linked; Vercel login required
- Build: server-owned purchase availability guard; disabled invest page; guarded quote,
  documents, identity GET/POST and checkout routes; targeted tests; Vercel Preview
  project linked to cloud Supabase with buying disabled and no engine URL
- Pass condition: public home/marketplace/Mulan pages 200 from cloud; direct `/invest`
  returns disabled marker with no purchase request; every purchase endpoint returns the
  locked 503 JSON; no localhost or engine dependency
- Evidence artifacts: `evidence/slice-c-code.log`,
  `evidence/slice-c-preview-public.log`, `evidence/slice-c-purchase-disabled.log`,
  HAR and deployment metadata
- Hands to next slice: stable cloud-backed preview and rollback deployment ID

## Bounds

- Source allowed: availability helper; invest page; purchase route handlers; focused
  website tests; minimal deployment config only if Vercel cannot build the app
- Out of bounds: auth/session fixes, cloud writes, engine deployment, production alias,
  DNS, content edits, purchase enablement and Slice D work

## Implementation contract

- Missing/false/malformed `WEBSITE_BUY_ENABLED` disables purchasing.
- Only the exact string `true` enables purchasing.
- Disabled page returns HTTP 200 with `data-purchase-state="disabled"` and does not mount
  `PurchaseJourney`.
- Every `/api/purchase/*` exported handler returns 503 with
  `{"ok":false,"reason":"purchase is disabled in this environment"}` before request
  parsing, auth resolution or engine access.
- Local enabled behavior remains green.
- Vercel uses Preview scope only; no production alias can be created.
- Preview env var names only are logged. Publishable values are never copied into repo;
  private service-role/Stripe keys are prohibited.

## Vercel deployment

1. Owner completes `vercel login` device authentication if prompted.
2. From `/home/evo/evolution/engine_v2/website/website`, link a preview project.
   `.vercel/` remains gitignored.
3. Configure Preview environment:
   - `WEBSITE_SUPABASE_URL=https://sjzhbssggonojtodcuzb.supabase.co`
   - `WEBSITE_SUPABASE_ANON_KEY` = cloud publishable key
   - `WEBSITE_R2_PUBLIC_URL` = approved public R2 origin from local configuration
   - `WEBSITE_BUY_ENABLED=false`
   - `WEBSITE_ENGINE_URL` absent
   - `WEBSITE_PREVIEW_STACK` absent
4. Record project name/ID, deployment ID, commit SHA and preview URL.
5. Do not promote or assign the production domain.

## Gates

From `/home/evo/evolution/engine_v2/website`:

- `pnpm -C website test -- purchase-disabled` → exit 0
- `pnpm -C website build` → exit 0
- `pnpm verify` → exit 0
- `git diff --check` → exit 0

From the Sprint root:

- `agent-browser network requests --clear`
- `agent-browser network har start evidence/slice-c-invest-disabled.har`
- `agent-browser open "<PREVIEW_URL>/marketplace/mulan-the-brave/invest"`
- `agent-browser eval "document.querySelector('[data-purchase-state]')?.getAttribute('data-purchase-state')"` → `disabled`
- `agent-browser network requests --filter '/api/purchase/'` → empty
- `agent-browser network har stop`
- Direct GET/POST requests to every purchase endpoint → HTTP 503 and locked JSON
- Public `/`, `/marketplace` and `/marketplace/mulan-the-brave` → HTTP 200

From `/home/evo/sandbox/mvp`:

- `just -f sessions/sprints/justfile check-sprint 03-persistent-website` → exit 0

## Evidence

Append Slice C to `EVIDENCE.md` with code commit, deployment IDs, public-read outputs,
route responses, browser/HAR evidence, tests and redacted env names. No tokens, cookies
or private keys.

## Stop conditions

- Vercel authentication or project linking fails.
- Any preview response references localhost or the local engine.
- Any `/api/purchase/*` request occurs from disabled `/invest`.
- Direct purchase endpoints do not return the locked 503.
- Any production alias or cloud write is required.

## Standard handoff line

```text
Next: run the audit on Slice C from /home/evo/sandbox/mvp/sessions/sprints/03-persistent-website against implementation commit 8240828, preview deployment dpl_CLg6xKSyDbZ971KLmra6DPaskYaq and evidence (see AUDITOR-PROMPT.md).
```
