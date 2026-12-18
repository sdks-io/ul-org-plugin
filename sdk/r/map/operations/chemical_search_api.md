<!-- Generated file — do not edit; regenerated with the SDK by r-plugin/scripts/make-r-map.mjs. -->

# ChemicalSearchApi — operations

Accessor: `api$chemical_search_api` · Source: `R/chemical_search_api.R` · Reference: `docs/ChemicalSearchApi.md` · 4 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants cover and are otherwise self-contained. `api` is the `chemicalinsights_api` wrapper (see sdk-map.md). Every signature also has a `<name>_with_http_info()` peer with the same arguments. **Type sources** names the file declaring each generated class an operation mentions.

### api$chemical_search_api$chemical_batch_search_chemical_by_equal

Batch search chemicals by modified value equality

- **Route**: `POST /chemical/search/equal`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `chemical_batch_search_chemical_by_equal(body, data_file = NULL, ..., .parse = TRUE)`
  - required: `body` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `body` — body, a JSON string (`text/plain`)
- **Returns**: list of `ChemicalBatchSearchResponse` — `chemical_batch_search_chemical_by_equal()` returns it; `chemical_batch_search_chemical_by_equal_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: unparseable — the model cannot hold the body (found against production); call with `.parse = FALSE`
- **Content-Type**: `text/plain`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 413 (ProblemDetail) · 415 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ChemicalBatchSearchResponse` | `R/chemical_batch_search_response.R` |

### api$chemical_search_api$chemical_search_chemical_by_contain

Search chemicals by modified value contains

- **Route**: `GET /chemical/search/contain/{word}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `chemical_search_chemical_by_contain(word, data_file = NULL, ..., .parse = TRUE)`
  - required: `word` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `word` — path
- **Returns**: `ChemicalSearchStandardSearchResponse` — `chemical_search_chemical_by_contain()` returns it; `chemical_search_chemical_by_contain_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ChemicalSearchStandardSearchResponse` | `R/chemical_search_standard_search_response.R` |

### api$chemical_search_api$chemical_search_chemical_by_equal

Search chemicals by modified value equality

- **Route**: `GET /chemical/search/equal/{word}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `chemical_search_chemical_by_equal(word, data_file = NULL, ..., .parse = TRUE)`
  - required: `word` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `word` — path
- **Returns**: `ChemicalSearchStandardSearchResponse` — `chemical_search_chemical_by_equal()` returns it; `chemical_search_chemical_by_equal_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ChemicalSearchStandardSearchResponse` | `R/chemical_search_standard_search_response.R` |

### api$chemical_search_api$chemical_search_chemical_by_start_with

Search chemicals by identifier, name or value prefix

- **Route**: `GET /chemical/search/start-with/{word}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `chemical_search_chemical_by_start_with(word, top = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `word` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `word` — path · `top` — query
- **Returns**: `ChemicalSearchStandardSearchResponse` — `chemical_search_chemical_by_start_with()` returns it; `chemical_search_chemical_by_start_with_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ChemicalSearchStandardSearchResponse` | `R/chemical_search_standard_search_response.R` |
