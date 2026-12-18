<!-- Generated file — do not edit; regenerated with the SDK. -->

# HazardAssayBioactivity — operations

Accessor: `client.hazardAssayBioactivity` · Source: `src/resources/hazard-assay-bioactivity.ts` · 11 operations · Request and error types: namespace `HazardAssayBioactivity`

**Type sources**: every type an operation names, with the file that declares it and the schema value exported beside it. Import every name from `chemical-insights-api`; the `Source` path is where to **read** the shape, never what to import. `ApiError`, the runtime error family and the file vocabulary are excluded — see sdk-map.md.

### hazardListBioactivity

- **Signature**: `hazardListBioactivity(request?: HazardAssayBioactivity.HazardListBioactivityRequest, options?: RequestOptions): ApiPromise<BioactivityListResponse, HazardAssayBioactivity.HazardListBioactivityError>`
- **Wire**: `GET /hazard/targeted-assays/bioactivity`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `BioactivityListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssayBioactivity.HazardListBioactivityError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssayBioactivity.HazardListBioactivityRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `BioactivityListResponse` | `bioactivityListResponseSchema` | `src/models/bioactivity-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardListBioactivityAssayList

- **Signature**: `hazardListBioactivityAssayList(request?: HazardAssayBioactivity.HazardListBioactivityAssayListRequest, options?: RequestOptions): ApiPromise<BioactivityAssayListListResponse, HazardAssayBioactivity.HazardListBioactivityAssayListError>`
- **Wire**: `GET /hazard/targeted-assays/bioactivity/assay-list`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `BioactivityAssayListListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssayBioactivity.HazardListBioactivityAssayListError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssayBioactivity.HazardListBioactivityAssayListRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `BioactivityAssayListListResponse` | `bioactivityAssayListListResponseSchema` | `src/models/bioactivity-assay-list-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardListBioactivitySummary

- **Signature**: `hazardListBioactivitySummary(request?: HazardAssayBioactivity.HazardListBioactivitySummaryRequest, options?: RequestOptions): ApiPromise<BioactivitySummaryListResponse, HazardAssayBioactivity.HazardListBioactivitySummaryError>`
- **Wire**: `GET /hazard/targeted-assays/bioactivity/summary`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `BioactivitySummaryListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssayBioactivity.HazardListBioactivitySummaryError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssayBioactivity.HazardListBioactivitySummaryRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `BioactivitySummaryListResponse` | `bioactivitySummaryListResponseSchema` | `src/models/bioactivity-summary-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardListBioactivitySummaryAssayList

- **Signature**: `hazardListBioactivitySummaryAssayList(request?: HazardAssayBioactivity.HazardListBioactivitySummaryAssayListRequest, options?: RequestOptions): ApiPromise<BioactivitySummaryAssayListListResponse, HazardAssayBioactivity.HazardListBioactivitySummaryAssayListError>`
- **Wire**: `GET /hazard/targeted-assays/bioactivity/summary/assay-list`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `BioactivitySummaryAssayListListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssayBioactivity.HazardListBioactivitySummaryAssayListError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssayBioactivity.HazardListBioactivitySummaryAssayListRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `BioactivitySummaryAssayListListResponse` | `bioactivitySummaryAssayListListResponseSchema` | `src/models/bioactivity-summary-assay-list-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardListMinimumBioactivity

- **Signature**: `hazardListMinimumBioactivity(request?: HazardAssayBioactivity.HazardListMinimumBioactivityRequest, options?: RequestOptions): ApiPromise<MinimumBioactivityListResponse, HazardAssayBioactivity.HazardListMinimumBioactivityError>`
- **Wire**: `GET /hazard/targeted-assays/bioactivity/minimum`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `MinimumBioactivityListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssayBioactivity.HazardListMinimumBioactivityError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssayBioactivity.HazardListMinimumBioactivityRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `MinimumBioactivityListResponse` | `minimumBioactivityListResponseSchema` | `src/models/minimum-bioactivity-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardSearchBioactivityAssayListByCichemId

- **Signature**: `hazardSearchBioactivityAssayListByCichemId(request: HazardAssayBioactivity.HazardSearchBioactivityAssayListByCichemIdRequest, options?: RequestOptions): ApiPromise<BioactivityAssayListProjectionResponse, HazardAssayBioactivity.HazardSearchBioactivityAssayListByCichemIdError>`
- **Wire**: `GET /hazard/targeted-assays/bioactivity/assay-list/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `BioactivityAssayListProjectionResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssayBioactivity.HazardSearchBioactivityAssayListByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssayBioactivity.HazardSearchBioactivityAssayListByCichemIdRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |
| `projection` | `query` | `BioactivityAssayListProjection` | no |

