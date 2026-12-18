<!-- Generated file — do not edit; regenerated with the SDK. -->

# HazardAssayAnnotation — operations

Accessor: `client.hazardAssayAnnotation` · Source: `src/resources/hazard-assay-annotation.ts` · 9 operations · Request and error types: namespace `HazardAssayAnnotation`

**Type sources**: every type an operation names, with the file that declares it and the schema value exported beside it. Import every name from `chemical-insights-api`; the `Source` path is where to **read** the shape, never what to import. `ApiError`, the runtime error family and the file vocabulary are excluded — see sdk-map.md.

### hazardListAssayAnnotation

- **Signature**: `hazardListAssayAnnotation(request?: HazardAssayAnnotation.HazardListAssayAnnotationRequest, options?: RequestOptions): ApiPromise<AssayAnnotationListResponse, HazardAssayAnnotation.HazardListAssayAnnotationError>`
- **Wire**: `GET /hazard/targeted-assays/assay-annotation`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `AssayAnnotationListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssayAnnotation.HazardListAssayAnnotationError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssayAnnotation.HazardListAssayAnnotationRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `AssayAnnotationListResponse` | `assayAnnotationListResponseSchema` | `src/models/assay-annotation-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardListAssayList

- **Signature**: `hazardListAssayList(request?: HazardAssayAnnotation.HazardListAssayListRequest, options?: RequestOptions): ApiPromise<AssayListListResponse, HazardAssayAnnotation.HazardListAssayListError>`
- **Wire**: `GET /hazard/targeted-assays/assay-lists`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `AssayListListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssayAnnotation.HazardListAssayListError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssayAnnotation.HazardListAssayListRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `AssayListListResponse` | `assayListListResponseSchema` | `src/models/assay-list-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardSearchAssayAnnotationByAeid

- **Signature**: `hazardSearchAssayAnnotationByAeid(request: HazardAssayAnnotation.HazardSearchAssayAnnotationByAeidRequest, options?: RequestOptions): ApiPromise<AssayAnnotationSearchResponse, HazardAssayAnnotation.HazardSearchAssayAnnotationByAeidError>`
- **Wire**: `GET /hazard/targeted-assays/assay-annotation/search/by-aeid/{aeid}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `AssayAnnotationSearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssayAnnotation.HazardSearchAssayAnnotationByAeidError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssayAnnotation.HazardSearchAssayAnnotationByAeidRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `aeid` | `path` | `number` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `AssayAnnotationSearchResponse` | `assayAnnotationSearchResponseSchema` | `src/models/assay-annotation-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardSearchAssayAnnotationByAssayName

- **Signature**: `hazardSearchAssayAnnotationByAssayName(request: HazardAssayAnnotation.HazardSearchAssayAnnotationByAssayNameRequest, options?: RequestOptions): ApiPromise<AssayAnnotationSearchResponse, HazardAssayAnnotation.HazardSearchAssayAnnotationByAssayNameError>`
- **Wire**: `GET /hazard/targeted-assays/assay-annotation/search/by-assay-name/{assayName}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `AssayAnnotationSearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssayAnnotation.HazardSearchAssayAnnotationByAssayNameError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssayAnnotation.HazardSearchAssayAnnotationByAssayNameRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `assayName` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `AssayAnnotationSearchResponse` | `assayAnnotationSearchResponseSchema` | `src/models/assay-annotation-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardSearchAssayAnnotationByNcbiTaxonId

- **Signature**: `hazardSearchAssayAnnotationByNcbiTaxonId(request: HazardAssayAnnotation.HazardSearchAssayAnnotationByNcbiTaxonIdRequest, options?: RequestOptions): ApiPromise<AssayAnnotationSearchResponse, HazardAssayAnnotation.HazardSearchAssayAnnotationByNcbiTaxonIdError>`
- **Wire**: `GET /hazard/targeted-assays/assay-annotation/search/by-ncbi-taxon-id/{ncbiTaxonId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `AssayAnnotationSearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssayAnnotation.HazardSearchAssayAnnotationByNcbiTaxonIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssayAnnotation.HazardSearchAssayAnnotationByNcbiTaxonIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `ncbiTaxonId` | `path` | `number` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `AssayAnnotationSearchResponse` | `assayAnnotationSearchResponseSchema` | `src/models/assay-annotation-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardSearchAssayAnnotationByOfficialSymbol

- **Signature**: `hazardSearchAssayAnnotationByOfficialSymbol(request: HazardAssayAnnotation.HazardSearchAssayAnnotationByOfficialSymbolRequest, options?: RequestOptions): ApiPromise<AssayAnnotationSearchResponse, HazardAssayAnnotation.HazardSearchAssayAnnotationByOfficialSymbolError>`
- **Wire**: `GET /hazard/targeted-assays/assay-annotation/search/by-official-symbol/{symbol}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `AssayAnnotationSearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssayAnnotation.HazardSearchAssayAnnotationByOfficialSymbolError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssayAnnotation.HazardSearchAssayAnnotationByOfficialSymbolRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `symbol` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `AssayAnnotationSearchResponse` | `assayAnnotationSearchResponseSchema` | `src/models/assay-annotation-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardSearchAssayAnnotationByTissue

- **Signature**: `hazardSearchAssayAnnotationByTissue(request: HazardAssayAnnotation.HazardSearchAssayAnnotationByTissueRequest, options?: RequestOptions): ApiPromise<AssayAnnotationSearchResponse, HazardAssayAnnotation.HazardSearchAssayAnnotationByTissueError>`
- **Wire**: `GET /hazard/targeted-assays/assay-annotation/search/by-tissue/{tissue}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `AssayAnnotationSearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssayAnnotation.HazardSearchAssayAnnotationByTissueError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssayAnnotation.HazardSearchAssayAnnotationByTissueRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `tissue` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `AssayAnnotationSearchResponse` | `assayAnnotationSearchResponseSchema` | `src/models/assay-annotation-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardSearchAssayListByAeid

- **Signature**: `hazardSearchAssayListByAeid(request: HazardAssayAnnotation.HazardSearchAssayListByAeidRequest, options?: RequestOptions): ApiPromise<AssayListSearchResponse, HazardAssayAnnotation.HazardSearchAssayListByAeidError>`
- **Wire**: `GET /hazard/targeted-assays/assay-lists/search/by-aeid/{aeid}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `AssayListSearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssayAnnotation.HazardSearchAssayListByAeidError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssayAnnotation.HazardSearchAssayListByAeidRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `aeid` | `path` | `number` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `AssayListSearchResponse` | `assayListSearchResponseSchema` | `src/models/assay-list-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardSearchAssayListByName

- **Signature**: `hazardSearchAssayListByName(request: HazardAssayAnnotation.HazardSearchAssayListByNameRequest, options?: RequestOptions): ApiPromise<AssayListSearchResponse, HazardAssayAnnotation.HazardSearchAssayListByNameError>`
- **Wire**: `GET /hazard/targeted-assays/assay-lists/search/by-name/{name}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `AssayListSearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssayAnnotation.HazardSearchAssayListByNameError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssayAnnotation.HazardSearchAssayListByNameRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `name` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `AssayListSearchResponse` | `assayListSearchResponseSchema` | `src/models/assay-list-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

