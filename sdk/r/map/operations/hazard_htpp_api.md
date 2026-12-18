<!-- Generated file — do not edit; regenerated with the SDK by r-plugin/scripts/make-r-map.mjs. -->

# HazardHTPPApi — operations

Accessor: `api$hazard_htpp_api` · Source: `R/hazard_htpp_api.R` · Reference: `docs/HazardHTPPApi.md` · 9 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants cover and are otherwise self-contained. `api` is the `chemicalinsights_api` wrapper (see sdk-map.md). Every signature also has a `<name>_with_http_info()` peer with the same arguments. **Type sources** names the file declaring each generated class an operation mentions.

### api$hazard_htpp_api$hazard_batch_search_htpp_category_by_cichem_id

Batch search HTPP category by cichem_id

- **Route**: `POST /hazard/profiling/htpp/category/search/by-cichem-id`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_batch_search_htpp_category_by_cichem_id(htpp_category_batch_request, data_file = NULL, ..., .parse = TRUE)`
  - required: `htpp_category_batch_request` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `htpp_category_batch_request` — body, a `HtppCategoryBatchRequest` (`HtppCategoryBatchRequest$new(...)`) or a JSON string (`application/json`)
- **Returns**: list of `HtppCategoryResponse` — `hazard_batch_search_htpp_category_by_cichem_id()` returns it; `hazard_batch_search_htpp_category_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 413 (ProblemDetail) · 415 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `HtppCategoryResponse` | `R/htpp_category_response.R` |
| `HtppCategoryBatchRequest` | `R/htpp_category_batch_request.R` |

### api$hazard_htpp_api$hazard_batch_search_htpp_feature_by_cichem_id

Batch search HTPP feature by cichem_id

- **Route**: `POST /hazard/profiling/htpp/feature/search/by-cichem-id`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_batch_search_htpp_feature_by_cichem_id(htpp_feature_batch_request, projection = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `htpp_feature_batch_request` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `htpp_feature_batch_request` — body, a `HtppFeatureBatchRequest` (`HtppFeatureBatchRequest$new(...)`) or a JSON string (`application/json`) · `projection` — query
- **Returns**: list of `HtppFeatureProjectionResponse` — `hazard_batch_search_htpp_feature_by_cichem_id()` returns it; `hazard_batch_search_htpp_feature_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: unparseable — the model cannot hold the body (found against production); call with `.parse = FALSE`
- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 413 (ProblemDetail) · 415 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `HtppFeatureProjectionResponse` | `R/htpp_feature_projection_response.R` |
| `HtppFeatureBatchRequest` | `R/htpp_feature_batch_request.R` |

### api$hazard_htpp_api$hazard_batch_search_htpp_pod_by_cichem_id

Batch search HTPP POD by cichem_id

- **Route**: `POST /hazard/profiling/htpp/pod/search/by-cichem-id`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_batch_search_htpp_pod_by_cichem_id(htpp_pod_batch_request, projection = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `htpp_pod_batch_request` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `htpp_pod_batch_request` — body, a `HtppPodBatchRequest` (`HtppPodBatchRequest$new(...)`) or a JSON string (`application/json`) · `projection` — query
- **Returns**: list of `HtppPodProjectionResponse` — `hazard_batch_search_htpp_pod_by_cichem_id()` returns it; `hazard_batch_search_htpp_pod_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: unparseable — the model cannot hold the body (found against production); call with `.parse = FALSE`
- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 413 (ProblemDetail) · 415 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `HtppPodProjectionResponse` | `R/htpp_pod_projection_response.R` |
| `HtppPodBatchRequest` | `R/htpp_pod_batch_request.R` |

### api$hazard_htpp_api$hazard_list_htpp_category

List HTPP category records

- **Route**: `GET /hazard/profiling/htpp/category`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_list_htpp_category(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `HtppCategoryListResponse` — `hazard_list_htpp_category()` returns it; `hazard_list_htpp_category_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `HtppCategoryListResponse` | `R/htpp_category_list_response.R` |

### api$hazard_htpp_api$hazard_list_htpp_feature

List HTPP feature records

- **Route**: `GET /hazard/profiling/htpp/feature`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_list_htpp_feature(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `HtppFeatureListResponse` — `hazard_list_htpp_feature()` returns it; `hazard_list_htpp_feature_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: unparseable — the model cannot hold the body (found against production); call with `.parse = FALSE`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `HtppFeatureListResponse` | `R/htpp_feature_list_response.R` |

### api$hazard_htpp_api$hazard_list_htpp_pod

List HTPP POD records

- **Route**: `GET /hazard/profiling/htpp/pod`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_list_htpp_pod(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `HtppPodListResponse` — `hazard_list_htpp_pod()` returns it; `hazard_list_htpp_pod_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: unparseable — the model cannot hold the body (found against production); call with `.parse = FALSE`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `HtppPodListResponse` | `R/htpp_pod_list_response.R` |

### api$hazard_htpp_api$hazard_search_htpp_category_by_cichem_id

Search HTPP category by cichem_id

- **Route**: `GET /hazard/profiling/htpp/category/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_search_htpp_category_by_cichem_id(cichem_id, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId`
- **Returns**: list of `HtppCategoryResponse` — `hazard_search_htpp_category_by_cichem_id()` returns it; `hazard_search_htpp_category_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `HtppCategoryResponse` | `R/htpp_category_response.R` |

### api$hazard_htpp_api$hazard_search_htpp_feature_by_cichem_id

Search HTPP feature by cichem_id

- **Route**: `GET /hazard/profiling/htpp/feature/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_search_htpp_feature_by_cichem_id(cichem_id, projection = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns**: list of `HtppFeatureProjectionResponse` — `hazard_search_htpp_feature_by_cichem_id()` returns it; `hazard_search_htpp_feature_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses into a **oneOf wrapper**: `$actual_type` names the model it holds (`HtppFeatureDetailResponse`, `HtppFeatureNavigatorWrapperResponse`; `projection` decides which) and `$actual_instance` is that model — read `$data` there, not on the wrapper
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `HtppFeatureProjectionResponse` | `R/htpp_feature_projection_response.R` |

### api$hazard_htpp_api$hazard_search_htpp_pod_by_cichem_id

Search HTPP POD by cichem_id

- **Route**: `GET /hazard/profiling/htpp/pod/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_search_htpp_pod_by_cichem_id(cichem_id, projection = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns**: list of `HtppPodProjectionResponse` — `hazard_search_htpp_pod_by_cichem_id()` returns it; `hazard_search_htpp_pod_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses into a **oneOf wrapper**: `$actual_type` names the model it holds (`HtppPodDetailResponse`, `ProfilingPodNavigatorWrapperResponse`; `projection` decides which) and `$actual_instance` is that model — read `$data` there, not on the wrapper
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `HtppPodProjectionResponse` | `R/htpp_pod_projection_response.R` |
