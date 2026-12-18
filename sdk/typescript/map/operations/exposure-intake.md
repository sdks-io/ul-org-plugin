<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureIntake — operations

Accessor: `client.exposureIntake` · Source: `src/resources/exposure-intake.ts` · 11 operations · Request and error types: namespace `ExposureIntake`

**Type sources**: every type an operation names, with the file that declares it and the schema value exported beside it. Import every name from `chemical-insights-api`; the `Source` path is where to **read** the shape, never what to import. `ApiError`, the runtime error family and the file vocabulary are excluded — see sdk-map.md.

### exposureBatchSearchIntakeInferenceByCichemId

- **Signature**: `exposureBatchSearchIntakeInferenceByCichemId(request: ExposureIntake.ExposureBatchSearchIntakeInferenceByCichemIdRequest, options?: RequestOptions): ApiPromise<IntakeInferenceFullResponse[], ExposureIntake.ExposureBatchSearchIntakeInferenceByCichemIdError>`
- **Wire**: `POST /exposure/intake/inferences/search/by-cichem-id`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: `application/json` — the `body` field
- **SDK-sent**: `header Idempotency-Key` (minted per call)
- **Returns**: `IntakeInferenceFullResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureIntake.ExposureBatchSearchIntakeInferenceByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [413] `ProblemDetail` · `"problemDetail3"` [415] `ProblemDetail` · `"problemDetail4"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureIntake.ExposureBatchSearchIntakeInferenceByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `body` | `body` | `IntakeInferenceBatchRequest` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `IntakeInferenceBatchRequest` | `intakeInferenceBatchRequestSchema` | `src/models/intake-inference-batch-request.ts` |
| `IntakeInferenceFullResponse` | `intakeInferenceFullResponseSchema` | `src/models/intake-inference-full-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureBatchSearchIntakePathwayByCichemId

- **Signature**: `exposureBatchSearchIntakePathwayByCichemId(request: ExposureIntake.ExposureBatchSearchIntakePathwayByCichemIdRequest, options?: RequestOptions): ApiPromise<IntakePathwayFullSearchResponse, ExposureIntake.ExposureBatchSearchIntakePathwayByCichemIdError>`
- **Wire**: `POST /exposure/intake/pathways/search/by-cichem-id`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: `application/json` — the `body` field
- **SDK-sent**: `header Idempotency-Key` (minted per call)
- **Returns**: `IntakePathwayFullSearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureIntake.ExposureBatchSearchIntakePathwayByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [413] `ProblemDetail` · `"problemDetail3"` [415] `ProblemDetail` · `"problemDetail4"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureIntake.ExposureBatchSearchIntakePathwayByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `body` | `body` | `IntakePathwayBatchRequest` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `IntakePathwayBatchRequest` | `intakePathwayBatchRequestSchema` | `src/models/intake-pathway-batch-request.ts` |
| `IntakePathwayFullSearchResponse` | `intakePathwayFullSearchResponseSchema` | `src/models/intake-pathway-full-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureBatchSearchIntakePredictionByCichemId

- **Signature**: `exposureBatchSearchIntakePredictionByCichemId(request: ExposureIntake.ExposureBatchSearchIntakePredictionByCichemIdRequest, options?: RequestOptions): ApiPromise<IntakePredictionLookupProjectionResponse[], ExposureIntake.ExposureBatchSearchIntakePredictionByCichemIdError>`
- **Wire**: `POST /exposure/intake/predictions/search/by-cichem-id`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: `application/json` — the `body` field
- **SDK-sent**: `header Idempotency-Key` (minted per call)
- **Returns**: `IntakePredictionLookupProjectionResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureIntake.ExposureBatchSearchIntakePredictionByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [413] `ProblemDetail` · `"problemDetail3"` [415] `ProblemDetail` · `"problemDetail4"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureIntake.ExposureBatchSearchIntakePredictionByCichemIdRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `projection` | `query` | `IntakePredictionLookupProjection` | no |
| `body` | `body` | `IntakePredictionBatchRequest` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `IntakePredictionLookupProjection` | `intakePredictionLookupProjectionSchema` | `src/models/intake-prediction-lookup-projection.ts` |
| `IntakePredictionBatchRequest` | `intakePredictionBatchRequestSchema` | `src/models/intake-prediction-batch-request.ts` |
| `IntakePredictionLookupProjectionResponse` | `intakePredictionLookupProjectionResponseSchema` | `src/models/unions/intake-prediction-lookup-projection-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureListIntakeInference

- **Signature**: `exposureListIntakeInference(request?: ExposureIntake.ExposureListIntakeInferenceRequest, options?: RequestOptions): ApiPromise<IntakeInferenceListResponse, ExposureIntake.ExposureListIntakeInferenceError>`
- **Wire**: `GET /exposure/intake/inferences`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `IntakeInferenceListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureIntake.ExposureListIntakeInferenceError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureIntake.ExposureListIntakeInferenceRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `IntakeInferenceListResponse` | `intakeInferenceListResponseSchema` | `src/models/intake-inference-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureListIntakePathway

- **Signature**: `exposureListIntakePathway(request?: ExposureIntake.ExposureListIntakePathwayRequest, options?: RequestOptions): ApiPromise<IntakePathwayListResponse, ExposureIntake.ExposureListIntakePathwayError>`
- **Wire**: `GET /exposure/intake/pathways`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `IntakePathwayListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureIntake.ExposureListIntakePathwayError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureIntake.ExposureListIntakePathwayRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `IntakePathwayListResponse` | `intakePathwayListResponseSchema` | `src/models/intake-pathway-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureListIntakePrediction

- **Signature**: `exposureListIntakePrediction(request?: ExposureIntake.ExposureListIntakePredictionRequest, options?: RequestOptions): ApiPromise<ExposureIntakePredictionsResponse, ExposureIntake.ExposureListIntakePredictionError>`
- **Wire**: `GET /exposure/intake/predictions`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `ExposureIntakePredictionsResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureIntake.ExposureListIntakePredictionError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureIntake.ExposureListIntakePredictionRequest` (3):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `projection` | `query` | `IntakePredictionListProjection` | no | — |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `IntakePredictionListProjection` | `intakePredictionListProjectionSchema` | `src/models/intake-prediction-list-projection.ts` |
| `ExposureIntakePredictionsResponse` | `exposureIntakePredictionsResponseSchema` | `src/models/unions/exposure-intake-predictions-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureListIntakeSummary

