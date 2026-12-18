<!-- Generated file — do not edit; regenerated with the SDK. -->

# HazardSkinSensitization — operations

Accessor: `client.hazardSkinSensitization` · Source: `src/resources/hazard-skin-sensitization.ts` · 4 operations · Request and error types: namespace `HazardSkinSensitization`

**Type sources**: every type an operation names, with the file that declares it and the schema value exported beside it. Import every name from `chemical-insights-api`; the `Source` path is where to **read** the shape, never what to import. `ApiError`, the runtime error family and the file vocabulary are excluded — see sdk-map.md.

### hazardBatchSearchSkinSensitizationByCichemId

- **Signature**: `hazardBatchSearchSkinSensitizationByCichemId(request: HazardSkinSensitization.HazardBatchSearchSkinSensitizationByCichemIdRequest, options?: RequestOptions): ApiPromise<SkinSensitizationSummarySearchResponse, HazardSkinSensitization.HazardBatchSearchSkinSensitizationByCichemIdError>`
- **Wire**: `POST /hazard/skin-sensitization/search/by-cichem-id`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: `application/json` — the `body` field
- **SDK-sent**: `header Idempotency-Key` (minted per call)
- **Returns**: `SkinSensitizationSummarySearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardSkinSensitization.HazardBatchSearchSkinSensitizationByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [413] `ProblemDetail` · `"problemDetail3"` [415] `ProblemDetail` · `"problemDetail4"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardSkinSensitization.HazardBatchSearchSkinSensitizationByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `body` | `body` | `SkinSensitizationByCichemIdBatchRequest` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `SkinSensitizationByCichemIdBatchRequest` | `skinSensitizationByCichemIdBatchRequestSchema` | `src/models/skin-sensitization-by-cichem-id-batch-request.ts` |
| `SkinSensitizationSummarySearchResponse` | `skinSensitizationSummarySearchResponseSchema` | `src/models/skin-sensitization-summary-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardListSkinSensitization

- **Signature**: `hazardListSkinSensitization(request?: HazardSkinSensitization.HazardListSkinSensitizationRequest, options?: RequestOptions): ApiPromise<SkinSensitizationListResponse, HazardSkinSensitization.HazardListSkinSensitizationError>`
- **Wire**: `GET /hazard/skin-sensitization`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `SkinSensitizationListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardSkinSensitization.HazardListSkinSensitizationError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardSkinSensitization.HazardListSkinSensitizationRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `SkinSensitizationListResponse` | `skinSensitizationListResponseSchema` | `src/models/skin-sensitization-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardSearchSkinSensitization

- **Signature**: `hazardSearchSkinSensitization(request: HazardSkinSensitization.HazardSearchSkinSensitizationRequest, options?: RequestOptions): ApiPromise<SkinSensitizationSummarySearchResponse, HazardSkinSensitization.HazardSearchSkinSensitizationError>`
- **Wire**: `GET /hazard/skin-sensitization/search`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `SkinSensitizationSummarySearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardSkinSensitization.HazardSearchSkinSensitizationError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardSkinSensitization.HazardSearchSkinSensitizationRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `query` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `SkinSensitizationSummarySearchResponse` | `skinSensitizationSummarySearchResponseSchema` | `src/models/skin-sensitization-summary-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### hazardSearchSkinSensitizationByCichemId

- **Signature**: `hazardSearchSkinSensitizationByCichemId(request: HazardSkinSensitization.HazardSearchSkinSensitizationByCichemIdRequest, options?: RequestOptions): ApiPromise<SkinSensitizationSummarySearchResponse, HazardSkinSensitization.HazardSearchSkinSensitizationByCichemIdError>`
- **Wire**: `GET /hazard/skin-sensitization/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `SkinSensitizationSummarySearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardSkinSensitization.HazardSearchSkinSensitizationByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardSkinSensitization.HazardSearchSkinSensitizationByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `SkinSensitizationSummarySearchResponse` | `skinSensitizationSummarySearchResponseSchema` | `src/models/skin-sensitization-summary-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

