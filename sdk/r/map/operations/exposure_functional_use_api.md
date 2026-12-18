<!-- Generated file — do not edit; regenerated with the SDK by r-plugin/scripts/make-r-map.mjs. -->

# ExposureFunctionalUseApi — operations

Accessor: `api$exposure_functional_use_api` · Source: `R/exposure_functional_use_api.R` · Reference: `docs/ExposureFunctionalUseApi.md` · 6 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants cover and are otherwise self-contained. `api` is the `chemicalinsights_api` wrapper (see sdk-map.md). Every signature also has a `<name>_with_http_info()` peer with the same arguments. **Type sources** names the file declaring each generated class an operation mentions.

### api$exposure_functional_use_api$exposure_batch_search_collected_functional_use_by_cichem_id

Batch search collected functional use data by cichem_id

- **Route**: `POST /exposure/use/functional/collected/search/by-cichem-id`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_batch_search_collected_functional_use_by_cichem_id(functional_use_batch_request, data_file = NULL, ..., .parse = TRUE)`
  - required: `functional_use_batch_request` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `functional_use_batch_request` — body, a `FunctionalUseBatchRequest` (`FunctionalUseBatchRequest$new(...)`) or a JSON string (`application/json`)
- **Returns**: `FunctionalUseFullSearchResponse` — `exposure_batch_search_collected_functional_use_by_cichem_id()` returns it; `exposure_batch_search_collected_functional_use_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 413 (ProblemDetail) · 415 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `FunctionalUseFullSearchResponse` | `R/functional_use_full_search_response.R` |
| `FunctionalUseBatchRequest` | `R/functional_use_batch_request.R` |

### api$exposure_functional_use_api$exposure_batch_search_predicted_functional_use_by_cichem_id

Batch search predicted functional use by cichem_id

- **Route**: `POST /exposure/use/functional/predicted/search/by-cichem-id`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_batch_search_predicted_functional_use_by_cichem_id(predicted_functional_use_batch_request, data_file = NULL, ..., .parse = TRUE)`
  - required: `predicted_functional_use_batch_request` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `predicted_functional_use_batch_request` — body, a `PredictedFunctionalUseBatchRequest` (`PredictedFunctionalUseBatchRequest$new(...)`) or a JSON string (`application/json`)
- **Returns**: `PredictedFunctionalUseFullSearchResponse` — `exposure_batch_search_predicted_functional_use_by_cichem_id()` returns it; `exposure_batch_search_predicted_functional_use_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 413 (ProblemDetail) · 415 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `PredictedFunctionalUseFullSearchResponse` | `R/predicted_functional_use_full_search_response.R` |
| `PredictedFunctionalUseBatchRequest` | `R/predicted_functional_use_batch_request.R` |

### api$exposure_functional_use_api$exposure_list_collected_functional_use

List collected functional use records

- **Route**: `GET /exposure/use/functional/collected`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_list_collected_functional_use(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `FunctionalUseListResponse` — `exposure_list_collected_functional_use()` returns it; `exposure_list_collected_functional_use_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `FunctionalUseListResponse` | `R/functional_use_list_response.R` |

### api$exposure_functional_use_api$exposure_list_predicted_functional_use

List predicted functional use records

- **Route**: `GET /exposure/use/functional/predicted`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_list_predicted_functional_use(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `PredictedFunctionalUseListResponse` — `exposure_list_predicted_functional_use()` returns it; `exposure_list_predicted_functional_use_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `PredictedFunctionalUseListResponse` | `R/predicted_functional_use_list_response.R` |

### api$exposure_functional_use_api$exposure_search_collected_functional_use_by_cichem_id

Search collected functional use data by CIChem ID

- **Route**: `GET /exposure/use/functional/collected/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_search_collected_functional_use_by_cichem_id(cichem_id, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId`
- **Returns**: `FunctionalUseResponse` — `exposure_search_collected_functional_use_by_cichem_id()` returns it; `exposure_search_collected_functional_use_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `FunctionalUseResponse` | `R/functional_use_response.R` |

### api$exposure_functional_use_api$exposure_search_predicted_functional_use_by_cichem_id

Search predicted functional use data by CIChem ID

- **Route**: `GET /exposure/use/functional/predicted/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_search_predicted_functional_use_by_cichem_id(cichem_id, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId`
- **Returns**: `PredictedFunctionalUseResponse` — `exposure_search_predicted_functional_use_by_cichem_id()` returns it; `exposure_search_predicted_functional_use_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `PredictedFunctionalUseResponse` | `R/predicted_functional_use_response.R` |
