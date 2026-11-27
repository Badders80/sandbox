# Sprint 01 ideas

Ideas here do not change scope until promoted into `PLAN.md` or `STATE.md`.

- Keep auth as a dedicated page for Sprint 1; a modal auth surface is not needed.
- Use manual refresh plus return-state polling for KYC before adding background polling.
- Store KYC name mismatches in the operator exception path rather than automatically
  regenerating documents.
- Consider a magic-link sign-in later if email/password adds support burden.
- Consider persisting partial legal review server-side later; Sprint 1 should first
  prove safe reconstruction after auth and KYC returns.
