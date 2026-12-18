<!-- Generated file — do not edit; regenerated with the SDK by r-plugin/scripts/make-r-map.mjs. -->

# ExposureIVIVEApi — operations

Accessor: `api$exposure_ivive_api` · Source: `R/exposure_ivive_api.R` · Reference: `docs/ExposureIVIVEApi.md` · 6 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants cover and are otherwise self-contained. `api` is the `chemicalinsights_api` wrapper (see sdk-map.md). Every signature also has a `<name>_with_http_info()` peer with the same arguments. **Type sources** names the file declaring each generated class an operation mentions.

### api$exposure_ivive_api$exposure_batch_search_ivive_by_cichem_id

Batch search IVIVE data by CiChem ID

- **Route**: `POST /exposure/ivive/search/by-cichem-id`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_batch_search_ivive_by_cichem_id(ivive_batch_request, data_file = NULL, ..., .parse = TRUE)`
  - required: `ivive_batch_request` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `ivive_batch_request` — body, a `IviveBatchRequest` (`IviveBatchRequest$new(...)`) or a JSON string (`application/json`)
- **Returns**: list of `IviveFullResponse` — `exposure_batch_search_ivive_by_cichem_id()` returns it; `exposure_batch_search_ivive_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 413 (ProblemDetail) · 415 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `IviveFullResponse` | `R/ivive_full_response.R` |
| `IviveBatchRequest` | `R/ivive_batch_request.R` |

### api$exposure_ivive_api$exposure_batch_search_ivive_chemical_by_cichem_id

Batch search IVIVE chemicals by cichem_id values

- **Route**: `POST /exposure/ivive/chemicals/search/by-cichem-id`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_batch_search_ivive_chemical_by_cichem_id(ivive_chemical_batch_request, projection = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `ivive_chemical_batch_request` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `ivive_chemical_batch_request` — body, a `IviveChemicalBatchRequest` (`IviveChemicalBatchRequest$new(...)`) or a JSON string (`application/json`) · `projection` — query
- **Returns**: list of `IviveChemicalProjectionResponse` — `exposure_batch_search_ivive_chemical_by_cichem_id()` returns it; `exposure_batch_search_ivive_chemical_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses into a **oneOf wrapper**: `$actual_type` names the model it holds (`IviveChemicalDetailResponse`, `IviveChemicalNavigatorResponse`; `projection` decides which) and `$actual_instance` is that model — read `$data` there, not on the wrapper
- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 413 (ProblemDetail) · 415 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `IviveChemicalProjectionResponse` | `R/ivive_chemical_projection_response.R` |
| `IviveChemicalBatchRequest` | `R/ivive_chemical_batch_request.R` |

### api$exposure_ivive_api$exposure_list_ivive

List IVIVE records

- **Route**: `GET /exposure/ivive`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_list_ivive(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `IviveListResponse` — `exposure_list_ivive()` returns it; `exposure_list_ivive_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `IviveListResponse` | `R/ivive_list_response.R` |

### api$exposure_ivive_api$exposure_list_ivive_chemical

List IVIVE chemical property records

- **Route**: `GET /exposure/ivive/chemicals`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_list_ivive_chemical(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `IviveChemicalListResponse` — `exposure_list_ivive_chemical()` returns it; `exposure_list_ivive_chemical_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `IviveChemicalListResponse` | `R/ivive_chemical_list_response.R` |

### api$exposure_ivive_api$exposure_search_ivive_by_cichem_id

Search IVIVE data by CiChem ID

- **Route**: `GET /exposure/ivive/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_search_ivive_by_cichem_id(cichem_id, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId`
- **Returns**: list of `IviveFullResponse` — `exposure_search_ivive_by_cichem_id()` returns it; `exposure_search_ivive_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `IviveFullResponse` | `R/ivive_full_response.R` |

### api$exposure_ivive_api$exposure_search_ivive_chemical_by_cichem_id

Search IVIVE chemicals by cichem_id

- **Route**: `GET /exposure/ivive/chemicals/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_search_ivive_chemical_by_cichem_id(cichem_id, projection = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns**: list of `IviveChemicalProjectionResponse` — `exposure_search_ivive_chemical_by_cichem_id()` returns it; `exposure_search_ivive_chemical_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses into a **oneOf wrapper**: `$actual_type` names the model it holds (`IviveChemicalDetailResponse`, `IviveChemicalNavigatorResponse`; `projection` decides which) and `$actual_instance` is that model — read `$data` there, not on the wrapper
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `IviveChemicalProjectionResponse` | `R/ivive_chemical_projection_response.R` |
