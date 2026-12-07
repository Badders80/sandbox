# Slice D — Account state walk

Date: 2026-12-03

Candidate: `dpl_8sStaf9xSzijajzP2cbDp7AxVejz`
Implementation: `e363b593fbbbc87297f344b7af5f34167353adb2`
Alias: `cutover.evolutionstables.nz`

## Anonymous desktop

- `GET STARTED` present.
- Dialog opens without changing `/`.
- Focus moves to the email field.
- X, Escape and backdrop close paths return focus to `GET STARTED`.

## Anonymous mobile

- `GET STARTED` present in the navigation drawer.
- Dialog opens without changing `/`.
- Focus moves to the email field.
- Dialog closes correctly; focus restoration to the drawer trigger is limited by the inert drawer (known limitation).

## Signed-in

BLOCKED: the launch browser has no authenticated Google session. The synthetic email account is not present in the launch database, and creating or mutating a user is out of bounds for Slice D.

The signed-in regression fix is present in `e363b59`: the offer CTA no longer hardcodes `/login` for signed-in visitors.

## Alias rehearsal

`cutover` prior -> candidate -> prior. `www` and apex remained unchanged.
