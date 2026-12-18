<!-- Generated file — do not edit; regenerated with the SDK. -->

# ChemicalProperties — operations

Accessor: `client.chemicalProperties` · Source: `src/resources/chemical-properties.ts` · 2 operations · Request and error types: namespace `ChemicalProperties`

**Type sources**: every type an operation names, with the file that declares it and the schema value exported beside it. Import every name from `chemical-insights-api`; the `Source` path is where to **read** the shape, never what to import. `ApiError`, the runtime error family and the file vocabulary are excluded — see sdk-map.md.

### chemicalListProperty

- **Signature**: `chemicalListProperty(request?: ChemicalProperties.ChemicalListPropertyRequest, options?: RequestOptions): ApiPromise<ChemicalPropertyListResponse, ChemicalProperties.ChemicalListPropertyError>`
- **Wire**: `GET /chemical/properties`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `ChemicalPropertyListResponse`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ChemicalProperties.ChemicalListPropertyError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ChemicalProperties.ChemicalListPropertyRequest` (2):

| Field | Channel | Type | Req | Default |
| --- | --- | --- | --- | --- |
| `limit` | `query` | `number` | no | `1000` |
| `nextCursor` | `query` | `string` | no | — |

| Type | Schema value | Source |
| --- | --- | --- |
| `ChemicalPropertyListResponse` | `chemicalPropertyListResponseSchema` | `src/models/chemical-property-list-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### chemicalSearchPropertyByCichemId

- **Signature**: `chemicalSearchPropertyByCichemId(request: ChemicalProperties.ChemicalSearchPropertyByCichemIdRequest, options?: RequestOptions): ApiPromise<ChemicalPropertyProjectionResponse[], ChemicalProperties.ChemicalSearchPropertyByCichemIdError>`
- **Wire**: `GET /chemical/properties/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `ChemicalPropertyProjectionResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ChemicalProperties.ChemicalSearchPropertyByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ChemicalProperties.ChemicalSearchPropertyByCichemIdRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |
| `projection` | `query` | `ChemicalPropertiesProjection` | no |

| Type | Schema value | Source |
| --- | --- | --- |
| `ChemicalPropertiesProjection` | `chemicalPropertiesProjectionSchema` | `src/models/chemical-properties-projection.ts` |
| `ChemicalPropertyProjectionResponse` | `chemicalPropertyProjectionResponseSchema` | `src/models/unions/chemical-property-projection-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

