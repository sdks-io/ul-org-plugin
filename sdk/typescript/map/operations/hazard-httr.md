<!-- Generated file — do not edit; regenerated with the SDK. -->

# HazardHttr — operations

Accessor: `client.hazardHttr` · Source: `src/resources/hazard-httr.ts` · 6 operations · Request and error types: namespace `HazardHttr`

**Type sources**: every type an operation names, with the file that declares it and the schema value exported beside it. Import every name from `chemical-insights-api`; the `Source` path is where to **read** the shape, never what to import. `ApiError`, the runtime error family and the file vocabulary are excluded — see sdk-map.md.

### hazardBatchSearchHttrPodByCichemId

- **Signature**: `hazardBatchSearchHttrPodByCichemId(request: HazardHttr.HazardBatchSearchHttrPodByCichemIdRequest, options?: RequestOptions): ApiPromise<HttrPodProjectionResponse[], HazardHttr.HazardBatchSearchHttrPodByCichemIdError>`
- **Wire**: `POST /hazard/profiling/httr/pod/search/by-cichem-id`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: `application/json` — the `body` field
- **SDK-sent**: `header Idempotency-Key` (minted per call)
- **Returns**: `HttrPodProjectionResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardHttr.HazardBatchSearchHttrPodByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [413] `ProblemDetail` · `"problemDetail3"` [415] `ProblemDetail` · `"problemDetail4"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardHttr.HazardBatchSearchHttrPodByCichemIdRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `projection` | `query` | `HttrPodProjection` | no |
| `body` | `body` | `HttrPodBatchRequest` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `HttrPodProjection` | `httrPodProjectionSchema` | `src/models/httr-pod-projection.ts` |
| `HttrPodBatchRequest` | `httrPodBatchRequestSchema` | `src/models/httr-pod-batch-request.ts` |
| `HttrPodProjectionResponse` | `httrPodProjectionResponseSchema` | `src/models/unions/httr-pod-projection-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardBatchSearchHttrSignatureByCichemId

- **Signature**: `hazardBatchSearchHttrSignatureByCichemId(request: HazardHttr.HazardBatchSearchHttrSignatureByCichemIdRequest, options?: RequestOptions): ApiPromise<HttrSignatureProjectionResponse[], HazardHttr.HazardBatchSearchHttrSignatureByCichemIdError>`
- **Wire**: `POST /hazard/profiling/httr/signature/search/by-cichem-id`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: `application/json` — the `body` field
- **SDK-sent**: `header Idempotency-Key` (minted per call)
- **Returns**: `HttrSignatureProjectionResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardHttr.HazardBatchSearchHttrSignatureByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [413] `ProblemDetail` · `"problemDetail3"` [415] `ProblemDetail` · `"problemDetail4"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardHttr.HazardBatchSearchHttrSignatureByCichemIdRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `projection` | `query` | `HttrSignatureProjection` | no |
| `body` | `body` | `HttrSignatureBatchRequest` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `HttrSignatureProjection` | `httrSignatureProjectionSchema` | `src/models/httr-signature-projection.ts` |
| `HttrSignatureBatchRequest` | `httrSignatureBatchRequestSchema` | `src/models/httr-signature-batch-request.ts` |
| `HttrSignatureProjectionResponse` | `httrSignatureProjectionResponseSchema` | `src/models/unions/httr-signature-projection-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardListHttrPod

- **Signature**: `hazardListHttrPod(request?: HazardHttr.HazardListHttrPodRequest, options?: RequestOptions): ApiPromise<HttrPodListResponse, HazardHttr.HazardListHttrPodError>`
- **Wire**: `GET /hazard/profiling/httr/pod`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `HttrPodListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardHttr.HazardListHttrPodError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardHttr.HazardListHttrPodRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `HttrPodListResponse` | `httrPodListResponseSchema` | `src/models/httr-pod-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardListHttrSignature

- **Signature**: `hazardListHttrSignature(request?: HazardHttr.HazardListHttrSignatureRequest, options?: RequestOptions): ApiPromise<HttrSignatureListResponse, HazardHttr.HazardListHttrSignatureError>`
- **Wire**: `GET /hazard/profiling/httr/signature`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `HttrSignatureListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardHttr.HazardListHttrSignatureError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardHttr.HazardListHttrSignatureRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `HttrSignatureListResponse` | `httrSignatureListResponseSchema` | `src/models/httr-signature-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardSearchHttrPodByCichemId

- **Signature**: `hazardSearchHttrPodByCichemId(request: HazardHttr.HazardSearchHttrPodByCichemIdRequest, options?: RequestOptions): ApiPromise<HttrPodProjectionResponse[], HazardHttr.HazardSearchHttrPodByCichemIdError>`
- **Wire**: `GET /hazard/profiling/httr/pod/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `HttrPodProjectionResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardHttr.HazardSearchHttrPodByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardHttr.HazardSearchHttrPodByCichemIdRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |
| `projection` | `query` | `HttrPodProjection` | no |

| Type | Schema value | Source |
| --- | --- | --- |
| `HttrPodProjection` | `httrPodProjectionSchema` | `src/models/httr-pod-projection.ts` |
| `HttrPodProjectionResponse` | `httrPodProjectionResponseSchema` | `src/models/unions/httr-pod-projection-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardSearchHttrSignatureByCichemId

- **Signature**: `hazardSearchHttrSignatureByCichemId(request: HazardHttr.HazardSearchHttrSignatureByCichemIdRequest, options?: RequestOptions): ApiPromise<HttrSignatureProjectionResponse[], HazardHttr.HazardSearchHttrSignatureByCichemIdError>`
- **Wire**: `GET /hazard/profiling/httr/signature/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `HttrSignatureProjectionResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardHttr.HazardSearchHttrSignatureByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardHttr.HazardSearchHttrSignatureByCichemIdRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |
| `projection` | `query` | `HttrSignatureProjection` | no |

| Type | Schema value | Source |
| --- | --- | --- |
| `HttrSignatureProjection` | `httrSignatureProjectionSchema` | `src/models/httr-signature-projection.ts` |
| `HttrSignatureProjectionResponse` | `httrSignatureProjectionResponseSchema` | `src/models/unions/httr-signature-projection-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

