<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureIntake — operations

Accessor: `client.ExposureIntake` · Source: `src/ChemicalInsightsApi/Api/ExposureIntake.cs` · 11 operations

**Type sources**: the file declaring each type an operation names (`RawError` excluded — see sdk-map.md).

### ExposureBatchSearchIntakeInferenceByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureBatchSearchIntakeInferenceByCichemId(ExposureBatchSearchIntakeInferenceByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Body`
- **Returns**: `IReadOnlyList<IntakeInferenceFullResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<IntakeInferenceFullResponse>, ExposureBatchSearchIntakeInferenceByCichemIdError>> ExposureBatchSearchIntakeInferenceByCichemIdAsResult(ExposureBatchSearchIntakeInferenceByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureBatchSearchIntakeInferenceByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 413, 415, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureBatchSearchIntakeInferenceByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureIntake/ExposureBatchSearchIntakeInferenceByCichemIdRequest.cs` |
| `IntakeInferenceBatchRequest` | `src/ChemicalInsightsApi/Models/IntakeInferenceBatchRequest.cs` |
| `IntakeInferenceFullResponse` | `src/ChemicalInsightsApi/Models/IntakeInferenceFullResponse.cs` |
| `ExposureBatchSearchIntakeInferenceByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureBatchSearchIntakeInferenceByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureBatchSearchIntakePathwayByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureBatchSearchIntakePathwayByCichemId(ExposureBatchSearchIntakePathwayByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Body`
- **Returns**: `IntakePathwayFullSearchResponse`
- **Result**: `Task<ApiResult<IntakePathwayFullSearchResponse, ExposureBatchSearchIntakePathwayByCichemIdError>> ExposureBatchSearchIntakePathwayByCichemIdAsResult(ExposureBatchSearchIntakePathwayByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureBatchSearchIntakePathwayByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 413, 415, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureBatchSearchIntakePathwayByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureIntake/ExposureBatchSearchIntakePathwayByCichemIdRequest.cs` |
| `IntakePathwayBatchRequest` | `src/ChemicalInsightsApi/Models/IntakePathwayBatchRequest.cs` |
| `IntakePathwayFullSearchResponse` | `src/ChemicalInsightsApi/Models/IntakePathwayFullSearchResponse.cs` |
| `ExposureBatchSearchIntakePathwayByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureBatchSearchIntakePathwayByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureBatchSearchIntakePredictionByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureBatchSearchIntakePredictionByCichemId(ExposureBatchSearchIntakePredictionByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Body`
- **Query params (wire ← C#)**: `projection` ← `Projection`
- **Returns**: `IReadOnlyList<IntakePredictionLookupProjectionResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<IntakePredictionLookupProjectionResponse>, ExposureBatchSearchIntakePredictionByCichemIdError>> ExposureBatchSearchIntakePredictionByCichemIdAsResult(ExposureBatchSearchIntakePredictionByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureBatchSearchIntakePredictionByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 413, 415, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureBatchSearchIntakePredictionByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureIntake/ExposureBatchSearchIntakePredictionByCichemIdRequest.cs` |
| `IntakePredictionLookupProjection` | `src/ChemicalInsightsApi/Models/Enums/IntakePredictionLookupProjection.cs` |
| `IntakePredictionBatchRequest` | `src/ChemicalInsightsApi/Models/IntakePredictionBatchRequest.cs` |
| `IntakePredictionLookupProjectionResponse` | `src/ChemicalInsightsApi/Models/OneOf/IntakePredictionLookupProjectionResponse.cs` |
| `ExposureBatchSearchIntakePredictionByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureBatchSearchIntakePredictionByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureListIntakeInference

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureListIntakeInference(ExposureListIntakeInferenceRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `IntakeInferenceListResponse`
- **Result**: `Task<ApiResult<IntakeInferenceListResponse, ExposureListIntakeInferenceError>> ExposureListIntakeInferenceAsResult(ExposureListIntakeInferenceRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureListIntakeInferenceError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureListIntakeInferenceRequest` | `src/ChemicalInsightsApi/Requests/ExposureIntake/ExposureListIntakeInferenceRequest.cs` |
| `IntakeInferenceListResponse` | `src/ChemicalInsightsApi/Models/IntakeInferenceListResponse.cs` |
| `ExposureListIntakeInferenceError` | `src/ChemicalInsightsApi/Errors/ExposureListIntakeInferenceError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureListIntakePathway

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureListIntakePathway(ExposureListIntakePathwayRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `IntakePathwayListResponse`
- **Result**: `Task<ApiResult<IntakePathwayListResponse, ExposureListIntakePathwayError>> ExposureListIntakePathwayAsResult(ExposureListIntakePathwayRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureListIntakePathwayError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureListIntakePathwayRequest` | `src/ChemicalInsightsApi/Requests/ExposureIntake/ExposureListIntakePathwayRequest.cs` |
| `IntakePathwayListResponse` | `src/ChemicalInsightsApi/Models/IntakePathwayListResponse.cs` |
| `ExposureListIntakePathwayError` | `src/ChemicalInsightsApi/Errors/ExposureListIntakePathwayError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureListIntakePrediction

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureListIntakePrediction(ExposureListIntakePredictionRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `projection` ← `Projection`, `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `ExposureIntakePredictionsResponse`
- **Result**: `Task<ApiResult<ExposureIntakePredictionsResponse, ExposureListIntakePredictionError>> ExposureListIntakePredictionAsResult(ExposureListIntakePredictionRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureListIntakePredictionError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureListIntakePredictionRequest` | `src/ChemicalInsightsApi/Requests/ExposureIntake/ExposureListIntakePredictionRequest.cs` |
| `IntakePredictionListProjection` | `src/ChemicalInsightsApi/Models/Enums/IntakePredictionListProjection.cs` |
| `ExposureIntakePredictionsResponse` | `src/ChemicalInsightsApi/Models/AnyOf/ExposureIntakePredictionsResponse.cs` |
| `ExposureListIntakePredictionError` | `src/ChemicalInsightsApi/Errors/ExposureListIntakePredictionError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureListIntakeSummary

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureListIntakeSummary(ExposureListIntakeSummaryRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `IntakeSummaryListResponse`
- **Result**: `Task<ApiResult<IntakeSummaryListResponse, ExposureListIntakeSummaryError>> ExposureListIntakeSummaryAsResult(ExposureListIntakeSummaryRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureListIntakeSummaryError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureListIntakeSummaryRequest` | `src/ChemicalInsightsApi/Requests/ExposureIntake/ExposureListIntakeSummaryRequest.cs` |
| `IntakeSummaryListResponse` | `src/ChemicalInsightsApi/Models/IntakeSummaryListResponse.cs` |
| `ExposureListIntakeSummaryError` | `src/ChemicalInsightsApi/Errors/ExposureListIntakeSummaryError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureSearchIntakeInferenceByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureSearchIntakeInferenceByCichemId(ExposureSearchIntakeInferenceByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Returns**: `IReadOnlyList<IntakeInferenceFullResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<IntakeInferenceFullResponse>, ExposureSearchIntakeInferenceByCichemIdError>> ExposureSearchIntakeInferenceByCichemIdAsResult(ExposureSearchIntakeInferenceByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureSearchIntakeInferenceByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureSearchIntakeInferenceByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureIntake/ExposureSearchIntakeInferenceByCichemIdRequest.cs` |
| `IntakeInferenceFullResponse` | `src/ChemicalInsightsApi/Models/IntakeInferenceFullResponse.cs` |
| `ExposureSearchIntakeInferenceByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureSearchIntakeInferenceByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureSearchIntakePathwayByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureSearchIntakePathwayByCichemId(ExposureSearchIntakePathwayByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Returns**: `IntakePathwayFullSearchResponse`
- **Result**: `Task<ApiResult<IntakePathwayFullSearchResponse, ExposureSearchIntakePathwayByCichemIdError>> ExposureSearchIntakePathwayByCichemIdAsResult(ExposureSearchIntakePathwayByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureSearchIntakePathwayByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureSearchIntakePathwayByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureIntake/ExposureSearchIntakePathwayByCichemIdRequest.cs` |
| `IntakePathwayFullSearchResponse` | `src/ChemicalInsightsApi/Models/IntakePathwayFullSearchResponse.cs` |
| `ExposureSearchIntakePathwayByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureSearchIntakePathwayByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureSearchIntakePredictionByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureSearchIntakePredictionByCichemId(ExposureSearchIntakePredictionByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Query params (wire ← C#)**: `projection` ← `Projection`
- **Returns**: `IReadOnlyList<IntakePredictionLookupProjectionResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<IntakePredictionLookupProjectionResponse>, ExposureSearchIntakePredictionByCichemIdError>> ExposureSearchIntakePredictionByCichemIdAsResult(ExposureSearchIntakePredictionByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureSearchIntakePredictionByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureSearchIntakePredictionByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureIntake/ExposureSearchIntakePredictionByCichemIdRequest.cs` |
| `IntakePredictionLookupProjection` | `src/ChemicalInsightsApi/Models/Enums/IntakePredictionLookupProjection.cs` |
| `IntakePredictionLookupProjectionResponse` | `src/ChemicalInsightsApi/Models/OneOf/IntakePredictionLookupProjectionResponse.cs` |
| `ExposureSearchIntakePredictionByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureSearchIntakePredictionByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureSearchIntakeSummaryByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureSearchIntakeSummaryByCichemId(ExposureSearchIntakeSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Returns**: `IReadOnlyList<IntakeSummaryResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<IntakeSummaryResponse>, ExposureSearchIntakeSummaryByCichemIdError>> ExposureSearchIntakeSummaryByCichemIdAsResult(ExposureSearchIntakeSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureSearchIntakeSummaryByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureSearchIntakeSummaryByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureIntake/ExposureSearchIntakeSummaryByCichemIdRequest.cs` |
| `IntakeSummaryResponse` | `src/ChemicalInsightsApi/Models/IntakeSummaryResponse.cs` |
| `ExposureSearchIntakeSummaryByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureSearchIntakeSummaryByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

