# ARCHIVED — superseded 2026-11-27

Historical checkout planning from before the dedicated three-stage purchase journey.
Active contract: [`../../docs/plans/PURCHASE-JOURNEY-VISUAL-CONTRACT-2026-11-27.md`](../../docs/plans/PURCHASE-JOURNEY-VISUAL-CONTRACT-2026-11-27.md).

---

# Checkout Scroll Mapping — Session State (2026-11-16)

**Status:** ALL STEPS 0–5 LOCKED — Ready for specification document + implementation

---

## Locked Flow Summary

| Step | Screen | Key Decisions |
|------|--------|---------------|
| **0** | Horse Page Right Rail | 5 offer states; Stay Informed modal (email + consent + explicit submit); dedupe |
| **1** | Offer Terms | Stake stepper, 4 quote rows, trust card, CTA = `🔒 Review Investor Pack` |
| **2** | Investor Pack | **3 sequential sections**: PDS → SA → Declarations; each: scroll-to-bottom → tick with embedded name → next |
| **3** | Identity Verification | Returning verified = name confirm tick; New = Stripe Identity redirect → webhook → name confirm; 1 retry max |
| **4** | Payment Gate | Summary (initial, monthly, term, split) + `🔒 Pay $X NZD with Stripe Checkout`; redirect to hosted Stripe |
| **5** | MyStable Return | Poll for sale → show contract ID, executed pack, proof of address notice → MyStable |

---

## Step 2 Detail (Investor Pack)

### Section 1: PDS
- Scroll to bottom → enables checkbox
- `☐ I, John Smith, have read and accept the Product Disclosure Statement`

### Section 2: SA
- Locked until PDS accepted
- Scroll to bottom → enables checkbox
- `☐ I, John Smith, have read and accept the Syndicate Agreement`
- Schedule 2 declarations inside SA doc (3 items, not separate checkboxes)

### Section 3: Declarations
- Locked until SA accepted
- Scroll to bottom → enables checkboxes
- 3 individual declaration checkboxes:
  1. I am at least 18 years of age.
  2. I am not subject to any racing disqualification, exclusion order, or ban under NZTR rules.
  3. I am acquiring the stake as the true beneficial owner.
- Final checkbox: `☐ I, John Smith, confirm my full legal name and accept all declarations above`

---

## Step 4 Payment Model (Locked)

| Component | Value |
|-----------|-------|
| Initial payment | 5 × monthly (current month + 1 advance + 3 deposit) |
| Monthly starts | 1st of month after join (Month 3) |
| Wind-down | Final 4 months = $0 (covered by 3 deposit + 1 advance) |
| Example (Nov 15 join, 24-mo term) | Initial $266, monthly $53.10 from Jan 1, 20 payments over 24 months |

---

## Next Session Deliverables

1. **Mapping table**: prototype step → current V2 → required changes
2. **Scroll-unlock spec**: IntersectionObserver, keyboard, touch, reduced-motion, short-doc handling
3. **Acceptance payload contract**: what `record_checkout_acceptance` receives (PDS/SA timestamps, declarations JSON, typed signature)
4. **Executed pack generation spec**: webhook handler, PDF compile, immutable storage, email
5. **Implementation plan** with **one merge gate** (`pnpm verify` + builds pass)

---

## Key Files to Reference Tomorrow

```
/home/evo/sandbox/mvp/sessions/active/2026-11-13-checkout-scroll-mapping.md  (original plan)
/home/evo/sandbox/mvp/audits/CHECKOUT-SOURCE-AUDIT-2026-11-13.md             (source boundary)
/home/evo/sandbox/rebuild/purchase-flow-v2-with-deck.html                     (prototype)
/home/evo/evolution/engine_v2/website/website/src/components/BuyFlowModal.tsx (current V2)
/home/evo/evolution/engine_v2/website/engine/src/lib/purchase.ts              (engine logic)
/home/evo/evolution/engine_v2/website/supabase/migrations/00031_checkout_acceptance.sql (DB contract)
```

---

## Resume Command

```bash
# Continue from this state
cat /home/evo/sandbox/mvp/sessions/active/2026-11-16-checkout-scroll-mapping-STATE.md
```

**All content, messaging, states, and transitions locked. No open decisions.**
