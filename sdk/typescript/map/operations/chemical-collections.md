<!-- Generated file — do not edit; regenerated with the SDK. -->

# ChemicalCollections — operations

Accessor: `client.chemicalCollections` · Source: `src/resources/chemical-collections.ts` · 9 operations · Request and error types: namespace `ChemicalCollections`

**Type sources**: every type an operation names, with the file that declares it and the schema value exported beside it. Import every name from `chemical-insights-api`; the `Source` path is where to **read** the shape, never what to import. `ApiError`, the runtime error family and the file vocabulary are excluded — see sdk-map.md.

### chemicalBatchSearchCollectionById

- **Signature**: `chemicalBatchSearchCollectionById(request: ChemicalCollections.ChemicalBatchSearchCollectionByIdRequest, options?: RequestOptions): ApiPromise<ChemicalCollectionFullResponse, ChemicalCollections.ChemicalBatchSearchCollectionByIdError>`
- **Wire**: `POST /chemical/collections/search/by-id`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: `application/json` — the `body` field
- **SDK-sent**: `header Idempotency-Key` (minted per call)
- **Returns**: `ChemicalCollectionFullResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ChemicalCollections.ChemicalBatchSearchCollectionByIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [413] `ProblemDetail` · `"problemDetail3"` [415] `ProblemDetail` · `"problemDetail4"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ChemicalCollections.ChemicalBatchSearchCollectionByIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `body` | `body` | `ChemicalCollectionByIdRequest` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `ChemicalCollectionByIdRequest` | `chemicalCollectionByIdRequestSchema` | `src/models/chemical-collection-by-id-request.ts` |
| `ChemicalCollectionFullResponse` | `chemicalCollectionFullResponseSchema` | `src/models/chemical-collection-full-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### chemicalBatchSearchCollectionByName

- **Signature**: `chemicalBatchSearchCollectionByName(request: ChemicalCollections.ChemicalBatchSearchCollectionByNameRequest, options?: RequestOptions): ApiPromise<ChemicalCollectionFullResponse, ChemicalCollections.ChemicalBatchSearchCollectionByNameError>`
- **Wire**: `POST /chemical/collections/search/by-name`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: `application/json` — the `body` field
- **SDK-sent**: `header Idempotency-Key` (minted per call)
- **Returns**: `ChemicalCollectionFullResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ChemicalCollections.ChemicalBatchSearchCollectionByNameError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [413] `ProblemDetail` · `"problemDetail3"` [415] `ProblemDetail` · `"problemDetail4"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ChemicalCollections.ChemicalBatchSearchCollectionByNameRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `body` | `body` | `ChemicalCollectionByNameRequest` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `ChemicalCollectionByNameRequest` | `chemicalCollectionByNameRequestSchema` | `src/models/chemical-collection-by-name-request.ts` |
| `ChemicalCollectionFullResponse` | `chemicalCollectionFullResponseSchema` | `src/models/chemical-collection-full-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### chemicalBatchSearchCollectionChemicalByCollectionGroups

- **Signature**: `chemicalBatchSearchCollectionChemicalByCollectionGroups(request: ChemicalCollections.ChemicalBatchSearchCollectionChemicalByCollectionGroupsRequest, options?: RequestOptions): ApiPromise<CollectionChemicalIntegrateResponse[], ChemicalCollections.ChemicalBatchSearchCollectionChemicalByCollectionGroupsError>`
- **Wire**: `POST /chemical/collection/chemicals/integrate`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: `application/json` — the `body` field
- **SDK-sent**: `header Idempotency-Key` (minted per call)
- **Returns**: `CollectionChemicalIntegrateResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ChemicalCollections.ChemicalBatchSearchCollectionChemicalByCollectionGroupsError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [413] `ProblemDetail` · `"problemDetail3"` [415] `ProblemDetail` · `"problemDetail4"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ChemicalCollections.ChemicalBatchSearchCollectionChemicalByCollectionGroupsRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `body` | `body` | `CollectionChemicalIntegrateRequest` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `CollectionChemicalIntegrateRequest` | `collectionChemicalIntegrateRequestSchema` | `src/models/collection-chemical-integrate-request.ts` |
| `CollectionChemicalIntegrateResponse` | `collectionChemicalIntegrateResponseSchema` | `src/models/collection-chemical-integrate-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### chemicalGetCollectionById

- **Signature**: `chemicalGetCollectionById(request: ChemicalCollections.ChemicalGetCollectionByIdRequest, options?: RequestOptions): ApiPromise<ChemicalCollectionFullResponse, ChemicalCollections.ChemicalGetCollectionByIdError>`
- **Wire**: `GET /chemical/collections/search/by-id/{id}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `ChemicalCollectionFullResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ChemicalCollections.ChemicalGetCollectionByIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ChemicalCollections.ChemicalGetCollectionByIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `id` | `path` | `number` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `ChemicalCollectionFullResponse` | `chemicalCollectionFullResponseSchema` | `src/models/chemical-collection-full-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### chemicalListCollection