| Type | Schema value | Source |
| --- | --- | --- |
| `BioactivityAssayListProjection` | `bioactivityAssayListProjectionSchema` | `src/models/bioactivity-assay-list-projection.ts` |
| `BioactivityAssayListProjectionResponse` | `bioactivityAssayListProjectionResponseSchema` | `src/models/unions/bioactivity-assay-list-projection-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardSearchBioactivityByAeid

- **Signature**: `hazardSearchBioactivityByAeid(request: HazardAssayBioactivity.HazardSearchBioactivityByAeidRequest, options?: RequestOptions): ApiPromise<BioactivitySearchResponse, HazardAssayBioactivity.HazardSearchBioactivityByAeidError>`
- **Wire**: `GET /hazard/targeted-assays/bioactivity/search/by-aeid/{aeid}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `BioactivitySearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssayBioactivity.HazardSearchBioactivityByAeidError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssayBioactivity.HazardSearchBioactivityByAeidRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `aeid` | `path` | `number` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `BioactivitySearchResponse` | `bioactivitySearchResponseSchema` | `src/models/bioactivity-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardSearchBioactivityByCichemId

- **Signature**: `hazardSearchBioactivityByCichemId(request: HazardAssayBioactivity.HazardSearchBioactivityByCichemIdRequest, options?: RequestOptions): ApiPromise<BioactivityProjectionResponse, HazardAssayBioactivity.HazardSearchBioactivityByCichemIdError>`
- **Wire**: `GET /hazard/targeted-assays/bioactivity/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `BioactivityProjectionResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssayBioactivity.HazardSearchBioactivityByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssayBioactivity.HazardSearchBioactivityByCichemIdRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |
| `projection` | `query` | `BioactivityProjection` | no |

| Type | Schema value | Source |
| --- | --- | --- |
| `BioactivityProjection` | `bioactivityProjectionSchema` | `src/models/bioactivity-projection.ts` |
| `BioactivityProjectionResponse` | `bioactivityProjectionResponseSchema` | `src/models/unions/bioactivity-projection-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardSearchBioactivitySummaryAssayListByCichemId

- **Signature**: `hazardSearchBioactivitySummaryAssayListByCichemId(request: HazardAssayBioactivity.HazardSearchBioactivitySummaryAssayListByCichemIdRequest, options?: RequestOptions): ApiPromise<BioactivitySummaryAssayListProjectionResponse, HazardAssayBioactivity.HazardSearchBioactivitySummaryAssayListByCichemIdError>`
- **Wire**: `GET /hazard/targeted-assays/bioactivity/summary/assay-list/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `BioactivitySummaryAssayListProjectionResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssayBioactivity.HazardSearchBioactivitySummaryAssayListByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssayBioactivity.HazardSearchBioactivitySummaryAssayListByCichemIdRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |
| `projection` | `query` | `BioactivitySummaryAssayListProjection` | no |

| Type | Schema value | Source |
| --- | --- | --- |
| `BioactivitySummaryAssayListProjection` | `bioactivitySummaryAssayListProjectionSchema` | `src/models/bioactivity-summary-assay-list-projection.ts` |
| `BioactivitySummaryAssayListProjectionResponse` | `bioactivitySummaryAssayListProjectionResponseSchema` | `src/models/unions/bioactivity-summary-assay-list-projection-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardSearchBioactivitySummaryByCichemId

- **Signature**: `hazardSearchBioactivitySummaryByCichemId(request: HazardAssayBioactivity.HazardSearchBioactivitySummaryByCichemIdRequest, options?: RequestOptions): ApiPromise<BioactivitySummaryProjectionResponse, HazardAssayBioactivity.HazardSearchBioactivitySummaryByCichemIdError>`
- **Wire**: `GET /hazard/targeted-assays/bioactivity/summary/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `BioactivitySummaryProjectionResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssayBioactivity.HazardSearchBioactivitySummaryByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssayBioactivity.HazardSearchBioactivitySummaryByCichemIdRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |
| `projection` | `query` | `BioactivitySummaryProjection` | no |

| Type | Schema value | Source |
| --- | --- | --- |
| `BioactivitySummaryProjection` | `bioactivitySummaryProjectionSchema` | `src/models/bioactivity-summary-projection.ts` |
| `BioactivitySummaryProjectionResponse` | `bioactivitySummaryProjectionResponseSchema` | `src/models/unions/bioactivity-summary-projection-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardSearchMinimumBioactivityByCichemId

- **Signature**: `hazardSearchMinimumBioactivityByCichemId(request: HazardAssayBioactivity.HazardSearchMinimumBioactivityByCichemIdRequest, options?: RequestOptions): ApiPromise<MinimumBioactivitySearchResponse, HazardAssayBioactivity.HazardSearchMinimumBioactivityByCichemIdError>`
- **Wire**: `GET /hazard/targeted-assays/bioactivity/minimum/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `MinimumBioactivitySearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssayBioactivity.HazardSearchMinimumBioactivityByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssayBioactivity.HazardSearchMinimumBioactivityByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `MinimumBioactivitySearchResponse` | `minimumBioactivitySearchResponseSchema` | `src/models/minimum-bioactivity-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

