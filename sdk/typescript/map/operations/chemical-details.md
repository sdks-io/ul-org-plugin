<!-- Generated file — do not edit; regenerated with the SDK. -->

# ChemicalDetails — operations

Accessor: `client.chemicalDetails` · Source: `src/resources/chemical-details.ts` · 3 operations · Request and error types: namespace `ChemicalDetails`

**Type sources**: every type an operation names, with the file that declares it and the schema value exported beside it. Import every name from `chemical-insights-api`; the `Source` path is where to **read** the shape, never what to import. `ApiError`, the runtime error family and the file vocabulary are excluded — see sdk-map.md.

### chemicalBatchSearchDetailByCichemId

- **Signature**: `chemicalBatchSearchDetailByCichemId(request: ChemicalDetails.ChemicalBatchSearchDetailByCichemIdRequest, options?: RequestOptions): ApiPromise<ChemicalDetailLookupResponse, ChemicalDetails.ChemicalBatchSearchDetailByCichemIdError>`
- **Wire**: `POST /chemical/details/search/by-cichem-id`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: `application/json` — the `body` field
- **SDK-sent**: `header Idempotency-Key` (minted per call)
- **Returns**: `ChemicalDetailLookupResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ChemicalDetails.ChemicalBatchSearchDetailByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [413] `ProblemDetail` · `"problemDetail3"` [415] `ProblemDetail` · `"problemDetail4"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ChemicalDetails.ChemicalBatchSearchDetailByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `body` | `body` | `ChemicalDetailByCichemIdBatchRequest` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `ChemicalDetailByCichemIdBatchRequest` | `chemicalDetailByCichemIdBatchRequestSchema` | `src/models/chemical-detail-by-cichem-id-batch-request.ts` |
| `ChemicalDetailLookupResponse` | `chemicalDetailLookupResponseSchema` | `src/models/chemical-detail-lookup-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### chemicalListDetail

- **Signature**: `chemicalListDetail(request?: ChemicalDetails.ChemicalListDetailRequest, options?: RequestOptions): ApiPromise<ChemicalDetailListResponse, ChemicalDetails.ChemicalListDetailError>`
- **Wire**: `GET /chemical/details`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `ChemicalDetailListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ChemicalDetails.ChemicalListDetailError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ChemicalDetails.ChemicalListDetailRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `ChemicalDetailListResponse` | `chemicalDetailListResponseSchema` | `src/models/chemical-detail-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### chemicalSearchDetailByCichemId

- **Signature**: `chemicalSearchDetailByCichemId(request: ChemicalDetails.ChemicalSearchDetailByCichemIdRequest, options?: RequestOptions): ApiPromise<ChemicalDetailLookupResponse, ChemicalDetails.ChemicalSearchDetailByCichemIdError>`
- **Wire**: `GET /chemical/details/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `ChemicalDetailLookupResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ChemicalDetails.ChemicalSearchDetailByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ChemicalDetails.ChemicalSearchDetailByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `ChemicalDetailLookupResponse` | `chemicalDetailLookupResponseSchema` | `src/models/chemical-detail-lookup-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

