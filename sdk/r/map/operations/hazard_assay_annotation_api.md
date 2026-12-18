<!-- Generated file — do not edit; regenerated with the SDK by r-plugin/scripts/make-r-map.mjs. -->

# HazardAssayAnnotationApi — operations

Accessor: `api$hazard_assay_annotation_api` · Source: `R/hazard_assay_annotation_api.R` · Reference: `docs/HazardAssayAnnotationApi.md` · 9 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants cover and are otherwise self-contained. `api` is the `chemicalinsights_api` wrapper (see sdk-map.md). Every signature also has a `<name>_with_http_info()` peer with the same arguments. **Type sources** names the file declaring each generated class an operation mentions.

### api$hazard_assay_annotation_api$hazard_list_assay_annotation

List Assay Annotation records

- **Route**: `GET /hazard/targeted-assays/assay-annotation`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_list_assay_annotation(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `AssayAnnotationListResponse` — `hazard_list_assay_annotation()` returns it; `hazard_list_assay_annotation_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `AssayAnnotationListResponse` | `R/assay_annotation_list_response.R` |

### api$hazard_assay_annotation_api$hazard_list_assay_list

List Assay Lists records

- **Route**: `GET /hazard/targeted-assays/assay-lists`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_list_assay_list(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `AssayListListResponse` — `hazard_list_assay_list()` returns it; `hazard_list_assay_list_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `AssayListListResponse` | `R/assay_list_list_response.R` |

### api$hazard_assay_annotation_api$hazard_search_assay_annotation_by_aeid

Search assay annotations by aeid

- **Route**: `GET /hazard/targeted-assays/assay-annotation/search/by-aeid/{aeid}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_search_assay_annotation_by_aeid(aeid, data_file = NULL, ..., .parse = TRUE)`
  - required: `aeid` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `aeid` — path
- **Returns**: `AssayAnnotationSearchResponse` — `hazard_search_assay_annotation_by_aeid()` returns it; `hazard_search_assay_annotation_by_aeid_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `AssayAnnotationSearchResponse` | `R/assay_annotation_search_response.R` |

### api$hazard_assay_annotation_api$hazard_search_assay_annotation_by_assay_name

Search assay annotations by assay name

- **Route**: `GET /hazard/targeted-assays/assay-annotation/search/by-assay-name/{assayName}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_search_assay_annotation_by_assay_name(assay_name, data_file = NULL, ..., .parse = TRUE)`
  - required: `assay_name` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `assay_name` — path `assayName`
- **Returns**: `AssayAnnotationSearchResponse` — `hazard_search_assay_annotation_by_assay_name()` returns it; `hazard_search_assay_annotation_by_assay_name_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `AssayAnnotationSearchResponse` | `R/assay_annotation_search_response.R` |

### api$hazard_assay_annotation_api$hazard_search_assay_annotation_by_ncbi_taxon_id

Search assay annotations by NCBI taxon id

- **Route**: `GET /hazard/targeted-assays/assay-annotation/search/by-ncbi-taxon-id/{ncbiTaxonId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_search_assay_annotation_by_ncbi_taxon_id(ncbi_taxon_id, data_file = NULL, ..., .parse = TRUE)`
  - required: `ncbi_taxon_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `ncbi_taxon_id` — path `ncbiTaxonId`
- **Returns**: `AssayAnnotationSearchResponse` — `hazard_search_assay_annotation_by_ncbi_taxon_id()` returns it; `hazard_search_assay_annotation_by_ncbi_taxon_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `AssayAnnotationSearchResponse` | `R/assay_annotation_search_response.R` |

### api$hazard_assay_annotation_api$hazard_search_assay_annotation_by_official_symbol

Search assay annotations by official gene symbol

- **Route**: `GET /hazard/targeted-assays/assay-annotation/search/by-official-symbol/{symbol}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_search_assay_annotation_by_official_symbol(symbol, data_file = NULL, ..., .parse = TRUE)`
  - required: `symbol` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `symbol` — path
- **Returns**: `AssayAnnotationSearchResponse` — `hazard_search_assay_annotation_by_official_symbol()` returns it; `hazard_search_assay_annotation_by_official_symbol_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `AssayAnnotationSearchResponse` | `R/assay_annotation_search_response.R` |

### api$hazard_assay_annotation_api$hazard_search_assay_annotation_by_tissue

Search assay annotations by tissue

- **Route**: `GET /hazard/targeted-assays/assay-annotation/search/by-tissue/{tissue}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_search_assay_annotation_by_tissue(tissue, data_file = NULL, ..., .parse = TRUE)`
  - required: `tissue` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `tissue` — path
- **Returns**: `AssayAnnotationSearchResponse` — `hazard_search_assay_annotation_by_tissue()` returns it; `hazard_search_assay_annotation_by_tissue_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `AssayAnnotationSearchResponse` | `R/assay_annotation_search_response.R` |

### api$hazard_assay_annotation_api$hazard_search_assay_list_by_aeid

Search assay lists by aeid

- **Route**: `GET /hazard/targeted-assays/assay-lists/search/by-aeid/{aeid}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_search_assay_list_by_aeid(aeid, data_file = NULL, ..., .parse = TRUE)`
  - required: `aeid` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `aeid` — path
- **Returns**: `AssayListSearchResponse` — `hazard_search_assay_list_by_aeid()` returns it; `hazard_search_assay_list_by_aeid_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `AssayListSearchResponse` | `R/assay_list_search_response.R` |

### api$hazard_assay_annotation_api$hazard_search_assay_list_by_name

Search assay lists by name

- **Route**: `GET /hazard/targeted-assays/assay-lists/search/by-name/{name}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_search_assay_list_by_name(name, data_file = NULL, ..., .parse = TRUE)`
  - required: `name` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `name` — path
- **Returns**: `AssayListSearchResponse` — `hazard_search_assay_list_by_name()` returns it; `hazard_search_assay_list_by_name_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `AssayListSearchResponse` | `R/assay_list_search_response.R` |
