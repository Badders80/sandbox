# Vendors — production sale path

This is the preferred-supplier register for the live MVP. It records ownership and how to re-verify each provider; it is not a secret inventory.

Rules:

- No key values, customer emails, contract prices or dated health claims belong here.
- Runtime values live in the provider named in the credential column, GitHub Actions for deployment credentials, or gitignored local env files.
- Key names remain authoritative in `engine_v2/website/website/.env.example` and `engine_v2/website/engine/.env.example`.
- Change a supplier only by changing its row in the same change that switches the configuration.

| Role | Stable ID | Credential home | Dashboard | Re-verify |
|---|---|---|---|---|
| Source, CI and release control | GitHub repositories `Badders80/engine-v2` and `Badders80/sandbox` | GitHub Actions repository secrets; local `gh` auth | `github.com/Badders80` | `gh repo view Badders80/engine-v2 --json nameWithOwner; gh secret list --repo Badders80/engine-v2` |
| Public website hosting | Vercel project `evolution-3-0`; `www.evolutionstables.nz` | Vercel Production environment | `vercel.com/baddeley0-2132s-projects/evolution-3-0` | `vercel project inspect evolution-3-0; curl -I https://www.evolutionstables.nz/` |
| Engine runtime | Fly app `engine-curious-dew-5954` | Fly application secrets | `fly.io/apps/engine-curious-dew-5954` | `/home/evo/.fly/bin/flyctl status --app engine-curious-dew-5954; curl -fsS https://engine-curious-dew-5954.fly.dev/api/health` |
| Database, Auth and private Storage | Supabase project `sjzhbssggonojtodcuzb` | Supabase project settings; GitHub `production-migrations` environment; gitignored local env files | `supabase.com/dashboard/project/sjzhbssggonojtodcuzb` | `supabase projects list; supabase migration list --linked` |
| Identity, Checkout and payment webhooks | Stripe account for Evolution Stables Limited | Fly application secrets | `dashboard.stripe.com` | `stripe config --list; /home/evo/.fly/bin/flyctl secrets list --app engine-curious-dew-5954` |
| Transactional email | Resend domain `evolutionstables.nz` | Fly application secrets | `resend.com/domains` | Dashboard domain verification; `/home/evo/.fly/bin/flyctl secrets list --app engine-curious-dew-5954` |
| Authoritative DNS | Cloudflare zone `evolutionstables.nz`; nameservers `ken.ns.cloudflare.com` and `betty.ns.cloudflare.com` | Cloudflare dashboard; DNS records are configuration, not application secrets | `dash.cloudflare.com` | `dig +short NS evolutionstables.nz` |
| Media, legal archive and engine access | Cloudflare R2 buckets `evolution-v2-horse-images` and `evolution-v2-legal-archive`; Cloudflare Access application in front of the engine | Fly `R2_*` and `ARCHIVE_R2_*` secrets; Vercel Access client credentials | `dash.cloudflare.com` | `wrangler r2 bucket list; dig +short A www.evolutionstables.nz` |

## Boundary

- Google OAuth is an account-entry integration, not a supplier on the verified sale/money path. Its key names remain in the website env example and its credential values stay in Vercel and the provider console.
- Love Racing is content-ingestion data, not a live purchase-path supplier.
- Supabase MCP is a diagnostic client, not a separate supplier. It is read-only by policy; schema changes remain migration-owned.
