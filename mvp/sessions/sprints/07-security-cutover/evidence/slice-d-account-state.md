# Slice D — Account state walk

Date: 2026-12-03

Candidate: `dpl_4LgM414gYupLnTe65xNmUMQrXjw9`
Implementation: `d0046acec81f87d1d1cad6e475d772032aefab5c`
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

## Alias rehearsal

`cutover` prior -> candidate -> prior. `www` and apex remained unchanged.
