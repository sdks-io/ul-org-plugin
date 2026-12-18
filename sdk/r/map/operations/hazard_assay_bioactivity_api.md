<!-- Generated file — do not edit; regenerated with the SDK by r-plugin/scripts/make-r-map.mjs. -->

# HazardAssayBioactivityApi — operations

Accessor: `api$hazard_assay_bioactivity_api` · Source: `R/hazard_assay_bioactivity_api.R` · Reference: `docs/HazardAssayBioactivityApi.md` · 11 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants cover and are otherwise self-contained. `api` is the `chemicalinsights_api` wrapper (see sdk-map.md). Every signature also has a `<name>_with_http_info()` peer with the same arguments. **Type sources** names the file declaring each generated class an operation mentions.

### api$hazard_assay_bioactivity_api$hazard_list_bioactivity

List Bioactivity records

- **Route**: `GET /hazard/targeted-assays/bioactivity`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_list_bioactivity(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `BioactivityListResponse` — `hazard_list_bioactivity()` returns it; `hazard_list_bioactivity_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `BioactivityListResponse` | `R/bioactivity_list_response.R` |

### api$hazard_assay_bioactivity_api$hazard_list_bioactivity_assay_list

List Bioactivity By Assay List records

- **Route**: `GET /hazard/targeted-assays/bioactivity/assay-list`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_list_bioactivity_assay_list(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `BioactivityAssayListListResponse` — `hazard_list_bioactivity_assay_list()` returns it; `hazard_list_bioactivity_assay_list_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `BioactivityAssayListListResponse` | `R/bioactivity_assay_list_list_response.R` |

### api$hazard_assay_bioactivity_api$hazard_list_bioactivity_summary

List Bioactivity Summary records

- **Route**: `GET /hazard/targeted-assays/bioactivity/summary`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_list_bioactivity_summary(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `BioactivitySummaryListResponse` — `hazard_list_bioactivity_summary()` returns it; `hazard_list_bioactivity_summary_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `BioactivitySummaryListResponse` | `R/bioactivity_summary_list_response.R` |

### api$hazard_assay_bioactivity_api$hazard_list_bioactivity_summary_assay_list

List Bioactivity Summary By Assay List records

- **Route**: `GET /hazard/targeted-assays/bioactivity/summary/assay-list`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_list_bioactivity_summary_assay_list(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `BioactivitySummaryAssayListListResponse` — `hazard_list_bioactivity_summary_assay_list()` returns it; `hazard_list_bioactivity_summary_assay_list_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `BioactivitySummaryAssayListListResponse` | `R/bioactivity_summary_assay_list_list_response.R` |

### api$hazard_assay_bioactivity_api$hazard_list_minimum_bioactivity

List Minimum Bioactivity records

- **Route**: `GET /hazard/targeted-assays/bioactivity/minimum`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_list_minimum_bioactivity(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `MinimumBioactivityListResponse` — `hazard_list_minimum_bioactivity()` returns it; `hazard_list_minimum_bioactivity_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `MinimumBioactivityListResponse` | `R/minimum_bioactivity_list_response.R` |

### api$hazard_assay_bioactivity_api$hazard_search_bioactivity_assay_list_by_cichem_id

Search bioactivity-by-assay-list by CIChem id

- **Route**: `GET /hazard/targeted-assays/bioactivity/assay-list/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_search_bioactivity_assay_list_by_cichem_id(cichem_id, projection = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns**: `BioactivityAssayListProjectionResponse` — `hazard_search_bioactivity_assay_list_by_cichem_id()` returns it; `hazard_search_bioactivity_assay_list_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses into a **oneOf wrapper**: `$actual_type` names the model it holds (`BioactivityAssayListNavigatorPotencyAssayListSearchResponse`, `BioactivityAssayListNavigatorPotencyTissueSearchResponse`, `BioactivityAssayListSearchResponse`; `projection` decides which) and `$actual_instance` is that model — read `$data` there, not on the wrapper
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `BioactivityAssayListProjectionResponse` | `R/bioactivity_assay_list_projection_response.R` |

### api$hazard_assay_bioactivity_api$hazard_search_bioactivity_by_aeid

Search bioactivity by aeid

- **Route**: `GET /hazard/targeted-assays/bioactivity/search/by-aeid/{aeid}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_search_bioactivity_by_aeid(aeid, data_file = NULL, ..., .parse = TRUE)`
  - required: `aeid` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `aeid` — path
- **Returns**: `BioactivitySearchResponse` — `hazard_search_bioactivity_by_aeid()` returns it; `hazard_search_bioactivity_by_aeid_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `BioactivitySearchResponse` | `R/bioactivity_search_response.R` |

### api$hazard_assay_bioactivity_api$hazard_search_bioactivity_by_cichem_id

Search bioactivity by CIChem id

- **Route**: `GET /hazard/targeted-assays/bioactivity/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_search_bioactivity_by_cichem_id(cichem_id, projection = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns**: `BioactivityProjectionResponse` — `hazard_search_bioactivity_by_cichem_id()` returns it; `hazard_search_bioactivity_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses into a **oneOf wrapper**: `$actual_type` names the model it holds (`BioactivityNavigatorPotencyDetailsSearchResponse`, `BioactivitySearchResponse`; `projection` decides which) and `$actual_instance` is that model — read `$data` there, not on the wrapper
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `BioactivityProjectionResponse` | `R/bioactivity_projection_response.R` |

### api$hazard_assay_bioactivity_api$hazard_search_bioactivity_summary_assay_list_by_cichem_id

Search bioactivity-summary-by-assay-list by CIChem id

- **Route**: `GET /hazard/targeted-assays/bioactivity/summary/assay-list/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_search_bioactivity_summary_assay_list_by_cichem_id(cichem_id, projection = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns**: `BioactivitySummaryAssayListProjectionResponse` — `hazard_search_bioactivity_summary_assay_list_by_cichem_id()` returns it; `hazard_search_bioactivity_summary_assay_list_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses into a **oneOf wrapper**: `$actual_type` names the model it holds (`BioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse`, `BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse`, `BioactivitySummaryAssayListSearchResponse`; `projection` decides which) and `$actual_instance` is that model — read `$data` there, not on the wrapper
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `BioactivitySummaryAssayListProjectionResponse` | `R/bioactivity_summary_assay_list_projection_response.R` |

### api$hazard_assay_bioactivity_api$hazard_search_bioactivity_summary_by_cichem_id

Search bioactivity summary by CIChem id

- **Route**: `GET /hazard/targeted-assays/bioactivity/summary/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_search_bioactivity_summary_by_cichem_id(cichem_id, projection = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns**: `BioactivitySummaryProjectionResponse` — `hazard_search_bioactivity_summary_by_cichem_id()` returns it; `hazard_search_bioactivity_summary_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses into a **oneOf wrapper**: `$actual_type` names the model it holds (`BioactivitySummaryCipherAssaySummarySearchResponse`, `BioactivitySummaryEntrySearchResponse`, `BioactivitySummaryNavigatorTaExecSumSearchResponse`; `projection` decides which) and `$actual_instance` is that model — read `$data` there, not on the wrapper
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `BioactivitySummaryProjectionResponse` | `R/bioactivity_summary_projection_response.R` |

### api$hazard_assay_bioactivity_api$hazard_search_minimum_bioactivity_by_cichem_id

Search minimum bioactivity by CIChem id

- **Route**: `GET /hazard/targeted-assays/bioactivity/minimum/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_search_minimum_bioactivity_by_cichem_id(cichem_id, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId`
- **Returns**: `MinimumBioactivitySearchResponse` — `hazard_search_minimum_bioactivity_by_cichem_id()` returns it; `hazard_search_minimum_bioactivity_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `MinimumBioactivitySearchResponse` | `R/minimum_bioactivity_search_response.R` |
