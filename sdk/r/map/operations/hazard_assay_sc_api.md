<!-- Generated file — do not edit; regenerated with the SDK by r-plugin/scripts/make-r-map.mjs. -->

# HazardAssaySCApi — operations

Accessor: `api$hazard_assay_sc_api` · Source: `R/hazard_assay_sc_api.R` · Reference: `docs/HazardAssaySCApi.md` · 12 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants cover and are otherwise self-contained. `api` is the `chemicalinsights_api` wrapper (see sdk-map.md). Every signature also has a `<name>_with_http_info()` peer with the same arguments. **Type sources** names the file declaring each generated class an operation mentions.

### api$hazard_assay_sc_api$hazard_list_sc_all_data

List Sc All Data records

- **Route**: `GET /hazard/targeted-assays/bioactivity/sc`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_list_sc_all_data(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `ScAllDataListResponse` — `hazard_list_sc_all_data()` returns it; `hazard_list_sc_all_data_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ScAllDataListResponse` | `R/sc_all_data_list_response.R` |

### api$hazard_assay_sc_api$hazard_list_sc_representative_sample

List Sc Representative Sample records

- **Route**: `GET /hazard/targeted-assays/bioactivity/sc/representative`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_list_sc_representative_sample(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `ScRepresentativeSampleListResponse` — `hazard_list_sc_representative_sample()` returns it; `hazard_list_sc_representative_sample_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ScRepresentativeSampleListResponse` | `R/sc_representative_sample_list_response.R` |

### api$hazard_assay_sc_api$hazard_list_sc_summary

List Sc Bioactivity Summary records

- **Route**: `GET /hazard/targeted-assays/bioactivity/sc/summary`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_list_sc_summary(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `ScSummaryListResponse` — `hazard_list_sc_summary()` returns it; `hazard_list_sc_summary_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ScSummaryListResponse` | `R/sc_summary_list_response.R` |

### api$hazard_assay_sc_api$hazard_list_sc_summary_assay_list

List Sc Bioactivity Summary By Assay List records

- **Route**: `GET /hazard/targeted-assays/bioactivity/sc/summary/assay-list`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_list_sc_summary_assay_list(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `ScSummaryAssayListListResponse` — `hazard_list_sc_summary_assay_list()` returns it; `hazard_list_sc_summary_assay_list_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ScSummaryAssayListListResponse` | `R/sc_summary_assay_list_list_response.R` |

### api$hazard_assay_sc_api$hazard_search_sc_all_data_by_aeid

Search sc all data by aeid

- **Route**: `GET /hazard/targeted-assays/bioactivity/sc/search/by-aeid/{aeid}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_search_sc_all_data_by_aeid(aeid, data_file = NULL, ..., .parse = TRUE)`
  - required: `aeid` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `aeid` — path
- **Returns**: `ScAllDataSearchResponse` — `hazard_search_sc_all_data_by_aeid()` returns it; `hazard_search_sc_all_data_by_aeid_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ScAllDataSearchResponse` | `R/sc_all_data_search_response.R` |

### api$hazard_assay_sc_api$hazard_search_sc_all_data_by_cichem_id

Search sc all data by CIChem id

- **Route**: `GET /hazard/targeted-assays/bioactivity/sc/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_search_sc_all_data_by_cichem_id(cichem_id, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId`
- **Returns**: `ScAllDataSearchResponse` — `hazard_search_sc_all_data_by_cichem_id()` returns it; `hazard_search_sc_all_data_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ScAllDataSearchResponse` | `R/sc_all_data_search_response.R` |

### api$hazard_assay_sc_api$hazard_search_sc_representative_sample_by_aeid

Search sc representative sample by aeid

- **Route**: `GET /hazard/targeted-assays/bioactivity/sc/representative/search/by-aeid/{aeid}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_search_sc_representative_sample_by_aeid(aeid, data_file = NULL, ..., .parse = TRUE)`
  - required: `aeid` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `aeid` — path
- **Returns**: `ScRepresentativeSampleSearchResponse` — `hazard_search_sc_representative_sample_by_aeid()` returns it; `hazard_search_sc_representative_sample_by_aeid_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ScRepresentativeSampleSearchResponse` | `R/sc_representative_sample_search_response.R` |

### api$hazard_assay_sc_api$hazard_search_sc_representative_sample_by_cichem_id

Search sc representative sample by CIChem id

- **Route**: `GET /hazard/targeted-assays/bioactivity/sc/representative/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_search_sc_representative_sample_by_cichem_id(cichem_id, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId`
- **Returns**: `ScRepresentativeSampleSearchResponse` — `hazard_search_sc_representative_sample_by_cichem_id()` returns it; `hazard_search_sc_representative_sample_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ScRepresentativeSampleSearchResponse` | `R/sc_representative_sample_search_response.R` |

### api$hazard_assay_sc_api$hazard_search_sc_summary_assay_list_by_cichem_id

Search sc bioactivity summary by assay list by CIChem id

- **Route**: `GET /hazard/targeted-assays/bioactivity/sc/summary/assay-list/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_search_sc_summary_assay_list_by_cichem_id(cichem_id, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId`
- **Returns**: `ScSummaryAssayListSearchResponse` — `hazard_search_sc_summary_assay_list_by_cichem_id()` returns it; `hazard_search_sc_summary_assay_list_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ScSummaryAssayListSearchResponse` | `R/sc_summary_assay_list_search_response.R` |

### api$hazard_assay_sc_api$hazard_search_sc_summary_assay_list_by_id

Search sc bioactivity summary by assay list by assay list id

- **Route**: `GET /hazard/targeted-assays/bioactivity/sc/summary/assay-list/search/by-assay-list-id/{assayListId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_search_sc_summary_assay_list_by_id(assay_list_id, data_file = NULL, ..., .parse = TRUE)`
  - required: `assay_list_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `assay_list_id` — path `assayListId`
- **Returns**: `ScSummaryAssayListSearchResponse` — `hazard_search_sc_summary_assay_list_by_id()` returns it; `hazard_search_sc_summary_assay_list_by_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ScSummaryAssayListSearchResponse` | `R/sc_summary_assay_list_search_response.R` |

### api$hazard_assay_sc_api$hazard_search_sc_summary_assay_list_by_name

Search sc bioactivity summary by assay list by assay list name

- **Route**: `GET /hazard/targeted-assays/bioactivity/sc/summary/assay-list/search/by-assay-list-name/{assayListName}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_search_sc_summary_assay_list_by_name(assay_list_name, data_file = NULL, ..., .parse = TRUE)`
  - required: `assay_list_name` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `assay_list_name` — path `assayListName`
- **Returns**: `ScSummaryAssayListSearchResponse` — `hazard_search_sc_summary_assay_list_by_name()` returns it; `hazard_search_sc_summary_assay_list_by_name_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ScSummaryAssayListSearchResponse` | `R/sc_summary_assay_list_search_response.R` |

### api$hazard_assay_sc_api$hazard_search_sc_summary_by_cichem_id

Search sc bioactivity summary by CIChem id

- **Route**: `GET /hazard/targeted-assays/bioactivity/sc/summary/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_search_sc_summary_by_cichem_id(cichem_id, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId`
- **Returns**: `ScSummarySearchResponse` — `hazard_search_sc_summary_by_cichem_id()` returns it; `hazard_search_sc_summary_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ScSummarySearchResponse` | `R/sc_summary_search_response.R` |
