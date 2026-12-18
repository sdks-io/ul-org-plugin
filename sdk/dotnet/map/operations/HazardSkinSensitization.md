<!-- Generated file — do not edit; regenerated with the SDK. -->

# HazardSkinSensitization — operations

Accessor: `client.HazardSkinSensitization` · Source: `src/ChemicalInsightsApi/Api/HazardSkinSensitization.cs` · 4 operations

**Type sources**: the file declaring each type an operation names (`RawError` excluded — see sdk-map.md).

### HazardBatchSearchSkinSensitizationByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardBatchSearchSkinSensitizationByCichemId(HazardBatchSearchSkinSensitizationByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Body`
- **Returns**: `SkinSensitizationSummarySearchResponse`
- **Result**: `Task<ApiResult<SkinSensitizationSummarySearchResponse, HazardBatchSearchSkinSensitizationByCichemIdError>> HazardBatchSearchSkinSensitizationByCichemIdAsResult(HazardBatchSearchSkinSensitizationByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardBatchSearchSkinSensitizationByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 413, 415, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardBatchSearchSkinSensitizationByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/HazardSkinSensitization/HazardBatchSearchSkinSensitizationByCichemIdRequest.cs` |
| `SkinSensitizationByCichemIdBatchRequest` | `src/ChemicalInsightsApi/Models/SkinSensitizationByCichemIdBatchRequest.cs` |
| `SkinSensitizationSummarySearchResponse` | `src/ChemicalInsightsApi/Models/SkinSensitizationSummarySearchResponse.cs` |
| `HazardBatchSearchSkinSensitizationByCichemIdError` | `src/ChemicalInsightsApi/Errors/HazardBatchSearchSkinSensitizationByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardListSkinSensitization

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardListSkinSensitization(HazardListSkinSensitizationRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `SkinSensitizationListResponse`
- **Result**: `Task<ApiResult<SkinSensitizationListResponse, HazardListSkinSensitizationError>> HazardListSkinSensitizationAsResult(HazardListSkinSensitizationRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardListSkinSensitizationError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardListSkinSensitizationRequest` | `src/ChemicalInsightsApi/Requests/HazardSkinSensitization/HazardListSkinSensitizationRequest.cs` |
| `SkinSensitizationListResponse` | `src/ChemicalInsightsApi/Models/SkinSensitizationListResponse.cs` |
| `HazardListSkinSensitizationError` | `src/ChemicalInsightsApi/Errors/HazardListSkinSensitizationError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardSearchSkinSensitization

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardSearchSkinSensitization(HazardSearchSkinSensitizationRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Query params (wire ← C#)**: `cichemId` ← `CichemId`
- **Returns**: `SkinSensitizationSummarySearchResponse`
- **Result**: `Task<ApiResult<SkinSensitizationSummarySearchResponse, HazardSearchSkinSensitizationError>> HazardSearchSkinSensitizationAsResult(HazardSearchSkinSensitizationRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardSearchSkinSensitizationError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardSearchSkinSensitizationRequest` | `src/ChemicalInsightsApi/Requests/HazardSkinSensitization/HazardSearchSkinSensitizationRequest.cs` |
| `SkinSensitizationSummarySearchResponse` | `src/ChemicalInsightsApi/Models/SkinSensitizationSummarySearchResponse.cs` |
| `HazardSearchSkinSensitizationError` | `src/ChemicalInsightsApi/Errors/HazardSearchSkinSensitizationError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardSearchSkinSensitizationByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardSearchSkinSensitizationByCichemId(HazardSearchSkinSensitizationByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Returns**: `SkinSensitizationSummarySearchResponse`
- **Result**: `Task<ApiResult<SkinSensitizationSummarySearchResponse, HazardSearchSkinSensitizationByCichemIdError>> HazardSearchSkinSensitizationByCichemIdAsResult(HazardSearchSkinSensitizationByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardSearchSkinSensitizationByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardSearchSkinSensitizationByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/HazardSkinSensitization/HazardSearchSkinSensitizationByCichemIdRequest.cs` |
| `SkinSensitizationSummarySearchResponse` | `src/ChemicalInsightsApi/Models/SkinSensitizationSummarySearchResponse.cs` |
| `HazardSearchSkinSensitizationByCichemIdError` | `src/ChemicalInsightsApi/Errors/HazardSearchSkinSensitizationByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

