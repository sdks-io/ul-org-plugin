<!-- Generated file — do not edit; regenerated with the SDK by r-plugin/scripts/make-r-map.mjs. -->

# HazardAssayMCApi — operations

Accessor: `api$hazard_assay_mc_api` · Source: `R/hazard_assay_mc_api.R` · Reference: `docs/HazardAssayMCApi.md` · 12 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants cover and are otherwise self-contained. `api` is the `chemicalinsights_api` wrapper (see sdk-map.md). Every signature also has a `<name>_with_http_info()` peer with the same arguments. **Type sources** names the file declaring each generated class an operation mentions.

### api$hazard_assay_mc_api$hazard_list_mc_all_data

List Mc All Data records

- **Route**: `GET /hazard/targeted-assays/bioactivity/mc`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_list_mc_all_data(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `McAllDataListResponse` — `hazard_list_mc_all_data()` returns it; `hazard_list_mc_all_data_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `McAllDataListResponse` | `R/mc_all_data_list_response.R` |

### api$hazard_assay_mc_api$hazard_list_mc_representative_sample

List Mc Representative Sample records

- **Route**: `GET /hazard/targeted-assays/bioactivity/mc/representative`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_list_mc_representative_sample(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `McRepresentativeSampleListResponse` — `hazard_list_mc_representative_sample()` returns it; `hazard_list_mc_representative_sample_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `McRepresentativeSampleListResponse` | `R/mc_representative_sample_list_response.R` |

### api$hazard_assay_mc_api$hazard_list_mc_summary

List mc bioactivity summary records

- **Route**: `GET /hazard/targeted-assays/bioactivity/mc/summary`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_list_mc_summary(projection = NULL, limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `projection` — query · `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `McSummaryProjectionResponse` — `hazard_list_mc_summary()` returns it; `hazard_list_mc_summary_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses into a **oneOf wrapper**: `$actual_type` names the model it holds (`McSummaryListResponse`, `McSummaryNavigatorMcSumMedAc50SearchResponse`; `projection` decides which) and `$actual_instance` is that model — read `$data` there, not on the wrapper
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `McSummaryProjectionResponse` | `R/mc_summary_projection_response.R` |

### api$hazard_assay_mc_api$hazard_list_mc_summary_assay_list

List Mc Bioactivity Summary By Assay List records

- **Route**: `GET /hazard/targeted-assays/bioactivity/mc/summary/assay-list`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_list_mc_summary_assay_list(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `McSummaryAssayListListResponse` — `hazard_list_mc_summary_assay_list()` returns it; `hazard_list_mc_summary_assay_list_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `McSummaryAssayListListResponse` | `R/mc_summary_assay_list_list_response.R` |

### api$hazard_assay_mc_api$hazard_search_mc_all_data_by_aeid

Search mc all data by aeid

- **Route**: `GET /hazard/targeted-assays/bioactivity/mc/search/by-aeid/{aeid}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_search_mc_all_data_by_aeid(aeid, data_file = NULL, ..., .parse = TRUE)`
  - required: `aeid` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `aeid` — path
- **Returns**: `McAllDataSearchResponse` — `hazard_search_mc_all_data_by_aeid()` returns it; `hazard_search_mc_all_data_by_aeid_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `McAllDataSearchResponse` | `R/mc_all_data_search_response.R` |

### api$hazard_assay_mc_api$hazard_search_mc_all_data_by_cichem_id

Search mc all data by CIChem id

- **Route**: `GET /hazard/targeted-assays/bioactivity/mc/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_search_mc_all_data_by_cichem_id(cichem_id, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId`
- **Returns**: `McAllDataSearchResponse` — `hazard_search_mc_all_data_by_cichem_id()` returns it; `hazard_search_mc_all_data_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `McAllDataSearchResponse` | `R/mc_all_data_search_response.R` |

### api$hazard_assay_mc_api$hazard_search_mc_representative_sample_by_aeid

Search mc representative sample by aeid

- **Route**: `GET /hazard/targeted-assays/bioactivity/mc/representative/search/by-aeid/{aeid}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_search_mc_representative_sample_by_aeid(aeid, data_file = NULL, ..., .parse = TRUE)`
  - required: `aeid` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `aeid` — path
- **Returns**: `McRepresentativeSampleSearchResponse` — `hazard_search_mc_representative_sample_by_aeid()` returns it; `hazard_search_mc_representative_sample_by_aeid_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `McRepresentativeSampleSearchResponse` | `R/mc_representative_sample_search_response.R` |

### api$hazard_assay_mc_api$hazard_search_mc_representative_sample_by_cichem_id

Search mc representative sample by CIChem id

- **Route**: `GET /hazard/targeted-assays/bioactivity/mc/representative/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_search_mc_representative_sample_by_cichem_id(cichem_id, projection = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns**: `McRepresentativeSampleProjectionResponse` — `hazard_search_mc_representative_sample_by_cichem_id()` returns it; `hazard_search_mc_representative_sample_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses into a **oneOf wrapper**: `$actual_type` names the model it holds (`McRepresentativeSampleNavigatorMbcDistHistoSearchResponse`, `McRepresentativeSampleSearchResponse`; `projection` decides which) and `$actual_instance` is that model — read `$data` there, not on the wrapper
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `McRepresentativeSampleProjectionResponse` | `R/mc_representative_sample_projection_response.R` |

### api$hazard_assay_mc_api$hazard_search_mc_summary_assay_list_by_cichem_id

Search mc bioactivity summary by assay list by CIChem id

- **Route**: `GET /hazard/targeted-assays/bioactivity/mc/summary/assay-list/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_search_mc_summary_assay_list_by_cichem_id(cichem_id, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId`
- **Returns**: `McSummaryAssayListSearchResponse` — `hazard_search_mc_summary_assay_list_by_cichem_id()` returns it; `hazard_search_mc_summary_assay_list_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `McSummaryAssayListSearchResponse` | `R/mc_summary_assay_list_search_response.R` |

### api$hazard_assay_mc_api$hazard_search_mc_summary_assay_list_by_id

Search mc bioactivity summary by assay list by assay list id

- **Route**: `GET /hazard/targeted-assays/bioactivity/mc/summary/assay-list/search/by-assay-list-id/{assayListId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_search_mc_summary_assay_list_by_id(assay_list_id, data_file = NULL, ..., .parse = TRUE)`
  - required: `assay_list_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `assay_list_id` — path `assayListId`
- **Returns**: `McSummaryAssayListSearchResponse` — `hazard_search_mc_summary_assay_list_by_id()` returns it; `hazard_search_mc_summary_assay_list_by_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `McSummaryAssayListSearchResponse` | `R/mc_summary_assay_list_search_response.R` |

### api$hazard_assay_mc_api$hazard_search_mc_summary_assay_list_by_name

Search mc bioactivity summary by assay list by assay list name

- **Route**: `GET /hazard/targeted-assays/bioactivity/mc/summary/assay-list/search/by-assay-list-name/{assayListName}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_search_mc_summary_assay_list_by_name(assay_list_name, data_file = NULL, ..., .parse = TRUE)`
  - required: `assay_list_name` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `assay_list_name` — path `assayListName`
- **Returns**: `McSummaryAssayListSearchResponse` — `hazard_search_mc_summary_assay_list_by_name()` returns it; `hazard_search_mc_summary_assay_list_by_name_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `McSummaryAssayListSearchResponse` | `R/mc_summary_assay_list_search_response.R` |

### api$hazard_assay_mc_api$hazard_search_mc_summary_by_cichem_id

Search mc bioactivity summary by CIChem id

- **Route**: `GET /hazard/targeted-assays/bioactivity/mc/summary/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_search_mc_summary_by_cichem_id(cichem_id, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId`
- **Returns**: `McSummarySearchResponse` — `hazard_search_mc_summary_by_cichem_id()` returns it; `hazard_search_mc_summary_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `McSummarySearchResponse` | `R/mc_summary_search_response.R` |
