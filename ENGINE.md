# Engine 3 · Interface & Access

**Subject:** Web Technologies · **Owner:** Member 3 · **Branch:** `engine-3-interface-access`

This branch is where Member 3 works on the screens. It holds the whole project, so the app still runs (`npm run demo`), but changes made here should stay inside the files listed below. Open a pull request into `main` when a change is ready; Member 4 reviews and merges it.

## Job

Screens for each role, the requests they send, and making sure the server checks again. Nothing the browser says is trusted.

## Files this engine owns

| Path | What it is |
| --- | --- |
| `src/app/` | Every page (55), the sign-in pages, error and not-found pages |
| `src/components/` | App shell, sidebar, header, design system (`ui/`) |
| `src/features/*/…-client.tsx` | Forms and lists on each page |
| `src/proxy.ts` | Sends anyone without a session to sign-in |
| `src/lib/server-context.ts`, `src/lib/supabase/` | Loads the signed-in user, creates the database client |
| `src/app/globals.css` | Colours, type and spacing tokens |

## Request path

1. `src/proxy.ts` refreshes the session; no session → `/login`.
2. The page calls `requireContext()` → `my_context()` for the user, roles and readable modules.
3. The form checks the obvious things for a quick message.
4. It calls `supabase.rpc('svc_request_create', …)` with the user's token.
5. The database checks everything again (Engine 2).
6. Success → confirmation; refusal → the database's message in a red panel.

## What it gives and receives

- **Sends to Engine 2:** function calls with named arguments and the user's token, never a user id the browser chose.
- **Receives:** rows, ids, reference numbers, or an error message to show.

## Check your work

```
npm run lint
npm run typecheck
npm run test:e2e
```
