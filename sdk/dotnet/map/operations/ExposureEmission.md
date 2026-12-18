<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureEmission — operations

Accessor: `client.ExposureEmission` · Source: `src/ChemicalInsightsApi/Api/ExposureEmission.cs` · 9 operations

**Type sources**: the file declaring each type an operation names (`RawError` excluded — see sdk-map.md).

### ExposureBatchSearchEmissionByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureBatchSearchEmissionByCichemId(ExposureBatchSearchEmissionByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Body`
- **Query params (wire ← C#)**: `projection` ← `Projection`
- **Returns**: `IReadOnlyList<EmissionProjectionResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<EmissionProjectionResponse>, ExposureBatchSearchEmissionByCichemIdError>> ExposureBatchSearchEmissionByCichemIdAsResult(ExposureBatchSearchEmissionByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureBatchSearchEmissionByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 413, 415, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureBatchSearchEmissionByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureEmission/ExposureBatchSearchEmissionByCichemIdRequest.cs` |
| `EmissionProjection` | `src/ChemicalInsightsApi/Models/Enums/EmissionProjection.cs` |
| `EmissionCichemIdBatchRequest` | `src/ChemicalInsightsApi/Models/EmissionCichemIdBatchRequest.cs` |
| `EmissionProjectionResponse` | `src/ChemicalInsightsApi/Models/OneOf/EmissionProjectionResponse.cs` |
| `ExposureBatchSearchEmissionByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureBatchSearchEmissionByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureBatchSearchPredictedEmissionByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureBatchSearchPredictedEmissionByCichemId(ExposureBatchSearchPredictedEmissionByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Body`
- **Query params (wire ← C#)**: `projection` ← `Projection`
- **Returns**: `IReadOnlyList<PredictedEmissionProjectionResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<PredictedEmissionProjectionResponse>, ExposureBatchSearchPredictedEmissionByCichemIdError>> ExposureBatchSearchPredictedEmissionByCichemIdAsResult(ExposureBatchSearchPredictedEmissionByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureBatchSearchPredictedEmissionByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 413, 415, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureBatchSearchPredictedEmissionByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureEmission/ExposureBatchSearchPredictedEmissionByCichemIdRequest.cs` |
| `EmissionProjection` | `src/ChemicalInsightsApi/Models/Enums/EmissionProjection.cs` |
| `EmissionCichemIdBatchRequest` | `src/ChemicalInsightsApi/Models/EmissionCichemIdBatchRequest.cs` |
| `PredictedEmissionProjectionResponse` | `src/ChemicalInsightsApi/Models/OneOf/PredictedEmissionProjectionResponse.cs` |
| `ExposureBatchSearchPredictedEmissionByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureBatchSearchPredictedEmissionByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureBatchSearchProductionUseByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureBatchSearchProductionUseByCichemId(ExposureBatchSearchProductionUseByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Body`
- **Query params (wire ← C#)**: `projection` ← `Projection`
- **Returns**: `IReadOnlyList<ProductionUseProjectionResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<ProductionUseProjectionResponse>, ExposureBatchSearchProductionUseByCichemIdError>> ExposureBatchSearchProductionUseByCichemIdAsResult(ExposureBatchSearchProductionUseByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureBatchSearchProductionUseByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 413, 415, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureBatchSearchProductionUseByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureEmission/ExposureBatchSearchProductionUseByCichemIdRequest.cs` |
| `ProductionUseProjection` | `src/ChemicalInsightsApi/Models/Enums/ProductionUseProjection.cs` |
| `EmissionCichemIdBatchRequest` | `src/ChemicalInsightsApi/Models/EmissionCichemIdBatchRequest.cs` |
| `ProductionUseProjectionResponse` | `src/ChemicalInsightsApi/Models/OneOf/ProductionUseProjectionResponse.cs` |
| `ExposureBatchSearchProductionUseByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureBatchSearchProductionUseByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureListEmission

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureListEmission(ExposureListEmissionRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `EmissionListResponse`
- **Result**: `Task<ApiResult<EmissionListResponse, ExposureListEmissionError>> ExposureListEmissionAsResult(ExposureListEmissionRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureListEmissionError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureListEmissionRequest` | `src/ChemicalInsightsApi/Requests/ExposureEmission/ExposureListEmissionRequest.cs` |
| `EmissionListResponse` | `src/ChemicalInsightsApi/Models/EmissionListResponse.cs` |
| `ExposureListEmissionError` | `src/ChemicalInsightsApi/Errors/ExposureListEmissionError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureListPredictedEmission

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureListPredictedEmission(ExposureListPredictedEmissionRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `PredictedEmissionListResponse`
- **Result**: `Task<ApiResult<PredictedEmissionListResponse, ExposureListPredictedEmissionError>> ExposureListPredictedEmissionAsResult(ExposureListPredictedEmissionRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureListPredictedEmissionError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureListPredictedEmissionRequest` | `src/ChemicalInsightsApi/Requests/ExposureEmission/ExposureListPredictedEmissionRequest.cs` |
| `PredictedEmissionListResponse` | `src/ChemicalInsightsApi/Models/PredictedEmissionListResponse.cs` |
| `ExposureListPredictedEmissionError` | `src/ChemicalInsightsApi/Errors/ExposureListPredictedEmissionError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureListProductionUse

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureListProductionUse(ExposureListProductionUseRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `ProductionUseListResponse`
- **Result**: `Task<ApiResult<ProductionUseListResponse, ExposureListProductionUseError>> ExposureListProductionUseAsResult(ExposureListProductionUseRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureListProductionUseError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureListProductionUseRequest` | `src/ChemicalInsightsApi/Requests/ExposureEmission/ExposureListProductionUseRequest.cs` |
| `ProductionUseListResponse` | `src/ChemicalInsightsApi/Models/ProductionUseListResponse.cs` |
| `ExposureListProductionUseError` | `src/ChemicalInsightsApi/Errors/ExposureListProductionUseError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureSearchEmissionByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureSearchEmissionByCichemId(ExposureSearchEmissionByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Query params (wire ← C#)**: `projection` ← `Projection`
- **Returns**: `IReadOnlyList<EmissionProjectionResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<EmissionProjectionResponse>, ExposureSearchEmissionByCichemIdError>> ExposureSearchEmissionByCichemIdAsResult(ExposureSearchEmissionByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureSearchEmissionByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureSearchEmissionByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureEmission/ExposureSearchEmissionByCichemIdRequest.cs` |
| `EmissionProjection` | `src/ChemicalInsightsApi/Models/Enums/EmissionProjection.cs` |
| `EmissionProjectionResponse` | `src/ChemicalInsightsApi/Models/OneOf/EmissionProjectionResponse.cs` |
| `ExposureSearchEmissionByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureSearchEmissionByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureSearchPredictedEmissionByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureSearchPredictedEmissionByCichemId(ExposureSearchPredictedEmissionByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Query params (wire ← C#)**: `projection` ← `Projection`
- **Returns**: `IReadOnlyList<EmissionProjectionResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<EmissionProjectionResponse>, ExposureSearchPredictedEmissionByCichemIdError>> ExposureSearchPredictedEmissionByCichemIdAsResult(ExposureSearchPredictedEmissionByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureSearchPredictedEmissionByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureSearchPredictedEmissionByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureEmission/ExposureSearchPredictedEmissionByCichemIdRequest.cs` |
| `EmissionProjection` | `src/ChemicalInsightsApi/Models/Enums/EmissionProjection.cs` |
| `EmissionProjectionResponse` | `src/ChemicalInsightsApi/Models/OneOf/EmissionProjectionResponse.cs` |
| `ExposureSearchPredictedEmissionByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureSearchPredictedEmissionByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureSearchProductionUseByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureSearchProductionUseByCichemId(ExposureSearchProductionUseByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Query params (wire ← C#)**: `projection` ← `Projection`
- **Returns**: `IReadOnlyList<ProductionUseProjectionResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<ProductionUseProjectionResponse>, ExposureSearchProductionUseByCichemIdError>> ExposureSearchProductionUseByCichemIdAsResult(ExposureSearchProductionUseByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureSearchProductionUseByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureSearchProductionUseByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureEmission/ExposureSearchProductionUseByCichemIdRequest.cs` |
| `ProductionUseProjection` | `src/ChemicalInsightsApi/Models/Enums/ProductionUseProjection.cs` |
| `ProductionUseProjectionResponse` | `src/ChemicalInsightsApi/Models/OneOf/ProductionUseProjectionResponse.cs` |
| `ExposureSearchProductionUseByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureSearchProductionUseByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

