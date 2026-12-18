<!-- Generated file — do not edit; regenerated with the SDK by r-plugin/scripts/make-r-map.mjs. -->

# ExposureHTTKApi — operations

Accessor: `api$exposure_httk_api` · Source: `R/exposure_httk_api.R` · Reference: `docs/ExposureHTTKApi.md` · 3 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants cover and are otherwise self-contained. `api` is the `chemicalinsights_api` wrapper (see sdk-map.md). Every signature also has a `<name>_with_http_info()` peer with the same arguments. **Type sources** names the file declaring each generated class an operation mentions.

### api$exposure_httk_api$exposure_batch_search_httk_by_cichem_id

Batch search HTTK data by CiChem ID

- **Route**: `POST /exposure/ivive/httk/search/by-cichem-id`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_batch_search_httk_by_cichem_id(httk_batch_request, data_file = NULL, ..., .parse = TRUE)`
  - required: `httk_batch_request` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `httk_batch_request` — body, a `HttkBatchRequest` (`HttkBatchRequest$new(...)`) or a JSON string (`application/json`)
- **Returns**: list of `HttkFullResponse` — `exposure_batch_search_httk_by_cichem_id()` returns it; `exposure_batch_search_httk_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 413 (ProblemDetail) · 415 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `HttkFullResponse` | `R/httk_full_response.R` |
| `HttkBatchRequest` | `R/httk_batch_request.R` |

### api$exposure_httk_api$exposure_list_httk

List HTTK records

- **Route**: `GET /exposure/ivive/httk`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_list_httk(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `HttkListResponse` — `exposure_list_httk()` returns it; `exposure_list_httk_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `HttkListResponse` | `R/httk_list_response.R` |

### api$exposure_httk_api$exposure_search_httk_by_cichem_id

Search HTTK data by CiChem ID

- **Route**: `GET /exposure/ivive/httk/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_search_httk_by_cichem_id(cichem_id, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId`
- **Returns**: list of `HttkFullResponse` — `exposure_search_httk_by_cichem_id()` returns it; `exposure_search_httk_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `HttkFullResponse` | `R/httk_full_response.R` |
