---
name: "r-upgrade-chemical-insights-api"
description: "Upgrading existing R code to a new version of the Chemical Insights API R SDK (package chemicalinsights) — a regenerated package on code that already calls Chemical Insights API. Load it before editing any file for the upgrade; it sets how to compare the two versions, what to check in each call site, and which companion skill to load for each kind of change. R only; never load it for another language."
---

# Chemical Insights API R SDK — Upgrading to a new SDK version

R has no compiler or type checker to list what an upgrade broke: a renamed operation fails only when the line runs, and a renamed argument or field fails **silently** (`...` swallows the argument; `$` on a missing field returns `NULL`). So the upgrade is driven by a comparison of the two package sources, not by running the code and fixing what breaks.

## Never

- Never edit code before the comparison below is written down.
- Never treat "the tests pass" as done: tests built on mocks pass against renamed fields, because the mocks still return the old names.
- Never keep a call working by editing the installed package.

## 1. Get both sources

The old version's source (the plugin copy you installed from, a tarball, or `renv`'s cache) and the new one at `<plugin-root>/sdk/r/`. Both have `R/`, `docs/`, `sdk-map.md` and `map/operations/`. Record both `Version:` fields from `DESCRIPTION` and whether the API spec version on `sdk-map.md` changed.

## 2. Compare

Diff the maps first — they hold every signature, route, return type and decode status in a stable text form:

```bash
diff -ru <old>/map/operations <new>/map/operations > sdk-upgrade.diff
diff <old>/sdk-map.md <new>/sdk-map.md >> sdk-upgrade.diff
diff -u <(ls <old>/R) <(ls <new>/R) >> sdk-upgrade.diff          # classes added/removed
```

Then, for each model class your code builds or reads, diff its file (`diff <old>/R/<model>.R <new>/R/<model>.R`) — the map does not list fields.

## 3. Write the table

List every use in the project — `grep -rn "api\$\|chemicalinsights::\|\$new(" R/ *.R *.Rmd *.qmd` — and, per use, what changed:

| Call site | Operation / class | Change in the diff | Action |
| --- | --- | --- | --- |

The changes that matter, and how each fails if missed:

| Change | How a missed one fails |
| --- | --- |
| operation renamed or removed | `attempt to apply non-function` when the line runs |
| argument renamed | **silent** — swallowed by `...`, not sent |
| argument now required | `ApiException`, status `0`, before sending |
| `limit` default or range changed | different page size, or a status-`0` abort |
| model field renamed or removed | **silent** — `$field` is `NULL`; data frame column missing |
| return type changed | code reading `$data` gets something else |
| **Decode** changed `parses` ↔ `unparseable` | `"Failed to deserialize response"` — or a JSON string where code expected a model |
| enum values changed | `400` from the API |
| `ApiClient` arguments or patched behaviour changed | read the new `sdk-map.md` *Getting a client* |

## 4. Load the companion skill for each kind of change

`r-calling-endpoints` for signatures and paging; `r-models` for fields, bodies and decode status; `r-error-handling` if statuses or the error model changed; `r-configuration-resilience` for client arguments; `r-testing` to update mocks and fixtures.

## 5. Rewrite, then check every call once for real

Change each call site from the table. Update test fixtures and mocks to the new wire shape. Then run each changed call once against the API (read operations only) and check, beyond "no error": the fields your code reads are non-`NULL`, the query string on the wire is what you meant (`httr2::with_verbosity()`), and data frames have the columns downstream code uses.

## 6. Report

Say what changed, what you did at each call site, which calls you ran for real, and anything the new version can no longer do.
