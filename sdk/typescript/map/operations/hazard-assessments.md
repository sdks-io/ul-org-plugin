<!-- Generated file — do not edit; regenerated with the SDK. -->

# HazardAssessments — operations

Accessor: `client.hazardAssessments` · Source: `src/resources/hazard-assessments.ts` · 6 operations · Request and error types: namespace `HazardAssessments`

**Type sources**: every type an operation names, with the file that declares it and the schema value exported beside it. Import every name from `chemical-insights-api`; the `Source` path is where to **read** the shape, never what to import. `ApiError`, the runtime error family and the file vocabulary are excluded — see sdk-map.md.

### hazardBatchSearchAssessmentByCichemId

- **Signature**: `hazardBatchSearchAssessmentByCichemId(request: HazardAssessments.HazardBatchSearchAssessmentByCichemIdRequest, options?: RequestOptions): ApiPromise<AssessmentProjectionResponse, HazardAssessments.HazardBatchSearchAssessmentByCichemIdError>`
- **Wire**: `POST /hazard/assessments/search/by-cichem-id`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: `application/json` — the `body` field
- **SDK-sent**: `header Idempotency-Key` (minted per call)
- **Returns**: `AssessmentProjectionResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssessments.HazardBatchSearchAssessmentByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [413] `ProblemDetail` · `"problemDetail3"` [415] `ProblemDetail` · `"problemDetail4"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssessments.HazardBatchSearchAssessmentByCichemIdRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `projection` | `query` | `AssessmentProjection` | no |
| `body` | `body` | `AssessmentBatchByCichemIdRequest` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `AssessmentProjection` | `assessmentProjectionSchema` | `src/models/assessment-projection.ts` |
| `AssessmentBatchByCichemIdRequest` | `assessmentBatchByCichemIdRequestSchema` | `src/models/assessment-batch-by-cichem-id-request.ts` |
| `AssessmentProjectionResponse` | `assessmentProjectionResponseSchema` | `src/models/unions/assessment-projection-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardBatchSearchCarcinogenicClassificationByCichemId

- **Signature**: `hazardBatchSearchCarcinogenicClassificationByCichemId(request: HazardAssessments.HazardBatchSearchCarcinogenicClassificationByCichemIdRequest, options?: RequestOptions): ApiPromise<CarcinogenicClassificationSearchResponse, HazardAssessments.HazardBatchSearchCarcinogenicClassificationByCichemIdError>`
- **Wire**: `POST /hazard/carcinogenic-classifications/search/by-cichem-id`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: `application/json` — the `body` field
- **SDK-sent**: `header Idempotency-Key` (minted per call)
- **Returns**: `CarcinogenicClassificationSearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssessments.HazardBatchSearchCarcinogenicClassificationByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [413] `ProblemDetail` · `"problemDetail3"` [415] `ProblemDetail` · `"problemDetail4"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssessments.HazardBatchSearchCarcinogenicClassificationByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `body` | `body` | `CarcinogenicClassificationBatchByCichemIdRequest` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `CarcinogenicClassificationBatchByCichemIdRequest` | `carcinogenicClassificationBatchByCichemIdRequestSchema` | `src/models/carcinogenic-classification-batch-by-cichem-id-request.ts` |
| `CarcinogenicClassificationSearchResponse` | `carcinogenicClassificationSearchResponseSchema` | `src/models/carcinogenic-classification-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardListAssessment

- **Signature**: `hazardListAssessment(request?: HazardAssessments.HazardListAssessmentRequest, options?: RequestOptions): ApiPromise<AssessmentListResponse, HazardAssessments.HazardListAssessmentError>`
- **Wire**: `GET /hazard/assessments`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `AssessmentListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssessments.HazardListAssessmentError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssessments.HazardListAssessmentRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `AssessmentListResponse` | `assessmentListResponseSchema` | `src/models/assessment-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardListCarcinogenicClassification

- **Signature**: `hazardListCarcinogenicClassification(request?: HazardAssessments.HazardListCarcinogenicClassificationRequest, options?: RequestOptions): ApiPromise<CarcinogenicClassificationListResponse, HazardAssessments.HazardListCarcinogenicClassificationError>`
- **Wire**: `GET /hazard/carcinogenic-classifications`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `CarcinogenicClassificationListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssessments.HazardListCarcinogenicClassificationError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssessments.HazardListCarcinogenicClassificationRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `CarcinogenicClassificationListResponse` | `carcinogenicClassificationListResponseSchema` | `src/models/carcinogenic-classification-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardSearchAssessmentByCichemId

- **Signature**: `hazardSearchAssessmentByCichemId(request: HazardAssessments.HazardSearchAssessmentByCichemIdRequest, options?: RequestOptions): ApiPromise<AssessmentProjectionResponse, HazardAssessments.HazardSearchAssessmentByCichemIdError>`
- **Wire**: `GET /hazard/assessments/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `AssessmentProjectionResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssessments.HazardSearchAssessmentByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssessments.HazardSearchAssessmentByCichemIdRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |
| `projection` | `query` | `AssessmentProjection` | no |

| Type | Schema value | Source |
| --- | --- | --- |
| `AssessmentProjection` | `assessmentProjectionSchema` | `src/models/assessment-projection.ts` |
| `AssessmentProjectionResponse` | `assessmentProjectionResponseSchema` | `src/models/unions/assessment-projection-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardSearchCarcinogenicClassificationByCichemId

- **Signature**: `hazardSearchCarcinogenicClassificationByCichemId(request: HazardAssessments.HazardSearchCarcinogenicClassificationByCichemIdRequest, options?: RequestOptions): ApiPromise<CarcinogenicClassificationSearchResponse, HazardAssessments.HazardSearchCarcinogenicClassificationByCichemIdError>`
- **Wire**: `GET /hazard/carcinogenic-classifications/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `CarcinogenicClassificationSearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardAssessments.HazardSearchCarcinogenicClassificationByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardAssessments.HazardSearchCarcinogenicClassificationByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `CarcinogenicClassificationSearchResponse` | `carcinogenicClassificationSearchResponseSchema` | `src/models/carcinogenic-classification-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

