<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureCache — operations

Accessor: `client.ExposureCache` · Source: `src/ChemicalInsightsApi/Api/ExposureCache.cs` · 2 operations

**Type sources**: the file declaring each type an operation names (`RawError` excluded — see sdk-map.md).

### GetExposureCacheStatuses

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `GetExposureCacheStatuses(RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Returns**: `IReadOnlyList<CacheStatusResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<CacheStatusResponse>, GetExposureCacheStatusesError>> GetExposureCacheStatusesAsResult(RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<GetExposureCacheStatusesError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `CacheStatusResponse` | `src/ChemicalInsightsApi/Models/CacheStatusResponse.cs` |
| `GetExposureCacheStatusesError` | `src/ChemicalInsightsApi/Errors/GetExposureCacheStatusesError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### GetExposureCardSnapshot

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `GetExposureCardSnapshot(RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Returns**: `IReadOnlyList<ExposureCardResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<ExposureCardResponse>, GetExposureCardSnapshotError>> GetExposureCardSnapshotAsResult(RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<GetExposureCardSnapshotError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureCardResponse` | `src/ChemicalInsightsApi/Models/ExposureCardResponse.cs` |
| `GetExposureCardSnapshotError` | `src/ChemicalInsightsApi/Errors/GetExposureCardSnapshotError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

