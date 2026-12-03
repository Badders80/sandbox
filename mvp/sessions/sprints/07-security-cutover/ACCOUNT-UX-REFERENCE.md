# Account UX — reference from the legacy build

Captured 2026-12-03 from `/home/evo/evolution/engine/website/apps/web`. Use this
for 07D instead of re-specifying the flow. Where it conflicts with `DESIGN.md` on
colour or type, `DESIGN.md` wins; the flow, states and copy are the reference.

## Flow

- `Get Started` opens the auth card **as a dialog over the current page**, never a
  route change. Same component also renders full page at `/auth/login`.
- Dialog opens on **Sign In**; "Create Account" is one click away in the card.
- Google: one button, full-page redirect, returns to the page the user was on
  (`next`). Legacy routes it through the app (`/api/auth/google`) so the consent
  screen brand is ours, not Supabase.
- Email sign-in: email + password, "Forgot password?" beside the password label.
- Email sign-up: **First Name, Last Name (both required)**, email, password, plus
  the line "This is the name your ownership documents are issued in."
- After success, **full navigation** to `next` (not a client-side push), so the
  server and any open buy modal see the fresh session.
- Failure shows an inline banner keyed to the error code; the form stays filled.

## Signed-in header (this is the gap)

- Authenticated: the CTA is replaced by `Hi, <FirstName>` plus a **Sign Out**
  pill, desktop and mobile menu.
- Anonymous: `Get Started` pill.
- Legacy source: `NavBar.tsx` — `user ? "Hi, …" + Sign Out : Get Started` in both
  the desktop actions and the mobile menu.
- Sign-out calls `supabase.auth.signOut()` then reloads.

## Dialog behaviour

- Portal to `document.body`; `role="dialog"`, `aria-modal="true"`, labelled
  "Sign in or create an account".
- Escape closes; clicking the backdrop closes; an X sits top-right of the card.
- Focus moves into the card on open (`#auth-name` in sign-up, else `#auth-email`)
  and returns to the trigger on close.
- Overlay: `bg-canvas/80` with a 4px backdrop blur; card fades in.

## Card styling (legacy reference; map to current tokens)

- Card: `max-w-md`, `rounded-3xl`, 1px border, `bg-surface/80`, backdrop blur,
  deep shadow, `p-8` (`sm:p-10`).
- Brand lockup at top, centred, ~44px high.
- Mode heading in the eyebrow style, centred.
- Google button: full width, pill, 1px border, Google "G" icon, "Continue with
  Google".
- Divider: hairline with a small uppercase "or".
- Inputs: leading icon (user/mail/lock), 1px border, pill radius, muted
  placeholder.
- Primary submit: full-width pill; secondary links are quiet text.
- CTA pill (Get Started / Sign Out): rounded-full, uppercase, wide tracking,
  surface fill, 1px edge; hover adds a soft glow, a gold underline that expands
  from centre, and a slow shimmer.

## Copy worth keeping

- "This is the name your ownership documents are issued in."
- Sign-in failures map to plain sentences: wrong combination, not confirmed, rate
  limited, service unreachable, Google cancelled.
- "Check your inbox — we sent a confirmation link to <email>."

## Do not copy blind

- Legacy "Forgot password?" is a `mailto:`. V2 has a real recovery flow — use it.
- Legacy tokens/classes are from the old design system; adapt to `DESIGN.md`.

## Source

- `NavBar.tsx` — signed-in/out header, dialog trigger.
- `auth/auth-card.tsx` — AuthCard + AuthCardDialog, handlers, error copy.
- `ui/GlowPillButton.tsx` — CTA styling.
