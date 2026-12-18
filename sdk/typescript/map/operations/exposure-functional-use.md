<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureFunctionalUse — operations

Accessor: `client.exposureFunctionalUse` · Source: `src/resources/exposure-functional-use.ts` · 6 operations · Request and error types: namespace `ExposureFunctionalUse`

**Type sources**: every type an operation names, with the file that declares it and the schema value exported beside it. Import every name from `chemical-insights-api`; the `Source` path is where to **read** the shape, never what to import. `ApiError`, the runtime error family and the file vocabulary are excluded — see sdk-map.md.

### exposureBatchSearchCollectedFunctionalUseByCichemId

- **Signature**: `exposureBatchSearchCollectedFunctionalUseByCichemId(request: ExposureFunctionalUse.ExposureBatchSearchCollectedFunctionalUseByCichemIdRequest, options?: RequestOptions): ApiPromise<FunctionalUseFullSearchResponse, ExposureFunctionalUse.ExposureBatchSearchCollectedFunctionalUseByCichemIdError>`
- **Wire**: `POST /exposure/use/functional/collected/search/by-cichem-id`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: `application/json` — the `body` field
- **SDK-sent**: `header Idempotency-Key` (minted per call)
- **Returns**: `FunctionalUseFullSearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureFunctionalUse.ExposureBatchSearchCollectedFunctionalUseByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [413] `ProblemDetail` · `"problemDetail3"` [415] `ProblemDetail` · `"problemDetail4"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureFunctionalUse.ExposureBatchSearchCollectedFunctionalUseByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `body` | `body` | `FunctionalUseBatchRequest` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `FunctionalUseBatchRequest` | `functionalUseBatchRequestSchema` | `src/models/functional-use-batch-request.ts` |
| `FunctionalUseFullSearchResponse` | `functionalUseFullSearchResponseSchema` | `src/models/functional-use-full-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureBatchSearchPredictedFunctionalUseByCichemId

- **Signature**: `exposureBatchSearchPredictedFunctionalUseByCichemId(request: ExposureFunctionalUse.ExposureBatchSearchPredictedFunctionalUseByCichemIdRequest, options?: RequestOptions): ApiPromise<PredictedFunctionalUseFullSearchResponse, ExposureFunctionalUse.ExposureBatchSearchPredictedFunctionalUseByCichemIdError>`
- **Wire**: `POST /exposure/use/functional/predicted/search/by-cichem-id`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: `application/json` — the `body` field
- **SDK-sent**: `header Idempotency-Key` (minted per call)
- **Returns**: `PredictedFunctionalUseFullSearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureFunctionalUse.ExposureBatchSearchPredictedFunctionalUseByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [413] `ProblemDetail` · `"problemDetail3"` [415] `ProblemDetail` · `"problemDetail4"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureFunctionalUse.ExposureBatchSearchPredictedFunctionalUseByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `body` | `body` | `PredictedFunctionalUseBatchRequest` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `PredictedFunctionalUseBatchRequest` | `predictedFunctionalUseBatchRequestSchema` | `src/models/predicted-functional-use-batch-request.ts` |
| `PredictedFunctionalUseFullSearchResponse` | `predictedFunctionalUseFullSearchResponseSchema` | `src/models/predicted-functional-use-full-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureListCollectedFunctionalUse

- **Signature**: `exposureListCollectedFunctionalUse(request?: ExposureFunctionalUse.ExposureListCollectedFunctionalUseRequest, options?: RequestOptions): ApiPromise<FunctionalUseListResponse, ExposureFunctionalUse.ExposureListCollectedFunctionalUseError>`
- **Wire**: `GET /exposure/use/functional/collected`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `FunctionalUseListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureFunctionalUse.ExposureListCollectedFunctionalUseError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureFunctionalUse.ExposureListCollectedFunctionalUseRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `FunctionalUseListResponse` | `functionalUseListResponseSchema` | `src/models/functional-use-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureListPredictedFunctionalUse

- **Signature**: `exposureListPredictedFunctionalUse(request?: ExposureFunctionalUse.ExposureListPredictedFunctionalUseRequest, options?: RequestOptions): ApiPromise<PredictedFunctionalUseListResponse, ExposureFunctionalUse.ExposureListPredictedFunctionalUseError>`
- **Wire**: `GET /exposure/use/functional/predicted`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `PredictedFunctionalUseListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureFunctionalUse.ExposureListPredictedFunctionalUseError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureFunctionalUse.ExposureListPredictedFunctionalUseRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `PredictedFunctionalUseListResponse` | `predictedFunctionalUseListResponseSchema` | `src/models/predicted-functional-use-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureSearchCollectedFunctionalUseByCichemId

- **Signature**: `exposureSearchCollectedFunctionalUseByCichemId(request: ExposureFunctionalUse.ExposureSearchCollectedFunctionalUseByCichemIdRequest, options?: RequestOptions): ApiPromise<FunctionalUseResponse, ExposureFunctionalUse.ExposureSearchCollectedFunctionalUseByCichemIdError>`
- **Wire**: `GET /exposure/use/functional/collected/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `FunctionalUseResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureFunctionalUse.ExposureSearchCollectedFunctionalUseByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureFunctionalUse.ExposureSearchCollectedFunctionalUseByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `FunctionalUseResponse` | `functionalUseResponseSchema` | `src/models/functional-use-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureSearchPredictedFunctionalUseByCichemId

- **Signature**: `exposureSearchPredictedFunctionalUseByCichemId(request: ExposureFunctionalUse.ExposureSearchPredictedFunctionalUseByCichemIdRequest, options?: RequestOptions): ApiPromise<PredictedFunctionalUseResponse, ExposureFunctionalUse.ExposureSearchPredictedFunctionalUseByCichemIdError>`
- **Wire**: `GET /exposure/use/functional/predicted/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `PredictedFunctionalUseResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureFunctionalUse.ExposureSearchPredictedFunctionalUseByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureFunctionalUse.ExposureSearchPredictedFunctionalUseByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `PredictedFunctionalUseResponse` | `predictedFunctionalUseResponseSchema` | `src/models/predicted-functional-use-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

