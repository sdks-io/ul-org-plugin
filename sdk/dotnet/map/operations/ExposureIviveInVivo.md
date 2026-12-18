<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureIviveInVivo — operations

Accessor: `client.ExposureIviveInVivo` · Source: `src/ChemicalInsightsApi/Api/ExposureIviveInVivo.cs` · 3 operations

**Type sources**: the file declaring each type an operation names (`RawError` excluded — see sdk-map.md).

### ExposureBatchSearchIviveInVivoByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureBatchSearchIviveInVivoByCichemId(ExposureBatchSearchIviveInVivoByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Body`
- **Returns**: `IReadOnlyList<IviveInVivoFullResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<IviveInVivoFullResponse>, ExposureBatchSearchIviveInVivoByCichemIdError>> ExposureBatchSearchIviveInVivoByCichemIdAsResult(ExposureBatchSearchIviveInVivoByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureBatchSearchIviveInVivoByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 413, 415, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureBatchSearchIviveInVivoByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureIviveInVivo/ExposureBatchSearchIviveInVivoByCichemIdRequest.cs` |
| `IviveInVivoBatchRequest` | `src/ChemicalInsightsApi/Models/IviveInVivoBatchRequest.cs` |
| `IviveInVivoFullResponse` | `src/ChemicalInsightsApi/Models/IviveInVivoFullResponse.cs` |
| `ExposureBatchSearchIviveInVivoByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureBatchSearchIviveInVivoByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureListIviveInVivo

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureListIviveInVivo(ExposureListIviveInVivoRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `IviveInVivoListResponse`
- **Result**: `Task<ApiResult<IviveInVivoListResponse, ExposureListIviveInVivoError>> ExposureListIviveInVivoAsResult(ExposureListIviveInVivoRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureListIviveInVivoError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureListIviveInVivoRequest` | `src/ChemicalInsightsApi/Requests/ExposureIviveInVivo/ExposureListIviveInVivoRequest.cs` |
| `IviveInVivoListResponse` | `src/ChemicalInsightsApi/Models/IviveInVivoListResponse.cs` |
| `ExposureListIviveInVivoError` | `src/ChemicalInsightsApi/Errors/ExposureListIviveInVivoError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureSearchIviveInVivoByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureSearchIviveInVivoByCichemId(ExposureSearchIviveInVivoByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Returns**: `IReadOnlyList<IviveInVivoFullResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<IviveInVivoFullResponse>, ExposureSearchIviveInVivoByCichemIdError>> ExposureSearchIviveInVivoByCichemIdAsResult(ExposureSearchIviveInVivoByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureSearchIviveInVivoByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureSearchIviveInVivoByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureIviveInVivo/ExposureSearchIviveInVivoByCichemIdRequest.cs` |
| `IviveInVivoFullResponse` | `src/ChemicalInsightsApi/Models/IviveInVivoFullResponse.cs` |
| `ExposureSearchIviveInVivoByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureSearchIviveInVivoByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

