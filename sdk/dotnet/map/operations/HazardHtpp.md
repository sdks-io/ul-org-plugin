<!-- Generated file — do not edit; regenerated with the SDK. -->

# HazardHtpp — operations

Accessor: `client.HazardHtpp` · Source: `src/ChemicalInsightsApi/Api/HazardHtpp.cs` · 9 operations

**Type sources**: the file declaring each type an operation names (`RawError` excluded — see sdk-map.md).

### HazardBatchSearchHtppCategoryByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardBatchSearchHtppCategoryByCichemId(HazardBatchSearchHtppCategoryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Body`
- **Returns**: `IReadOnlyList<HtppCategoryResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<HtppCategoryResponse>, HazardBatchSearchHtppCategoryByCichemIdError>> HazardBatchSearchHtppCategoryByCichemIdAsResult(HazardBatchSearchHtppCategoryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardBatchSearchHtppCategoryByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 413, 415, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardBatchSearchHtppCategoryByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/HazardHtpp/HazardBatchSearchHtppCategoryByCichemIdRequest.cs` |
| `HtppCategoryBatchRequest` | `src/ChemicalInsightsApi/Models/HtppCategoryBatchRequest.cs` |
| `HtppCategoryResponse` | `src/ChemicalInsightsApi/Models/HtppCategoryResponse.cs` |
| `HazardBatchSearchHtppCategoryByCichemIdError` | `src/ChemicalInsightsApi/Errors/HazardBatchSearchHtppCategoryByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardBatchSearchHtppFeatureByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardBatchSearchHtppFeatureByCichemId(HazardBatchSearchHtppFeatureByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Body`
- **Query params (wire ← C#)**: `projection` ← `Projection`
- **Returns**: `IReadOnlyList<HtppFeatureProjectionResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<HtppFeatureProjectionResponse>, HazardBatchSearchHtppFeatureByCichemIdError>> HazardBatchSearchHtppFeatureByCichemIdAsResult(HazardBatchSearchHtppFeatureByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardBatchSearchHtppFeatureByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 413, 415, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardBatchSearchHtppFeatureByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/HazardHtpp/HazardBatchSearchHtppFeatureByCichemIdRequest.cs` |
| `HtppFeatureProjection` | `src/ChemicalInsightsApi/Models/Enums/HtppFeatureProjection.cs` |
| `HtppFeatureBatchRequest` | `src/ChemicalInsightsApi/Models/HtppFeatureBatchRequest.cs` |
| `HtppFeatureProjectionResponse` | `src/ChemicalInsightsApi/Models/OneOf/HtppFeatureProjectionResponse.cs` |
| `HazardBatchSearchHtppFeatureByCichemIdError` | `src/ChemicalInsightsApi/Errors/HazardBatchSearchHtppFeatureByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardBatchSearchHtppPodByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardBatchSearchHtppPodByCichemId(HazardBatchSearchHtppPodByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Body`
- **Query params (wire ← C#)**: `projection` ← `Projection`
- **Returns**: `IReadOnlyList<HtppPodProjectionResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<HtppPodProjectionResponse>, HazardBatchSearchHtppPodByCichemIdError>> HazardBatchSearchHtppPodByCichemIdAsResult(HazardBatchSearchHtppPodByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardBatchSearchHtppPodByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 413, 415, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardBatchSearchHtppPodByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/HazardHtpp/HazardBatchSearchHtppPodByCichemIdRequest.cs` |
| `HtppPodProjection` | `src/ChemicalInsightsApi/Models/Enums/HtppPodProjection.cs` |
| `HtppPodBatchRequest` | `src/ChemicalInsightsApi/Models/HtppPodBatchRequest.cs` |
| `HtppPodProjectionResponse` | `src/ChemicalInsightsApi/Models/OneOf/HtppPodProjectionResponse.cs` |
| `HazardBatchSearchHtppPodByCichemIdError` | `src/ChemicalInsightsApi/Errors/HazardBatchSearchHtppPodByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardListHtppCategory

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardListHtppCategory(HazardListHtppCategoryRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `HtppCategoryListResponse`
- **Result**: `Task<ApiResult<HtppCategoryListResponse, HazardListHtppCategoryError>> HazardListHtppCategoryAsResult(HazardListHtppCategoryRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardListHtppCategoryError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardListHtppCategoryRequest` | `src/ChemicalInsightsApi/Requests/HazardHtpp/HazardListHtppCategoryRequest.cs` |
| `HtppCategoryListResponse` | `src/ChemicalInsightsApi/Models/HtppCategoryListResponse.cs` |
| `HazardListHtppCategoryError` | `src/ChemicalInsightsApi/Errors/HazardListHtppCategoryError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardListHtppFeature

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardListHtppFeature(HazardListHtppFeatureRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `HtppFeatureListResponse`
- **Result**: `Task<ApiResult<HtppFeatureListResponse, HazardListHtppFeatureError>> HazardListHtppFeatureAsResult(HazardListHtppFeatureRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardListHtppFeatureError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardListHtppFeatureRequest` | `src/ChemicalInsightsApi/Requests/HazardHtpp/HazardListHtppFeatureRequest.cs` |
| `HtppFeatureListResponse` | `src/ChemicalInsightsApi/Models/HtppFeatureListResponse.cs` |
| `HazardListHtppFeatureError` | `src/ChemicalInsightsApi/Errors/HazardListHtppFeatureError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardListHtppPod

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardListHtppPod(HazardListHtppPodRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `HtppPodListResponse`
- **Result**: `Task<ApiResult<HtppPodListResponse, HazardListHtppPodError>> HazardListHtppPodAsResult(HazardListHtppPodRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardListHtppPodError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardListHtppPodRequest` | `src/ChemicalInsightsApi/Requests/HazardHtpp/HazardListHtppPodRequest.cs` |
| `HtppPodListResponse` | `src/ChemicalInsightsApi/Models/HtppPodListResponse.cs` |
| `HazardListHtppPodError` | `src/ChemicalInsightsApi/Errors/HazardListHtppPodError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardSearchHtppCategoryByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardSearchHtppCategoryByCichemId(HazardSearchHtppCategoryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Returns**: `IReadOnlyList<HtppCategoryResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<HtppCategoryResponse>, HazardSearchHtppCategoryByCichemIdError>> HazardSearchHtppCategoryByCichemIdAsResult(HazardSearchHtppCategoryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardSearchHtppCategoryByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardSearchHtppCategoryByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/HazardHtpp/HazardSearchHtppCategoryByCichemIdRequest.cs` |
| `HtppCategoryResponse` | `src/ChemicalInsightsApi/Models/HtppCategoryResponse.cs` |
| `HazardSearchHtppCategoryByCichemIdError` | `src/ChemicalInsightsApi/Errors/HazardSearchHtppCategoryByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardSearchHtppFeatureByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardSearchHtppFeatureByCichemId(HazardSearchHtppFeatureByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Query params (wire ← C#)**: `projection` ← `Projection`
- **Returns**: `IReadOnlyList<HtppFeatureProjectionResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<HtppFeatureProjectionResponse>, HazardSearchHtppFeatureByCichemIdError>> HazardSearchHtppFeatureByCichemIdAsResult(HazardSearchHtppFeatureByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardSearchHtppFeatureByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardSearchHtppFeatureByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/HazardHtpp/HazardSearchHtppFeatureByCichemIdRequest.cs` |
| `HtppFeatureProjection` | `src/ChemicalInsightsApi/Models/Enums/HtppFeatureProjection.cs` |
| `HtppFeatureProjectionResponse` | `src/ChemicalInsightsApi/Models/OneOf/HtppFeatureProjectionResponse.cs` |
| `HazardSearchHtppFeatureByCichemIdError` | `src/ChemicalInsightsApi/Errors/HazardSearchHtppFeatureByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardSearchHtppPodByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardSearchHtppPodByCichemId(HazardSearchHtppPodByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Query params (wire ← C#)**: `projection` ← `Projection`
- **Returns**: `IReadOnlyList<HtppPodProjectionResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<HtppPodProjectionResponse>, HazardSearchHtppPodByCichemIdError>> HazardSearchHtppPodByCichemIdAsResult(HazardSearchHtppPodByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardSearchHtppPodByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardSearchHtppPodByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/HazardHtpp/HazardSearchHtppPodByCichemIdRequest.cs` |
| `HtppPodProjection` | `src/ChemicalInsightsApi/Models/Enums/HtppPodProjection.cs` |
| `HtppPodProjectionResponse` | `src/ChemicalInsightsApi/Models/OneOf/HtppPodProjectionResponse.cs` |
| `HazardSearchHtppPodByCichemIdError` | `src/ChemicalInsightsApi/Errors/HazardSearchHtppPodByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

