<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureProducts — operations

Accessor: `client.exposureProducts` · Source: `src/resources/exposure-products.ts` · 6 operations · Request and error types: namespace `ExposureProducts`

**Type sources**: every type an operation names, with the file that declares it and the schema value exported beside it. Import every name from `chemical-insights-api`; the `Source` path is where to **read** the shape, never what to import. `ApiError`, the runtime error family and the file vocabulary are excluded — see sdk-map.md.

### exposureBatchSearchProductCategoryByCichemId

- **Signature**: `exposureBatchSearchProductCategoryByCichemId(request: ExposureProducts.ExposureBatchSearchProductCategoryByCichemIdRequest, options?: RequestOptions): ApiPromise<ProductCategoryFullSearchResponse, ExposureProducts.ExposureBatchSearchProductCategoryByCichemIdError>`
- **Wire**: `POST /exposure/use/product/category/search/by-cichem-id`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: `application/json` — the `body` field
- **SDK-sent**: `header Idempotency-Key` (minted per call)
- **Returns**: `ProductCategoryFullSearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureProducts.ExposureBatchSearchProductCategoryByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [413] `ProblemDetail` · `"problemDetail3"` [415] `ProblemDetail` · `"problemDetail4"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureProducts.ExposureBatchSearchProductCategoryByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `body` | `body` | `ProductCategoryBatchRequest` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `ProductCategoryBatchRequest` | `productCategoryBatchRequestSchema` | `src/models/product-category-batch-request.ts` |
| `ProductCategoryFullSearchResponse` | `productCategoryFullSearchResponseSchema` | `src/models/product-category-full-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureBatchSearchProductCompositionByCichemId

- **Signature**: `exposureBatchSearchProductCompositionByCichemId(request: ExposureProducts.ExposureBatchSearchProductCompositionByCichemIdRequest, options?: RequestOptions): ApiPromise<ProductCompositionFullSearchResponse, ExposureProducts.ExposureBatchSearchProductCompositionByCichemIdError>`
- **Wire**: `POST /exposure/use/product/composition/search/by-cichem-id`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: `application/json` — the `body` field
- **SDK-sent**: `header Idempotency-Key` (minted per call)
- **Returns**: `ProductCompositionFullSearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureProducts.ExposureBatchSearchProductCompositionByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [413] `ProblemDetail` · `"problemDetail3"` [415] `ProblemDetail` · `"problemDetail4"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureProducts.ExposureBatchSearchProductCompositionByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `body` | `body` | `ProductCompositionBatchRequest` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `ProductCompositionBatchRequest` | `productCompositionBatchRequestSchema` | `src/models/product-composition-batch-request.ts` |
| `ProductCompositionFullSearchResponse` | `productCompositionFullSearchResponseSchema` | `src/models/product-composition-full-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureListProductCategory

- **Signature**: `exposureListProductCategory(request?: ExposureProducts.ExposureListProductCategoryRequest, options?: RequestOptions): ApiPromise<ProductCategoryListResponse, ExposureProducts.ExposureListProductCategoryError>`
- **Wire**: `GET /exposure/use/product/category`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `ProductCategoryListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureProducts.ExposureListProductCategoryError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureProducts.ExposureListProductCategoryRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `ProductCategoryListResponse` | `productCategoryListResponseSchema` | `src/models/product-category-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureListProductComposition

- **Signature**: `exposureListProductComposition(request?: ExposureProducts.ExposureListProductCompositionRequest, options?: RequestOptions): ApiPromise<ProductCompositionListResponse, ExposureProducts.ExposureListProductCompositionError>`
- **Wire**: `GET /exposure/use/product/composition`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `ProductCompositionListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureProducts.ExposureListProductCompositionError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureProducts.ExposureListProductCompositionRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `ProductCompositionListResponse` | `productCompositionListResponseSchema` | `src/models/product-composition-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureSearchProductCategoryByCichemId

- **Signature**: `exposureSearchProductCategoryByCichemId(request: ExposureProducts.ExposureSearchProductCategoryByCichemIdRequest, options?: RequestOptions): ApiPromise<ProductCategoryResponse, ExposureProducts.ExposureSearchProductCategoryByCichemIdError>`
- **Wire**: `GET /exposure/use/product/category/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `ProductCategoryResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureProducts.ExposureSearchProductCategoryByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureProducts.ExposureSearchProductCategoryByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `ProductCategoryResponse` | `productCategoryResponseSchema` | `src/models/product-category-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureSearchProductCompositionByCichemId

- **Signature**: `exposureSearchProductCompositionByCichemId(request: ExposureProducts.ExposureSearchProductCompositionByCichemIdRequest, options?: RequestOptions): ApiPromise<ProductCompositionResponse, ExposureProducts.ExposureSearchProductCompositionByCichemIdError>`
- **Wire**: `GET /exposure/use/product/composition/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `ProductCompositionResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureProducts.ExposureSearchProductCompositionByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureProducts.ExposureSearchProductCompositionByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `ProductCompositionResponse` | `productCompositionResponseSchema` | `src/models/product-composition-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