- **Signature**: `chemicalListCollection(request?: ChemicalCollections.ChemicalListCollectionRequest, options?: RequestOptions): ApiPromise<ChemicalCollectionsResponse, ChemicalCollections.ChemicalListCollectionError>`
- **Wire**: `GET /chemical/collections`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `ChemicalCollectionsResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ChemicalCollections.ChemicalListCollectionError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ChemicalCollections.ChemicalListCollectionRequest` (3):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `projection` | `query` | `CollectionCatalogProjection` | no | — |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `CollectionCatalogProjection` | `collectionCatalogProjectionSchema` | `src/models/collection-catalog-projection.ts` |
| `ChemicalCollectionsResponse` | `chemicalCollectionsResponseSchema` | `src/models/unions/chemical-collections-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### chemicalListCollectionChemical

- **Signature**: `chemicalListCollectionChemical(request?: ChemicalCollections.ChemicalListCollectionChemicalRequest, options?: RequestOptions): ApiPromise<CollectionChemicalListResponse, ChemicalCollections.ChemicalListCollectionChemicalError>`
- **Wire**: `GET /chemical/collection/chemicals`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `CollectionChemicalListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ChemicalCollections.ChemicalListCollectionChemicalError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ChemicalCollections.ChemicalListCollectionChemicalRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `CollectionChemicalListResponse` | `collectionChemicalListResponseSchema` | `src/models/collection-chemical-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### chemicalSearchCollectionByName

- **Signature**: `chemicalSearchCollectionByName(request: ChemicalCollections.ChemicalSearchCollectionByNameRequest, options?: RequestOptions): ApiPromise<ChemicalCollectionFullResponse, ChemicalCollections.ChemicalSearchCollectionByNameError>`
- **Wire**: `GET /chemical/collections/search/by-name/{name}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `ChemicalCollectionFullResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ChemicalCollections.ChemicalSearchCollectionByNameError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ChemicalCollections.ChemicalSearchCollectionByNameRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `name` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `ChemicalCollectionFullResponse` | `chemicalCollectionFullResponseSchema` | `src/models/chemical-collection-full-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### chemicalSearchCollectionChemicalByCichemId

- **Signature**: `chemicalSearchCollectionChemicalByCichemId(request: ChemicalCollections.ChemicalSearchCollectionChemicalByCichemIdRequest, options?: RequestOptions): ApiPromise<CollectionChemicalByCichemResponse[], ChemicalCollections.ChemicalSearchCollectionChemicalByCichemIdError>`
- **Wire**: `GET /chemical/collection/chemicals/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `CollectionChemicalByCichemResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ChemicalCollections.ChemicalSearchCollectionChemicalByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ChemicalCollections.ChemicalSearchCollectionChemicalByCichemIdRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |
| `projection` | `query` | `CollectionChemicalByCichemProjection` | no |

| Type | Schema value | Source |
| --- | --- | --- |
| `CollectionChemicalByCichemProjection` | `collectionChemicalByCichemProjectionSchema` | `src/models/collection-chemical-by-cichem-projection.ts` |
| `CollectionChemicalByCichemResponse` | `collectionChemicalByCichemResponseSchema` | `src/models/unions/collection-chemical-by-cichem-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### chemicalSearchCollectionChemicalByCollectionId

- **Signature**: `chemicalSearchCollectionChemicalByCollectionId(request: ChemicalCollections.ChemicalSearchCollectionChemicalByCollectionIdRequest, options?: RequestOptions): ApiPromise<CollectionChemicalByCollectionResponse[], ChemicalCollections.ChemicalSearchCollectionChemicalByCollectionIdError>`
- **Wire**: `GET /chemical/collection/chemicals/search/by-collection-id/{collectionId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `CollectionChemicalByCollectionResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ChemicalCollections.ChemicalSearchCollectionChemicalByCollectionIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ChemicalCollections.ChemicalSearchCollectionChemicalByCollectionIdRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `collectionId` | `path` | `number` | yes |
| `projection` | `query` | `CollectionChemicalByCollectionProjection` | no |

| Type | Schema value | Source |
| --- | --- | --- |
| `CollectionChemicalByCollectionProjection` | `collectionChemicalByCollectionProjectionSchema` | `src/models/collection-chemical-by-collection-projection.ts` |
| `CollectionChemicalByCollectionResponse` | `collectionChemicalByCollectionResponseSchema` | `src/models/unions/collection-chemical-by-collection-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

