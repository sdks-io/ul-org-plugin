<!-- Generated file — do not edit; regenerated with the SDK. -->

# HazardAssayMc — operations

Accessor: `client.hazardAssayMc` · Source: `src/resources/hazard-assay-mc.ts` · 12 operations · Request and error types: namespace `HazardAssayMc`

**Type sources**: every type an operation names, with the file that declares it and the schema value exported beside it. Import every name from `chemical-insights-api`; the `Source` path is where to **read** the shape, never what to import. `ApiError`, the runtime error family and the file vocabulary are excluded — see sdk-map.md.

### hazardListMcAllData

- **Signature**: `hazardListMcAllData(request?: HazardAssayMc.HazardListMcAllDataRequest, options?: RequestOptions): ApiPromise<McAllDataListResponse, HazardAssayMc.HazardListMcAllDataError>`
- **Wire**: `GET /hazard/targeted-assays/bioactivity/mc`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `McAllDataListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssayMc.HazardListMcAllDataError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssayMc.HazardListMcAllDataRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `McAllDataListResponse` | `mcAllDataListResponseSchema` | `src/models/mc-all-data-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardListMcRepresentativeSample

- **Signature**: `hazardListMcRepresentativeSample(request?: HazardAssayMc.HazardListMcRepresentativeSampleRequest, options?: RequestOptions): ApiPromise<McRepresentativeSampleListResponse, HazardAssayMc.HazardListMcRepresentativeSampleError>`
- **Wire**: `GET /hazard/targeted-assays/bioactivity/mc/representative`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `McRepresentativeSampleListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssayMc.HazardListMcRepresentativeSampleError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssayMc.HazardListMcRepresentativeSampleRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `McRepresentativeSampleListResponse` | `mcRepresentativeSampleListResponseSchema` | `src/models/mc-representative-sample-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardListMcSummary

- **Signature**: `hazardListMcSummary(request?: HazardAssayMc.HazardListMcSummaryRequest, options?: RequestOptions): ApiPromise<McSummaryProjectionResponse, HazardAssayMc.HazardListMcSummaryError>`
- **Wire**: `GET /hazard/targeted-assays/bioactivity/mc/summary`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `McSummaryProjectionResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssayMc.HazardListMcSummaryError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssayMc.HazardListMcSummaryRequest` (3):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `projection` | `query` | `McSummaryProjection` | no | — |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `McSummaryProjection` | `mcSummaryProjectionSchema` | `src/models/mc-summary-projection.ts` |
| `McSummaryProjectionResponse` | `mcSummaryProjectionResponseSchema` | `src/models/unions/mc-summary-projection-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardListMcSummaryAssayList

- **Signature**: `hazardListMcSummaryAssayList(request?: HazardAssayMc.HazardListMcSummaryAssayListRequest, options?: RequestOptions): ApiPromise<McSummaryAssayListListResponse, HazardAssayMc.HazardListMcSummaryAssayListError>`
- **Wire**: `GET /hazard/targeted-assays/bioactivity/mc/summary/assay-list`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `McSummaryAssayListListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssayMc.HazardListMcSummaryAssayListError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssayMc.HazardListMcSummaryAssayListRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `McSummaryAssayListListResponse` | `mcSummaryAssayListListResponseSchema` | `src/models/mc-summary-assay-list-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardSearchMcAllDataByAeid

- **Signature**: `hazardSearchMcAllDataByAeid(request: HazardAssayMc.HazardSearchMcAllDataByAeidRequest, options?: RequestOptions): ApiPromise<McAllDataSearchResponse, HazardAssayMc.HazardSearchMcAllDataByAeidError>`
- **Wire**: `GET /hazard/targeted-assays/bioactivity/mc/search/by-aeid/{aeid}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `McAllDataSearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssayMc.HazardSearchMcAllDataByAeidError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssayMc.HazardSearchMcAllDataByAeidRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `aeid` | `path` | `number` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `McAllDataSearchResponse` | `mcAllDataSearchResponseSchema` | `src/models/mc-all-data-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardSearchMcAllDataByCichemId

- **Signature**: `hazardSearchMcAllDataByCichemId(request: HazardAssayMc.HazardSearchMcAllDataByCichemIdRequest, options?: RequestOptions): ApiPromise<McAllDataSearchResponse, HazardAssayMc.HazardSearchMcAllDataByCichemIdError>`
- **Wire**: `GET /hazard/targeted-assays/bioactivity/mc/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `McAllDataSearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssayMc.HazardSearchMcAllDataByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssayMc.HazardSearchMcAllDataByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `McAllDataSearchResponse` | `mcAllDataSearchResponseSchema` | `src/models/mc-all-data-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardSearchMcRepresentativeSampleByAeid

- **Signature**: `hazardSearchMcRepresentativeSampleByAeid(request: HazardAssayMc.HazardSearchMcRepresentativeSampleByAeidRequest, options?: RequestOptions): ApiPromise<McRepresentativeSampleSearchResponse, HazardAssayMc.HazardSearchMcRepresentativeSampleByAeidError>`
- **Wire**: `GET /hazard/targeted-assays/bioactivity/mc/representative/search/by-aeid/{aeid}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `McRepresentativeSampleSearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssayMc.HazardSearchMcRepresentativeSampleByAeidError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssayMc.HazardSearchMcRepresentativeSampleByAeidRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `aeid` | `path` | `number` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `McRepresentativeSampleSearchResponse` | `mcRepresentativeSampleSearchResponseSchema` | `src/models/mc-representative-sample-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardSearchMcRepresentativeSampleByCichemId

