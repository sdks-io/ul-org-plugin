<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureInVitroTk — operations

Accessor: `client.exposureInVitroTk` · Source: `src/resources/exposure-in-vitro-tk.ts` · 3 operations · Request and error types: namespace `ExposureInVitroTk`

**Type sources**: every type an operation names, with the file that declares it and the schema value exported beside it. Import every name from `chemical-insights-api`; the `Source` path is where to **read** the shape, never what to import. `ApiError`, the runtime error family and the file vocabulary are excluded — see sdk-map.md.

### exposureBatchSearchInVitroTkByCichemId

- **Signature**: `exposureBatchSearchInVitroTkByCichemId(request: ExposureInVitroTk.ExposureBatchSearchInVitroTkByCichemIdRequest, options?: RequestOptions): ApiPromise<InVitroTkFullResponse[], ExposureInVitroTk.ExposureBatchSearchInVitroTkByCichemIdError>`
- **Wire**: `POST /exposure/ivive/invitrotk/search/by-cichem-id`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: `application/json` — the `body` field
- **SDK-sent**: `header Idempotency-Key` (minted per call)
- **Returns**: `InVitroTkFullResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureInVitroTk.ExposureBatchSearchInVitroTkByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [413] `ProblemDetail` · `"problemDetail3"` [415] `ProblemDetail` · `"problemDetail4"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureInVitroTk.ExposureBatchSearchInVitroTkByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `body` | `body` | `InVitroTkBatchRequest` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `InVitroTkBatchRequest` | `inVitroTkBatchRequestSchema` | `src/models/in-vitro-tk-batch-request.ts` |
| `InVitroTkFullResponse` | `inVitroTkFullResponseSchema` | `src/models/in-vitro-tk-full-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureListInVitroTk

- **Signature**: `exposureListInVitroTk(request?: ExposureInVitroTk.ExposureListInVitroTkRequest, options?: RequestOptions): ApiPromise<InVitroTkListResponse, ExposureInVitroTk.ExposureListInVitroTkError>`
- **Wire**: `GET /exposure/ivive/invitrotk`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `InVitroTkListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureInVitroTk.ExposureListInVitroTkError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureInVitroTk.ExposureListInVitroTkRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `InVitroTkListResponse` | `inVitroTkListResponseSchema` | `src/models/in-vitro-tk-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureSearchInVitroTkByCichemId

- **Signature**: `exposureSearchInVitroTkByCichemId(request: ExposureInVitroTk.ExposureSearchInVitroTkByCichemIdRequest, options?: RequestOptions): ApiPromise<InVitroTkFullResponse[], ExposureInVitroTk.ExposureSearchInVitroTkByCichemIdError>`
- **Wire**: `GET /exposure/ivive/invitrotk/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `InVitroTkFullResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureInVitroTk.ExposureSearchInVitroTkByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureInVitroTk.ExposureSearchInVitroTkByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `InVitroTkFullResponse` | `inVitroTkFullResponseSchema` | `src/models/in-vitro-tk-full-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

