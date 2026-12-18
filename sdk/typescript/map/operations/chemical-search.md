<!-- Generated file — do not edit; regenerated with the SDK. -->

# ChemicalSearch — operations

Accessor: `client.chemicalSearch` · Source: `src/resources/chemical-search.ts` · 4 operations · Request and error types: namespace `ChemicalSearch`

**Type sources**: every type an operation names, with the file that declares it and the schema value exported beside it. Import every name from `chemical-insights-api`; the `Source` path is where to **read** the shape, never what to import. `ApiError`, the runtime error family and the file vocabulary are excluded — see sdk-map.md.

### chemicalBatchSearchChemicalByEqual

- **Signature**: `chemicalBatchSearchChemicalByEqual(request: ChemicalSearch.ChemicalBatchSearchChemicalByEqualRequest, options?: RequestOptions): ApiPromise<ChemicalBatchSearchResponse[], ChemicalSearch.ChemicalBatchSearchChemicalByEqualError>`
- **Wire**: `POST /chemical/search/equal`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: `text/plain;charset=utf-8` — the `body` field, sent verbatim with no JSON quoting or escaping
- **SDK-sent**: `header Idempotency-Key` (minted per call)
- **Returns**: `ChemicalBatchSearchResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ChemicalSearch.ChemicalBatchSearchChemicalByEqualError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [413] `ProblemDetail` · `"problemDetail3"` [415] `ProblemDetail` · `"problemDetail4"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ChemicalSearch.ChemicalBatchSearchChemicalByEqualRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `body` | `body` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `ChemicalBatchSearchResponse` | `chemicalBatchSearchResponseSchema` | `src/models/chemical-batch-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### chemicalSearchChemicalByContain

- **Signature**: `chemicalSearchChemicalByContain(request: ChemicalSearch.ChemicalSearchChemicalByContainRequest, options?: RequestOptions): ApiPromise<ChemicalSearchStandardSearchResponse, ChemicalSearch.ChemicalSearchChemicalByContainError>`
- **Wire**: `GET /chemical/search/contain/{word}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `ChemicalSearchStandardSearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ChemicalSearch.ChemicalSearchChemicalByContainError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ChemicalSearch.ChemicalSearchChemicalByContainRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `word` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `ChemicalSearchStandardSearchResponse` | `chemicalSearchStandardSearchResponseSchema` | `src/models/chemical-search-standard-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### chemicalSearchChemicalByEqual

- **Signature**: `chemicalSearchChemicalByEqual(request: ChemicalSearch.ChemicalSearchChemicalByEqualRequest, options?: RequestOptions): ApiPromise<ChemicalSearchStandardSearchResponse, ChemicalSearch.ChemicalSearchChemicalByEqualError>`
- **Wire**: `GET /chemical/search/equal/{word}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `ChemicalSearchStandardSearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ChemicalSearch.ChemicalSearchChemicalByEqualError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ChemicalSearch.ChemicalSearchChemicalByEqualRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `word` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `ChemicalSearchStandardSearchResponse` | `chemicalSearchStandardSearchResponseSchema` | `src/models/chemical-search-standard-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### chemicalSearchChemicalByStartWith

- **Signature**: `chemicalSearchChemicalByStartWith(request: ChemicalSearch.ChemicalSearchChemicalByStartWithRequest, options?: RequestOptions): ApiPromise<ChemicalSearchStandardSearchResponse, ChemicalSearch.ChemicalSearchChemicalByStartWithError>`
- **Wire**: `GET /chemical/search/start-with/{word}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `ChemicalSearchStandardSearchResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ChemicalSearch.ChemicalSearchChemicalByStartWithError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ChemicalSearch.ChemicalSearchChemicalByStartWithRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `word` | `path` | `string` | yes |
| `top` | `query` | `number` | no |

| Type | Schema value | Source |
| --- | --- | --- |
| `ChemicalSearchStandardSearchResponse` | `chemicalSearchStandardSearchResponseSchema` | `src/models/chemical-search-standard-search-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

