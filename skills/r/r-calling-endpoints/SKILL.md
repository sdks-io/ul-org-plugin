---
name: "r-calling-endpoints"
description: "Load before writing the first call to a Chemical Insights API R SDK operation, or when an operation's arguments or return value are unclear. Covers finding the API class and operation on the SDK map, the argument convention (required first, optional NULL, limit defaulting to 1000), the ... that silently swallows misspelled arguments, bodies as models or JSON strings, enum arguments as strings, the three return modes (<op>(), .parse = FALSE, _with_http_info), cursor paging, batch lookups and data_file."
---

# Calling endpoints on the Chemical Insights API R SDK

## Find the operation

Look it up, don't guess: `sdk-map.md` lists the 37 API classes and their pages; each page has one block per operation with its route, signature and return type. Operation names are the API's operation IDs in snake_case and are long and irregular (`hazard_search_minimum_bioactivity_by_cichem_id`, `request_api_key`, `get_by_grid_key`); a name you constructed yourself is wrong more often than not. A call to a name that doesn't exist fails with `attempt to apply non-function`.

## The argument convention

```r
hazard_list_assessment(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)
chemical_search_chemical_by_start_with(word, top = NULL, data_file = NULL, ..., .parse = TRUE)
```

Every operation's signature is built the same way:

1. **Required arguments first**, without defaults — path parameters, then the body. Pass them positionally or by name. Leaving one out aborts with an `ApiException` of status `0` before anything is sent.
2. **Optional arguments**, each defaulting to `NULL`: a `NULL` argument is not sent, and the API applies its own default.
3. **Except `limit`**: every paged list operation defaults it to **`1000`** and always sends it. Pass a smaller page size explicitly where memory or latency matters; the allowed range is in the operation's roxygen `@param` (`1–10000`). `limit` is the only argument the SDK checks before sending: outside its range it aborts with an `ApiException` of status `0`. Every other value goes to the API unchecked.
4. `data_file` (write the 2xx body to a file — `r-file-handling`), `...`, and `.parse` (decode or not — below).

Arguments are snake_case (`cichem_id`, `next_cursor`) and the map gives the wire name each one is sent under (`next_cursor` — query `nextCursor`). Path values are URL-encoded for you.

### ⚠ `...` swallows misspelled arguments

Every operation takes `...`, and passes it on to the client, which ignores it. So an argument with a wrong name is **accepted and dropped, without a warning**:

```r
api$hazard_assessments_api$hazard_list_assessment(nextCursor = cursor)   # dropped — sends limit=1000 only
api$hazard_assessments_api$hazard_list_assessment(lmit = 50)             # dropped — sends limit=1000
```

The call succeeds and returns the wrong data — the first page again, the default size. Copy every argument name from the map's **Signature** line, and check the first run of each new call on the wire (`r-configuration-resilience`, *Looking at the wire*) or against the data it returns.

## Bodies

A body argument takes a **model** (`<Class>$new(...)`) or a **JSON string**, sent as is; the map's **Params** bullet names the class. One body is plain text — `chemical_batch_search_chemical_by_equal(body)`, newline-separated terms — and one is a list of models (`create_columns`). `r-models` covers building them, required fields and one-value arrays.

```r
req <- AssessmentBatchByCichemIdRequest$new(cichemIds = c("CICHEM000200014", "CICHEM000201822"))
txt <- api$hazard_assessments_api$hazard_batch_search_assessment_by_cichem_id(req, .parse = FALSE)
```

## Enum arguments are strings

`projection`, `type` and other enum arguments are typed as R6 enum classes in the generated docs, but are sent as is: **pass the value as a string** (`projection = "detail"`), taken from the operation's roxygen `@param`, which lists the allowed values. Nothing checks it before the call; a wrong value is a `400` whose `ProblemDetail` `detail` text lists the allowed values (the `invalidValue`/`allowedValues` fields the API definition declares are not always sent).

## Three ways to get the result

