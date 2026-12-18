<!-- Generated file — do not edit; regenerated with the SDK by r-plugin/scripts/make-r-map.mjs. -->

# ExposureEmissionApi — operations

Accessor: `api$exposure_emission_api` · Source: `R/exposure_emission_api.R` · Reference: `docs/ExposureEmissionApi.md` · 9 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants cover and are otherwise self-contained. `api` is the `chemicalinsights_api` wrapper (see sdk-map.md). Every signature also has a `<name>_with_http_info()` peer with the same arguments. **Type sources** names the file declaring each generated class an operation mentions.

### api$exposure_emission_api$exposure_batch_search_emission_by_cichem_id

Batch search emissions by chemical IDs

- **Route**: `POST /exposure/emission/search/by-cichem-id`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_batch_search_emission_by_cichem_id(emission_cichem_id_batch_request, projection = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `emission_cichem_id_batch_request` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `emission_cichem_id_batch_request` — body, a `EmissionCichemIdBatchRequest` (`EmissionCichemIdBatchRequest$new(...)`) or a JSON string (`application/json`) · `projection` — query
- **Returns**: list of `EmissionProjectionResponse` — `exposure_batch_search_emission_by_cichem_id()` returns it; `exposure_batch_search_emission_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses into a **oneOf wrapper**: `$actual_type` names the model it holds (`EmissionDetailResponse`, `NavigatorEmissionSummaryResponse`; `projection` decides which) and `$actual_instance` is that model — read `$data` there, not on the wrapper
- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 413 (ProblemDetail) · 415 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `EmissionProjectionResponse` | `R/emission_projection_response.R` |
| `EmissionCichemIdBatchRequest` | `R/emission_cichem_id_batch_request.R` |

### api$exposure_emission_api$exposure_batch_search_predicted_emission_by_cichem_id

Batch search predicted emissions by chemical IDs

- **Route**: `POST /exposure/emission/predicted/search/by-cichem-id`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_batch_search_predicted_emission_by_cichem_id(emission_cichem_id_batch_request, projection = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `emission_cichem_id_batch_request` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `emission_cichem_id_batch_request` — body, a `EmissionCichemIdBatchRequest` (`EmissionCichemIdBatchRequest$new(...)`) or a JSON string (`application/json`) · `projection` — query
- **Returns**: list of `PredictedEmissionProjectionResponse` — `exposure_batch_search_predicted_emission_by_cichem_id()` returns it; `exposure_batch_search_predicted_emission_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses into a **oneOf wrapper**: `$actual_type` names the model it holds (`NavigatorEmissionSummaryResponse`, `PredictedEmissionDetailResponse`; `projection` decides which) and `$actual_instance` is that model — read `$data` there, not on the wrapper
- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 413 (ProblemDetail) · 415 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `PredictedEmissionProjectionResponse` | `R/predicted_emission_projection_response.R` |
| `EmissionCichemIdBatchRequest` | `R/emission_cichem_id_batch_request.R` |

### api$exposure_emission_api$exposure_batch_search_production_use_by_cichem_id

Batch search production and use records by chemical IDs

- **Route**: `POST /exposure/emission/production-use/search/by-cichem-id`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_batch_search_production_use_by_cichem_id(emission_cichem_id_batch_request, projection = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `emission_cichem_id_batch_request` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `emission_cichem_id_batch_request` — body, a `EmissionCichemIdBatchRequest` (`EmissionCichemIdBatchRequest$new(...)`) or a JSON string (`application/json`) · `projection` — query
- **Returns**: list of `ProductionUseProjectionResponse` — `exposure_batch_search_production_use_by_cichem_id()` returns it; `exposure_batch_search_production_use_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses into a **oneOf wrapper**: `$actual_type` names the model it holds (`NavigatorEmissionSummaryResponse`, `NavigatorProdVolResponse`, `ProductionUseDetailResponse`; `projection` decides which) and `$actual_instance` is that model — read `$data` there, not on the wrapper
- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 413 (ProblemDetail) · 415 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ProductionUseProjectionResponse` | `R/production_use_projection_response.R` |
| `EmissionCichemIdBatchRequest` | `R/emission_cichem_id_batch_request.R` |

### api$exposure_emission_api$exposure_list_emission

List emissions

- **Route**: `GET /exposure/emission`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_list_emission(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `EmissionListResponse` — `exposure_list_emission()` returns it; `exposure_list_emission_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `EmissionListResponse` | `R/emission_list_response.R` |

### api$exposure_emission_api$exposure_list_predicted_emission

List predicted emissions

- **Route**: `GET /exposure/emission/predicted`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_list_predicted_emission(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `PredictedEmissionListResponse` — `exposure_list_predicted_emission()` returns it; `exposure_list_predicted_emission_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `PredictedEmissionListResponse` | `R/predicted_emission_list_response.R` |

### api$exposure_emission_api$exposure_list_production_use

List production use records

- **Route**: `GET /exposure/emission/production-use`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_list_production_use(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `ProductionUseListResponse` — `exposure_list_production_use()` returns it; `exposure_list_production_use_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ProductionUseListResponse` | `R/production_use_list_response.R` |

### api$exposure_emission_api$exposure_search_emission_by_cichem_id

Search emissions by chemical ID

- **Route**: `GET /exposure/emission/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_search_emission_by_cichem_id(cichem_id, projection = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns**: list of `EmissionProjectionResponse` — `exposure_search_emission_by_cichem_id()` returns it; `exposure_search_emission_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses into a **oneOf wrapper**: `$actual_type` names the model it holds (`EmissionDetailResponse`, `NavigatorEmissionSummaryResponse`; `projection` decides which) and `$actual_instance` is that model — read `$data` there, not on the wrapper
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `EmissionProjectionResponse` | `R/emission_projection_response.R` |

### api$exposure_emission_api$exposure_search_predicted_emission_by_cichem_id

Search predicted emissions by chemical ID

- **Route**: `GET /exposure/emission/predicted/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_search_predicted_emission_by_cichem_id(cichem_id, projection = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns**: list of `EmissionProjectionResponse` — `exposure_search_predicted_emission_by_cichem_id()` returns it; `exposure_search_predicted_emission_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses into a **oneOf wrapper**: `$actual_type` names the model it holds (`EmissionDetailResponse`, `NavigatorEmissionSummaryResponse`; `projection` decides which) and `$actual_instance` is that model — read `$data` there, not on the wrapper
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `EmissionProjectionResponse` | `R/emission_projection_response.R` |

### api$exposure_emission_api$exposure_search_production_use_by_cichem_id

Search production and use records by chemical ID

- **Route**: `GET /exposure/emission/production-use/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_search_production_use_by_cichem_id(cichem_id, projection = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns**: list of `ProductionUseProjectionResponse` — `exposure_search_production_use_by_cichem_id()` returns it; `exposure_search_production_use_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses into a **oneOf wrapper**: `$actual_type` names the model it holds (`NavigatorEmissionSummaryResponse`, `NavigatorProdVolResponse`, `ProductionUseDetailResponse`; `projection` decides which) and `$actual_instance` is that model — read `$data` there, not on the wrapper
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ProductionUseProjectionResponse` | `R/production_use_projection_response.R` |
