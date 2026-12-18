<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureFunctionalUse — operations

Accessor: `client.ExposureFunctionalUse` · Source: `src/ChemicalInsightsApi/Api/ExposureFunctionalUse.cs` · 6 operations

**Type sources**: the file declaring each type an operation names (`RawError` excluded — see sdk-map.md).

### ExposureBatchSearchCollectedFunctionalUseByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureBatchSearchCollectedFunctionalUseByCichemId(ExposureBatchSearchCollectedFunctionalUseByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Body`
- **Returns**: `FunctionalUseFullSearchResponse`
- **Result**: `Task<ApiResult<FunctionalUseFullSearchResponse, ExposureBatchSearchCollectedFunctionalUseByCichemIdError>> ExposureBatchSearchCollectedFunctionalUseByCichemIdAsResult(ExposureBatchSearchCollectedFunctionalUseByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureBatchSearchCollectedFunctionalUseByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 413, 415, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureBatchSearchCollectedFunctionalUseByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureFunctionalUse/ExposureBatchSearchCollectedFunctionalUseByCichemIdRequest.cs` |
| `FunctionalUseBatchRequest` | `src/ChemicalInsightsApi/Models/FunctionalUseBatchRequest.cs` |
| `FunctionalUseFullSearchResponse` | `src/ChemicalInsightsApi/Models/FunctionalUseFullSearchResponse.cs` |
| `ExposureBatchSearchCollectedFunctionalUseByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureBatchSearchCollectedFunctionalUseByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureBatchSearchPredictedFunctionalUseByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureBatchSearchPredictedFunctionalUseByCichemId(ExposureBatchSearchPredictedFunctionalUseByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Body`
- **Returns**: `PredictedFunctionalUseFullSearchResponse`
- **Result**: `Task<ApiResult<PredictedFunctionalUseFullSearchResponse, ExposureBatchSearchPredictedFunctionalUseByCichemIdError>> ExposureBatchSearchPredictedFunctionalUseByCichemIdAsResult(ExposureBatchSearchPredictedFunctionalUseByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureBatchSearchPredictedFunctionalUseByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 413, 415, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureBatchSearchPredictedFunctionalUseByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureFunctionalUse/ExposureBatchSearchPredictedFunctionalUseByCichemIdRequest.cs` |
| `PredictedFunctionalUseBatchRequest` | `src/ChemicalInsightsApi/Models/PredictedFunctionalUseBatchRequest.cs` |
| `PredictedFunctionalUseFullSearchResponse` | `src/ChemicalInsightsApi/Models/PredictedFunctionalUseFullSearchResponse.cs` |
| `ExposureBatchSearchPredictedFunctionalUseByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureBatchSearchPredictedFunctionalUseByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureListCollectedFunctionalUse

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureListCollectedFunctionalUse(ExposureListCollectedFunctionalUseRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `FunctionalUseListResponse`
- **Result**: `Task<ApiResult<FunctionalUseListResponse, ExposureListCollectedFunctionalUseError>> ExposureListCollectedFunctionalUseAsResult(ExposureListCollectedFunctionalUseRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureListCollectedFunctionalUseError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureListCollectedFunctionalUseRequest` | `src/ChemicalInsightsApi/Requests/ExposureFunctionalUse/ExposureListCollectedFunctionalUseRequest.cs` |
| `FunctionalUseListResponse` | `src/ChemicalInsightsApi/Models/FunctionalUseListResponse.cs` |
| `ExposureListCollectedFunctionalUseError` | `src/ChemicalInsightsApi/Errors/ExposureListCollectedFunctionalUseError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureListPredictedFunctionalUse

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureListPredictedFunctionalUse(ExposureListPredictedFunctionalUseRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `PredictedFunctionalUseListResponse`
- **Result**: `Task<ApiResult<PredictedFunctionalUseListResponse, ExposureListPredictedFunctionalUseError>> ExposureListPredictedFunctionalUseAsResult(ExposureListPredictedFunctionalUseRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureListPredictedFunctionalUseError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureListPredictedFunctionalUseRequest` | `src/ChemicalInsightsApi/Requests/ExposureFunctionalUse/ExposureListPredictedFunctionalUseRequest.cs` |
| `PredictedFunctionalUseListResponse` | `src/ChemicalInsightsApi/Models/PredictedFunctionalUseListResponse.cs` |
| `ExposureListPredictedFunctionalUseError` | `src/ChemicalInsightsApi/Errors/ExposureListPredictedFunctionalUseError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureSearchCollectedFunctionalUseByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureSearchCollectedFunctionalUseByCichemId(ExposureSearchCollectedFunctionalUseByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Returns**: `FunctionalUseResponse`
- **Result**: `Task<ApiResult<FunctionalUseResponse, ExposureSearchCollectedFunctionalUseByCichemIdError>> ExposureSearchCollectedFunctionalUseByCichemIdAsResult(ExposureSearchCollectedFunctionalUseByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureSearchCollectedFunctionalUseByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureSearchCollectedFunctionalUseByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureFunctionalUse/ExposureSearchCollectedFunctionalUseByCichemIdRequest.cs` |
| `FunctionalUseResponse` | `src/ChemicalInsightsApi/Models/FunctionalUseResponse.cs` |
| `ExposureSearchCollectedFunctionalUseByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureSearchCollectedFunctionalUseByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureSearchPredictedFunctionalUseByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureSearchPredictedFunctionalUseByCichemId(ExposureSearchPredictedFunctionalUseByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Returns**: `PredictedFunctionalUseResponse`
- **Result**: `Task<ApiResult<PredictedFunctionalUseResponse, ExposureSearchPredictedFunctionalUseByCichemIdError>> ExposureSearchPredictedFunctionalUseByCichemIdAsResult(ExposureSearchPredictedFunctionalUseByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureSearchPredictedFunctionalUseByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureSearchPredictedFunctionalUseByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureFunctionalUse/ExposureSearchPredictedFunctionalUseByCichemIdRequest.cs` |
| `PredictedFunctionalUseResponse` | `src/ChemicalInsightsApi/Models/PredictedFunctionalUseResponse.cs` |
| `ExposureSearchPredictedFunctionalUseByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureSearchPredictedFunctionalUseByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

