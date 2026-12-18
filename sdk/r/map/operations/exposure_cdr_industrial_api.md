<!-- Generated file — do not edit; regenerated with the SDK by r-plugin/scripts/make-r-map.mjs. -->

# ExposureCDRIndustrialApi — operations

Accessor: `api$exposure_cdr_industrial_api` · Source: `R/exposure_cdr_industrial_api.R` · Reference: `docs/ExposureCDRIndustrialApi.md` · 6 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants cover and are otherwise self-contained. `api` is the `chemicalinsights_api` wrapper (see sdk-map.md). Every signature also has a `<name>_with_http_info()` peer with the same arguments. **Type sources** names the file declaring each generated class an operation mentions.

### api$exposure_cdr_industrial_api$exposure_batch_search_cdr_industrial_data_by_cichem_id

Batch search CDR industrial data by cichem_id

- **Route**: `POST /exposure/use/cdr/industrial/search/by-cichem-id`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_batch_search_cdr_industrial_data_by_cichem_id(cdr_industrial_data_batch_request, data_file = NULL, ..., .parse = TRUE)`
  - required: `cdr_industrial_data_batch_request` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cdr_industrial_data_batch_request` — body, a `CdrIndustrialDataBatchRequest` (`CdrIndustrialDataBatchRequest$new(...)`) or a JSON string (`application/json`)
- **Returns**: `CdrIndustrialDataFullSearchResponse` — `exposure_batch_search_cdr_industrial_data_by_cichem_id()` returns it; `exposure_batch_search_cdr_industrial_data_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 413 (ProblemDetail) · 415 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `CdrIndustrialDataFullSearchResponse` | `R/cdr_industrial_data_full_search_response.R` |
| `CdrIndustrialDataBatchRequest` | `R/cdr_industrial_data_batch_request.R` |

### api$exposure_cdr_industrial_api$exposure_batch_search_cdr_industrial_summary_by_cichem_id

Batch search CDR industrial summary by cichem_id

- **Route**: `POST /exposure/use/cdr/industrial/summary/search/by-cichem-id`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_batch_search_cdr_industrial_summary_by_cichem_id(cdr_industrial_summary_batch_request, data_file = NULL, ..., .parse = TRUE)`
  - required: `cdr_industrial_summary_batch_request` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cdr_industrial_summary_batch_request` — body, a `CdrIndustrialSummaryBatchRequest` (`CdrIndustrialSummaryBatchRequest$new(...)`) or a JSON string (`application/json`)
- **Returns**: `CdrIndustrialSummaryFullSearchResponse` — `exposure_batch_search_cdr_industrial_summary_by_cichem_id()` returns it; `exposure_batch_search_cdr_industrial_summary_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 413 (ProblemDetail) · 415 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `CdrIndustrialSummaryFullSearchResponse` | `R/cdr_industrial_summary_full_search_response.R` |
| `CdrIndustrialSummaryBatchRequest` | `R/cdr_industrial_summary_batch_request.R` |

### api$exposure_cdr_industrial_api$exposure_list_cdr_industrial_data

List CDR industrial data records

- **Route**: `GET /exposure/use/cdr/industrial`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_list_cdr_industrial_data(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `CdrIndustrialDataListResponse` — `exposure_list_cdr_industrial_data()` returns it; `exposure_list_cdr_industrial_data_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `CdrIndustrialDataListResponse` | `R/cdr_industrial_data_list_response.R` |

### api$exposure_cdr_industrial_api$exposure_list_cdr_industrial_summary

List CDR industrial summary records

- **Route**: `GET /exposure/use/cdr/industrial/summary`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_list_cdr_industrial_summary(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `CdrIndustrialSummaryListResponse` — `exposure_list_cdr_industrial_summary()` returns it; `exposure_list_cdr_industrial_summary_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `CdrIndustrialSummaryListResponse` | `R/cdr_industrial_summary_list_response.R` |

### api$exposure_cdr_industrial_api$exposure_search_cdr_industrial_data_by_cichem_id

Search CDR industrial data by CIChem ID

- **Route**: `GET /exposure/use/cdr/industrial/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_search_cdr_industrial_data_by_cichem_id(cichem_id, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId`
- **Returns**: `CdrIndustrialDataResponse` — `exposure_search_cdr_industrial_data_by_cichem_id()` returns it; `exposure_search_cdr_industrial_data_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `CdrIndustrialDataResponse` | `R/cdr_industrial_data_response.R` |

### api$exposure_cdr_industrial_api$exposure_search_cdr_industrial_summary_by_cichem_id

Search CDR industrial summary by CIChem ID

- **Route**: `GET /exposure/use/cdr/industrial/summary/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_search_cdr_industrial_summary_by_cichem_id(cichem_id, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId`
- **Returns**: `CdrIndustrialSummaryResponse` — `exposure_search_cdr_industrial_summary_by_cichem_id()` returns it; `exposure_search_cdr_industrial_summary_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `CdrIndustrialSummaryResponse` | `R/cdr_industrial_summary_response.R` |
