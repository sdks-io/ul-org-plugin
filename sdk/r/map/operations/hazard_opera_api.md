<!-- Generated file — do not edit; regenerated with the SDK by r-plugin/scripts/make-r-map.mjs. -->

# HazardOPERAApi — operations

Accessor: `api$hazard_opera_api` · Source: `R/hazard_opera_api.R` · Reference: `docs/HazardOPERAApi.md` · 6 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants cover and are otherwise self-contained. `api` is the `chemicalinsights_api` wrapper (see sdk-map.md). Every signature also has a `<name>_with_http_info()` peer with the same arguments. **Type sources** names the file declaring each generated class an operation mentions.

### api$hazard_opera_api$hazard_batch_search_opera_catmos_endpoint_by_cichem_id

Batch find OPERA CatMOS endpoint predictions by cichem_id list

- **Route**: `POST /hazard/models/catmos/search/by-cichem-id`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_batch_search_opera_catmos_endpoint_by_cichem_id(opera_catmos_endpoint_batch_request, projection = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `opera_catmos_endpoint_batch_request` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `opera_catmos_endpoint_batch_request` — body, a `OperaCatmosEndpointBatchRequest` (`OperaCatmosEndpointBatchRequest$new(...)`) or a JSON string (`application/json`) · `projection` — query
- **Returns**: list of `OperaCatmosEndpointProjectionResponse` — `hazard_batch_search_opera_catmos_endpoint_by_cichem_id()` returns it; `hazard_batch_search_opera_catmos_endpoint_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses into a **oneOf wrapper**: `$actual_type` names the model it holds (`OperaCatmosEndpointDetailResponse`, `OperaCatmosEndpointNavigatorResponse`; `projection` decides which) and `$actual_instance` is that model — read `$data` there, not on the wrapper
- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 413 (ProblemDetail) · 415 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `OperaCatmosEndpointProjectionResponse` | `R/opera_catmos_endpoint_projection_response.R` |
| `OperaCatmosEndpointBatchRequest` | `R/opera_catmos_endpoint_batch_request.R` |

### api$hazard_opera_api$hazard_batch_search_opera_cerapp_compara_endpoint_by_cichem_id

Batch find OPERA CERAPP or CoMPARA endpoint predictions by cichem_id list

- **Route**: `POST /hazard/models/compara/search/by-cichem-id`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_batch_search_opera_cerapp_compara_endpoint_by_cichem_id(opera_cerapp_compara_endpoint_batch_request, projection = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `opera_cerapp_compara_endpoint_batch_request` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `opera_cerapp_compara_endpoint_batch_request` — body, a `OperaCerappComparaEndpointBatchRequest` (`OperaCerappComparaEndpointBatchRequest$new(...)`) or a JSON string (`application/json`) · `projection` — query
- **Returns**: list of `OperaCerappComparaEndpointProjectionResponse` — `hazard_batch_search_opera_cerapp_compara_endpoint_by_cichem_id()` returns it; `hazard_batch_search_opera_cerapp_compara_endpoint_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses into a **oneOf wrapper**: `$actual_type` names the model it holds (`OperaCerappComparaEndpointDetailResponse`, `OperaCerappComparaEndpointNavigatorResponse`; `projection` decides which) and `$actual_instance` is that model — read `$data` there, not on the wrapper
- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 413 (ProblemDetail) · 415 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `OperaCerappComparaEndpointProjectionResponse` | `R/opera_cerapp_compara_endpoint_projection_response.R` |
| `OperaCerappComparaEndpointBatchRequest` | `R/opera_cerapp_compara_endpoint_batch_request.R` |

### api$hazard_opera_api$hazard_list_opera_catmos_endpoint

List OperaCatmosEndpoint records

- **Route**: `GET /hazard/models/catmos`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_list_opera_catmos_endpoint(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `OperaCatmosEndpointListResponse` — `hazard_list_opera_catmos_endpoint()` returns it; `hazard_list_opera_catmos_endpoint_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `OperaCatmosEndpointListResponse` | `R/opera_catmos_endpoint_list_response.R` |

### api$hazard_opera_api$hazard_list_opera_cerapp_compara_endpoint

List OperaCerappComparaEndpoint records

- **Route**: `GET /hazard/models/compara`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_list_opera_cerapp_compara_endpoint(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `OperaCerappComparaEndpointListResponse` — `hazard_list_opera_cerapp_compara_endpoint()` returns it; `hazard_list_opera_cerapp_compara_endpoint_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `OperaCerappComparaEndpointListResponse` | `R/opera_cerapp_compara_endpoint_list_response.R` |

### api$hazard_opera_api$hazard_search_opera_catmos_endpoint_by_cichem_id

Find OPERA CatMOS endpoint predictions by cichem_id

- **Route**: `GET /hazard/models/catmos/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_search_opera_catmos_endpoint_by_cichem_id(cichem_id, projection = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns**: list of `OperaCatmosEndpointProjectionResponse` — `hazard_search_opera_catmos_endpoint_by_cichem_id()` returns it; `hazard_search_opera_catmos_endpoint_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses into a **oneOf wrapper**: `$actual_type` names the model it holds (`OperaCatmosEndpointDetailResponse`, `OperaCatmosEndpointNavigatorResponse`; `projection` decides which) and `$actual_instance` is that model — read `$data` there, not on the wrapper
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `OperaCatmosEndpointProjectionResponse` | `R/opera_catmos_endpoint_projection_response.R` |

### api$hazard_opera_api$hazard_search_opera_cerapp_compara_endpoint_by_cichem_id

Find OPERA CERAPP or CoMPARA endpoint predictions by cichem_id

- **Route**: `GET /hazard/models/compara/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_search_opera_cerapp_compara_endpoint_by_cichem_id(cichem_id, projection = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns**: list of `OperaCerappComparaEndpointProjectionResponse` — `hazard_search_opera_cerapp_compara_endpoint_by_cichem_id()` returns it; `hazard_search_opera_cerapp_compara_endpoint_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses into a **oneOf wrapper**: `$actual_type` names the model it holds (`OperaCerappComparaEndpointDetailResponse`, `OperaCerappComparaEndpointNavigatorResponse`; `projection` decides which) and `$actual_instance` is that model — read `$data` there, not on the wrapper
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `OperaCerappComparaEndpointProjectionResponse` | `R/opera_cerapp_compara_endpoint_projection_response.R` |
