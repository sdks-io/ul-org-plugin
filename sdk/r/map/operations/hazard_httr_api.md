<!-- Generated file — do not edit; regenerated with the SDK by r-plugin/scripts/make-r-map.mjs. -->

# HazardHTTRApi — operations

Accessor: `api$hazard_httr_api` · Source: `R/hazard_httr_api.R` · Reference: `docs/HazardHTTRApi.md` · 6 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants cover and are otherwise self-contained. `api` is the `chemicalinsights_api` wrapper (see sdk-map.md). Every signature also has a `<name>_with_http_info()` peer with the same arguments. **Type sources** names the file declaring each generated class an operation mentions.

### api$hazard_httr_api$hazard_batch_search_httr_pod_by_cichem_id

Batch search HTTR POD by cichem_id

- **Route**: `POST /hazard/profiling/httr/pod/search/by-cichem-id`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_batch_search_httr_pod_by_cichem_id(httr_pod_batch_request, projection = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `httr_pod_batch_request` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `httr_pod_batch_request` — body, a `HttrPodBatchRequest` (`HttrPodBatchRequest$new(...)`) or a JSON string (`application/json`) · `projection` — query
- **Returns**: list of `HttrPodProjectionResponse` — `hazard_batch_search_httr_pod_by_cichem_id()` returns it; `hazard_batch_search_httr_pod_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: unparseable — the model cannot hold the body (found against production); call with `.parse = FALSE`
- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 413 (ProblemDetail) · 415 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `HttrPodProjectionResponse` | `R/httr_pod_projection_response.R` |
| `HttrPodBatchRequest` | `R/httr_pod_batch_request.R` |

### api$hazard_httr_api$hazard_batch_search_httr_signature_by_cichem_id

Batch search HTTR signature by cichem_id

- **Route**: `POST /hazard/profiling/httr/signature/search/by-cichem-id`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_batch_search_httr_signature_by_cichem_id(httr_signature_batch_request, projection = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `httr_signature_batch_request` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `httr_signature_batch_request` — body, a `HttrSignatureBatchRequest` (`HttrSignatureBatchRequest$new(...)`) or a JSON string (`application/json`) · `projection` — query
- **Returns**: list of `HttrSignatureProjectionResponse` — `hazard_batch_search_httr_signature_by_cichem_id()` returns it; `hazard_batch_search_httr_signature_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses into a **oneOf wrapper**: `$actual_type` names the model it holds (`HttrSignatureDetailResponse`, `HttrSignatureNavigatorWrapperResponse`; `projection` decides which) and `$actual_instance` is that model — read `$data` there, not on the wrapper
- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 413 (ProblemDetail) · 415 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `HttrSignatureProjectionResponse` | `R/httr_signature_projection_response.R` |
| `HttrSignatureBatchRequest` | `R/httr_signature_batch_request.R` |

### api$hazard_httr_api$hazard_list_httr_pod

List HTTR POD records

- **Route**: `GET /hazard/profiling/httr/pod`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_list_httr_pod(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `HttrPodListResponse` — `hazard_list_httr_pod()` returns it; `hazard_list_httr_pod_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: unparseable — the model cannot hold the body (found against production); call with `.parse = FALSE`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `HttrPodListResponse` | `R/httr_pod_list_response.R` |

### api$hazard_httr_api$hazard_list_httr_signature

List HTTR signature records

- **Route**: `GET /hazard/profiling/httr/signature`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_list_httr_signature(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `HttrSignatureListResponse` — `hazard_list_httr_signature()` returns it; `hazard_list_httr_signature_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `HttrSignatureListResponse` | `R/httr_signature_list_response.R` |

### api$hazard_httr_api$hazard_search_httr_pod_by_cichem_id

Search HTTR POD by cichem_id

- **Route**: `GET /hazard/profiling/httr/pod/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_search_httr_pod_by_cichem_id(cichem_id, projection = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns**: list of `HttrPodProjectionResponse` — `hazard_search_httr_pod_by_cichem_id()` returns it; `hazard_search_httr_pod_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses into a **oneOf wrapper**: `$actual_type` names the model it holds (`HttrPodDetailResponse`, `HttrPodNavigatorResponse`; `projection` decides which) and `$actual_instance` is that model — read `$data` there, not on the wrapper
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `HttrPodProjectionResponse` | `R/httr_pod_projection_response.R` |

### api$hazard_httr_api$hazard_search_httr_signature_by_cichem_id

Search HTTR signature by cichem_id

- **Route**: `GET /hazard/profiling/httr/signature/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_search_httr_signature_by_cichem_id(cichem_id, projection = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns**: list of `HttrSignatureProjectionResponse` — `hazard_search_httr_signature_by_cichem_id()` returns it; `hazard_search_httr_signature_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses into a **oneOf wrapper**: `$actual_type` names the model it holds (`HttrSignatureDetailResponse`, `HttrSignatureNavigatorWrapperResponse`; `projection` decides which) and `$actual_instance` is that model — read `$data` there, not on the wrapper
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `HttrSignatureProjectionResponse` | `R/httr_signature_projection_response.R` |
