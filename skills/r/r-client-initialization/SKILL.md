---
name: "r-client-initialization"
description: "Load before constructing the Chemical Insights API R SDK client or wiring it into R code — a script, an R Markdown/Quarto document, a Shiny app, a Plumber API, a targets pipeline, an R package or parallel workers (future, parallel, callr). Covers ApiClient$new() and the chemicalinsights_api wrapper, base_path, building one API class alone, mutating client fields, how long the client lives and what is shared between sessions and workers."
---

# Initializing the Chemical Insights API R SDK client

## Shape of the client

Two objects, both R6:

- **`ApiClient`** (`R/api_client.R`) holds the configuration every request reads: `base_path`, `api_keys`, `timeout`, `max_retry_attempts`, `retry_status_codes`, `default_headers`, `user_agent`. It performs each request with `httr2`.
- **`chemicalinsights_api`** (`R/chemicalinsights_api.R`) is a wrapper with one field per API class — `api$chemical_search_api`, `api$hazard_assessments_api`, 37 in all — each built on the **same** `ApiClient`.

```r
library(chemicalinsights)

client <- ApiClient$new(
  base_path = "https://api.chemicalinsights.ul.org",
  api_keys  = list("x-api-key" = Sys.getenv("CHEMICAL_INSIGHTS_API_KEY")),
  timeout   = 60
)
api <- chemicalinsights_api$new(client)
```

Every `ApiClient$new()` argument is optional and named; `sdk-map.md` (*Getting a client*) lists them with types and defaults. `chemicalinsights_api$new()` with no argument builds a default `ApiClient` — production, no key, no timeout.

## One API class alone

Every API class is exported and takes the same client:

```r
search <- ChemicalSearchApi$new(client)
search$chemical_search_chemical_by_equal("335-67-1")
```

Use it where code touches one group; it builds nothing else. An API class built **without** a client (`ChemicalSearchApi$new()`) gets its own default `ApiClient` — no key, production — which is a quiet way to lose the credential. Always pass the client.

## Fields are live

The wrapper and each API class hold a **reference** to the client, not a copy (R6 objects are environments). Changing a field after construction changes every later call through every API class:

```r
client$timeout <- 120                                   # every group, from the next call
client$api_keys[["x-api-key"]] <- new_key               # key rotation
```

That is how to rotate a key or change the timeout without rebuilding anything. It is also how one part of a program silently changes another's configuration: if two parts of the code need different settings (a different server, no retries for a write), give each its own `ApiClient`.

`ApiClient` is not locked against field changes, but it rejects **new** fields: `client$retries <- 3` is an error (`cannot add bindings to a locked environment`). A field name that fails like that is a misspelling — check `sdk-map.md`.

## Choosing the server

`base_path` is a plain string; the default is production, `https://api.chemicalinsights.ul.org`. `r-getting-started` lists the four servers. Take it from configuration rather than writing it inline when the code must run against staging:

```r
client <- ApiClient$new(
  base_path = Sys.getenv("CHEMICAL_INSIGHTS_BASE_PATH", "https://api.chemicalinsights.ul.org"),
  api_keys  = list("x-api-key" = Sys.getenv("CHEMICAL_INSIGHTS_API_KEY"))
)
```

No trailing slash: each route is appended to `base_path` as is (`paste0(base_path, "/chemical/...")`).

## Nothing to close

The client holds no connection pool and no open handles: `httr2` performs each request on its own. There is no `close()`, and dropping the objects is enough. Building a client is cheap, but build it **once** per process or session and pass it around, so configuration lives in one place.

## Where the client lives

### Scripts, R Markdown and Quarto

Build it at the top — in a setup chunk for a document — and pass `api` to the functions that call the API. In a document, keep the key out of the source (`Sys.getenv()`; `.Renviron` locally, a secret in CI) and mark chunks that call the API `cache = TRUE` only if stale data is acceptable.

### R packages

Never build a client at load time or in a top-level assignment in `R/` — it would capture the environment at build time. Expose a constructor, or build lazily into a package-level environment:

```r
.ci <- new.env(parent = emptyenv())

ci_api <- function() {
  if (is.null(.ci$api)) {
    .ci$api <- chemicalinsights::chemicalinsights_api$new(
      chemicalinsights::ApiClient$new(api_keys = list("x-api-key" = Sys.getenv("CHEMICAL_INSIGHTS_API_KEY")))
    )
  }
  .ci$api
}
```

Add `chemicalinsights` to `Imports:` in your `DESCRIPTION` and say in the package README that it is installed from source — `R CMD check` cannot fetch it from CRAN.

### Shiny

Build the client **outside** `server()` (in `global.R` or at the top of `app.R`), once per R process, and share it across sessions: it carries no per-user state. If each user brings their own key, build a client per session inside `server()` instead — never write one user's key into a shared client's `api_keys`, since every session would then send it.

Calls block the R process for their duration; for long ones use `ExtendedTask` with `promises`/`mirai` (each worker builds its own client — see below).

### Plumber

Build the client at the top of the `plumber.R` file, once; every request handler uses it.

### Parallel workers (`future`, `parallel`, `callr`, `mirai`)

An R6 object can be serialized to a worker, but the copy is detached: a field changed in the main session (a rotated key) never reaches it. **Build the client inside the worker**, from the same configuration:

```r
library(future.apply)
plan(multisession)

ids <- c("CICHEM000200014", "CICHEM000201822")
results <- future_lapply(ids, function(id) {
  api <- chemicalinsights::chemicalinsights_api$new(
    chemicalinsights::ApiClient$new(api_keys = list("x-api-key" = Sys.getenv("CHEMICAL_INSIGHTS_API_KEY")))
  )
  api$hazard_assessments_api$hazard_search_assessment_by_cichem_id(id, .parse = FALSE)
})
```

Environment variables are inherited by `multisession` workers. Prefer the API's batch (`POST …/search/by-cichem-id`) operations over a parallel loop of single lookups where one exists — one request, and it respects the API's rate expectations.

### `targets`

Build the client inside the target function (or a helper it calls), not as a target of its own: a stored R6 object is a detached copy, and its key would land in the `_targets/` store.

## Next

- `r-authentication` — the key: where it comes from, rotating it.
- `r-calling-endpoints` — the first call.
- `r-configuration-resilience` — timeout, retries, headers, looking at the wire.
