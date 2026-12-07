# DNS cutover — evolutionstables.nz → Cloudflare

Captured 2026-12-03. This is the external lead item blocking 07-A: Cloudflare
Access needs the zone, and the zone needs the nameservers moved from Metaname.

## Zone status

- Zone created 2026-12-03 on the Free plan: `41001c1589095698e3fe5f60a49f5e96`.
- Status: **DELEGATED** — Metaname switched 2026-12-03 12:31 NZDT; the .nz
  registry now returns betty + ken, and both answer the full 14-record zone.
- Assigned nameservers: `betty.ns.cloudflare.com`, `ken.ns.cloudflare.com`.
- Import: 14 records, verified 2026-12-03 against this inventory — exact match
  (1 A, 1 CNAME, 6 MX, 6 TXT). All rows DNS Only; no AAAA or CAA. DKIM values
  confirmed complete: google._domainkey 412 chars, resend._domainkey 218 chars,
  both ending IDAQAB. Pre-switch gate met.

## Result (2026-12-03 12:33 NZDT)

- Registry delegation: `betty.ns.cloudflare.com`, `ken.ns.cloudflare.com`.
- Both Cloudflare nameservers serve: apex A `216.198.79.1`, `www` → Vercel,
  5 Google MX, `send` MX/TXT, SPF, DMARC, Google and Resend DKIM (414/219 chars).
- Public resolvers may keep the old Metaname delegation until the registry TTL
  (86400s) expires; the records are identical, so mail and site are unaffected.
- 07-A is unblocked: create the Access application and service token on
  `engine.evolutionstables.nz`.

## Pre-cutover facts (verified by dig)

- At capture, registrar / authoritative DNS: **Metaname** (`ns1–ns3.metaname.net`, TTL 3600).
- Apex `A`: `216.198.79.1` (TTL 300).
- `www`: CNAME `824ba3f3a817193c.vercel-dns-017.com` (TTL 300) → Vercel.
- `MX`: Google Workspace, five rows — `aspmx.l.google.com` 1, `alt1`/`alt2` 5,
  `alt3`/`alt4` 10.
- `TXT @`: `v=spf1 include:_spf.google.com ~all`; `google-site-verification=…`.
- `TXT _dmarc`: `v=DMARC1; p=quarantine; rua=mailto:postmaster@evolutionstables.nz`.
- `TXT google._domainkey`: Google DKIM key present (copy it exactly if Cloudflare
  does not import it).
- `TXT resend._domainkey`: Resend DKIM key present (transactional mail).
- `send` TXT: `v=spf1 include:amazonses.com ~all`; `send` MX:
  `10 feedback-smtp.ap-northeast-1.amazonses.com` (SES bounce/feedback).
- No `AAAA` for apex or `www`; no `CAA` records. If Cloudflare shows either, the
  import invented something — investigate before switching.
- `engine.evolutionstables.nz`: no record yet — created in 07-A and proxied.

## What only the Owner can do

- Cloudflare dashboard login (add zone, copy the two assigned nameservers).
- Metaname login (change nameservers).
- A mail send/receive test after the switch.

Nothing here can be executed by an agent without those sessions.

## Steps

1. **Cloudflare → Add a site** → `evolutionstables.nz` → Free plan.
2. Let Cloudflare scan and import records. Compare every row with the table above.
   - Missing DKIM TXT? Add it by copying the exact value from Metaname.
3. **Mail records must stay DNS-only (grey cloud):** MX, SPF TXT, DKIM TXT, DMARC
   TXT. Proxying them breaks mail.
4. Keep `www` and apex pointing at the current Vercel targets for now. Traffic
   does not move here; only the zone does.
5. Copy Cloudflare's two assigned nameservers. Note the current Metaname NS for
   rollback.
6. **Pre-switch check (all must be true):**
   - 5 Google MX rows exist; `send` MX and `send` TXT exist.
   - Apex SPF, Google DKIM, Resend DKIM and DMARC TXT exist.
   - Apex `A` = `216.198.79.1` and `www` CNAME = the Vercel target, both DNS Only.
   - Every mail row is grey cloud (DNS Only). Nothing email-related proxied.
   - No invented AAAA or CAA rows.
7. **Metaname → nameservers** → replace with the Cloudflare pair. Save.
8. Verify after propagation:
   - `dig +short NS evolutionstables.nz` → the Cloudflare pair.
   - `dig +short MX evolutionstables.nz` → the five Google hosts.
   - `dig +short TXT evolutionstables.nz` → SPF and verification intact.
   - `dig +short www.evolutionstables.nz` → still Vercel.
   - Send and receive one email each way.
9. Only then start 07-A (Cloudflare Access on `engine.evolutionstables.nz`).

## Rollback

Put the Metaname nameservers back (`ns1–ns3.metaname.net`). The zone reverts
within the registry TTL (about an hour). No record is deleted by the move.

## Notes

- TTLs are low (300s on A/CNAME), so website changes propagate quickly.
- The apex `A` is Vercel's; do not repoint it at Cloudflare Pages by accident.
- Email is the blast radius. If MX/SPF/DKIM/DMARC are not exact, mail degrades
  quietly — verify with a real send and receive.
