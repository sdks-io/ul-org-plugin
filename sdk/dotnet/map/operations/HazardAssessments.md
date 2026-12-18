<!-- Generated file — do not edit; regenerated with the SDK. -->

# HazardAssessments — operations

Accessor: `client.HazardAssessments` · Source: `src/ChemicalInsightsApi/Api/HazardAssessments.cs` · 6 operations

**Type sources**: the file declaring each type an operation names (`RawError` excluded — see sdk-map.md).

### HazardBatchSearchAssessmentByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardBatchSearchAssessmentByCichemId(HazardBatchSearchAssessmentByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Body`
- **Query params (wire ← C#)**: `projection` ← `Projection`
- **Returns**: `AssessmentProjectionResponse`
- **Result**: `Task<ApiResult<AssessmentProjectionResponse, HazardBatchSearchAssessmentByCichemIdError>> HazardBatchSearchAssessmentByCichemIdAsResult(HazardBatchSearchAssessmentByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardBatchSearchAssessmentByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 413, 415, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardBatchSearchAssessmentByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/HazardAssessments/HazardBatchSearchAssessmentByCichemIdRequest.cs` |
| `AssessmentProjection` | `src/ChemicalInsightsApi/Models/Enums/AssessmentProjection.cs` |
| `AssessmentBatchByCichemIdRequest` | `src/ChemicalInsightsApi/Models/AssessmentBatchByCichemIdRequest.cs` |
| `AssessmentProjectionResponse` | `src/ChemicalInsightsApi/Models/OneOf/AssessmentProjectionResponse.cs` |
| `HazardBatchSearchAssessmentByCichemIdError` | `src/ChemicalInsightsApi/Errors/HazardBatchSearchAssessmentByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardBatchSearchCarcinogenicClassificationByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardBatchSearchCarcinogenicClassificationByCichemId(HazardBatchSearchCarcinogenicClassificationByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Body`
- **Returns**: `CarcinogenicClassificationSearchResponse`
- **Result**: `Task<ApiResult<CarcinogenicClassificationSearchResponse, HazardBatchSearchCarcinogenicClassificationByCichemIdError>> HazardBatchSearchCarcinogenicClassificationByCichemIdAsResult(HazardBatchSearchCarcinogenicClassificationByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardBatchSearchCarcinogenicClassificationByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 413, 415, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardBatchSearchCarcinogenicClassificationByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/HazardAssessments/HazardBatchSearchCarcinogenicClassificationByCichemIdRequest.cs` |
| `CarcinogenicClassificationBatchByCichemIdRequest` | `src/ChemicalInsightsApi/Models/CarcinogenicClassificationBatchByCichemIdRequest.cs` |
| `CarcinogenicClassificationSearchResponse` | `src/ChemicalInsightsApi/Models/CarcinogenicClassificationSearchResponse.cs` |
| `HazardBatchSearchCarcinogenicClassificationByCichemIdError` | `src/ChemicalInsightsApi/Errors/HazardBatchSearchCarcinogenicClassificationByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardListAssessment

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardListAssessment(HazardListAssessmentRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `AssessmentListResponse`
- **Result**: `Task<ApiResult<AssessmentListResponse, HazardListAssessmentError>> HazardListAssessmentAsResult(HazardListAssessmentRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardListAssessmentError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardListAssessmentRequest` | `src/ChemicalInsightsApi/Requests/HazardAssessments/HazardListAssessmentRequest.cs` |
| `AssessmentListResponse` | `src/ChemicalInsightsApi/Models/AssessmentListResponse.cs` |
| `HazardListAssessmentError` | `src/ChemicalInsightsApi/Errors/HazardListAssessmentError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardListCarcinogenicClassification

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardListCarcinogenicClassification(HazardListCarcinogenicClassificationRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `CarcinogenicClassificationListResponse`
- **Result**: `Task<ApiResult<CarcinogenicClassificationListResponse, HazardListCarcinogenicClassificationError>> HazardListCarcinogenicClassificationAsResult(HazardListCarcinogenicClassificationRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardListCarcinogenicClassificationError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardListCarcinogenicClassificationRequest` | `src/ChemicalInsightsApi/Requests/HazardAssessments/HazardListCarcinogenicClassificationRequest.cs` |
| `CarcinogenicClassificationListResponse` | `src/ChemicalInsightsApi/Models/CarcinogenicClassificationListResponse.cs` |
| `HazardListCarcinogenicClassificationError` | `src/ChemicalInsightsApi/Errors/HazardListCarcinogenicClassificationError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardSearchAssessmentByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardSearchAssessmentByCichemId(HazardSearchAssessmentByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Query params (wire ← C#)**: `projection` ← `Projection`
- **Returns**: `AssessmentProjectionResponse`
- **Result**: `Task<ApiResult<AssessmentProjectionResponse, HazardSearchAssessmentByCichemIdError>> HazardSearchAssessmentByCichemIdAsResult(HazardSearchAssessmentByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardSearchAssessmentByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardSearchAssessmentByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/HazardAssessments/HazardSearchAssessmentByCichemIdRequest.cs` |
| `AssessmentProjection` | `src/ChemicalInsightsApi/Models/Enums/AssessmentProjection.cs` |
| `AssessmentProjectionResponse` | `src/ChemicalInsightsApi/Models/OneOf/AssessmentProjectionResponse.cs` |
| `HazardSearchAssessmentByCichemIdError` | `src/ChemicalInsightsApi/Errors/HazardSearchAssessmentByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardSearchCarcinogenicClassificationByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardSearchCarcinogenicClassificationByCichemId(HazardSearchCarcinogenicClassificationByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Returns**: `CarcinogenicClassificationSearchResponse`
- **Result**: `Task<ApiResult<CarcinogenicClassificationSearchResponse, HazardSearchCarcinogenicClassificationByCichemIdError>> HazardSearchCarcinogenicClassificationByCichemIdAsResult(HazardSearchCarcinogenicClassificationByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardSearchCarcinogenicClassificationByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardSearchCarcinogenicClassificationByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/HazardAssessments/HazardSearchCarcinogenicClassificationByCichemIdRequest.cs` |
| `CarcinogenicClassificationSearchResponse` | `src/ChemicalInsightsApi/Models/CarcinogenicClassificationSearchResponse.cs` |
| `HazardSearchCarcinogenicClassificationByCichemIdError` | `src/ChemicalInsightsApi/Errors/HazardSearchCarcinogenicClassificationByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

