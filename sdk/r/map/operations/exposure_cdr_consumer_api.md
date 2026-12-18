<!-- Generated file — do not edit; regenerated with the SDK by r-plugin/scripts/make-r-map.mjs. -->

# ExposureCDRConsumerApi — operations

Accessor: `api$exposure_cdr_consumer_api` · Source: `R/exposure_cdr_consumer_api.R` · Reference: `docs/ExposureCDRConsumerApi.md` · 6 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants cover and are otherwise self-contained. `api` is the `chemicalinsights_api` wrapper (see sdk-map.md). Every signature also has a `<name>_with_http_info()` peer with the same arguments. **Type sources** names the file declaring each generated class an operation mentions.

### api$exposure_cdr_consumer_api$exposure_batch_search_cdr_consumer_data_by_cichem_id

Batch search CDR consumer data by cichem_id

- **Route**: `POST /exposure/use/cdr/consumer/search/by-cichem-id`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_batch_search_cdr_consumer_data_by_cichem_id(cdr_consumer_data_batch_request, data_file = NULL, ..., .parse = TRUE)`
  - required: `cdr_consumer_data_batch_request` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cdr_consumer_data_batch_request` — body, a `CdrConsumerDataBatchRequest` (`CdrConsumerDataBatchRequest$new(...)`) or a JSON string (`application/json`)
- **Returns**: `CdrConsumerDataFullSearchResponse` — `exposure_batch_search_cdr_consumer_data_by_cichem_id()` returns it; `exposure_batch_search_cdr_consumer_data_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 413 (ProblemDetail) · 415 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `CdrConsumerDataFullSearchResponse` | `R/cdr_consumer_data_full_search_response.R` |
| `CdrConsumerDataBatchRequest` | `R/cdr_consumer_data_batch_request.R` |

### api$exposure_cdr_consumer_api$exposure_batch_search_cdr_consumer_summary_by_cichem_id

Batch search CDR consumer summary by cichem_id

- **Route**: `POST /exposure/use/cdr/consumer/summary/search/by-cichem-id`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_batch_search_cdr_consumer_summary_by_cichem_id(cdr_consumer_summary_batch_request, data_file = NULL, ..., .parse = TRUE)`
  - required: `cdr_consumer_summary_batch_request` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cdr_consumer_summary_batch_request` — body, a `CdrConsumerSummaryBatchRequest` (`CdrConsumerSummaryBatchRequest$new(...)`) or a JSON string (`application/json`)
- **Returns**: `CdrConsumerSummaryFullSearchResponse` — `exposure_batch_search_cdr_consumer_summary_by_cichem_id()` returns it; `exposure_batch_search_cdr_consumer_summary_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 413 (ProblemDetail) · 415 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `CdrConsumerSummaryFullSearchResponse` | `R/cdr_consumer_summary_full_search_response.R` |
| `CdrConsumerSummaryBatchRequest` | `R/cdr_consumer_summary_batch_request.R` |

### api$exposure_cdr_consumer_api$exposure_list_cdr_consumer_data

List CDR consumer data records

- **Route**: `GET /exposure/use/cdr/consumer`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_list_cdr_consumer_data(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `CdrConsumerDataListResponse` — `exposure_list_cdr_consumer_data()` returns it; `exposure_list_cdr_consumer_data_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `CdrConsumerDataListResponse` | `R/cdr_consumer_data_list_response.R` |

### api$exposure_cdr_consumer_api$exposure_list_cdr_consumer_summary

List CDR consumer summary records

- **Route**: `GET /exposure/use/cdr/consumer/summary`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_list_cdr_consumer_summary(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `CdrConsumerSummaryListResponse` — `exposure_list_cdr_consumer_summary()` returns it; `exposure_list_cdr_consumer_summary_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `CdrConsumerSummaryListResponse` | `R/cdr_consumer_summary_list_response.R` |

### api$exposure_cdr_consumer_api$exposure_search_cdr_consumer_data_by_cichem_id

Search CDR consumer data by CIChem ID

- **Route**: `GET /exposure/use/cdr/consumer/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_search_cdr_consumer_data_by_cichem_id(cichem_id, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId`
- **Returns**: `CdrConsumerDataResponse` — `exposure_search_cdr_consumer_data_by_cichem_id()` returns it; `exposure_search_cdr_consumer_data_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `CdrConsumerDataResponse` | `R/cdr_consumer_data_response.R` |

### api$exposure_cdr_consumer_api$exposure_search_cdr_consumer_summary_by_cichem_id

Search CDR consumer summary by CIChem ID

- **Route**: `GET /exposure/use/cdr/consumer/summary/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_search_cdr_consumer_summary_by_cichem_id(cichem_id, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId`
- **Returns**: `CdrConsumerSummaryResponse` — `exposure_search_cdr_consumer_summary_by_cichem_id()` returns it; `exposure_search_cdr_consumer_summary_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `CdrConsumerSummaryResponse` | `R/cdr_consumer_summary_response.R` |
