<!-- Generated file — do not edit; regenerated with the SDK. -->

# HazardInVivo — operations

Accessor: `client.hazardInVivo` · Source: `src/resources/hazard-in-vivo.ts` · 3 operations · Request and error types: namespace `HazardInVivo`

**Type sources**: every type an operation names, with the file that declares it and the schema value exported beside it. Import every name from `chemical-insights-api`; the `Source` path is where to **read** the shape, never what to import. `ApiError`, the runtime error family and the file vocabulary are excluded — see sdk-map.md.

### hazardBatchSearchInVivoSummaryByCichemId

- **Signature**: `hazardBatchSearchInVivoSummaryByCichemId(request: HazardInVivo.HazardBatchSearchInVivoSummaryByCichemIdRequest, options?: RequestOptions): ApiPromise<InVivoSummaryLookupProjectionResponse, HazardInVivo.HazardBatchSearchInVivoSummaryByCichemIdError>`
- **Wire**: `POST /hazard/in-vivo/summaries/search/by-cichem-id`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: `application/json` — the `body` field
- **SDK-sent**: `header Idempotency-Key` (minted per call)
- **Returns**: `InVivoSummaryLookupProjectionResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardInVivo.HazardBatchSearchInVivoSummaryByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [413] `ProblemDetail` · `"problemDetail3"` [415] `ProblemDetail` · `"problemDetail4"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardInVivo.HazardBatchSearchInVivoSummaryByCichemIdRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `projection` | `query` | `InVivoSummaryProjection` | no |
| `body` | `body` | `InVivoSummaryBatchByCichemIdRequest` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `InVivoSummaryProjection` | `inVivoSummaryProjectionSchema` | `src/models/in-vivo-summary-projection.ts` |
| `InVivoSummaryBatchByCichemIdRequest` | `inVivoSummaryBatchByCichemIdRequestSchema` | `src/models/in-vivo-summary-batch-by-cichem-id-request.ts` |
| `InVivoSummaryLookupProjectionResponse` | `inVivoSummaryLookupProjectionResponseSchema` | `src/models/unions/in-vivo-summary-lookup-projection-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardListInVivoSummary

- **Signature**: `hazardListInVivoSummary(request?: HazardInVivo.HazardListInVivoSummaryRequest, options?: RequestOptions): ApiPromise<InVivoSummaryListResponse, HazardInVivo.HazardListInVivoSummaryError>`
- **Wire**: `GET /hazard/in-vivo/summaries`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `InVivoSummaryListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardInVivo.HazardListInVivoSummaryError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardInVivo.HazardListInVivoSummaryRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `InVivoSummaryListResponse` | `inVivoSummaryListResponseSchema` | `src/models/in-vivo-summary-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardSearchInVivoSummaryByCichemId

- **Signature**: `hazardSearchInVivoSummaryByCichemId(request: HazardInVivo.HazardSearchInVivoSummaryByCichemIdRequest, options?: RequestOptions): ApiPromise<InVivoSummaryLookupProjectionResponse, HazardInVivo.HazardSearchInVivoSummaryByCichemIdError>`
- **Wire**: `GET /hazard/in-vivo/summaries/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `InVivoSummaryLookupProjectionResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardInVivo.HazardSearchInVivoSummaryByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardInVivo.HazardSearchInVivoSummaryByCichemIdRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |
| `projection` | `query` | `InVivoSummaryProjection` | no |

| Type | Schema value | Source |
| --- | --- | --- |
| `InVivoSummaryProjection` | `inVivoSummaryProjectionSchema` | `src/models/in-vivo-summary-projection.ts` |
| `InVivoSummaryLookupProjectionResponse` | `inVivoSummaryLookupProjectionResponseSchema` | `src/models/unions/in-vivo-summary-lookup-projection-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

