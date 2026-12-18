# Engine 1 · Data & Integrity

**Subject:** Database Management Systems · **Owner:** Member 1 · **Branch:** `engine-1-data-integrity`

This branch is where Member 1 works on the database. It holds the whole project, so the app still runs (`npm run demo`), but changes made here should stay inside the files listed below. Open a pull request into `main` when a change is ready; Member 4 reviews and merges it.

## Job

Make sure bad data cannot get in, even if the form is skipped: tables, keys, constraints, triggers, row-level security, the audit trail and the demo data.

## Files this engine owns

| Path | What it is |
| --- | --- |
| `supabase/migrations/001…072` | The schema, applied in order. `001` tables and keys, `017` helper functions, `018` policies, `020` triggers, `064` reference data |
| `supabase/demo/demo-data.sql` | Demo data snapshot loaded by `npm run demo` |
| `tools/seed_demo.sql` | The script the demo data was built from |
| `supabase/config.toml` | Local database settings |
| `docs/SCHEMA.md`, `docs/RLS_SECURITY_MODEL.md`, `docs/RLS_POLICY_MAP.md` | Schema and policy documentation |

## What it gives the other engines

- **To Engine 2:** tables, foreign keys and CHECK constraints the rule functions rely on, such as `student_financial_hold.hold_type` limited to a fixed list.
- **To Engine 3:** rows filtered by row-level security, so a page never receives rows the user may not see.
- **To Engine 4:** a schema that builds from scratch (tested with PGlite in `tests/db`).

## What it receives

- From Engine 2: INSERT and UPDATE statements inside rule functions, in one transaction.

## The one rule, from this engine's side

`student_service_request` lives in the private schema `sims_private`. The API cannot reach it; only `svc_request_create` and `svc_request_decide` can write it. Triggers `sims_guard_term_registration_hold` and `sims_guard_certificate_hold` refuse registrations and certificates while a fee hold is active, even through a direct insert.

## Check your work

```
npm run test:db
```
