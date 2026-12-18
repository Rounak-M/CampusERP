# Engine 4 · Testing & Validation

**Subject:** Software Engineering & SDLC · **Owner:** Member 4 · **Branch:** `engine-4-testing-validation`

This branch is where Member 4 works on tests and documentation. It holds the whole project, so the app still runs (`npm run demo`), but changes made here should stay inside the files listed below. Member 4 also reviews the other engines' pull requests and merges them into `main`.

## Job

Prove the other three engines work, record what failed and why, and keep the version history and the report.

## Files this engine owns

| Path | What it is |
| --- | --- |
| `tests/unit/` | 38 unit tests (Vitest) |
| `tests/db/` | 90 database tests (Vitest + PGlite) |
| `tests/e2e/` | 114 browser tests (Playwright) |
| `vitest.config.ts`, `playwright.config.ts` | Test settings |
| `tools/validate/` | Validation scripts |
| `docs/RTM.md` | Requirements traceability |
| `docs/project-guide/` | The project guide (PDF), including the defect log |

## Boundary cases for the hall ticket rule

| # | Input | Expected |
| --- | --- | --- |
| T1 | Registered in the term, no holds | Saved as SUBMITTED |
| T2 | Not registered in that term | Refused: needs a registration |
| T3 | Registration only SUBMITTED | Refused: same as T2 |
| T4 | Active EXAMINATION hold | Refused: fee hold |
| T5 | Hold placed then released | Accepted |
| T6 | Second request while one is open | Refused: open request exists |
| T7 | Student sends another student's id to the API | Refused: not authorised |
| T8 | HALL_TICKET hold placed before approval | Approval refused |
| T9 | Reject with empty reason | Refused: reason required |

## Merge rule

A pull request into `main` is merged only when `npm run lint`, `npm run typecheck`, `npm test` and `npm run test:e2e` pass.

## Check your work

```
npm test
npm run test:e2e
```
