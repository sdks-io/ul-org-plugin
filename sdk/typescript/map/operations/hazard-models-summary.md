<!-- Generated file — do not edit; regenerated with the SDK. -->

# HazardModelsSummary — operations

Accessor: `client.hazardModelsSummary` · Source: `src/resources/hazard-models-summary.ts` · 1 operation · Request and error types: namespace `HazardModelsSummary`

**Type sources**: every type an operation names, with the file that declares it and the schema value exported beside it. Import every name from `chemical-insights-api`; the `Source` path is where to **read** the shape, never what to import. `ApiError`, the runtime error family and the file vocabulary are excluded — see sdk-map.md.

### hazardSearchModelsExecSummaryByCichemId

- **Signature**: `hazardSearchModelsExecSummaryByCichemId(request: HazardModelsSummary.HazardSearchModelsExecSummaryByCichemIdRequest, options?: RequestOptions): ApiPromise<ModelsExecSummaryResponse[], HazardModelsSummary.HazardSearchModelsExecSummaryByCichemIdError>`
- **Wire**: `GET /hazard/models/exec-summary/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `ModelsExecSummaryResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `HazardModelsSummary.HazardSearchModelsExecSummaryByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `HazardModelsSummary.HazardSearchModelsExecSummaryByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `ModelsExecSummaryResponse` | `modelsExecSummaryResponseSchema` | `src/models/models-exec-summary-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

