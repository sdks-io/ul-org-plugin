<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureIvive — operations

Accessor: `client.ExposureIvive` · Source: `src/ChemicalInsightsApi/Api/ExposureIvive.cs` · 6 operations

**Type sources**: the file declaring each type an operation names (`RawError` excluded — see sdk-map.md).

### ExposureBatchSearchIviveByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureBatchSearchIviveByCichemId(ExposureBatchSearchIviveByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Body`
- **Returns**: `IReadOnlyList<IviveFullResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<IviveFullResponse>, ExposureBatchSearchIviveByCichemIdError>> ExposureBatchSearchIviveByCichemIdAsResult(ExposureBatchSearchIviveByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureBatchSearchIviveByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 413, 415, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureBatchSearchIviveByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureIvive/ExposureBatchSearchIviveByCichemIdRequest.cs` |
| `IviveBatchRequest` | `src/ChemicalInsightsApi/Models/IviveBatchRequest.cs` |
| `IviveFullResponse` | `src/ChemicalInsightsApi/Models/IviveFullResponse.cs` |
| `ExposureBatchSearchIviveByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureBatchSearchIviveByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureBatchSearchIviveChemicalByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureBatchSearchIviveChemicalByCichemId(ExposureBatchSearchIviveChemicalByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Body`
- **Query params (wire ← C#)**: `projection` ← `Projection`
- **Returns**: `IReadOnlyList<IviveChemicalProjectionResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<IviveChemicalProjectionResponse>, ExposureBatchSearchIviveChemicalByCichemIdError>> ExposureBatchSearchIviveChemicalByCichemIdAsResult(ExposureBatchSearchIviveChemicalByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureBatchSearchIviveChemicalByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 413, 415, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureBatchSearchIviveChemicalByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureIvive/ExposureBatchSearchIviveChemicalByCichemIdRequest.cs` |
| `IviveChemicalProjection` | `src/ChemicalInsightsApi/Models/Enums/IviveChemicalProjection.cs` |
| `IviveChemicalBatchRequest` | `src/ChemicalInsightsApi/Models/IviveChemicalBatchRequest.cs` |
| `IviveChemicalProjectionResponse` | `src/ChemicalInsightsApi/Models/OneOf/IviveChemicalProjectionResponse.cs` |
| `ExposureBatchSearchIviveChemicalByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureBatchSearchIviveChemicalByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureListIvive

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureListIvive(ExposureListIviveRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `IviveListResponse`
- **Result**: `Task<ApiResult<IviveListResponse, ExposureListIviveError>> ExposureListIviveAsResult(ExposureListIviveRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureListIviveError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureListIviveRequest` | `src/ChemicalInsightsApi/Requests/ExposureIvive/ExposureListIviveRequest.cs` |
| `IviveListResponse` | `src/ChemicalInsightsApi/Models/IviveListResponse.cs` |
| `ExposureListIviveError` | `src/ChemicalInsightsApi/Errors/ExposureListIviveError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureListIviveChemical

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureListIviveChemical(ExposureListIviveChemicalRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `IviveChemicalListResponse`
- **Result**: `Task<ApiResult<IviveChemicalListResponse, ExposureListIviveChemicalError>> ExposureListIviveChemicalAsResult(ExposureListIviveChemicalRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureListIviveChemicalError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureListIviveChemicalRequest` | `src/ChemicalInsightsApi/Requests/ExposureIvive/ExposureListIviveChemicalRequest.cs` |
| `IviveChemicalListResponse` | `src/ChemicalInsightsApi/Models/IviveChemicalListResponse.cs` |
| `ExposureListIviveChemicalError` | `src/ChemicalInsightsApi/Errors/ExposureListIviveChemicalError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureSearchIviveByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureSearchIviveByCichemId(ExposureSearchIviveByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Returns**: `IReadOnlyList<IviveFullResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<IviveFullResponse>, ExposureSearchIviveByCichemIdError>> ExposureSearchIviveByCichemIdAsResult(ExposureSearchIviveByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureSearchIviveByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureSearchIviveByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureIvive/ExposureSearchIviveByCichemIdRequest.cs` |
| `IviveFullResponse` | `src/ChemicalInsightsApi/Models/IviveFullResponse.cs` |
| `ExposureSearchIviveByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureSearchIviveByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureSearchIviveChemicalByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureSearchIviveChemicalByCichemId(ExposureSearchIviveChemicalByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Query params (wire ← C#)**: `projection` ← `Projection`
- **Returns**: `IReadOnlyList<IviveChemicalProjectionResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<IviveChemicalProjectionResponse>, ExposureSearchIviveChemicalByCichemIdError>> ExposureSearchIviveChemicalByCichemIdAsResult(ExposureSearchIviveChemicalByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureSearchIviveChemicalByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureSearchIviveChemicalByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureIvive/ExposureSearchIviveChemicalByCichemIdRequest.cs` |
| `IviveChemicalProjection` | `src/ChemicalInsightsApi/Models/Enums/IviveChemicalProjection.cs` |
| `IviveChemicalProjectionResponse` | `src/ChemicalInsightsApi/Models/OneOf/IviveChemicalProjectionResponse.cs` |
| `ExposureSearchIviveChemicalByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureSearchIviveChemicalByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

