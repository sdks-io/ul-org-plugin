<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureEmission — operations

Accessor: `client.exposureEmission` · Source: `src/resources/exposure-emission.ts` · 9 operations · Request and error types: namespace `ExposureEmission`

**Type sources**: every type an operation names, with the file that declares it and the schema value exported beside it. Import every name from `chemical-insights-api`; the `Source` path is where to **read** the shape, never what to import. `ApiError`, the runtime error family and the file vocabulary are excluded — see sdk-map.md.

### exposureBatchSearchEmissionByCichemId

- **Signature**: `exposureBatchSearchEmissionByCichemId(request: ExposureEmission.ExposureBatchSearchEmissionByCichemIdRequest, options?: RequestOptions): ApiPromise<EmissionProjectionResponse[], ExposureEmission.ExposureBatchSearchEmissionByCichemIdError>`
- **Wire**: `POST /exposure/emission/search/by-cichem-id`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: `application/json` — the `body` field
- **SDK-sent**: `header Idempotency-Key` (minted per call)
- **Returns**: `EmissionProjectionResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureEmission.ExposureBatchSearchEmissionByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [413] `ProblemDetail` · `"problemDetail3"` [415] `ProblemDetail` · `"problemDetail4"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureEmission.ExposureBatchSearchEmissionByCichemIdRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `projection` | `query` | `EmissionProjection` | no |
| `body` | `body` | `EmissionCichemIdBatchRequest` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `EmissionProjection` | `emissionProjectionSchema` | `src/models/emission-projection.ts` |
| `EmissionCichemIdBatchRequest` | `emissionCichemIdBatchRequestSchema` | `src/models/emission-cichem-id-batch-request.ts` |
| `EmissionProjectionResponse` | `emissionProjectionResponseSchema` | `src/models/unions/emission-projection-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureBatchSearchPredictedEmissionByCichemId

- **Signature**: `exposureBatchSearchPredictedEmissionByCichemId(request: ExposureEmission.ExposureBatchSearchPredictedEmissionByCichemIdRequest, options?: RequestOptions): ApiPromise<PredictedEmissionProjectionResponse[], ExposureEmission.ExposureBatchSearchPredictedEmissionByCichemIdError>`
- **Wire**: `POST /exposure/emission/predicted/search/by-cichem-id`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: `application/json` — the `body` field
- **SDK-sent**: `header Idempotency-Key` (minted per call)
- **Returns**: `PredictedEmissionProjectionResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureEmission.ExposureBatchSearchPredictedEmissionByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [413] `ProblemDetail` · `"problemDetail3"` [415] `ProblemDetail` · `"problemDetail4"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureEmission.ExposureBatchSearchPredictedEmissionByCichemIdRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `projection` | `query` | `EmissionProjection` | no |
| `body` | `body` | `EmissionCichemIdBatchRequest` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `EmissionProjection` | `emissionProjectionSchema` | `src/models/emission-projection.ts` |
| `EmissionCichemIdBatchRequest` | `emissionCichemIdBatchRequestSchema` | `src/models/emission-cichem-id-batch-request.ts` |
| `PredictedEmissionProjectionResponse` | `predictedEmissionProjectionResponseSchema` | `src/models/unions/predicted-emission-projection-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureBatchSearchProductionUseByCichemId

