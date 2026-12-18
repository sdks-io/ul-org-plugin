<!-- Generated file — do not edit; regenerated with the SDK. -->

# HazardOpera — operations

Accessor: `client.hazardOpera` · Source: `src/resources/hazard-opera.ts` · 6 operations · Request and error types: namespace `HazardOpera`

**Type sources**: every type an operation names, with the file that declares it and the schema value exported beside it. Import every name from `chemical-insights-api`; the `Source` path is where to **read** the shape, never what to import. `ApiError`, the runtime error family and the file vocabulary are excluded — see sdk-map.md.

### hazardBatchSearchOperaCatmosEndpointByCichemId

- **Signature**: `hazardBatchSearchOperaCatmosEndpointByCichemId(request: HazardOpera.HazardBatchSearchOperaCatmosEndpointByCichemIdRequest, options?: RequestOptions): ApiPromise<OperaCatmosEndpointProjectionResponse[], HazardOpera.HazardBatchSearchOperaCatmosEndpointByCichemIdError>`
- **Wire**: `POST /hazard/models/catmos/search/by-cichem-id`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: `application/json` — the `body` field
- **SDK-sent**: `header Idempotency-Key` (minted per call)
- **Returns**: `OperaCatmosEndpointProjectionResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardOpera.HazardBatchSearchOperaCatmosEndpointByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [413] `ProblemDetail` · `"problemDetail3"` [415] `ProblemDetail` · `"problemDetail4"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardOpera.HazardBatchSearchOperaCatmosEndpointByCichemIdRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `projection` | `query` | `OperaCatmosEndpointProjection` | no |
| `body` | `body` | `OperaCatmosEndpointBatchRequest` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `OperaCatmosEndpointProjection` | `operaCatmosEndpointProjectionSchema` | `src/models/opera-catmos-endpoint-projection.ts` |
| `OperaCatmosEndpointBatchRequest` | `operaCatmosEndpointBatchRequestSchema` | `src/models/opera-catmos-endpoint-batch-request.ts` |
| `OperaCatmosEndpointProjectionResponse` | `operaCatmosEndpointProjectionResponseSchema` | `src/models/unions/opera-catmos-endpoint-projection-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardBatchSearchOperaCerappComparaEndpointByCichemId

- **Signature**: `hazardBatchSearchOperaCerappComparaEndpointByCichemId(request: HazardOpera.HazardBatchSearchOperaCerappComparaEndpointByCichemIdRequest, options?: RequestOptions): ApiPromise<OperaCerappComparaEndpointProjectionResponse[], HazardOpera.HazardBatchSearchOperaCerappComparaEndpointByCichemIdError>`
- **Wire**: `POST /hazard/models/compara/search/by-cichem-id`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: `application/json` — the `body` field
- **SDK-sent**: `header Idempotency-Key` (minted per call)
- **Returns**: `OperaCerappComparaEndpointProjectionResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardOpera.HazardBatchSearchOperaCerappComparaEndpointByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [413] `ProblemDetail` · `"problemDetail3"` [415] `ProblemDetail` · `"problemDetail4"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardOpera.HazardBatchSearchOperaCerappComparaEndpointByCichemIdRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `projection` | `query` | `OperaCerappComparaEndpointProjection` | no |
| `body` | `body` | `OperaCerappComparaEndpointBatchRequest` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `OperaCerappComparaEndpointProjection` | `operaCerappComparaEndpointProjectionSchema` | `src/models/opera-cerapp-compara-endpoint-projection.ts` |
| `OperaCerappComparaEndpointBatchRequest` | `operaCerappComparaEndpointBatchRequestSchema` | `src/models/opera-cerapp-compara-endpoint-batch-request.ts` |
| `OperaCerappComparaEndpointProjectionResponse` | `operaCerappComparaEndpointProjectionResponseSchema` | `src/models/unions/opera-cerapp-compara-endpoint-projection-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardListOperaCatmosEndpoint

- **Signature**: `hazardListOperaCatmosEndpoint(request?: HazardOpera.HazardListOperaCatmosEndpointRequest, options?: RequestOptions): ApiPromise<OperaCatmosEndpointListResponse, HazardOpera.HazardListOperaCatmosEndpointError>`
- **Wire**: `GET /hazard/models/catmos`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `OperaCatmosEndpointListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardOpera.HazardListOperaCatmosEndpointError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardOpera.HazardListOperaCatmosEndpointRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `OperaCatmosEndpointListResponse` | `operaCatmosEndpointListResponseSchema` | `src/models/opera-catmos-endpoint-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardListOperaCerappComparaEndpoint

- **Signature**: `hazardListOperaCerappComparaEndpoint(request?: HazardOpera.HazardListOperaCerappComparaEndpointRequest, options?: RequestOptions): ApiPromise<OperaCerappComparaEndpointListResponse, HazardOpera.HazardListOperaCerappComparaEndpointError>`
- **Wire**: `GET /hazard/models/compara`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `OperaCerappComparaEndpointListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardOpera.HazardListOperaCerappComparaEndpointError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardOpera.HazardListOperaCerappComparaEndpointRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `OperaCerappComparaEndpointListResponse` | `operaCerappComparaEndpointListResponseSchema` | `src/models/opera-cerapp-compara-endpoint-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardSearchOperaCatmosEndpointByCichemId

- **Signature**: `hazardSearchOperaCatmosEndpointByCichemId(request: HazardOpera.HazardSearchOperaCatmosEndpointByCichemIdRequest, options?: RequestOptions): ApiPromise<OperaCatmosEndpointProjectionResponse[], HazardOpera.HazardSearchOperaCatmosEndpointByCichemIdError>`
- **Wire**: `GET /hazard/models/catmos/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `OperaCatmosEndpointProjectionResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardOpera.HazardSearchOperaCatmosEndpointByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardOpera.HazardSearchOperaCatmosEndpointByCichemIdRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |
| `projection` | `query` | `OperaCatmosEndpointProjection` | no |

| Type | Schema value | Source |
| --- | --- | --- |
| `OperaCatmosEndpointProjection` | `operaCatmosEndpointProjectionSchema` | `src/models/opera-catmos-endpoint-projection.ts` |
| `OperaCatmosEndpointProjectionResponse` | `operaCatmosEndpointProjectionResponseSchema` | `src/models/unions/opera-catmos-endpoint-projection-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardSearchOperaCerappComparaEndpointByCichemId

- **Signature**: `hazardSearchOperaCerappComparaEndpointByCichemId(request: HazardOpera.HazardSearchOperaCerappComparaEndpointByCichemIdRequest, options?: RequestOptions): ApiPromise<OperaCerappComparaEndpointProjectionResponse[], HazardOpera.HazardSearchOperaCerappComparaEndpointByCichemIdError>`
- **Wire**: `GET /hazard/models/compara/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `OperaCerappComparaEndpointProjectionResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardOpera.HazardSearchOperaCerappComparaEndpointByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardOpera.HazardSearchOperaCerappComparaEndpointByCichemIdRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |
| `projection` | `query` | `OperaCerappComparaEndpointProjection` | no |

| Type | Schema value | Source |
| --- | --- | --- |
| `OperaCerappComparaEndpointProjection` | `operaCerappComparaEndpointProjectionSchema` | `src/models/opera-cerapp-compara-endpoint-projection.ts` |
| `OperaCerappComparaEndpointProjectionResponse` | `operaCerappComparaEndpointProjectionResponseSchema` | `src/models/unions/opera-cerapp-compara-endpoint-projection-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

