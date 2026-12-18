<!-- Generated file — do not edit; regenerated with the SDK. -->

# HazardHttr — operations

Accessor: `client.HazardHttr` · Source: `src/ChemicalInsightsApi/Api/HazardHttr.cs` · 6 operations

**Type sources**: the file declaring each type an operation names (`RawError` excluded — see sdk-map.md).

### HazardBatchSearchHttrPodByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardBatchSearchHttrPodByCichemId(HazardBatchSearchHttrPodByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Body`
- **Query params (wire ← C#)**: `projection` ← `Projection`
- **Returns**: `IReadOnlyList<HttrPodProjectionResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<HttrPodProjectionResponse>, HazardBatchSearchHttrPodByCichemIdError>> HazardBatchSearchHttrPodByCichemIdAsResult(HazardBatchSearchHttrPodByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardBatchSearchHttrPodByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 413, 415, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardBatchSearchHttrPodByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/HazardHttr/HazardBatchSearchHttrPodByCichemIdRequest.cs` |
| `HttrPodProjection` | `src/ChemicalInsightsApi/Models/Enums/HttrPodProjection.cs` |
| `HttrPodBatchRequest` | `src/ChemicalInsightsApi/Models/HttrPodBatchRequest.cs` |
| `HttrPodProjectionResponse` | `src/ChemicalInsightsApi/Models/OneOf/HttrPodProjectionResponse.cs` |
| `HazardBatchSearchHttrPodByCichemIdError` | `src/ChemicalInsightsApi/Errors/HazardBatchSearchHttrPodByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardBatchSearchHttrSignatureByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardBatchSearchHttrSignatureByCichemId(HazardBatchSearchHttrSignatureByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Body`
- **Query params (wire ← C#)**: `projection` ← `Projection`
- **Returns**: `IReadOnlyList<HttrSignatureProjectionResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<HttrSignatureProjectionResponse>, HazardBatchSearchHttrSignatureByCichemIdError>> HazardBatchSearchHttrSignatureByCichemIdAsResult(HazardBatchSearchHttrSignatureByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardBatchSearchHttrSignatureByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 413, 415, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardBatchSearchHttrSignatureByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/HazardHttr/HazardBatchSearchHttrSignatureByCichemIdRequest.cs` |
| `HttrSignatureProjection` | `src/ChemicalInsightsApi/Models/Enums/HttrSignatureProjection.cs` |
| `HttrSignatureBatchRequest` | `src/ChemicalInsightsApi/Models/HttrSignatureBatchRequest.cs` |
| `HttrSignatureProjectionResponse` | `src/ChemicalInsightsApi/Models/OneOf/HttrSignatureProjectionResponse.cs` |
| `HazardBatchSearchHttrSignatureByCichemIdError` | `src/ChemicalInsightsApi/Errors/HazardBatchSearchHttrSignatureByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardListHttrPod

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardListHttrPod(HazardListHttrPodRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `HttrPodListResponse`
- **Result**: `Task<ApiResult<HttrPodListResponse, HazardListHttrPodError>> HazardListHttrPodAsResult(HazardListHttrPodRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardListHttrPodError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardListHttrPodRequest` | `src/ChemicalInsightsApi/Requests/HazardHttr/HazardListHttrPodRequest.cs` |
| `HttrPodListResponse` | `src/ChemicalInsightsApi/Models/HttrPodListResponse.cs` |
| `HazardListHttrPodError` | `src/ChemicalInsightsApi/Errors/HazardListHttrPodError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardListHttrSignature

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardListHttrSignature(HazardListHttrSignatureRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `HttrSignatureListResponse`
- **Result**: `Task<ApiResult<HttrSignatureListResponse, HazardListHttrSignatureError>> HazardListHttrSignatureAsResult(HazardListHttrSignatureRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardListHttrSignatureError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardListHttrSignatureRequest` | `src/ChemicalInsightsApi/Requests/HazardHttr/HazardListHttrSignatureRequest.cs` |
| `HttrSignatureListResponse` | `src/ChemicalInsightsApi/Models/HttrSignatureListResponse.cs` |
| `HazardListHttrSignatureError` | `src/ChemicalInsightsApi/Errors/HazardListHttrSignatureError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardSearchHttrPodByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardSearchHttrPodByCichemId(HazardSearchHttrPodByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Query params (wire ← C#)**: `projection` ← `Projection`
- **Returns**: `IReadOnlyList<HttrPodProjectionResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<HttrPodProjectionResponse>, HazardSearchHttrPodByCichemIdError>> HazardSearchHttrPodByCichemIdAsResult(HazardSearchHttrPodByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardSearchHttrPodByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardSearchHttrPodByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/HazardHttr/HazardSearchHttrPodByCichemIdRequest.cs` |
| `HttrPodProjection` | `src/ChemicalInsightsApi/Models/Enums/HttrPodProjection.cs` |
| `HttrPodProjectionResponse` | `src/ChemicalInsightsApi/Models/OneOf/HttrPodProjectionResponse.cs` |
| `HazardSearchHttrPodByCichemIdError` | `src/ChemicalInsightsApi/Errors/HazardSearchHttrPodByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardSearchHttrSignatureByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardSearchHttrSignatureByCichemId(HazardSearchHttrSignatureByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Query params (wire ← C#)**: `projection` ← `Projection`
- **Returns**: `IReadOnlyList<HttrSignatureProjectionResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<HttrSignatureProjectionResponse>, HazardSearchHttrSignatureByCichemIdError>> HazardSearchHttrSignatureByCichemIdAsResult(HazardSearchHttrSignatureByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardSearchHttrSignatureByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardSearchHttrSignatureByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/HazardHttr/HazardSearchHttrSignatureByCichemIdRequest.cs` |
| `HttrSignatureProjection` | `src/ChemicalInsightsApi/Models/Enums/HttrSignatureProjection.cs` |
| `HttrSignatureProjectionResponse` | `src/ChemicalInsightsApi/Models/OneOf/HttrSignatureProjectionResponse.cs` |
| `HazardSearchHttrSignatureByCichemIdError` | `src/ChemicalInsightsApi/Errors/HazardSearchHttrSignatureByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

