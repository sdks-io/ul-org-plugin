<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureTkSummary — operations

Accessor: `client.exposureTkSummary` · Source: `src/resources/exposure-tk-summary.ts` · 2 operations · Request and error types: namespace `ExposureTkSummary`

**Type sources**: every type an operation names, with the file that declares it and the schema value exported beside it. Import every name from `chemical-insights-api`; the `Source` path is where to **read** the shape, never what to import. `ApiError`, the runtime error family and the file vocabulary are excluded — see sdk-map.md.

### exposureListTkExecSummary

- **Signature**: `exposureListTkExecSummary(options?: RequestOptions): ApiPromise<HttkMetricsResponse[], ExposureTkSummary.ExposureListTkExecSummaryError>`
- **Wire**: `GET /exposure/ivive/tk/exec-summary`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `HttkMetricsResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureTkSummary.ExposureListTkExecSummaryError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

| Type | Schema value | Source |
| --- | --- | --- |
| `HttkMetricsResponse` | `httkMetricsResponseSchema` | `src/models/httk-metrics-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### exposureSearchTkExecSummaryByCichemId

- **Signature**: `exposureSearchTkExecSummaryByCichemId(request: ExposureTkSummary.ExposureSearchTkExecSummaryByCichemIdRequest, options?: RequestOptions): ApiPromise<TkExecSummaryResponse[], ExposureTkSummary.ExposureSearchTkExecSummaryByCichemIdError>`
- **Wire**: `GET /exposure/ivive/tk/exec-summary/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `TkExecSummaryResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureTkSummary.ExposureSearchTkExecSummaryByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureTkSummary.ExposureSearchTkExecSummaryByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `TkExecSummaryResponse` | `tkExecSummaryResponseSchema` | `src/models/tk-exec-summary-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

