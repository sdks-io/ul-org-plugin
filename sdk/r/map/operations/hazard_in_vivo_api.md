<!-- Generated file — do not edit; regenerated with the SDK by r-plugin/scripts/make-r-map.mjs. -->

# HazardInVivoApi — operations

Accessor: `api$hazard_in_vivo_api` · Source: `R/hazard_in_vivo_api.R` · Reference: `docs/HazardInVivoApi.md` · 3 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants cover and are otherwise self-contained. `api` is the `chemicalinsights_api` wrapper (see sdk-map.md). Every signature also has a `<name>_with_http_info()` peer with the same arguments. **Type sources** names the file declaring each generated class an operation mentions.

### api$hazard_in_vivo_api$hazard_batch_search_in_vivo_summary_by_cichem_id

Batch search in vivo summary by cichem_id

- **Route**: `POST /hazard/in-vivo/summaries/search/by-cichem-id`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_batch_search_in_vivo_summary_by_cichem_id(in_vivo_summary_batch_by_cichem_id_request, projection = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `in_vivo_summary_batch_by_cichem_id_request` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `in_vivo_summary_batch_by_cichem_id_request` — body, a `InVivoSummaryBatchByCichemIdRequest` (`InVivoSummaryBatchByCichemIdRequest$new(...)`) or a JSON string (`application/json`) · `projection` — query
- **Returns**: `InVivoSummaryLookupProjectionResponse` — `hazard_batch_search_in_vivo_summary_by_cichem_id()` returns it; `hazard_batch_search_in_vivo_summary_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses into a **oneOf wrapper**: `$actual_type` names the model it holds (`InVivoDoseResponseSearchResponse`, `InVivoEndocrineScreeningSearchResponse`, `InVivoHumanSearchResponse`, `InVivoMortalityResponseSearchResponse`, `InVivoNavigatorSearchResponse`, `InVivoSummaryDetailSearchResponse`; `projection` decides which) and `$actual_instance` is that model — read `$data` there, not on the wrapper
- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 413 (ProblemDetail) · 415 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `InVivoSummaryLookupProjectionResponse` | `R/in_vivo_summary_lookup_projection_response.R` |
| `InVivoSummaryBatchByCichemIdRequest` | `R/in_vivo_summary_batch_by_cichem_id_request.R` |

### api$hazard_in_vivo_api$hazard_list_in_vivo_summary

List in vivo summary records

- **Route**: `GET /hazard/in-vivo/summaries`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_list_in_vivo_summary(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `InVivoSummaryListResponse` — `hazard_list_in_vivo_summary()` returns it; `hazard_list_in_vivo_summary_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `InVivoSummaryListResponse` | `R/in_vivo_summary_list_response.R` |

### api$hazard_in_vivo_api$hazard_search_in_vivo_summary_by_cichem_id

Search in vivo summary by cichem_id

- **Route**: `GET /hazard/in-vivo/summaries/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_search_in_vivo_summary_by_cichem_id(cichem_id, projection = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns**: `InVivoSummaryLookupProjectionResponse` — `hazard_search_in_vivo_summary_by_cichem_id()` returns it; `hazard_search_in_vivo_summary_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses into a **oneOf wrapper**: `$actual_type` names the model it holds (`InVivoDoseResponseSearchResponse`, `InVivoEndocrineScreeningSearchResponse`, `InVivoHumanSearchResponse`, `InVivoMortalityResponseSearchResponse`, `InVivoNavigatorSearchResponse`, `InVivoSummaryDetailSearchResponse`; `projection` decides which) and `$actual_instance` is that model — read `$data` there, not on the wrapper
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `InVivoSummaryLookupProjectionResponse` | `R/in_vivo_summary_lookup_projection_response.R` |
