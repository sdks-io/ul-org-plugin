<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureHttk — operations

Accessor: `client.ExposureHttk` · Source: `src/ChemicalInsightsApi/Api/ExposureHttk.cs` · 3 operations

**Type sources**: the file declaring each type an operation names (`RawError` excluded — see sdk-map.md).

### ExposureBatchSearchHttkByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureBatchSearchHttkByCichemId(ExposureBatchSearchHttkByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Body`
- **Returns**: `IReadOnlyList<HttkFullResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<HttkFullResponse>, ExposureBatchSearchHttkByCichemIdError>> ExposureBatchSearchHttkByCichemIdAsResult(ExposureBatchSearchHttkByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureBatchSearchHttkByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 413, 415, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureBatchSearchHttkByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureHttk/ExposureBatchSearchHttkByCichemIdRequest.cs` |
| `HttkBatchRequest` | `src/ChemicalInsightsApi/Models/HttkBatchRequest.cs` |
| `HttkFullResponse` | `src/ChemicalInsightsApi/Models/HttkFullResponse.cs` |
| `ExposureBatchSearchHttkByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureBatchSearchHttkByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureListHttk

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureListHttk(ExposureListHttkRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `HttkListResponse`
- **Result**: `Task<ApiResult<HttkListResponse, ExposureListHttkError>> ExposureListHttkAsResult(ExposureListHttkRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureListHttkError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureListHttkRequest` | `src/ChemicalInsightsApi/Requests/ExposureHttk/ExposureListHttkRequest.cs` |
| `HttkListResponse` | `src/ChemicalInsightsApi/Models/HttkListResponse.cs` |
| `ExposureListHttkError` | `src/ChemicalInsightsApi/Errors/ExposureListHttkError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureSearchHttkByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureSearchHttkByCichemId(ExposureSearchHttkByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Returns**: `IReadOnlyList<HttkFullResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<HttkFullResponse>, ExposureSearchHttkByCichemIdError>> ExposureSearchHttkByCichemIdAsResult(ExposureSearchHttkByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureSearchHttkByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureSearchHttkByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureHttk/ExposureSearchHttkByCichemIdRequest.cs` |
| `HttkFullResponse` | `src/ChemicalInsightsApi/Models/HttkFullResponse.cs` |
| `ExposureSearchHttkByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureSearchHttkByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