- **Signature**: `hazardSearchMcRepresentativeSampleByCichemId(request: HazardAssayMc.HazardSearchMcRepresentativeSampleByCichemIdRequest, options?: RequestOptions): ApiPromise<McRepresentativeSampleProjectionResponse, HazardAssayMc.HazardSearchMcRepresentativeSampleByCichemIdError>`
- **Wire**: `GET /hazard/targeted-assays/bioactivity/mc/representative/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `McRepresentativeSampleProjectionResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssayMc.HazardSearchMcRepresentativeSampleByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssayMc.HazardSearchMcRepresentativeSampleByCichemIdRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |
| `projection` | `query` | `McRepresentativeSampleProjection` | no |

| Type | Schema value | Source |
| --- | --- | --- |
| `McRepresentativeSampleProjection` | `mcRepresentativeSampleProjectionSchema` | `src/models/mc-representative-sample-projection.ts` |
| `McRepresentativeSampleProjectionResponse` | `mcRepresentativeSampleProjectionResponseSchema` | `src/models/unions/mc-representative-sample-projection-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardSearchMcSummaryAssayListByCichemId

- **Signature**: `hazardSearchMcSummaryAssayListByCichemId(request: HazardAssayMc.HazardSearchMcSummaryAssayListByCichemIdRequest, options?: RequestOptions): ApiPromise<McSummaryAssayListSearchResponse, HazardAssayMc.HazardSearchMcSummaryAssayListByCichemIdError>`
- **Wire**: `GET /hazard/targeted-assays/bioactivity/mc/summary/assay-list/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `McSummaryAssayListSearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssayMc.HazardSearchMcSummaryAssayListByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssayMc.HazardSearchMcSummaryAssayListByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `McSummaryAssayListSearchResponse` | `mcSummaryAssayListSearchResponseSchema` | `src/models/mc-summary-assay-list-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardSearchMcSummaryAssayListById

- **Signature**: `hazardSearchMcSummaryAssayListById(request: HazardAssayMc.HazardSearchMcSummaryAssayListByIdRequest, options?: RequestOptions): ApiPromise<McSummaryAssayListSearchResponse, HazardAssayMc.HazardSearchMcSummaryAssayListByIdError>`
- **Wire**: `GET /hazard/targeted-assays/bioactivity/mc/summary/assay-list/search/by-assay-list-id/{assayListId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `McSummaryAssayListSearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssayMc.HazardSearchMcSummaryAssayListByIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssayMc.HazardSearchMcSummaryAssayListByIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `assayListId` | `path` | `number` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `McSummaryAssayListSearchResponse` | `mcSummaryAssayListSearchResponseSchema` | `src/models/mc-summary-assay-list-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardSearchMcSummaryAssayListByName

- **Signature**: `hazardSearchMcSummaryAssayListByName(request: HazardAssayMc.HazardSearchMcSummaryAssayListByNameRequest, options?: RequestOptions): ApiPromise<McSummaryAssayListSearchResponse, HazardAssayMc.HazardSearchMcSummaryAssayListByNameError>`
- **Wire**: `GET /hazard/targeted-assays/bioactivity/mc/summary/assay-list/search/by-assay-list-name/{assayListName}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `McSummaryAssayListSearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssayMc.HazardSearchMcSummaryAssayListByNameError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssayMc.HazardSearchMcSummaryAssayListByNameRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `assayListName` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `McSummaryAssayListSearchResponse` | `mcSummaryAssayListSearchResponseSchema` | `src/models/mc-summary-assay-list-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardSearchMcSummaryByCichemId

- **Signature**: `hazardSearchMcSummaryByCichemId(request: HazardAssayMc.HazardSearchMcSummaryByCichemIdRequest, options?: RequestOptions): ApiPromise<McSummarySearchResponse, HazardAssayMc.HazardSearchMcSummaryByCichemIdError>`
- **Wire**: `GET /hazard/targeted-assays/bioactivity/mc/summary/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `McSummarySearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssayMc.HazardSearchMcSummaryByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssayMc.HazardSearchMcSummaryByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `McSummarySearchResponse` | `mcSummarySearchResponseSchema` | `src/models/mc-summary-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

