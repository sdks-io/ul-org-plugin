<!-- Generated file — do not edit; regenerated with the SDK. -->

# HazardAssaySc — operations

Accessor: `client.hazardAssaySc` · Source: `src/resources/hazard-assay-sc.ts` · 12 operations · Request and error types: namespace `HazardAssaySc`

**Type sources**: every type an operation names, with the file that declares it and the schema value exported beside it. Import every name from `chemical-insights-api`; the `Source` path is where to **read** the shape, never what to import. `ApiError`, the runtime error family and the file vocabulary are excluded — see sdk-map.md.

### hazardListScAllData

- **Signature**: `hazardListScAllData(request?: HazardAssaySc.HazardListScAllDataRequest, options?: RequestOptions): ApiPromise<ScAllDataListResponse, HazardAssaySc.HazardListScAllDataError>`
- **Wire**: `GET /hazard/targeted-assays/bioactivity/sc`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `ScAllDataListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssaySc.HazardListScAllDataError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssaySc.HazardListScAllDataRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `ScAllDataListResponse` | `scAllDataListResponseSchema` | `src/models/sc-all-data-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardListScRepresentativeSample

- **Signature**: `hazardListScRepresentativeSample(request?: HazardAssaySc.HazardListScRepresentativeSampleRequest, options?: RequestOptions): ApiPromise<ScRepresentativeSampleListResponse, HazardAssaySc.HazardListScRepresentativeSampleError>`
- **Wire**: `GET /hazard/targeted-assays/bioactivity/sc/representative`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `ScRepresentativeSampleListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssaySc.HazardListScRepresentativeSampleError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssaySc.HazardListScRepresentativeSampleRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `ScRepresentativeSampleListResponse` | `scRepresentativeSampleListResponseSchema` | `src/models/sc-representative-sample-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardListScSummary

- **Signature**: `hazardListScSummary(request?: HazardAssaySc.HazardListScSummaryRequest, options?: RequestOptions): ApiPromise<ScSummaryListResponse, HazardAssaySc.HazardListScSummaryError>`
- **Wire**: `GET /hazard/targeted-assays/bioactivity/sc/summary`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `ScSummaryListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssaySc.HazardListScSummaryError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssaySc.HazardListScSummaryRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `ScSummaryListResponse` | `scSummaryListResponseSchema` | `src/models/sc-summary-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardListScSummaryAssayList

- **Signature**: `hazardListScSummaryAssayList(request?: HazardAssaySc.HazardListScSummaryAssayListRequest, options?: RequestOptions): ApiPromise<ScSummaryAssayListListResponse, HazardAssaySc.HazardListScSummaryAssayListError>`
- **Wire**: `GET /hazard/targeted-assays/bioactivity/sc/summary/assay-list`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `ScSummaryAssayListListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssaySc.HazardListScSummaryAssayListError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssaySc.HazardListScSummaryAssayListRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `ScSummaryAssayListListResponse` | `scSummaryAssayListListResponseSchema` | `src/models/sc-summary-assay-list-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardSearchScAllDataByAeid

- **Signature**: `hazardSearchScAllDataByAeid(request: HazardAssaySc.HazardSearchScAllDataByAeidRequest, options?: RequestOptions): ApiPromise<ScAllDataSearchResponse, HazardAssaySc.HazardSearchScAllDataByAeidError>`
- **Wire**: `GET /hazard/targeted-assays/bioactivity/sc/search/by-aeid/{aeid}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `ScAllDataSearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssaySc.HazardSearchScAllDataByAeidError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssaySc.HazardSearchScAllDataByAeidRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `aeid` | `path` | `number` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `ScAllDataSearchResponse` | `scAllDataSearchResponseSchema` | `src/models/sc-all-data-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardSearchScAllDataByCichemId

- **Signature**: `hazardSearchScAllDataByCichemId(request: HazardAssaySc.HazardSearchScAllDataByCichemIdRequest, options?: RequestOptions): ApiPromise<ScAllDataSearchResponse, HazardAssaySc.HazardSearchScAllDataByCichemIdError>`
- **Wire**: `GET /hazard/targeted-assays/bioactivity/sc/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `ScAllDataSearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssaySc.HazardSearchScAllDataByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssaySc.HazardSearchScAllDataByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `ScAllDataSearchResponse` | `scAllDataSearchResponseSchema` | `src/models/sc-all-data-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardSearchScRepresentativeSampleByAeid

