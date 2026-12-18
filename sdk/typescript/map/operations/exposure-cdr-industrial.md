<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureCdrIndustrial — operations

Accessor: `client.exposureCdrIndustrial` · Source: `src/resources/exposure-cdr-industrial.ts` · 6 operations · Request and error types: namespace `ExposureCdrIndustrial`

**Type sources**: every type an operation names, with the file that declares it and the schema value exported beside it. Import every name from `chemical-insights-api`; the `Source` path is where to **read** the shape, never what to import. `ApiError`, the runtime error family and the file vocabulary are excluded — see sdk-map.md.

### exposureBatchSearchCdrIndustrialDataByCichemId

- **Signature**: `exposureBatchSearchCdrIndustrialDataByCichemId(request: ExposureCdrIndustrial.ExposureBatchSearchCdrIndustrialDataByCichemIdRequest, options?: RequestOptions): ApiPromise<CdrIndustrialDataFullSearchResponse, ExposureCdrIndustrial.ExposureBatchSearchCdrIndustrialDataByCichemIdError>`
- **Wire**: `POST /exposure/use/cdr/industrial/search/by-cichem-id`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: `application/json` — the `body` field
- **SDK-sent**: `header Idempotency-Key` (minted per call)
- **Returns**: `CdrIndustrialDataFullSearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureCdrIndustrial.ExposureBatchSearchCdrIndustrialDataByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [413] `ProblemDetail` · `"problemDetail3"` [415] `ProblemDetail` · `"problemDetail4"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureCdrIndustrial.ExposureBatchSearchCdrIndustrialDataByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `body` | `body` | `CdrIndustrialDataBatchRequest` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `CdrIndustrialDataBatchRequest` | `cdrIndustrialDataBatchRequestSchema` | `src/models/cdr-industrial-data-batch-request.ts` |
| `CdrIndustrialDataFullSearchResponse` | `cdrIndustrialDataFullSearchResponseSchema` | `src/models/cdr-industrial-data-full-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureBatchSearchCdrIndustrialSummaryByCichemId

- **Signature**: `exposureBatchSearchCdrIndustrialSummaryByCichemId(request: ExposureCdrIndustrial.ExposureBatchSearchCdrIndustrialSummaryByCichemIdRequest, options?: RequestOptions): ApiPromise<CdrIndustrialSummaryFullSearchResponse, ExposureCdrIndustrial.ExposureBatchSearchCdrIndustrialSummaryByCichemIdError>`
- **Wire**: `POST /exposure/use/cdr/industrial/summary/search/by-cichem-id`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: `application/json` — the `body` field
- **SDK-sent**: `header Idempotency-Key` (minted per call)
- **Returns**: `CdrIndustrialSummaryFullSearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureCdrIndustrial.ExposureBatchSearchCdrIndustrialSummaryByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [413] `ProblemDetail` · `"problemDetail3"` [415] `ProblemDetail` · `"problemDetail4"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureCdrIndustrial.ExposureBatchSearchCdrIndustrialSummaryByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `body` | `body` | `CdrIndustrialSummaryBatchRequest` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `CdrIndustrialSummaryBatchRequest` | `cdrIndustrialSummaryBatchRequestSchema` | `src/models/cdr-industrial-summary-batch-request.ts` |
| `CdrIndustrialSummaryFullSearchResponse` | `cdrIndustrialSummaryFullSearchResponseSchema` | `src/models/cdr-industrial-summary-full-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureListCdrIndustrialData

- **Signature**: `exposureListCdrIndustrialData(request?: ExposureCdrIndustrial.ExposureListCdrIndustrialDataRequest, options?: RequestOptions): ApiPromise<CdrIndustrialDataListResponse, ExposureCdrIndustrial.ExposureListCdrIndustrialDataError>`
- **Wire**: `GET /exposure/use/cdr/industrial`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `CdrIndustrialDataListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureCdrIndustrial.ExposureListCdrIndustrialDataError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureCdrIndustrial.ExposureListCdrIndustrialDataRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `CdrIndustrialDataListResponse` | `cdrIndustrialDataListResponseSchema` | `src/models/cdr-industrial-data-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureListCdrIndustrialSummary

- **Signature**: `exposureListCdrIndustrialSummary(request?: ExposureCdrIndustrial.ExposureListCdrIndustrialSummaryRequest, options?: RequestOptions): ApiPromise<CdrIndustrialSummaryListResponse, ExposureCdrIndustrial.ExposureListCdrIndustrialSummaryError>`
- **Wire**: `GET /exposure/use/cdr/industrial/summary`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `CdrIndustrialSummaryListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureCdrIndustrial.ExposureListCdrIndustrialSummaryError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureCdrIndustrial.ExposureListCdrIndustrialSummaryRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `CdrIndustrialSummaryListResponse` | `cdrIndustrialSummaryListResponseSchema` | `src/models/cdr-industrial-summary-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureSearchCdrIndustrialDataByCichemId

- **Signature**: `exposureSearchCdrIndustrialDataByCichemId(request: ExposureCdrIndustrial.ExposureSearchCdrIndustrialDataByCichemIdRequest, options?: RequestOptions): ApiPromise<CdrIndustrialDataResponse, ExposureCdrIndustrial.ExposureSearchCdrIndustrialDataByCichemIdError>`
- **Wire**: `GET /exposure/use/cdr/industrial/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `CdrIndustrialDataResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureCdrIndustrial.ExposureSearchCdrIndustrialDataByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureCdrIndustrial.ExposureSearchCdrIndustrialDataByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `CdrIndustrialDataResponse` | `cdrIndustrialDataResponseSchema` | `src/models/cdr-industrial-data-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureSearchCdrIndustrialSummaryByCichemId

- **Signature**: `exposureSearchCdrIndustrialSummaryByCichemId(request: ExposureCdrIndustrial.ExposureSearchCdrIndustrialSummaryByCichemIdRequest, options?: RequestOptions): ApiPromise<CdrIndustrialSummaryResponse, ExposureCdrIndustrial.ExposureSearchCdrIndustrialSummaryByCichemIdError>`
- **Wire**: `GET /exposure/use/cdr/industrial/summary/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `CdrIndustrialSummaryResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureCdrIndustrial.ExposureSearchCdrIndustrialSummaryByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureCdrIndustrial.ExposureSearchCdrIndustrialSummaryByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `CdrIndustrialSummaryResponse` | `cdrIndustrialSummaryResponseSchema` | `src/models/cdr-industrial-summary-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

