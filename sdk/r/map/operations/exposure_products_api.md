<!-- Generated file — do not edit; regenerated with the SDK by r-plugin/scripts/make-r-map.mjs. -->

# ExposureProductsApi — operations

Accessor: `api$exposure_products_api` · Source: `R/exposure_products_api.R` · Reference: `docs/ExposureProductsApi.md` · 6 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants cover and are otherwise self-contained. `api` is the `chemicalinsights_api` wrapper (see sdk-map.md). Every signature also has a `<name>_with_http_info()` peer with the same arguments. **Type sources** names the file declaring each generated class an operation mentions.

### api$exposure_products_api$exposure_batch_search_product_category_by_cichem_id

Batch search product categories by cichem_id

- **Route**: `POST /exposure/use/product/category/search/by-cichem-id`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_batch_search_product_category_by_cichem_id(product_category_batch_request, data_file = NULL, ..., .parse = TRUE)`
  - required: `product_category_batch_request` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `product_category_batch_request` — body, a `ProductCategoryBatchRequest` (`ProductCategoryBatchRequest$new(...)`) or a JSON string (`application/json`)
- **Returns**: `ProductCategoryFullSearchResponse` — `exposure_batch_search_product_category_by_cichem_id()` returns it; `exposure_batch_search_product_category_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 413 (ProblemDetail) · 415 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ProductCategoryFullSearchResponse` | `R/product_category_full_search_response.R` |
| `ProductCategoryBatchRequest` | `R/product_category_batch_request.R` |

### api$exposure_products_api$exposure_batch_search_product_composition_by_cichem_id

Batch search product compositions by cichem_id

- **Route**: `POST /exposure/use/product/composition/search/by-cichem-id`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_batch_search_product_composition_by_cichem_id(product_composition_batch_request, data_file = NULL, ..., .parse = TRUE)`
  - required: `product_composition_batch_request` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `product_composition_batch_request` — body, a `ProductCompositionBatchRequest` (`ProductCompositionBatchRequest$new(...)`) or a JSON string (`application/json`)
- **Returns**: `ProductCompositionFullSearchResponse` — `exposure_batch_search_product_composition_by_cichem_id()` returns it; `exposure_batch_search_product_composition_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 413 (ProblemDetail) · 415 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ProductCompositionFullSearchResponse` | `R/product_composition_full_search_response.R` |
| `ProductCompositionBatchRequest` | `R/product_composition_batch_request.R` |

### api$exposure_products_api$exposure_list_product_category

List product category records

- **Route**: `GET /exposure/use/product/category`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_list_product_category(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `ProductCategoryListResponse` — `exposure_list_product_category()` returns it; `exposure_list_product_category_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ProductCategoryListResponse` | `R/product_category_list_response.R` |

### api$exposure_products_api$exposure_list_product_composition

List product composition records

- **Route**: `GET /exposure/use/product/composition`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_list_product_composition(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `ProductCompositionListResponse` — `exposure_list_product_composition()` returns it; `exposure_list_product_composition_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ProductCompositionListResponse` | `R/product_composition_list_response.R` |

### api$exposure_products_api$exposure_search_product_category_by_cichem_id

Search product categories by CIChem ID

- **Route**: `GET /exposure/use/product/category/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_search_product_category_by_cichem_id(cichem_id, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId`
- **Returns**: `ProductCategoryResponse` — `exposure_search_product_category_by_cichem_id()` returns it; `exposure_search_product_category_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ProductCategoryResponse` | `R/product_category_response.R` |

### api$exposure_products_api$exposure_search_product_composition_by_cichem_id

Search product compositions by CIChem ID

- **Route**: `GET /exposure/use/product/composition/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_search_product_composition_by_cichem_id(cichem_id, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId`
- **Returns**: `ProductCompositionResponse` — `exposure_search_product_composition_by_cichem_id()` returns it; `exposure_search_product_composition_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ProductCompositionResponse` | `R/product_composition_response.R` |