- **Signature**: `exposureBatchSearchProductionUseByCichemId(request: ExposureEmission.ExposureBatchSearchProductionUseByCichemIdRequest, options?: RequestOptions): ApiPromise<ProductionUseProjectionResponse[], ExposureEmission.ExposureBatchSearchProductionUseByCichemIdError>`
- **Wire**: `POST /exposure/emission/production-use/search/by-cichem-id`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: `application/json` — the `body` field
- **SDK-sent**: `header Idempotency-Key` (minted per call)
- **Returns**: `ProductionUseProjectionResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureEmission.ExposureBatchSearchProductionUseByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [413] `ProblemDetail` · `"problemDetail3"` [415] `ProblemDetail` · `"problemDetail4"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureEmission.ExposureBatchSearchProductionUseByCichemIdRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `projection` | `query` | `ProductionUseProjection` | no |
| `body` | `body` | `EmissionCichemIdBatchRequest` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `ProductionUseProjection` | `productionUseProjectionSchema` | `src/models/production-use-projection.ts` |
| `EmissionCichemIdBatchRequest` | `emissionCichemIdBatchRequestSchema` | `src/models/emission-cichem-id-batch-request.ts` |
| `ProductionUseProjectionResponse` | `productionUseProjectionResponseSchema` | `src/models/unions/production-use-projection-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureListEmission

- **Signature**: `exposureListEmission(request?: ExposureEmission.ExposureListEmissionRequest, options?: RequestOptions): ApiPromise<EmissionListResponse, ExposureEmission.ExposureListEmissionError>`
- **Wire**: `GET /exposure/emission`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `EmissionListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureEmission.ExposureListEmissionError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureEmission.ExposureListEmissionRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `EmissionListResponse` | `emissionListResponseSchema` | `src/models/emission-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureListPredictedEmission

- **Signature**: `exposureListPredictedEmission(request?: ExposureEmission.ExposureListPredictedEmissionRequest, options?: RequestOptions): ApiPromise<PredictedEmissionListResponse, ExposureEmission.ExposureListPredictedEmissionError>`
- **Wire**: `GET /exposure/emission/predicted`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `PredictedEmissionListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureEmission.ExposureListPredictedEmissionError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureEmission.ExposureListPredictedEmissionRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `PredictedEmissionListResponse` | `predictedEmissionListResponseSchema` | `src/models/predicted-emission-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureListProductionUse

- **Signature**: `exposureListProductionUse(request?: ExposureEmission.ExposureListProductionUseRequest, options?: RequestOptions): ApiPromise<ProductionUseListResponse, ExposureEmission.ExposureListProductionUseError>`
- **Wire**: `GET /exposure/emission/production-use`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `ProductionUseListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureEmission.ExposureListProductionUseError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureEmission.ExposureListProductionUseRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `ProductionUseListResponse` | `productionUseListResponseSchema` | `src/models/production-use-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureSearchEmissionByCichemId

- **Signature**: `exposureSearchEmissionByCichemId(request: ExposureEmission.ExposureSearchEmissionByCichemIdRequest, options?: RequestOptions): ApiPromise<EmissionProjectionResponse[], ExposureEmission.ExposureSearchEmissionByCichemIdError>`
- **Wire**: `GET /exposure/emission/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `EmissionProjectionResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureEmission.ExposureSearchEmissionByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureEmission.ExposureSearchEmissionByCichemIdRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |
| `projection` | `query` | `EmissionProjection` | no |

| Type | Schema value | Source |
| --- | --- | --- |
| `EmissionProjection` | `emissionProjectionSchema` | `src/models/emission-projection.ts` |
| `EmissionProjectionResponse` | `emissionProjectionResponseSchema` | `src/models/unions/emission-projection-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureSearchPredictedEmissionByCichemId

- **Signature**: `exposureSearchPredictedEmissionByCichemId(request: ExposureEmission.ExposureSearchPredictedEmissionByCichemIdRequest, options?: RequestOptions): ApiPromise<EmissionProjectionResponse[], ExposureEmission.ExposureSearchPredictedEmissionByCichemIdError>`
- **Wire**: `GET /exposure/emission/predicted/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `EmissionProjectionResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureEmission.ExposureSearchPredictedEmissionByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureEmission.ExposureSearchPredictedEmissionByCichemIdRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |
| `projection` | `query` | `EmissionProjection` | no |

| Type | Schema value | Source |
| --- | --- | --- |
| `EmissionProjection` | `emissionProjectionSchema` | `src/models/emission-projection.ts` |
| `EmissionProjectionResponse` | `emissionProjectionResponseSchema` | `src/models/unions/emission-projection-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureSearchProductionUseByCichemId

- **Signature**: `exposureSearchProductionUseByCichemId(request: ExposureEmission.ExposureSearchProductionUseByCichemIdRequest, options?: RequestOptions): ApiPromise<ProductionUseProjectionResponse[], ExposureEmission.ExposureSearchProductionUseByCichemIdError>`
- **Wire**: `GET /exposure/emission/production-use/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `ProductionUseProjectionResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureEmission.ExposureSearchProductionUseByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureEmission.ExposureSearchProductionUseByCichemIdRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |
| `projection` | `query` | `ProductionUseProjection` | no |

| Type | Schema value | Source |
| --- | --- | --- |
| `ProductionUseProjection` | `productionUseProjectionSchema` | `src/models/production-use-projection.ts` |
| `ProductionUseProjectionResponse` | `productionUseProjectionResponseSchema` | `src/models/unions/production-use-projection-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

