<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureUseDefinitions — operations

Accessor: `client.exposureUseDefinitions` · Source: `src/resources/exposure-use-definitions.ts` · 6 operations · Request and error types: namespace `ExposureUseDefinitions`

**Type sources**: every type an operation names, with the file that declares it and the schema value exported beside it. Import every name from `chemical-insights-api`; the `Source` path is where to **read** the shape, never what to import. `ApiError`, the runtime error family and the file vocabulary are excluded — see sdk-map.md.

### exposureListFunctionCategoryDefinition

- **Signature**: `exposureListFunctionCategoryDefinition(request?: ExposureUseDefinitions.ExposureListFunctionCategoryDefinitionRequest, options?: RequestOptions): ApiPromise<FunctionCategoryDefinitionListResponse, ExposureUseDefinitions.ExposureListFunctionCategoryDefinitionError>`
- **Wire**: `GET /exposure/use/functional/category-definitions`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `FunctionCategoryDefinitionListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureUseDefinitions.ExposureListFunctionCategoryDefinitionError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureUseDefinitions.ExposureListFunctionCategoryDefinitionRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `FunctionCategoryDefinitionListResponse` | `functionCategoryDefinitionListResponseSchema` | `src/models/function-category-definition-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureListListPresenceKeywordDefinition

- **Signature**: `exposureListListPresenceKeywordDefinition(request?: ExposureUseDefinitions.ExposureListListPresenceKeywordDefinitionRequest, options?: RequestOptions): ApiPromise<ListPresenceKeywordDefinitionListResponse, ExposureUseDefinitions.ExposureListListPresenceKeywordDefinitionError>`
- **Wire**: `GET /exposure/use/list-presence/keyword-definitions`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `ListPresenceKeywordDefinitionListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureUseDefinitions.ExposureListListPresenceKeywordDefinitionError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureUseDefinitions.ExposureListListPresenceKeywordDefinitionRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `ListPresenceKeywordDefinitionListResponse` | `listPresenceKeywordDefinitionListResponseSchema` | `src/models/list-presence-keyword-definition-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureListPucDefinition

- **Signature**: `exposureListPucDefinition(request?: ExposureUseDefinitions.ExposureListPucDefinitionRequest, options?: RequestOptions): ApiPromise<PucDefinitionListResponse, ExposureUseDefinitions.ExposureListPucDefinitionError>`
- **Wire**: `GET /exposure/use/puc-definitions`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `PucDefinitionListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureUseDefinitions.ExposureListPucDefinitionError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureUseDefinitions.ExposureListPucDefinitionRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `PucDefinitionListResponse` | `pucDefinitionListResponseSchema` | `src/models/puc-definition-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureSearchFunctionCategoryDefinitionByFunctionCategory

- **Signature**: `exposureSearchFunctionCategoryDefinitionByFunctionCategory(request: ExposureUseDefinitions.ExposureSearchFunctionCategoryDefinitionByFunctionCategoryRequest, options?: RequestOptions): ApiPromise<FunctionCategoryDefinitionDetailSearchResponse, ExposureUseDefinitions.ExposureSearchFunctionCategoryDefinitionByFunctionCategoryError>`
- **Wire**: `GET /exposure/use/functional/category-definitions/search/by-function-category/{functionCategory}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `FunctionCategoryDefinitionDetailSearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureUseDefinitions.ExposureSearchFunctionCategoryDefinitionByFunctionCategoryError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureUseDefinitions.ExposureSearchFunctionCategoryDefinitionByFunctionCategoryRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `functionCategory` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `FunctionCategoryDefinitionDetailSearchResponse` | `functionCategoryDefinitionDetailSearchResponseSchema` | `src/models/function-category-definition-detail-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureSearchListPresenceKeywordDefinitionByKeyword

- **Signature**: `exposureSearchListPresenceKeywordDefinitionByKeyword(request: ExposureUseDefinitions.ExposureSearchListPresenceKeywordDefinitionByKeywordRequest, options?: RequestOptions): ApiPromise<ListPresenceKeywordDefinitionDetailSearchResponse, ExposureUseDefinitions.ExposureSearchListPresenceKeywordDefinitionByKeywordError>`
- **Wire**: `GET /exposure/use/list-presence/keyword-definitions/search/by-keyword/{keyword}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `ListPresenceKeywordDefinitionDetailSearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureUseDefinitions.ExposureSearchListPresenceKeywordDefinitionByKeywordError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureUseDefinitions.ExposureSearchListPresenceKeywordDefinitionByKeywordRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `keyword` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `ListPresenceKeywordDefinitionDetailSearchResponse` | `listPresenceKeywordDefinitionDetailSearchResponseSchema` | `src/models/list-presence-keyword-definition-detail-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureSearchPucDefinitionByPucShort

- **Signature**: `exposureSearchPucDefinitionByPucShort(request: ExposureUseDefinitions.ExposureSearchPucDefinitionByPucShortRequest, options?: RequestOptions): ApiPromise<PucDefinitionDetailSearchResponse, ExposureUseDefinitions.ExposureSearchPucDefinitionByPucShortError>`
- **Wire**: `GET /exposure/use/puc-definitions/search/by-puc-short/{pucShort}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `PucDefinitionDetailSearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureUseDefinitions.ExposureSearchPucDefinitionByPucShortError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureUseDefinitions.ExposureSearchPucDefinitionByPucShortRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `pucShort` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `PucDefinitionDetailSearchResponse` | `pucDefinitionDetailSearchResponseSchema` | `src/models/puc-definition-detail-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

