<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureHttk — operations

Accessor: `client.exposureHttk` · Source: `src/resources/exposure-httk.ts` · 3 operations · Request and error types: namespace `ExposureHttk`

**Type sources**: every type an operation names, with the file that declares it and the schema value exported beside it. Import every name from `chemical-insights-api`; the `Source` path is where to **read** the shape, never what to import. `ApiError`, the runtime error family and the file vocabulary are excluded — see sdk-map.md.

### exposureBatchSearchHttkByCichemId

- **Signature**: `exposureBatchSearchHttkByCichemId(request: ExposureHttk.ExposureBatchSearchHttkByCichemIdRequest, options?: RequestOptions): ApiPromise<HttkFullResponse[], ExposureHttk.ExposureBatchSearchHttkByCichemIdError>`
- **Wire**: `POST /exposure/ivive/httk/search/by-cichem-id`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: `application/json` — the `body` field
- **SDK-sent**: `header Idempotency-Key` (minted per call)
- **Returns**: `HttkFullResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureHttk.ExposureBatchSearchHttkByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [413] `ProblemDetail` · `"problemDetail3"` [415] `ProblemDetail` · `"problemDetail4"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureHttk.ExposureBatchSearchHttkByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `body` | `body` | `HttkBatchRequest` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `HttkBatchRequest` | `httkBatchRequestSchema` | `src/models/httk-batch-request.ts` |
| `HttkFullResponse` | `httkFullResponseSchema` | `src/models/httk-full-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureListHttk

- **Signature**: `exposureListHttk(request?: ExposureHttk.ExposureListHttkRequest, options?: RequestOptions): ApiPromise<HttkListResponse, ExposureHttk.ExposureListHttkError>`
- **Wire**: `GET /exposure/ivive/httk`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `HttkListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureHttk.ExposureListHttkError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureHttk.ExposureListHttkRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `HttkListResponse` | `httkListResponseSchema` | `src/models/httk-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureSearchHttkByCichemId

- **Signature**: `exposureSearchHttkByCichemId(request: ExposureHttk.ExposureSearchHttkByCichemIdRequest, options?: RequestOptions): ApiPromise<HttkFullResponse[], ExposureHttk.ExposureSearchHttkByCichemIdError>`
- **Wire**: `GET /exposure/ivive/httk/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `HttkFullResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureHttk.ExposureSearchHttkByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureHttk.ExposureSearchHttkByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `HttkFullResponse` | `httkFullResponseSchema` | `src/models/httk-full-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

