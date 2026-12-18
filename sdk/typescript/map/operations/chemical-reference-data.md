<!-- Generated file — do not edit; regenerated with the SDK. -->

# ChemicalReferenceData — operations

Accessor: `client.chemicalReferenceData` · Source: `src/resources/chemical-reference-data.ts` · 2 operations · Request and error types: namespace `ChemicalReferenceData`

**Type sources**: every type an operation names, with the file that declares it and the schema value exported beside it. Import every name from `chemical-insights-api`; the `Source` path is where to **read** the shape, never what to import. `ApiError`, the runtime error family and the file vocabulary are excluded — see sdk-map.md.

### chemicalListIdentifierType

- **Signature**: `chemicalListIdentifierType(options?: RequestOptions): ApiPromise<IdentifierTypeResponse[], ChemicalReferenceData.ChemicalListIdentifierTypeError>`
- **Wire**: `GET /chemical/identifier-types`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `IdentifierTypeResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ChemicalReferenceData.ChemicalListIdentifierTypeError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

| Type | Schema value | Source |
| --- | --- | --- |
| `IdentifierTypeResponse` | `identifierTypeResponseSchema` | `src/models/identifier-type-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### chemicalListQcLevel

- **Signature**: `chemicalListQcLevel(options?: RequestOptions): ApiPromise<QcLevelResponse[], ChemicalReferenceData.ChemicalListQcLevelError>`
- **Wire**: `GET /chemical/qc-level`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `QcLevelResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ChemicalReferenceData.ChemicalListQcLevelError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

| Type | Schema value | Source |
| --- | --- | --- |
| `QcLevelResponse` | `qcLevelResponseSchema` | `src/models/qc-level-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

