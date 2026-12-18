<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureInVitroTk — operations

Accessor: `client.ExposureInVitroTk` · Source: `src/ChemicalInsightsApi/Api/ExposureInVitroTk.cs` · 3 operations

**Type sources**: the file declaring each type an operation names (`RawError` excluded — see sdk-map.md).

### ExposureBatchSearchInVitroTkByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureBatchSearchInVitroTkByCichemId(ExposureBatchSearchInVitroTkByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Body`
- **Returns**: `IReadOnlyList<InVitroTkFullResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<InVitroTkFullResponse>, ExposureBatchSearchInVitroTkByCichemIdError>> ExposureBatchSearchInVitroTkByCichemIdAsResult(ExposureBatchSearchInVitroTkByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureBatchSearchInVitroTkByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 413, 415, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureBatchSearchInVitroTkByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureInVitroTk/ExposureBatchSearchInVitroTkByCichemIdRequest.cs` |
| `InVitroTkBatchRequest` | `src/ChemicalInsightsApi/Models/InVitroTkBatchRequest.cs` |
| `InVitroTkFullResponse` | `src/ChemicalInsightsApi/Models/InVitroTkFullResponse.cs` |
| `ExposureBatchSearchInVitroTkByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureBatchSearchInVitroTkByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureListInVitroTk

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureListInVitroTk(ExposureListInVitroTkRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `InVitroTkListResponse`
- **Result**: `Task<ApiResult<InVitroTkListResponse, ExposureListInVitroTkError>> ExposureListInVitroTkAsResult(ExposureListInVitroTkRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureListInVitroTkError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureListInVitroTkRequest` | `src/ChemicalInsightsApi/Requests/ExposureInVitroTk/ExposureListInVitroTkRequest.cs` |
| `InVitroTkListResponse` | `src/ChemicalInsightsApi/Models/InVitroTkListResponse.cs` |
| `ExposureListInVitroTkError` | `src/ChemicalInsightsApi/Errors/ExposureListInVitroTkError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureSearchInVitroTkByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureSearchInVitroTkByCichemId(ExposureSearchInVitroTkByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Returns**: `IReadOnlyList<InVitroTkFullResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<InVitroTkFullResponse>, ExposureSearchInVitroTkByCichemIdError>> ExposureSearchInVitroTkByCichemIdAsResult(ExposureSearchInVitroTkByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureSearchInVitroTkByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureSearchInVitroTkByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureInVitroTk/ExposureSearchInVitroTkByCichemIdRequest.cs` |
| `InVitroTkFullResponse` | `src/ChemicalInsightsApi/Models/InVitroTkFullResponse.cs` |
| `ExposureSearchInVitroTkByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureSearchInVitroTkByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

