<!-- Generated file — do not edit; regenerated with the SDK by r-plugin/scripts/make-r-map.mjs. -->

# HazardSkinSensitizationApi — operations

Accessor: `api$hazard_skin_sensitization_api` · Source: `R/hazard_skin_sensitization_api.R` · Reference: `docs/HazardSkinSensitizationApi.md` · 4 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants cover and are otherwise self-contained. `api` is the `chemicalinsights_api` wrapper (see sdk-map.md). Every signature also has a `<name>_with_http_info()` peer with the same arguments. **Type sources** names the file declaring each generated class an operation mentions.

### api$hazard_skin_sensitization_api$hazard_batch_search_skin_sensitization_by_cichem_id

Batch search skin sensitization by cichem_id

- **Route**: `POST /hazard/skin-sensitization/search/by-cichem-id`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_batch_search_skin_sensitization_by_cichem_id(skin_sensitization_by_cichem_id_batch_request, data_file = NULL, ..., .parse = TRUE)`
  - required: `skin_sensitization_by_cichem_id_batch_request` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `skin_sensitization_by_cichem_id_batch_request` — body, a `SkinSensitizationByCichemIdBatchRequest` (`SkinSensitizationByCichemIdBatchRequest$new(...)`) or a JSON string (`application/json`)
- **Returns**: `SkinSensitizationSummarySearchResponse` — `hazard_batch_search_skin_sensitization_by_cichem_id()` returns it; `hazard_batch_search_skin_sensitization_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 413 (ProblemDetail) · 415 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `SkinSensitizationSummarySearchResponse` | `R/skin_sensitization_summary_search_response.R` |
| `SkinSensitizationByCichemIdBatchRequest` | `R/skin_sensitization_by_cichem_id_batch_request.R` |

### api$hazard_skin_sensitization_api$hazard_list_skin_sensitization

List skin sensitization records

- **Route**: `GET /hazard/skin-sensitization`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_list_skin_sensitization(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `SkinSensitizationListResponse` — `hazard_list_skin_sensitization()` returns it; `hazard_list_skin_sensitization_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `SkinSensitizationListResponse` | `R/skin_sensitization_list_response.R` |

### api$hazard_skin_sensitization_api$hazard_search_skin_sensitization

Search skin sensitization by indexed query parameters

- **Route**: `GET /hazard/skin-sensitization/search`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_search_skin_sensitization(cichem_id, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — query `cichemId`
- **Returns**: `SkinSensitizationSummarySearchResponse` — `hazard_search_skin_sensitization()` returns it; `hazard_search_skin_sensitization_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `SkinSensitizationSummarySearchResponse` | `R/skin_sensitization_summary_search_response.R` |

### api$hazard_skin_sensitization_api$hazard_search_skin_sensitization_by_cichem_id

Search skin sensitization by cichem_id

- **Route**: `GET /hazard/skin-sensitization/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_search_skin_sensitization_by_cichem_id(cichem_id, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId`
- **Returns**: `SkinSensitizationSummarySearchResponse` — `hazard_search_skin_sensitization_by_cichem_id()` returns it; `hazard_search_skin_sensitization_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `SkinSensitizationSummarySearchResponse` | `R/skin_sensitization_summary_search_response.R` |
