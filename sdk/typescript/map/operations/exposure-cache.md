<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureCache — operations

Accessor: `client.exposureCache` · Source: `src/resources/exposure-cache.ts` · 2 operations · Request and error types: namespace `ExposureCache`

**Type sources**: every type an operation names, with the file that declares it and the schema value exported beside it. Import every name from `chemical-insights-api`; the `Source` path is where to **read** the shape, never what to import. `ApiError`, the runtime error family and the file vocabulary are excluded — see sdk-map.md.

### getExposureCacheStatuses

- **Signature**: `getExposureCacheStatuses(options?: RequestOptions): ApiPromise<CacheStatusResponse[], ExposureCache.GetExposureCacheStatusesError>`
- **Wire**: `GET /exposure/caches`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `CacheStatusResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureCache.GetExposureCacheStatusesError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

| Type | Schema value | Source |
| --- | --- | --- |
| `CacheStatusResponse` | `cacheStatusResponseSchema` | `src/models/cache-status-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

### getExposureCardSnapshot

- **Signature**: `getExposureCardSnapshot(options?: RequestOptions): ApiPromise<ExposureCardResponse[], ExposureCache.GetExposureCardSnapshotError>`
- **Wire**: `GET /exposure`
- **Auth**: any of `apiKeyHeader`, `apiKeyQuery` — the first one configured is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `ExposureCardResponse[]` — a bare `application/json` array; the success type *is* the array, not a wrapper model
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ExposureCache.GetExposureCardSnapshotError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

| Type | Schema value | Source |
| --- | --- | --- |
| `ExposureCardResponse` | `exposureCardResponseSchema` | `src/models/exposure-card-response.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |

