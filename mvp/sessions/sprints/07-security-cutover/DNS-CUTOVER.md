# DNS cutover — evolutionstables.nz → Cloudflare

Captured 2026-12-03. This is the external lead item blocking 07-A: Cloudflare
Access needs the zone, and the zone needs the nameservers moved from Metaname.

## Current facts (verified by dig)

- Registrar / authoritative DNS: **Metaname** (`ns1–ns3.metaname.net`, TTL 3600).
- Apex `A`: `216.198.79.1` (TTL 300).
- `www`: CNAME `824ba3f3a817193c.vercel-dns-017.com` (TTL 300) → Vercel.
- `MX`: Google Workspace (`aspmx.l.google.com` 1, `alt2` 5, `alt3`/`alt4` 10).
- `TXT @`: `v=spf1 include:_spf.google.com ~all`; `google-site-verification=…`.
- `TXT _dmarc`: `v=DMARC1; p=quarantine; rua=mailto:postmaster@evolutionstables.nz`.
- `TXT google._domainkey`: Google DKIM key present (copy it exactly if Cloudflare
  does not import it).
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
6. **Metaname → nameservers** → replace with the Cloudflare pair. Save.
7. Verify after propagation:
   - `dig +short NS evolutionstables.nz` → the Cloudflare pair.
   - `dig +short MX evolutionstables.nz` → the four Google hosts.
   - `dig +short TXT evolutionstables.nz` → SPF and verification intact.
   - `dig +short www.evolutionstables.nz` → still Vercel.
   - Send and receive one email each way.
8. Only then start 07-A (Cloudflare Access on `engine.evolutionstables.nz`).

## Rollback

Put the Metaname nameservers back (`ns1–ns3.metaname.net`). The zone reverts
within the registry TTL (about an hour). No record is deleted by the move.

## Notes

- TTLs are low (300s on A/CNAME), so website changes propagate quickly.
- The apex `A` is Vercel's; do not repoint it at Cloudflare Pages by accident.
- Email is the blast radius. If MX/SPF/DKIM/DMARC are not exact, mail degrades
  quietly — verify with a real send and receive.
