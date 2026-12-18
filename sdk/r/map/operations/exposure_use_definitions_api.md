<!-- Generated file — do not edit; regenerated with the SDK by r-plugin/scripts/make-r-map.mjs. -->

# ExposureUseDefinitionsApi — operations

Accessor: `api$exposure_use_definitions_api` · Source: `R/exposure_use_definitions_api.R` · Reference: `docs/ExposureUseDefinitionsApi.md` · 6 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants cover and are otherwise self-contained. `api` is the `chemicalinsights_api` wrapper (see sdk-map.md). Every signature also has a `<name>_with_http_info()` peer with the same arguments. **Type sources** names the file declaring each generated class an operation mentions.

### api$exposure_use_definitions_api$exposure_list_function_category_definition

List function category definitions

- **Route**: `GET /exposure/use/functional/category-definitions`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_list_function_category_definition(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `FunctionCategoryDefinitionListResponse` — `exposure_list_function_category_definition()` returns it; `exposure_list_function_category_definition_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `FunctionCategoryDefinitionListResponse` | `R/function_category_definition_list_response.R` |

### api$exposure_use_definitions_api$exposure_list_list_presence_keyword_definition

List list presence keyword definitions

- **Route**: `GET /exposure/use/list-presence/keyword-definitions`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_list_list_presence_keyword_definition(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `ListPresenceKeywordDefinitionListResponse` — `exposure_list_list_presence_keyword_definition()` returns it; `exposure_list_list_presence_keyword_definition_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ListPresenceKeywordDefinitionListResponse` | `R/list_presence_keyword_definition_list_response.R` |

### api$exposure_use_definitions_api$exposure_list_puc_definition

List PUC definitions

- **Route**: `GET /exposure/use/puc-definitions`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_list_puc_definition(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `PucDefinitionListResponse` — `exposure_list_puc_definition()` returns it; `exposure_list_puc_definition_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `PucDefinitionListResponse` | `R/puc_definition_list_response.R` |

### api$exposure_use_definitions_api$exposure_search_function_category_definition_by_function_category

Search function category definitions by function category

- **Route**: `GET /exposure/use/functional/category-definitions/search/by-function-category/{functionCategory}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_search_function_category_definition_by_function_category(function_category, data_file = NULL, ..., .parse = TRUE)`
  - required: `function_category` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `function_category` — path `functionCategory`
- **Returns**: `FunctionCategoryDefinitionDetailSearchResponse` — `exposure_search_function_category_definition_by_function_category()` returns it; `exposure_search_function_category_definition_by_function_category_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `FunctionCategoryDefinitionDetailSearchResponse` | `R/function_category_definition_detail_search_response.R` |

### api$exposure_use_definitions_api$exposure_search_list_presence_keyword_definition_by_keyword

Search list presence keyword definitions by keyword

- **Route**: `GET /exposure/use/list-presence/keyword-definitions/search/by-keyword/{keyword}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_search_list_presence_keyword_definition_by_keyword(keyword, data_file = NULL, ..., .parse = TRUE)`
  - required: `keyword` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `keyword` — path
- **Returns**: `ListPresenceKeywordDefinitionDetailSearchResponse` — `exposure_search_list_presence_keyword_definition_by_keyword()` returns it; `exposure_search_list_presence_keyword_definition_by_keyword_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ListPresenceKeywordDefinitionDetailSearchResponse` | `R/list_presence_keyword_definition_detail_search_response.R` |

### api$exposure_use_definitions_api$exposure_search_puc_definition_by_puc_short

Search PUC definitions by short name

- **Route**: `GET /exposure/use/puc-definitions/search/by-puc-short/{pucShort}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_search_puc_definition_by_puc_short(puc_short, data_file = NULL, ..., .parse = TRUE)`
  - required: `puc_short` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `puc_short` — path `pucShort`
- **Returns**: `PucDefinitionDetailSearchResponse` — `exposure_search_puc_definition_by_puc_short()` returns it; `exposure_search_puc_definition_by_puc_short_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `PucDefinitionDetailSearchResponse` | `R/puc_definition_detail_search_response.R` |
