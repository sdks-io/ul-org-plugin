<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureIviveInVivo — operations

Accessor: `client.exposureIviveInVivo` · Source: `src/resources/exposure-ivive-in-vivo.ts` · 3 operations · Request and error types: namespace `ExposureIviveInVivo`

**Type sources**: every type an operation names, with the file that declares it and the schema value exported beside it. Import every name from `chemical-insights-api`; the `Source` path is where to **read** the shape, never what to import. `ApiError`, the runtime error family and the file vocabulary are excluded — see sdk-map.md.

### exposureBatchSearchIviveInVivoByCichemId

- **Signature**: `exposureBatchSearchIviveInVivoByCichemId(request: ExposureIviveInVivo.ExposureBatchSearchIviveInVivoByCichemIdRequest, options?: RequestOptions): ApiPromise<IviveInVivoFullResponse[], ExposureIviveInVivo.ExposureBatchSearchIviveInVivoByCichemIdError>`
- **Wire**: `POST /exposure/ivive/invivo/search/by-cichem-id`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: `application/json` — the `body` field
- **SDK-sent**: `header Idempotency-Key` (minted per call)
- **Returns**: `IviveInVivoFullResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureIviveInVivo.ExposureBatchSearchIviveInVivoByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [413] `ProblemDetail` · `"problemDetail3"` [415] `ProblemDetail` · `"problemDetail4"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureIviveInVivo.ExposureBatchSearchIviveInVivoByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `body` | `body` | `IviveInVivoBatchRequest` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `IviveInVivoBatchRequest` | `iviveInVivoBatchRequestSchema` | `src/models/ivive-in-vivo-batch-request.ts` |
| `IviveInVivoFullResponse` | `iviveInVivoFullResponseSchema` | `src/models/ivive-in-vivo-full-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureListIviveInVivo

- **Signature**: `exposureListIviveInVivo(request?: ExposureIviveInVivo.ExposureListIviveInVivoRequest, options?: RequestOptions): ApiPromise<IviveInVivoListResponse, ExposureIviveInVivo.ExposureListIviveInVivoError>`
- **Wire**: `GET /exposure/ivive/invivo`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `IviveInVivoListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureIviveInVivo.ExposureListIviveInVivoError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureIviveInVivo.ExposureListIviveInVivoRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `IviveInVivoListResponse` | `iviveInVivoListResponseSchema` | `src/models/ivive-in-vivo-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureSearchIviveInVivoByCichemId

- **Signature**: `exposureSearchIviveInVivoByCichemId(request: ExposureIviveInVivo.ExposureSearchIviveInVivoByCichemIdRequest, options?: RequestOptions): ApiPromise<IviveInVivoFullResponse[], ExposureIviveInVivo.ExposureSearchIviveInVivoByCichemIdError>`
- **Wire**: `GET /exposure/ivive/invivo/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `IviveInVivoFullResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureIviveInVivo.ExposureSearchIviveInVivoByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureIviveInVivo.ExposureSearchIviveInVivoByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `IviveInVivoFullResponse` | `iviveInVivoFullResponseSchema` | `src/models/ivive-in-vivo-full-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