- **Signature**: `hazardSearchScRepresentativeSampleByAeid(request: HazardAssaySc.HazardSearchScRepresentativeSampleByAeidRequest, options?: RequestOptions): ApiPromise<ScRepresentativeSampleSearchResponse, HazardAssaySc.HazardSearchScRepresentativeSampleByAeidError>`
- **Wire**: `GET /hazard/targeted-assays/bioactivity/sc/representative/search/by-aeid/{aeid}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `ScRepresentativeSampleSearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssaySc.HazardSearchScRepresentativeSampleByAeidError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssaySc.HazardSearchScRepresentativeSampleByAeidRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `aeid` | `path` | `number` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `ScRepresentativeSampleSearchResponse` | `scRepresentativeSampleSearchResponseSchema` | `src/models/sc-representative-sample-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardSearchScRepresentativeSampleByCichemId

- **Signature**: `hazardSearchScRepresentativeSampleByCichemId(request: HazardAssaySc.HazardSearchScRepresentativeSampleByCichemIdRequest, options?: RequestOptions): ApiPromise<ScRepresentativeSampleSearchResponse, HazardAssaySc.HazardSearchScRepresentativeSampleByCichemIdError>`
- **Wire**: `GET /hazard/targeted-assays/bioactivity/sc/representative/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `ScRepresentativeSampleSearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssaySc.HazardSearchScRepresentativeSampleByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssaySc.HazardSearchScRepresentativeSampleByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `ScRepresentativeSampleSearchResponse` | `scRepresentativeSampleSearchResponseSchema` | `src/models/sc-representative-sample-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardSearchScSummaryAssayListByCichemId

- **Signature**: `hazardSearchScSummaryAssayListByCichemId(request: HazardAssaySc.HazardSearchScSummaryAssayListByCichemIdRequest, options?: RequestOptions): ApiPromise<ScSummaryAssayListSearchResponse, HazardAssaySc.HazardSearchScSummaryAssayListByCichemIdError>`
- **Wire**: `GET /hazard/targeted-assays/bioactivity/sc/summary/assay-list/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `ScSummaryAssayListSearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssaySc.HazardSearchScSummaryAssayListByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssaySc.HazardSearchScSummaryAssayListByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `ScSummaryAssayListSearchResponse` | `scSummaryAssayListSearchResponseSchema` | `src/models/sc-summary-assay-list-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardSearchScSummaryAssayListById

- **Signature**: `hazardSearchScSummaryAssayListById(request: HazardAssaySc.HazardSearchScSummaryAssayListByIdRequest, options?: RequestOptions): ApiPromise<ScSummaryAssayListSearchResponse, HazardAssaySc.HazardSearchScSummaryAssayListByIdError>`
- **Wire**: `GET /hazard/targeted-assays/bioactivity/sc/summary/assay-list/search/by-assay-list-id/{assayListId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `ScSummaryAssayListSearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssaySc.HazardSearchScSummaryAssayListByIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssaySc.HazardSearchScSummaryAssayListByIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `assayListId` | `path` | `number` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `ScSummaryAssayListSearchResponse` | `scSummaryAssayListSearchResponseSchema` | `src/models/sc-summary-assay-list-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardSearchScSummaryAssayListByName

- **Signature**: `hazardSearchScSummaryAssayListByName(request: HazardAssaySc.HazardSearchScSummaryAssayListByNameRequest, options?: RequestOptions): ApiPromise<ScSummaryAssayListSearchResponse, HazardAssaySc.HazardSearchScSummaryAssayListByNameError>`
- **Wire**: `GET /hazard/targeted-assays/bioactivity/sc/summary/assay-list/search/by-assay-list-name/{assayListName}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `ScSummaryAssayListSearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssaySc.HazardSearchScSummaryAssayListByNameError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssaySc.HazardSearchScSummaryAssayListByNameRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `assayListName` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `ScSummaryAssayListSearchResponse` | `scSummaryAssayListSearchResponseSchema` | `src/models/sc-summary-assay-list-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardSearchScSummaryByCichemId

- **Signature**: `hazardSearchScSummaryByCichemId(request: HazardAssaySc.HazardSearchScSummaryByCichemIdRequest, options?: RequestOptions): ApiPromise<ScSummarySearchResponse, HazardAssaySc.HazardSearchScSummaryByCichemIdError>`
- **Wire**: `GET /hazard/targeted-assays/bioactivity/sc/summary/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `ScSummarySearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssaySc.HazardSearchScSummaryByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssaySc.HazardSearchScSummaryByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `ScSummarySearchResponse` | `scSummarySearchResponseSchema` | `src/models/sc-summary-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