| Call | Returns on a 2xx | Use when |
| --- | --- | --- |
| `<op>(...)` | the decoded value: an R6 model, a list of them, or a base type | the map's **Decode** says `parses` and you want objects |
| `<op>(..., .parse = FALSE)` | the body as one **JSON string** | **Decode** says `unparseable`, or you want a data frame (`jsonlite::fromJSON()`) — works for every operation |
| `<op>_with_http_info(...)` | an `ApiResponse`: `$status_code`, `$headers`, `$response` (raw bytes), `$content` (the value, or the JSON text with `.parse = FALSE`) | you need a response header or the exact status |

All three signal the same conditions on failure (`r-error-handling`); none returns an error value.

## Paging — follow `nextCursor`

List operations (`hazard_list_assessment`, `chemical_list_collection`, …) return one page and a cursor. Pass the cursor back as `next_cursor` until it is `NULL`:

```r
fetch_all_assessments <- function(api, page_size = 1000) {
  pages <- list()
  cursor <- NULL
  repeat {
    txt <- api$hazard_assessments_api$hazard_list_assessment(limit = page_size, next_cursor = cursor, .parse = FALSE)
    page <- jsonlite::fromJSON(txt)
    pages[[length(pages) + 1]] <- page$data
    cursor <- page$nextCursor
    if (is.null(cursor)) break
  }
  dplyr::bind_rows(pages)   # or do.call(rbind, pages) for identical columns
}
```

- The response field is `nextCursor` (camelCase); the argument is `next_cursor`. Spelling the argument `nextCursor` is swallowed by `...` and loops on the first page **forever** — cap the loop (`for (i in seq_len(max_pages))`) when the data size is unknown.
- `.parse = FALSE` is used above because a data frame is the goal; with `.parse = TRUE` read `page$nextCursor` and `page$data` from the model the same way.
- Collecting a whole collection can be large; ask whether the task needs all of it, or a search by ID.

## Lookups: one ID, many IDs

Most resources have a pair of lookups: `…search_<x>_by_cichem_id(cichem_id)` (`GET …/search/by-cichem-id/{cichemId}`) for one chemical, and `…batch_search_<x>_by_cichem_id(<request>)` (`POST …/search/by-cichem-id`) for many. For more than a handful of IDs use the batch operation — one request instead of a loop. The batch size limit is on the request model's page — `docs/<RequestModel>.md`, the *Max. items* of its ID list (2000 for `AssessmentBatchByCichemIdRequest`) — or in the operation's description; where neither gives a number (the text search says "the shared batch maximum"), keep batches in the hundreds. Split larger sets into chunks (`split(ids, ceiling(seq_along(ids) / 500))`). A too-large batch is a `413`.

## Resolving a chemical first

Most data is keyed by the Chemical Insights ID (`cichemId`, such as `CICHEM000200014`). Resolve names, CAS numbers or InChIKeys with the search operations first:

```r
cas <- "335-67-1"
hits <- api$chemical_search_api$chemical_search_chemical_by_equal(cas)
if (hits$total == 0) stop("No chemical matches ", cas)
# A term can match several records (a substance and its solutions, salts…); prefer the one whose CAS is the term.
exact <- Filter(function(h) identical(h$casrn, cas), hits$data)
id <- (if (length(exact)) exact else hits$data)[[1]]$cichemId
```

Results come ranked, but more than one hit is common — `50-00-0` returns formaldehyde and "Formaldehyde, solution", the second with no CAS number. Decide on the sheet how a term with several hits is resolved, and record ambiguous terms rather than silently taking the first.

`chemical_search_chemical_by_equal` (exact), `…_by_start_with` (prefix, with `top`), `…_by_contain` (substring) and `chemical_batch_search_chemical_by_equal` (many terms, newline-separated) differ in how they match — read their descriptions in `docs/ChemicalSearchApi.md` before choosing.

## Synchronous only

Every call blocks until the response arrives (or the timeout, if one is set). There is no async variant; for concurrency use workers that each build their own client (`r-client-initialization`), or `httr2::req_perform_parallel()` outside the SDK.

## Next

- `r-models` — reading results and building data frames.
- `r-error-handling` — what the call signals.
- `r-file-handling` — `data_file` and the structure image.
