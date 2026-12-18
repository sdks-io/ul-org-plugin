---
name: "r-configuration-resilience"
description: "Load before configuring the Chemical Insights API R SDK client beyond its key — choosing the server, setting a timeout, turning on retries (off by default, and they apply to POSTs), default headers and the user agent, proxies and TLS through httr2/curl, looking at the wire with httr2::with_verbosity, caching results, rate and batch sizing, and keeping a write from running twice."
---

# Configuration & resilience for the Chemical Insights API R SDK

## What this SDK does not do for you

Out of the box the client has **no timeout**, **no retries**, **no logging**, **no caching** and **no rate limiting**. Everything below is opt-in, on `ApiClient` or around the calls. All `ApiClient` fields are live: setting one on the shared client changes every later call (`r-client-initialization`).

## Server

`base_path`, a plain string; production by default. `r-getting-started` lists the four servers. Read it from configuration where the code runs against more than one, and print it once at startup in scripts that matter — a run against the wrong environment succeeds silently.

## Timeout — none by default

```r
client <- ApiClient$new(api_keys = ..., timeout = 60)   # seconds, per request
```

`timeout` is applied with `httr2::req_timeout()` to each request: it bounds the whole request, connection to last byte. Without it a stalled connection waits for curl's own limits. A timeout is signalled as an `httr2_failure` condition ("Timeout was reached"), not an `ApiException`, and is **never retried** (`r-error-handling`). Single lookups on production answer in well under 2 seconds; a full `limit = 1000` page or a large batch takes longer. 60 seconds is a sound default for interactive code; measure your largest page or batch on the smoke run and keep a margin of several times that.

## Retries — off by default

```r
client <- ApiClient$new(
  api_keys = ...,
  max_retry_attempts = 3,                 # retries after the first attempt
  retry_status_codes = c(429, 502, 503)   # default when unset: c(429, 503)
)
```

With `max_retry_attempts` set, each request that gets a status in `retry_status_codes` is sent again, up to that many times, through `httr2::req_retry()`: exponential backoff, a `Retry-After` header honoured, a progress bar printed while it waits (`options(httr2_progress = FALSE)` replaces it with one "Waiting Ns" line, better in logs). The last response is what the call then handles — an `ApiException` if it still failed.

What it does **not** do:

- **It does not look at the method.** A POST — every batch search, and the writes — is retried like a GET. The batch searches are reads and safe to repeat; the writes (`sdk-map.md`, *Calls that change data*) are not — give a client that runs writes no retries.
- **It does not retry a request that got no response** (refused, DNS, TLS, timeout).
- `500` is not in the default set, and should stay out: this API's `500`s are deterministic bugs, not load (the same request fails the same way).

(The generated code for these two fields called an unexported httr2 function and failed on every call; this build maps them onto `req_retry()`. If retries misbehave, the patched lines in `R/api_client.R` carry a `# patched:` comment.)

### Should a read-only integration turn them on?

Yes, for unattended code (pipelines, scheduled reports, Shiny apps): `max_retry_attempts = 2` with the default codes rides out a `429` or a brief `503` and costs nothing when the API is healthy. Leave them off in tests (`r-testing`) and on any client that runs writes.

### Retrying yourself

For transport failures on reads, wrap the call — never a write:

```r
with_retry <- function(f, tries = 3) {
  for (i in seq_len(tries)) {
    out <- tryCatch(f(), httr2_failure = function(e) if (i == tries) stop(e) else NULL)
    if (!is.null(out)) return(out)
    Sys.sleep(2^i)
  }
}
hits <- with_retry(function() api$chemical_search_api$chemical_search_chemical_by_equal("335-67-1"))
```

### ⚠⚠ The same operation arriving twice

A write retried after a timeout, a user double-clicking in Shiny, a pipeline re-run — each can send the same write twice. The API's writes are `POST /apikey/request` (refused with `409` for an email already used) and the `/ui-config` writes (create a grid or columns). Before calling one, record a claim in a store the application owns (a database row with a unique key, a file created with `file.create()` that already exists = refused), and only then call the SDK; release the claim if the API refuses. A read-before-write check is not a claim. Don't put a write behind retries.

## Headers and user agent

```r
client <- ApiClient$new(
  api_keys = ...,
  default_headers = c("X-Request-Source" = "tox-dashboard"),
  user_agent = "tox-dashboard/2.1 (chemicalinsights R SDK)"
)
```

`default_headers` go on every request. Setting `user_agent` to name your application helps the API's owners when they look at their logs.

## Proxies, TLS and anything else httr2 can do

The SDK builds each request with `httr2` and exposes no hook into it. Proxy settings come from the environment — `https_proxy` / `HTTPS_PROXY`, `no_proxy` — which curl reads for every request; corporate CA bundles from `CURL_CA_BUNDLE`. Set them in `.Renviron` or before `library(chemicalinsights)`. For anything the client does not expose (a custom curl option, request signing), call the API with `httr2` directly for that operation rather than editing the package.

## Looking at the wire

The package writes no logs. To see a request as sent and the response head, wrap the call:

```r
httr2::with_verbosity(
  api$hazard_assessments_api$hazard_list_assessment(limit = 5),
  verbosity = 1     # 2 adds bodies, 3 adds curl detail
)
```

Run each new call once like this: it shows the query string (catches an argument `...` swallowed, `r-calling-endpoints`), the `Accept` and `Content-Type`, and whether `x-api-key` went out. **It prints the key**: never paste that output into a ticket, chat or committed log. For a log of your own, record the operation, its arguments without the key, the status and the duration around each call.

## Caching

Most of the API's data changes only between data versions (`dataVersion`, `exportDate` on each record). Cache results you fetch repeatedly — `memoise::memoise()` around a fetch function, a file per chemical ID, or `targets` — and key the cache on the arguments and the data version. In R Markdown, a `cache = TRUE` chunk is a cache too; invalidate it when the data version changes.

## Rate and batch size

The API asks callers to keep request rates reasonable. Prefer batch lookups (`POST …/search/by-cichem-id`) to loops of single lookups; keep batches within the size each operation's description states (a too-large batch is `413`); and run parallel workers in single digits. A `429` means slow down — the retry settings above honour its `Retry-After`.
