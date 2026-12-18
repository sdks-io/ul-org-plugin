<!-- Generated file — do not edit; regenerated with the SDK. -->

# HazardToxCast — operations

Accessor: `client.hazardToxCast` · Source: `src/resources/hazard-tox-cast.ts` · 6 operations · Request and error types: namespace `HazardToxCast`

**Type sources**: every type an operation names, with the file that declares it and the schema value exported beside it. Import every name from `chemical-insights-api`; the `Source` path is where to **read** the shape, never what to import. `ApiError`, the runtime error family and the file vocabulary are excluded — see sdk-map.md.

### hazardBatchSearchToxcastArPathwayModelByCichemId

- **Signature**: `hazardBatchSearchToxcastArPathwayModelByCichemId(request: HazardToxCast.HazardBatchSearchToxcastArPathwayModelByCichemIdRequest, options?: RequestOptions): ApiPromise<ToxcastArPathwayModelProjectionResponse[], HazardToxCast.HazardBatchSearchToxcastArPathwayModelByCichemIdError>`
- **Wire**: `POST /hazard/models/toxcast/ar/search/by-cichem-id`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: `application/json` — the `body` field
- **SDK-sent**: `header Idempotency-Key` (minted per call)
- **Returns**: `ToxcastArPathwayModelProjectionResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardToxCast.HazardBatchSearchToxcastArPathwayModelByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [413] `ProblemDetail` · `"problemDetail3"` [415] `ProblemDetail` · `"problemDetail4"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardToxCast.HazardBatchSearchToxcastArPathwayModelByCichemIdRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `projection` | `query` | `ToxcastArPathwayModelProjection` | no |
| `body` | `body` | `ToxcastArPathwayModelBatchRequest` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `ToxcastArPathwayModelProjection` | `toxcastArPathwayModelProjectionSchema` | `src/models/toxcast-ar-pathway-model-projection.ts` |
| `ToxcastArPathwayModelBatchRequest` | `toxcastArPathwayModelBatchRequestSchema` | `src/models/toxcast-ar-pathway-model-batch-request.ts` |
| `ToxcastArPathwayModelProjectionResponse` | `toxcastArPathwayModelProjectionResponseSchema` | `src/models/unions/toxcast-ar-pathway-model-projection-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardBatchSearchToxcastErPathwayModelByCichemId

- **Signature**: `hazardBatchSearchToxcastErPathwayModelByCichemId(request: HazardToxCast.HazardBatchSearchToxcastErPathwayModelByCichemIdRequest, options?: RequestOptions): ApiPromise<ToxcastErPathwayModelProjectionResponse[], HazardToxCast.HazardBatchSearchToxcastErPathwayModelByCichemIdError>`
- **Wire**: `POST /hazard/models/toxcast/er/search/by-cichem-id`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: `application/json` — the `body` field
- **SDK-sent**: `header Idempotency-Key` (minted per call)
- **Returns**: `ToxcastErPathwayModelProjectionResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardToxCast.HazardBatchSearchToxcastErPathwayModelByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [413] `ProblemDetail` · `"problemDetail3"` [415] `ProblemDetail` · `"problemDetail4"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardToxCast.HazardBatchSearchToxcastErPathwayModelByCichemIdRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `projection` | `query` | `ToxcastErPathwayModelProjection` | no |
| `body` | `body` | `ToxcastErPathwayModelBatchRequest` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `ToxcastErPathwayModelProjection` | `toxcastErPathwayModelProjectionSchema` | `src/models/toxcast-er-pathway-model-projection.ts` |
| `ToxcastErPathwayModelBatchRequest` | `toxcastErPathwayModelBatchRequestSchema` | `src/models/toxcast-er-pathway-model-batch-request.ts` |
| `ToxcastErPathwayModelProjectionResponse` | `toxcastErPathwayModelProjectionResponseSchema` | `src/models/unions/toxcast-er-pathway-model-projection-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardListToxcastArPathwayModel

- **Signature**: `hazardListToxcastArPathwayModel(request?: HazardToxCast.HazardListToxcastArPathwayModelRequest, options?: RequestOptions): ApiPromise<ToxcastArPathwayModelListResponse, HazardToxCast.HazardListToxcastArPathwayModelError>`
- **Wire**: `GET /hazard/models/toxcast/ar`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `ToxcastArPathwayModelListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardToxCast.HazardListToxcastArPathwayModelError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardToxCast.HazardListToxcastArPathwayModelRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `ToxcastArPathwayModelListResponse` | `toxcastArPathwayModelListResponseSchema` | `src/models/toxcast-ar-pathway-model-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardListToxcastErPathwayModel

- **Signature**: `hazardListToxcastErPathwayModel(request?: HazardToxCast.HazardListToxcastErPathwayModelRequest, options?: RequestOptions): ApiPromise<ToxcastErPathwayModelListResponse, HazardToxCast.HazardListToxcastErPathwayModelError>`
- **Wire**: `GET /hazard/models/toxcast/er`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `ToxcastErPathwayModelListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardToxCast.HazardListToxcastErPathwayModelError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardToxCast.HazardListToxcastErPathwayModelRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `ToxcastErPathwayModelListResponse` | `toxcastErPathwayModelListResponseSchema` | `src/models/toxcast-er-pathway-model-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardSearchToxcastArPathwayModelByCichemId

- **Signature**: `hazardSearchToxcastArPathwayModelByCichemId(request: HazardToxCast.HazardSearchToxcastArPathwayModelByCichemIdRequest, options?: RequestOptions): ApiPromise<ToxcastArPathwayModelProjectionResponse[], HazardToxCast.HazardSearchToxcastArPathwayModelByCichemIdError>`
- **Wire**: `GET /hazard/models/toxcast/ar/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `ToxcastArPathwayModelProjectionResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardToxCast.HazardSearchToxcastArPathwayModelByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardToxCast.HazardSearchToxcastArPathwayModelByCichemIdRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |
| `projection` | `query` | `ToxcastArPathwayModelProjection` | no |

| Type | Schema value | Source |
| --- | --- | --- |
| `ToxcastArPathwayModelProjection` | `toxcastArPathwayModelProjectionSchema` | `src/models/toxcast-ar-pathway-model-projection.ts` |
| `ToxcastArPathwayModelProjectionResponse` | `toxcastArPathwayModelProjectionResponseSchema` | `src/models/unions/toxcast-ar-pathway-model-projection-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardSearchToxcastErPathwayModelByCichemId

- **Signature**: `hazardSearchToxcastErPathwayModelByCichemId(request: HazardToxCast.HazardSearchToxcastErPathwayModelByCichemIdRequest, options?: RequestOptions): ApiPromise<ToxcastErPathwayModelProjectionResponse[], HazardToxCast.HazardSearchToxcastErPathwayModelByCichemIdError>`
- **Wire**: `GET /hazard/models/toxcast/er/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `ToxcastErPathwayModelProjectionResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardToxCast.HazardSearchToxcastErPathwayModelByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardToxCast.HazardSearchToxcastErPathwayModelByCichemIdRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |
| `projection` | `query` | `ToxcastErPathwayModelProjection` | no |

| Type | Schema value | Source |
| --- | --- | --- |
| `ToxcastErPathwayModelProjection` | `toxcastErPathwayModelProjectionSchema` | `src/models/toxcast-er-pathway-model-projection.ts` |
| `ToxcastErPathwayModelProjectionResponse` | `toxcastErPathwayModelProjectionResponseSchema` | `src/models/unions/toxcast-er-pathway-model-projection-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

