---
name: "r-error-handling"
description: "Load before writing any tryCatch/withCallingHandlers around a Chemical Insights API R SDK call, an error-translation layer, or Shiny/Plumber error handling. Covers the ApiException condition and the R6 object it carries (status, body, headers — reason is NULL for HTTP errors), reading the ProblemDetail body, \"Failed to deserialize response\" on a 2xx, missing-argument aborts, httr2 transport failures and timeouts, and with_http_info."
---

# Error handling for the Chemical Insights API R SDK

Every SDK failure is an R **condition**. There are no result objects for failures: `<op>()` and `<op>_with_http_info()` both return only on a 2xx, and signal otherwise. Two families reach you:

| Condition class | Raised for | What it carries |
| --- | --- | --- |
| `ApiException` (also `rlang_error`, `error`) | a 3xx/4xx/5xx response · a 2xx body the model cannot decode · a missing required argument | `e$ApiException` — an R6 `ApiException` with `status`, `body`, `headers`, `reason` |
| `httr2_failure` (also `httr2_error`, `rlang_error`, `error`) | no response: DNS, refused connection, TLS, **timeout** | `conditionMessage(e)`, and the curl error as `e$parent` |

Neither is an R6 object you `stop()` yourself; they come from `rlang::abort()` and `httr2`.

## Catch the condition

```r
fetch_hits <- function(api, term) {
  tryCatch(
    api$chemical_search_api$chemical_search_chemical_by_equal(term),
    ApiException = function(e) {
      x <- e$ApiException
      problem <- tryCatch(jsonlite::fromJSON(x$body), error = function(...) NULL)
      stop(sprintf("Chemical Insights API error %s: %s", x$status,
                   problem$detail %||% problem$title %||% conditionMessage(e)), call. = FALSE)
    },
    httr2_failure = function(e) {
      stop("Chemical Insights API unreachable: ", conditionMessage(e), call. = FALSE)
    }
  )
}
```

(`%||%` is in base R from 4.4; on older R use `rlang::%||%`.)

- **The handler name is the condition class**, `ApiException` — the object is on the condition, as `e$ApiException`. `e$status` is `NULL`.
- Order matters only if you also catch `error`: put the specific classes first, since `tryCatch` uses the first handler whose class matches.

## What the `ApiException` object holds

| Field | For an HTTP error | For a decode failure | For a missing argument |
| --- | --- | --- | --- |
| `$status` | the status (`400`, `404`, `500` …) | the **2xx** status | `0` |
| `$body` | the response body as **text** — JSON | the 2xx body as text | `NULL` |
| `$headers` | the response headers (`httr2_headers`; case-insensitive: `x$headers[["content-type"]]`) | the headers | `NULL` |
| `$reason` | **`NULL`** — the generated code reads a field the response object doesn't have | `NULL` | the message, e.g. ``"Missing required parameter `word`."`` |

`conditionMessage(e)` is the body text for an HTTP error (or a fixed phrase when the body is empty), `"Failed to deserialize response"` for a decode failure, and the reason for a missing argument. `x$toString()` formats all fields for a log.

**Error statuses are not typed.** The API definition declares, per operation, which statuses it returns (the map block's **Errors** bullet: typically `400`, `500`, and `413`/`415` on batch bodies, `404`/`409`/`422` on a few) and that their body is a `ProblemDetail` — but the SDK delivers every one the same way. Branch on `x$status`, and read the body yourself:

```r
problem <- jsonlite::fromJSON(x$body)
problem$status; problem$title; problem$detail; problem$errorCode
problem$invalidValue; problem$allowedValues   # declared for a rejected `projection`, but not always sent — the allowed values are also in `detail`
```

Wrap that parse in `tryCatch` as above: a gateway or proxy error can answer with HTML or an empty body.

## "Failed to deserialize response" — a 2xx that failed

The request succeeded and the data is in `x$body`, but the model could not hold it. It is the commonest R SDK report, and it is not an API error: `x$status` is `200`.

- If the operation's map block says **Decode: unparseable**, the code should have passed `.parse = FALSE` — fix the call (`r-models`).
- If the block says `parses`, a value the model can't hold came back. Switch that call to `.parse = FALSE` and read the JSON; report the operation so the SDK can be patched. Don't retry it — it fails the same way every time.

With `data_file` set, the file is written **before** decoding, so it exists even when the call then aborts (`r-file-handling`).

Recovering the data without a second request:

```r
res <- tryCatch(
  api$chemical_properties_api$chemical_list_property(),
  ApiException = function(e) {
    if (e$ApiException$status >= 200 && e$ApiException$status < 300) jsonlite::fromJSON(e$ApiException$body)
    else stop(e)
  }
)
```

## Missing required arguments

A required argument left out aborts with an `ApiException` of status `0` before anything is sent. It is a bug in your code; let it surface. Note what is **not** caught: a misspelled *optional* argument (`nextCursor =` for `next_cursor =`) is swallowed by the operation's `...` and never sent — no error at all (`r-calling-endpoints`).

## Transport failures and timeouts

No response at all is an **httr2** condition, not an `ApiException`. A timeout is the same class, `httr2_failure`, with "Timeout was reached" in its message — there is no separate timeout class to catch. These are not retried even with retries on (`r-configuration-resilience`); retry them yourself only for reads.

## `_with_http_info` — the status and headers on success

`<op>_with_http_info()` returns an `ApiResponse` on a 2xx — `$status_code`, `$headers`, `$response` (raw bytes), `$content` (the decoded value) — and signals exactly as `<op>()` does otherwise. Use it when you need a success header or the exact 2xx status; it is not a no-throw mode.

## Guarding every call site

Translate SDK conditions into your own at **one** boundary — the function or module that calls the API — rather than wrapping each call. Keep `x$status` and the `ProblemDetail` fields on your condition (`rlang::abort(class = "ci_api_error", status = x$status, detail = problem$detail, parent = e)`), so callers can branch without parsing again.

Never swallow an `ApiException` into `NULL` without logging it: an empty result and a failed call then look the same downstream. In a loop over many IDs, collect failures beside results (`purrr::safely()`, or a `tryCatch` that returns a row with the status) and report them.

## Presenting failures

- **Shiny**: catch at the observer or `reactive()`; show `problem$detail` with `shiny::validate(need(...))` or `showNotification()`. An uncaught condition greys out the output with the raw body.
- **Plumber**: map `x$status` to your response status (`res$status <- 502` for an upstream 5xx; pass a `400` through as `400` only if the input came from your caller).
- **Scripts and pipelines**: let it stop, with the status and `detail` in the message — `stop(..., call. = FALSE)`.

`x$body` can echo your input; `x$headers` never contain the API key, but `httr2` error messages for a failed request include the URL, which carries the key if you use the `api_key` query parameter.
