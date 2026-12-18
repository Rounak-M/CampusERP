# Engine 2 · Logic & Rule

**Subject:** Data Structures & Programming · **Owner:** Member 2 · **Branch:** `engine-2-logic-rule`

This branch is where Member 2 works on the rules and calculations. It holds the whole project, so the app still runs (`npm run demo`), but changes made here should stay inside the files listed below. Open a pull request into `main` when a change is ready; Member 4 reviews and merges it.

## Job

Hold the main rules and calculations: the hall ticket rule, fee holds, results, the permission check, and the structures and algorithms in TypeScript.

## Files this engine owns

| Path | What it is |
| --- | --- |
| `supabase/migrations/017_identity_map_and_rbac_helpers.sql` | Rule helpers: `can_student`, `can_global`, `fin_hold_active`, `svc_hold_check` |
| `supabase/migrations/019_my_context_rpc.sql` | Read functions, including `my_context()` |
| `supabase/migrations/021_finance_rpcs.sql` | Write functions, including `svc_request_create` and `svc_request_decide` |
| `src/features/structure/hierarchy.ts` | Institution hierarchy as a graph of parent → child edges |
| `src/components/command-palette.tsx` | Ranked page search (Ctrl K) |
| `src/lib/nav.ts` | Which sidebar items a user sees (set filter) |
| `src/features/calendar/calendar-documents.ts` | Calendar matrix and Word/PDF export |

Migrations 017, 019 and 021 are shared with Engine 1; agree on changes there together.

## The one rule

`svc_request_create('HALL_TICKET', term)`:

1. The caller is the student, or staff with `DOCUMENT.ALL.CREATE` over the student.
2. The student has a REGISTERED or APPROVED registration in that term.
3. No active EXAMINATION hold.
4. No other open hall ticket request.

`svc_request_decide` checks `DOCUMENT.ALL.APPROVE`, allows approve or reject only on SUBMITTED, needs a reason to reject, checks for a HALL_TICKET hold again on approve and issue, and issues `HT-YYYY-NNNNNN`.

**Known weak point to improve:** it stops at the first failing check, and it does not check attendance. Collect every reason in a list and read the attendance limit from a rule table.

## What it gives the other engines

- **To Engine 3:** a new id or reference number on success; on failure an error with a code (42501 not authorised, 22023 bad input, 45000 rule broken) and a message the page shows as is.

## Check your work

```
npm run test:unit
npm run test:db
```
