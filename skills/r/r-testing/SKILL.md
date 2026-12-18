---
name: "r-testing"
description: "Load before writing testthat tests, or any throwaway verification script, for R code that calls the Chemical Insights API R SDK. Covers faking the API with httr2::with_mocked_responses (no network, no key), asserting the request the SDK built (URL, query, headers, JSON body), covering ApiException, decode failures and transport failures, keeping retries and waits out of tests, recorded responses, and opt-in live tests."
---

# Testing R code that uses the Chemical Insights API R SDK

The SDK performs every request with `httr2`, so httr2's own mocking reaches it: no SDK internals to stub, no server to run, no key needed.

## The seam: `httr2::with_mocked_responses()`

`with_mocked_responses(mock, code)` (or `httr2::local_mocked_responses(mock)` inside a `test_that()` block) makes every httr2 request in `code` call `mock(req)` instead of the network. `mock` returns an `httr2::response()`; the SDK then handles it exactly as a real one — decoding, `ApiException`, everything.

```r
library(testthat)
library(chemicalinsights)
# httr2 is not attached by library(chemicalinsights): call its mocking functions with httr2::

fake_api <- function() {
  chemicalinsights_api$new(ApiClient$new(api_keys = list("x-api-key" = "test-key")))
}

json_response <- function(body, status = 200) {
  httr2::response(
    status_code = status,
    headers = list("content-type" = "application/json"),
    body = charToRaw(as.character(jsonlite::toJSON(body, auto_unbox = TRUE, null = "null")))
  )
}
```

Build the response bodies **in the API's wire shape** — camelCase fields, as the map's model files and `docs/<Model>.md` show — not in the shape your code turns them into. Copy a real response (`.parse = FALSE` output from a manual run) into `tests/testthat/fixtures/` and read it with `httr2::response(body = readBin(path, "raw", file.size(path)), ...)` for anything larger than a few fields.

## Test a success path

```r
test_that("resolve_cas returns the first Chemical Insights ID", {
  httr2::local_mocked_responses(function(req) {
    json_response(list(data = list(list(cichemId = "CICHEM000200014", preferredName = "PFOA")), total = 1))
  })
  expect_equal(resolve_cas(fake_api(), "335-67-1"), "CICHEM000200014")
})
```

## Assert the request the SDK built

Capture `req` in the mock and check what went on the wire — this is what catches an argument swallowed by `...` (`r-calling-endpoints`):

```r
test_that("the page size and cursor are sent", {
  seen <- NULL
  httr2::local_mocked_responses(function(req) { seen <<- req; json_response(list(data = list(), nextCursor = NULL)) })
  fetch_page(fake_api(), cursor = "abc")
  q <- httr2::url_parse(seen$url)$query
  expect_equal(q$limit, "200")
  expect_equal(q$nextCursor, "abc")
  expect_equal(seen$method, "GET")
  expect_equal(seen$headers[["x-api-key"]], "test-key")
})
```

- `req$url` is the full URL; `httr2::url_parse(req$url)` splits path and query (`$path`, `$query` as a named list of strings).
- `req$headers` is case-insensitive (`req$headers[["Content-Type"]]`); `req$method` is the verb the SDK set (`"GET"`, `"POST"`).
- A JSON or text body is `req$body$data`, a string: `jsonlite::fromJSON(req$body$data)` and compare fields. Check one-value arrays survive as arrays (`expect_equal(jsonlite::fromJSON(req$body$data, simplifyVector = FALSE)$cichemIds, list("X"))`).

## Test the error paths

```r
test_that("a 400 becomes a readable error", {
  httr2::local_mocked_responses(function(req) {
    httr2::response(status_code = 400, headers = list("content-type" = "application/problem+json"),
                    body = charToRaw('{"title":"Bad Request","status":400,"detail":"word is invalid"}'))
  })
  expect_error(resolve_cas(fake_api(), "%%"), "word is invalid")
})
```

Cover each failure your code handles differently:

| Failure | Mock returns |
| --- | --- |
| API error (`ApiException`, status ≥ 400) | `httr2::response(status_code = 404, body = charToRaw(problem_json))` |
| Decode failure (`ApiException`, `"Failed to deserialize response"`, a 2xx status) | a 2xx whose body the model cannot hold — e.g. a field of the wrong shape for an operation the map marks unparseable; or test your `.parse = FALSE` path instead |
| Transport failure (`httr2_failure`) | `mock` signals it: `function(req) rlang::abort("refused", class = c("httr2_failure", "httr2_error"))` |
| Empty search | `json_response(list(data = list(), total = 0))` |

Assert on **your** behaviour — the message, the returned `NULL`/empty data frame, the logged status — not on SDK internals.

## Keep retries and waits out of tests

A client with `max_retry_attempts` set retries mocked `429`/`503` responses with real backoff sleeps. Build test clients without retries (`fake_api()` above), or test the retry configuration once with `options(httr2_progress = FALSE)` and a mock that returns `503` once, then `200`, counting calls.

## Recorded responses

For larger suites, `httptest2` records real responses once (`capture_requests()`) and replays them (`with_mock_dir()`), keyed by URL — it works with this SDK because it hooks httr2. **Scrub the key** from recordings: add a redactor that replaces it (`httptest2::set_redactor()` with `gsub_response()`), grep the recorded files for the key before committing them, and never record with the `api_key` query parameter.

## Live tests — opt in

Keep tests that call the real API out of the default run:

```r
test_that("production search still returns PFOA", {
  skip_if_not(nzchar(Sys.getenv("CHEMICAL_INSIGHTS_API_KEY")), "no API key")
  skip_on_cran()
  api <- chemicalinsights_api$new(ApiClient$new(api_keys = list("x-api-key" = Sys.getenv("CHEMICAL_INSIGHTS_API_KEY")), timeout = 60))
  hits <- api$chemical_search_api$chemical_search_chemical_by_equal("335-67-1")
  expect_gt(hits$total, 0)
})
```

Live tests call read operations only. Never call `POST /apikey/request` or the `/ui-config` writes from a test.

## Keeping tests independent of the SDK

Code under test that takes the `api` object as an argument (rather than building it inside) is testable with `fake_api()` and survives regenerations. Assert on data frames and plain values your code returns, not on R6 classes from the package.