- **Signature**: `exposureListIntakeSummary(request?: ExposureIntake.ExposureListIntakeSummaryRequest, options?: RequestOptions): ApiPromise<IntakeSummaryListResponse, ExposureIntake.ExposureListIntakeSummaryError>`
- **Wire**: `GET /exposure/intake/summary`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `IntakeSummaryListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureIntake.ExposureListIntakeSummaryError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureIntake.ExposureListIntakeSummaryRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `IntakeSummaryListResponse` | `intakeSummaryListResponseSchema` | `src/models/intake-summary-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureSearchIntakeInferenceByCichemId

- **Signature**: `exposureSearchIntakeInferenceByCichemId(request: ExposureIntake.ExposureSearchIntakeInferenceByCichemIdRequest, options?: RequestOptions): ApiPromise<IntakeInferenceFullResponse[], ExposureIntake.ExposureSearchIntakeInferenceByCichemIdError>`
- **Wire**: `GET /exposure/intake/inferences/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `IntakeInferenceFullResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureIntake.ExposureSearchIntakeInferenceByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureIntake.ExposureSearchIntakeInferenceByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `IntakeInferenceFullResponse` | `intakeInferenceFullResponseSchema` | `src/models/intake-inference-full-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureSearchIntakePathwayByCichemId

- **Signature**: `exposureSearchIntakePathwayByCichemId(request: ExposureIntake.ExposureSearchIntakePathwayByCichemIdRequest, options?: RequestOptions): ApiPromise<IntakePathwayFullSearchResponse, ExposureIntake.ExposureSearchIntakePathwayByCichemIdError>`
- **Wire**: `GET /exposure/intake/pathways/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `IntakePathwayFullSearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureIntake.ExposureSearchIntakePathwayByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureIntake.ExposureSearchIntakePathwayByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `IntakePathwayFullSearchResponse` | `intakePathwayFullSearchResponseSchema` | `src/models/intake-pathway-full-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureSearchIntakePredictionByCichemId

- **Signature**: `exposureSearchIntakePredictionByCichemId(request: ExposureIntake.ExposureSearchIntakePredictionByCichemIdRequest, options?: RequestOptions): ApiPromise<IntakePredictionLookupProjectionResponse[], ExposureIntake.ExposureSearchIntakePredictionByCichemIdError>`
- **Wire**: `GET /exposure/intake/predictions/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `IntakePredictionLookupProjectionResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureIntake.ExposureSearchIntakePredictionByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureIntake.ExposureSearchIntakePredictionByCichemIdRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |
| `projection` | `query` | `IntakePredictionLookupProjection` | no |

| Type | Schema value | Source |
| --- | --- | --- |
| `IntakePredictionLookupProjection` | `intakePredictionLookupProjectionSchema` | `src/models/intake-prediction-lookup-projection.ts` |
| `IntakePredictionLookupProjectionResponse` | `intakePredictionLookupProjectionResponseSchema` | `src/models/unions/intake-prediction-lookup-projection-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureSearchIntakeSummaryByCichemId

- **Signature**: `exposureSearchIntakeSummaryByCichemId(request: ExposureIntake.ExposureSearchIntakeSummaryByCichemIdRequest, options?: RequestOptions): ApiPromise<IntakeSummaryResponse[], ExposureIntake.ExposureSearchIntakeSummaryByCichemIdError>`
- **Wire**: `GET /exposure/intake/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `IntakeSummaryResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureIntake.ExposureSearchIntakeSummaryByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureIntake.ExposureSearchIntakeSummaryByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `IntakeSummaryResponse` | `intakeSummaryResponseSchema` | `src/models/intake-summary-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

