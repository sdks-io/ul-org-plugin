<!-- Generated file — do not edit; regenerated with the SDK. -->

# ChemicalIdentifiers — operations

Accessor: `client.chemicalIdentifiers` · Source: `src/resources/chemical-identifiers.ts` · 1 operation · Request and error types: namespace `ChemicalIdentifiers`

**Type sources**: every type an operation names, with the file that declares it and the schema value exported beside it. Import every name from `chemical-insights-api`; the `Source` path is where to **read** the shape, never what to import. `ApiError`, the runtime error family and the file vocabulary are excluded — see sdk-map.md.

### chemicalSearchIdentifierByCichemId

- **Signature**: `chemicalSearchIdentifierByCichemId(request: ChemicalIdentifiers.ChemicalSearchIdentifierByCichemIdRequest, options?: RequestOptions): ApiPromise<ChemicalIdentifierResponse[], ChemicalIdentifiers.ChemicalSearchIdentifierByCichemIdError>`
- **Wire**: `GET /chemical/identifiers/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `ChemicalIdentifierResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ChemicalIdentifiers.ChemicalSearchIdentifierByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ChemicalIdentifiers.ChemicalSearchIdentifierByCichemIdRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |
| `projection` | `query` | `ChemicalIdentifierProjection` | no |

| Type | Schema value | Source |
| --- | --- | --- |
| `ChemicalIdentifierProjection` | `chemicalIdentifierProjectionSchema` | `src/models/chemical-identifier-projection.ts` |
| `ChemicalIdentifierResponse` | `chemicalIdentifierResponseSchema` | `src/models/unions/chemical-identifier-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

