<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureProducts — operations

Accessor: `client.exposure_products` · Source: `chemical_insights_api/apis/exposure_products.py` · 6 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants table covers and are otherwise self-contained, so chunk at block level. Signatures are the sync parsed spelling; the async and raw spellings take the same parameter names, the async ones typing `request_options` as `AsyncRequestOptionsOrDict` (see sdk-map.md). **Type sources** names the module declaring each type an operation mentions, so resolving a body, return or error payload is a lookup rather than a search; the runtime types `RawError` and `ApiResult` are excluded.

### client.exposure_products.exposure_batch_search_product_category_by_cichem_id

- **Route**: `POST /exposure/use/product/category/search/by-cichem-id`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_batch_search_product_category_by_cichem_id(body: ProductCategoryBatchRequest | ProductCategoryBatchRequestDict, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `body`
- **Params**: `body` — JSON body
- **Returns (parsed)**: `ProductCategoryFullSearchResponse`
- **Returns (raw)**: `ApiResult[ProductCategoryFullSearchResponse, ExposureBatchSearchProductCategoryByCichemIdErrorBody]`
- **Error**: `ExposureBatchSearchProductCategoryByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 413, 415, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ProductCategoryBatchRequest` | `chemical_insights_api/models/product_category_batch_request.py` |
| `ProductCategoryBatchRequestDict` | `chemical_insights_api/models/product_category_batch_request.py` |
| `ProductCategoryFullSearchResponse` | `chemical_insights_api/models/product_category_full_search_response.py` |
| `ExposureBatchSearchProductCategoryByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_batch_search_product_category_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_products.exposure_batch_search_product_composition_by_cichem_id

- **Route**: `POST /exposure/use/product/composition/search/by-cichem-id`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_batch_search_product_composition_by_cichem_id(body: ProductCompositionBatchRequest | ProductCompositionBatchRequestDict, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `body`
- **Params**: `body` — JSON body
- **Returns (parsed)**: `ProductCompositionFullSearchResponse`
- **Returns (raw)**: `ApiResult[ProductCompositionFullSearchResponse, ExposureBatchSearchProductCompositionByCichemIdErrorBody]`
- **Error**: `ExposureBatchSearchProductCompositionByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 413, 415, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ProductCompositionBatchRequest` | `chemical_insights_api/models/product_composition_batch_request.py` |
| `ProductCompositionBatchRequestDict` | `chemical_insights_api/models/product_composition_batch_request.py` |
| `ProductCompositionFullSearchResponse` | `chemical_insights_api/models/product_composition_full_search_response.py` |
| `ExposureBatchSearchProductCompositionByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_batch_search_product_composition_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_products.exposure_list_product_category

- **Route**: `GET /exposure/use/product/category`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_list_product_category(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `ProductCategoryListResponse`
- **Returns (raw)**: `ApiResult[ProductCategoryListResponse, ExposureListProductCategoryErrorBody]`
- **Error**: `ExposureListProductCategoryErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ProductCategoryListResponse` | `chemical_insights_api/models/product_category_list_response.py` |
| `ExposureListProductCategoryErrorBody` | `chemical_insights_api/errors/exposure_list_product_category_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_products.exposure_list_product_composition

- **Route**: `GET /exposure/use/product/composition`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_list_product_composition(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `ProductCompositionListResponse`
- **Returns (raw)**: `ApiResult[ProductCompositionListResponse, ExposureListProductCompositionErrorBody]`
- **Error**: `ExposureListProductCompositionErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ProductCompositionListResponse` | `chemical_insights_api/models/product_composition_list_response.py` |
| `ExposureListProductCompositionErrorBody` | `chemical_insights_api/errors/exposure_list_product_composition_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_products.exposure_search_product_category_by_cichem_id

- **Route**: `GET /exposure/use/product/category/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_search_product_category_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId`
- **Returns (parsed)**: `ProductCategoryResponse`
- **Returns (raw)**: `ApiResult[ProductCategoryResponse, ExposureSearchProductCategoryByCichemIdErrorBody]`
- **Error**: `ExposureSearchProductCategoryByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ProductCategoryResponse` | `chemical_insights_api/models/product_category_response.py` |
| `ExposureSearchProductCategoryByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_search_product_category_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_products.exposure_search_product_composition_by_cichem_id

- **Route**: `GET /exposure/use/product/composition/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_search_product_composition_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId`
- **Returns (parsed)**: `ProductCompositionResponse`
- **Returns (raw)**: `ApiResult[ProductCompositionResponse, ExposureSearchProductCompositionByCichemIdErrorBody]`
- **Error**: `ExposureSearchProductCompositionByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ProductCompositionResponse` | `chemical_insights_api/models/product_composition_response.py` |
| `ExposureSearchProductCompositionByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_search_product_composition_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

