<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureMedia — operations

Accessor: `client.exposureMedia` · Source: `src/resources/exposure-media.ts` · 8 operations · Request and error types: namespace `ExposureMedia`

**Type sources**: every type an operation names, with the file that declares it and the schema value exported beside it. Import every name from `chemical-insights-api`; the `Source` path is where to **read** the shape, never what to import. `ApiError`, the runtime error family and the file vocabulary are excluded — see sdk-map.md.

### exposureBatchSearchSampleSummaryByCichemId

- **Signature**: `exposureBatchSearchSampleSummaryByCichemId(request: ExposureMedia.ExposureBatchSearchSampleSummaryByCichemIdRequest, options?: RequestOptions): ApiPromise<SampleSummaryProjectionResponse[], ExposureMedia.ExposureBatchSearchSampleSummaryByCichemIdError>`
- **Wire**: `POST /exposure/media/sample-summary/search/by-cichem-id`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: `application/json` — the `body` field
- **SDK-sent**: `header Idempotency-Key` (minted per call)
- **Returns**: `SampleSummaryProjectionResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureMedia.ExposureBatchSearchSampleSummaryByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [413] `ProblemDetail` · `"problemDetail3"` [415] `ProblemDetail` · `"problemDetail4"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureMedia.ExposureBatchSearchSampleSummaryByCichemIdRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `projection` | `query` | `SampleSummaryProjection` | no |
| `body` | `body` | `SampleSummaryBatchRequest` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `SampleSummaryProjection` | `sampleSummaryProjectionSchema` | `src/models/sample-summary-projection.ts` |
| `SampleSummaryBatchRequest` | `sampleSummaryBatchRequestSchema` | `src/models/sample-summary-batch-request.ts` |
| `SampleSummaryProjectionResponse` | `sampleSummaryProjectionResponseSchema` | `src/models/unions/sample-summary-projection-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureBatchSearchStudyDetectionByCichemId

- **Signature**: `exposureBatchSearchStudyDetectionByCichemId(request: ExposureMedia.ExposureBatchSearchStudyDetectionByCichemIdRequest, options?: RequestOptions): ApiPromise<StudyDetectionProjectionResponse[], ExposureMedia.ExposureBatchSearchStudyDetectionByCichemIdError>`
- **Wire**: `POST /exposure/media/study-detections/search/by-cichem-id`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: `application/json` — the `body` field
- **SDK-sent**: `header Idempotency-Key` (minted per call)
- **Returns**: `StudyDetectionProjectionResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureMedia.ExposureBatchSearchStudyDetectionByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [413] `ProblemDetail` · `"problemDetail3"` [415] `ProblemDetail` · `"problemDetail4"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureMedia.ExposureBatchSearchStudyDetectionByCichemIdRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `projection` | `query` | `StudyDetectionProjection` | no |
| `body` | `body` | `StudyDetectionBatchRequest` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `StudyDetectionProjection` | `studyDetectionProjectionSchema` | `src/models/study-detection-projection.ts` |
| `StudyDetectionBatchRequest` | `studyDetectionBatchRequestSchema` | `src/models/study-detection-batch-request.ts` |
| `StudyDetectionProjectionResponse` | `studyDetectionProjectionResponseSchema` | `src/models/unions/study-detection-projection-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureGetMediaByCichemId

- **Signature**: `exposureGetMediaByCichemId(request: ExposureMedia.ExposureGetMediaByCichemIdRequest, options?: RequestOptions): ApiPromise<MediaResponse[], ExposureMedia.ExposureGetMediaByCichemIdError>`
- **Wire**: `GET /exposure/media/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `MediaResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureMedia.ExposureGetMediaByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureMedia.ExposureGetMediaByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `MediaResponse` | `mediaResponseSchema` | `src/models/media-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureGetSampleSummaryByCichemId

- **Signature**: `exposureGetSampleSummaryByCichemId(request: ExposureMedia.ExposureGetSampleSummaryByCichemIdRequest, options?: RequestOptions): ApiPromise<SampleSummaryProjectionResponse[], ExposureMedia.ExposureGetSampleSummaryByCichemIdError>`
- **Wire**: `GET /exposure/media/sample-summary/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `SampleSummaryProjectionResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureMedia.ExposureGetSampleSummaryByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureMedia.ExposureGetSampleSummaryByCichemIdRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |
| `projection` | `query` | `SampleSummaryProjection` | no |

| Type | Schema value | Source |
| --- | --- | --- |
| `SampleSummaryProjection` | `sampleSummaryProjectionSchema` | `src/models/sample-summary-projection.ts` |
| `SampleSummaryProjectionResponse` | `sampleSummaryProjectionResponseSchema` | `src/models/unions/sample-summary-projection-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureGetStudyDetectionByCichemId

- **Signature**: `exposureGetStudyDetectionByCichemId(request: ExposureMedia.ExposureGetStudyDetectionByCichemIdRequest, options?: RequestOptions): ApiPromise<StudyDetectionProjectionResponse[], ExposureMedia.ExposureGetStudyDetectionByCichemIdError>`
- **Wire**: `GET /exposure/media/study-detections/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `StudyDetectionProjectionResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureMedia.ExposureGetStudyDetectionByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureMedia.ExposureGetStudyDetectionByCichemIdRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |
| `projection` | `query` | `StudyDetectionProjection` | no |

| Type | Schema value | Source |
| --- | --- | --- |
| `StudyDetectionProjection` | `studyDetectionProjectionSchema` | `src/models/study-detection-projection.ts` |
| `StudyDetectionProjectionResponse` | `studyDetectionProjectionResponseSchema` | `src/models/unions/study-detection-projection-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureListMedia

- **Signature**: `exposureListMedia(options?: RequestOptions): ApiPromise<MediaResponse[], ExposureMedia.ExposureListMediaError>`
- **Wire**: `GET /exposure/media`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `MediaResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureMedia.ExposureListMediaError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

| Type | Schema value | Source |
| --- | --- | --- |
| `MediaResponse` | `mediaResponseSchema` | `src/models/media-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureListSampleSummary

- **Signature**: `exposureListSampleSummary(request?: ExposureMedia.ExposureListSampleSummaryRequest, options?: RequestOptions): ApiPromise<SampleSummaryListResponse, ExposureMedia.ExposureListSampleSummaryError>`
- **Wire**: `GET /exposure/media/sample-summary`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `SampleSummaryListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureMedia.ExposureListSampleSummaryError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureMedia.ExposureListSampleSummaryRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `SampleSummaryListResponse` | `sampleSummaryListResponseSchema` | `src/models/sample-summary-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureListStudyDetection

- **Signature**: `exposureListStudyDetection(request?: ExposureMedia.ExposureListStudyDetectionRequest, options?: RequestOptions): ApiPromise<StudyDetectionListResponse, ExposureMedia.ExposureListStudyDetectionError>`
- **Wire**: `GET /exposure/media/study-detections`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `StudyDetectionListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureMedia.ExposureListStudyDetectionError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureMedia.ExposureListStudyDetectionRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `StudyDetectionListResponse` | `studyDetectionListResponseSchema` | `src/models/study-detection-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

