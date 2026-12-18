<!-- Generated file — do not edit; regenerated with the SDK by r-plugin/scripts/make-r-map.mjs. -->

# HazardToxCastApi — operations

Accessor: `api$hazard_tox_cast_api` · Source: `R/hazard_tox_cast_api.R` · Reference: `docs/HazardToxCastApi.md` · 6 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants cover and are otherwise self-contained. `api` is the `chemicalinsights_api` wrapper (see sdk-map.md). Every signature also has a `<name>_with_http_info()` peer with the same arguments. **Type sources** names the file declaring each generated class an operation mentions.

### api$hazard_tox_cast_api$hazard_batch_search_toxcast_ar_pathway_model_by_cichem_id

Batch search ToxCast AR pathway models by CIChem IDs

- **Route**: `POST /hazard/models/toxcast/ar/search/by-cichem-id`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_batch_search_toxcast_ar_pathway_model_by_cichem_id(toxcast_ar_pathway_model_batch_request, projection = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `toxcast_ar_pathway_model_batch_request` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `toxcast_ar_pathway_model_batch_request` — body, a `ToxcastArPathwayModelBatchRequest` (`ToxcastArPathwayModelBatchRequest$new(...)`) or a JSON string (`application/json`) · `projection` — query
- **Returns**: list of `ToxcastArPathwayModelProjectionResponse` — `hazard_batch_search_toxcast_ar_pathway_model_by_cichem_id()` returns it; `hazard_batch_search_toxcast_ar_pathway_model_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses into a **oneOf wrapper**: `$actual_type` names the model it holds (`ToxcastArPathwayModelDetailResponse`, `ToxcastArPathwayModelNavigatorResponse`; `projection` decides which) and `$actual_instance` is that model — read `$data` there, not on the wrapper
- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 413 (ProblemDetail) · 415 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ToxcastArPathwayModelProjectionResponse` | `R/toxcast_ar_pathway_model_projection_response.R` |
| `ToxcastArPathwayModelBatchRequest` | `R/toxcast_ar_pathway_model_batch_request.R` |

### api$hazard_tox_cast_api$hazard_batch_search_toxcast_er_pathway_model_by_cichem_id

Batch search ToxCast ER pathway models by CIChem IDs

- **Route**: `POST /hazard/models/toxcast/er/search/by-cichem-id`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_batch_search_toxcast_er_pathway_model_by_cichem_id(toxcast_er_pathway_model_batch_request, projection = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `toxcast_er_pathway_model_batch_request` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `toxcast_er_pathway_model_batch_request` — body, a `ToxcastErPathwayModelBatchRequest` (`ToxcastErPathwayModelBatchRequest$new(...)`) or a JSON string (`application/json`) · `projection` — query
- **Returns**: list of `ToxcastErPathwayModelProjectionResponse` — `hazard_batch_search_toxcast_er_pathway_model_by_cichem_id()` returns it; `hazard_batch_search_toxcast_er_pathway_model_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses into a **oneOf wrapper**: `$actual_type` names the model it holds (`ToxcastErPathwayModelDetailResponse`, `ToxcastErPathwayModelNavigatorResponse`; `projection` decides which) and `$actual_instance` is that model — read `$data` there, not on the wrapper
- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 413 (ProblemDetail) · 415 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ToxcastErPathwayModelProjectionResponse` | `R/toxcast_er_pathway_model_projection_response.R` |
| `ToxcastErPathwayModelBatchRequest` | `R/toxcast_er_pathway_model_batch_request.R` |

### api$hazard_tox_cast_api$hazard_list_toxcast_ar_pathway_model

List ToxcastArPathwayModel records

- **Route**: `GET /hazard/models/toxcast/ar`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_list_toxcast_ar_pathway_model(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `ToxcastArPathwayModelListResponse` — `hazard_list_toxcast_ar_pathway_model()` returns it; `hazard_list_toxcast_ar_pathway_model_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ToxcastArPathwayModelListResponse` | `R/toxcast_ar_pathway_model_list_response.R` |

### api$hazard_tox_cast_api$hazard_list_toxcast_er_pathway_model

List ToxcastErPathwayModel records

- **Route**: `GET /hazard/models/toxcast/er`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_list_toxcast_er_pathway_model(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `ToxcastErPathwayModelListResponse` — `hazard_list_toxcast_er_pathway_model()` returns it; `hazard_list_toxcast_er_pathway_model_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ToxcastErPathwayModelListResponse` | `R/toxcast_er_pathway_model_list_response.R` |

### api$hazard_tox_cast_api$hazard_search_toxcast_ar_pathway_model_by_cichem_id

Find ToxCast AR pathway models by CIChem ID

- **Route**: `GET /hazard/models/toxcast/ar/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_search_toxcast_ar_pathway_model_by_cichem_id(cichem_id, projection = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns**: list of `ToxcastArPathwayModelProjectionResponse` — `hazard_search_toxcast_ar_pathway_model_by_cichem_id()` returns it; `hazard_search_toxcast_ar_pathway_model_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses into a **oneOf wrapper**: `$actual_type` names the model it holds (`ToxcastArPathwayModelDetailResponse`, `ToxcastArPathwayModelNavigatorResponse`; `projection` decides which) and `$actual_instance` is that model — read `$data` there, not on the wrapper
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ToxcastArPathwayModelProjectionResponse` | `R/toxcast_ar_pathway_model_projection_response.R` |

### api$hazard_tox_cast_api$hazard_search_toxcast_er_pathway_model_by_cichem_id

Find ToxCast ER pathway models by CIChem ID

- **Route**: `GET /hazard/models/toxcast/er/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_search_toxcast_er_pathway_model_by_cichem_id(cichem_id, projection = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns**: list of `ToxcastErPathwayModelProjectionResponse` — `hazard_search_toxcast_er_pathway_model_by_cichem_id()` returns it; `hazard_search_toxcast_er_pathway_model_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses into a **oneOf wrapper**: `$actual_type` names the model it holds (`ToxcastErPathwayModelDetailResponse`, `ToxcastErPathwayModelNavigatorResponse`; `projection` decides which) and `$actual_instance` is that model — read `$data` there, not on the wrapper
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ToxcastErPathwayModelProjectionResponse` | `R/toxcast_er_pathway_model_projection_response.R` |
