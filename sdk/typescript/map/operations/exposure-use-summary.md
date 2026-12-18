<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureUseSummary — operations

Accessor: `client.exposureUseSummary` · Source: `src/resources/exposure-use-summary.ts` · 1 operation · Request and error types: namespace `ExposureUseSummary`

**Type sources**: every type an operation names, with the file that declares it and the schema value exported beside it. Import every name from `chemical-insights-api`; the `Source` path is where to **read** the shape, never what to import. `ApiError`, the runtime error family and the file vocabulary are excluded — see sdk-map.md.

### exposureSearchUseSummaryByCichemId

- **Signature**: `exposureSearchUseSummaryByCichemId(request: ExposureUseSummary.ExposureSearchUseSummaryByCichemIdRequest, options?: RequestOptions): ApiPromise<UseSummaryResponse[], ExposureUseSummary.ExposureSearchUseSummaryByCichemIdError>`
- **Wire**: `GET /exposure/use/search/by-cichem-id/{cichemId}`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `UseSummaryResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureUseSummary.ExposureSearchUseSummaryByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ExposureUseSummary.ExposureSearchUseSummaryByCichemIdRequest` (1):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |

| Type | Schema value | Source |
| --- | --- | --- |
| `UseSummaryResponse` | `useSummaryResponseSchema` | `src/models/use-summary-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

