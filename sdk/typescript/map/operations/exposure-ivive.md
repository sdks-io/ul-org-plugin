<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureIvive — operations

Accessor: `client.exposureIvive` · Source: `src/resources/exposure-ivive.ts` · 6 operations · Request and error types: namespace `ExposureIvive`

**Type sources**: every type an operation names, with the file that declares it and the schema value exported beside it. Import every name from `chemical-insights-api`; the `Source` path is where to **read** the shape, never what to import. `ApiError`, the runtime error family and the file vocabulary are excluded — see sdk-map.md.

### exposureBatchSearchIviveByCichemId

- **Signature**: `exposureBatchSearchIviveByCichemId(request: ExposureIvive.ExposureBatchSearchIviveByCichemIdRequest, options?: RequestOptions): ApiPromise<IviveFullResponse[], ExposureIvive.ExposureBatchSearchIviveByCichemIdError>`
- **Wire**: `POST /exposure/ivive/search/by-cichem-id`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: `application/json` — the `body` field
- **SDK-sent**: `header Idempotency-Key` (minted per call)
- **Returns**: `IviveFullResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureIvive.ExposureBatchSearchIviveByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [413] `ProblemDetail` · `"problemDetail3"` [415] `ProblemDetail` · `"problemDetail4"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureIvive.ExposureBatchSearchIviveByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `body` | `body` | `IviveBatchRequest` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `IviveBatchRequest` | `iviveBatchRequestSchema` | `src/models/ivive-batch-request.ts` |
| `IviveFullResponse` | `iviveFullResponseSchema` | `src/models/ivive-full-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureBatchSearchIviveChemicalByCichemId

- **Signature**: `exposureBatchSearchIviveChemicalByCichemId(request: ExposureIvive.ExposureBatchSearchIviveChemicalByCichemIdRequest, options?: RequestOptions): ApiPromise<IviveChemicalProjectionResponse[], ExposureIvive.ExposureBatchSearchIviveChemicalByCichemIdError>`
- **Wire**: `POST /exposure/ivive/chemicals/search/by-cichem-id`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: `application/json` — the `body` field
- **SDK-sent**: `header Idempotency-Key` (minted per call)
- **Returns**: `IviveChemicalProjectionResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureIvive.ExposureBatchSearchIviveChemicalByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [413] `ProblemDetail` · `"problemDetail3"` [415] `ProblemDetail` · `"problemDetail4"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureIvive.ExposureBatchSearchIviveChemicalByCichemIdRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `projection` | `query` | `IviveChemicalProjection` | no |
| `body` | `body` | `IviveChemicalBatchRequest` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `IviveChemicalProjection` | `iviveChemicalProjectionSchema` | `src/models/ivive-chemical-projection.ts` |
| `IviveChemicalBatchRequest` | `iviveChemicalBatchRequestSchema` | `src/models/ivive-chemical-batch-request.ts` |
| `IviveChemicalProjectionResponse` | `iviveChemicalProjectionResponseSchema` | `src/models/unions/ivive-chemical-projection-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureListIvive

- **Signature**: `exposureListIvive(request?: ExposureIvive.ExposureListIviveRequest, options?: RequestOptions): ApiPromise<IviveListResponse, ExposureIvive.ExposureListIviveError>`
- **Wire**: `GET /exposure/ivive`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `IviveListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureIvive.ExposureListIviveError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureIvive.ExposureListIviveRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `IviveListResponse` | `iviveListResponseSchema` | `src/models/ivive-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureListIviveChemical

- **Signature**: `exposureListIviveChemical(request?: ExposureIvive.ExposureListIviveChemicalRequest, options?: RequestOptions): ApiPromise<IviveChemicalListResponse, ExposureIvive.ExposureListIviveChemicalError>`
- **Wire**: `GET /exposure/ivive/chemicals`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `IviveChemicalListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureIvive.ExposureListIviveChemicalError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureIvive.ExposureListIviveChemicalRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `IviveChemicalListResponse` | `iviveChemicalListResponseSchema` | `src/models/ivive-chemical-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureSearchIviveByCichemId

- **Signature**: `exposureSearchIviveByCichemId(request: ExposureIvive.ExposureSearchIviveByCichemIdRequest, options?: RequestOptions): ApiPromise<IviveFullResponse[], ExposureIvive.ExposureSearchIviveByCichemIdError>`
- **Wire**: `GET /exposure/ivive/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `IviveFullResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureIvive.ExposureSearchIviveByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureIvive.ExposureSearchIviveByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `IviveFullResponse` | `iviveFullResponseSchema` | `src/models/ivive-full-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureSearchIviveChemicalByCichemId

- **Signature**: `exposureSearchIviveChemicalByCichemId(request: ExposureIvive.ExposureSearchIviveChemicalByCichemIdRequest, options?: RequestOptions): ApiPromise<IviveChemicalProjectionResponse[], ExposureIvive.ExposureSearchIviveChemicalByCichemIdError>`
- **Wire**: `GET /exposure/ivive/chemicals/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `IviveChemicalProjectionResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureIvive.ExposureSearchIviveChemicalByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureIvive.ExposureSearchIviveChemicalByCichemIdRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |
| `projection` | `query` | `IviveChemicalProjection` | no |

| Type | Schema value | Source |
| --- | --- | --- |
| `IviveChemicalProjection` | `iviveChemicalProjectionSchema` | `src/models/ivive-chemical-projection.ts` |
| `IviveChemicalProjectionResponse` | `iviveChemicalProjectionResponseSchema` | `src/models/unions/ivive-chemical-projection-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

