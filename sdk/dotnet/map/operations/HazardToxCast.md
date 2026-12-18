<!-- Generated file — do not edit; regenerated with the SDK. -->

# HazardToxCast — operations

Accessor: `client.HazardToxCast` · Source: `src/ChemicalInsightsApi/Api/HazardToxCast.cs` · 6 operations

**Type sources**: the file declaring each type an operation names (`RawError` excluded — see sdk-map.md).

### HazardBatchSearchToxcastArPathwayModelByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardBatchSearchToxcastArPathwayModelByCichemId(HazardBatchSearchToxcastArPathwayModelByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Body`
- **Query params (wire ← C#)**: `projection` ← `Projection`
- **Returns**: `IReadOnlyList<ToxcastArPathwayModelProjectionResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<ToxcastArPathwayModelProjectionResponse>, HazardBatchSearchToxcastArPathwayModelByCichemIdError>> HazardBatchSearchToxcastArPathwayModelByCichemIdAsResult(HazardBatchSearchToxcastArPathwayModelByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardBatchSearchToxcastArPathwayModelByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 413, 415, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardBatchSearchToxcastArPathwayModelByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/HazardToxCast/HazardBatchSearchToxcastArPathwayModelByCichemIdRequest.cs` |
| `ToxcastArPathwayModelProjection` | `src/ChemicalInsightsApi/Models/Enums/ToxcastArPathwayModelProjection.cs` |
| `ToxcastArPathwayModelBatchRequest` | `src/ChemicalInsightsApi/Models/ToxcastArPathwayModelBatchRequest.cs` |
| `ToxcastArPathwayModelProjectionResponse` | `src/ChemicalInsightsApi/Models/OneOf/ToxcastArPathwayModelProjectionResponse.cs` |
| `HazardBatchSearchToxcastArPathwayModelByCichemIdError` | `src/ChemicalInsightsApi/Errors/HazardBatchSearchToxcastArPathwayModelByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardBatchSearchToxcastErPathwayModelByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardBatchSearchToxcastErPathwayModelByCichemId(HazardBatchSearchToxcastErPathwayModelByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Body`
- **Query params (wire ← C#)**: `projection` ← `Projection`
- **Returns**: `IReadOnlyList<ToxcastErPathwayModelProjectionResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<ToxcastErPathwayModelProjectionResponse>, HazardBatchSearchToxcastErPathwayModelByCichemIdError>> HazardBatchSearchToxcastErPathwayModelByCichemIdAsResult(HazardBatchSearchToxcastErPathwayModelByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardBatchSearchToxcastErPathwayModelByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 413, 415, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardBatchSearchToxcastErPathwayModelByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/HazardToxCast/HazardBatchSearchToxcastErPathwayModelByCichemIdRequest.cs` |
| `ToxcastErPathwayModelProjection` | `src/ChemicalInsightsApi/Models/Enums/ToxcastErPathwayModelProjection.cs` |
| `ToxcastErPathwayModelBatchRequest` | `src/ChemicalInsightsApi/Models/ToxcastErPathwayModelBatchRequest.cs` |
| `ToxcastErPathwayModelProjectionResponse` | `src/ChemicalInsightsApi/Models/OneOf/ToxcastErPathwayModelProjectionResponse.cs` |
| `HazardBatchSearchToxcastErPathwayModelByCichemIdError` | `src/ChemicalInsightsApi/Errors/HazardBatchSearchToxcastErPathwayModelByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardListToxcastArPathwayModel

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardListToxcastArPathwayModel(HazardListToxcastArPathwayModelRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `ToxcastArPathwayModelListResponse`
- **Result**: `Task<ApiResult<ToxcastArPathwayModelListResponse, HazardListToxcastArPathwayModelError>> HazardListToxcastArPathwayModelAsResult(HazardListToxcastArPathwayModelRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardListToxcastArPathwayModelError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardListToxcastArPathwayModelRequest` | `src/ChemicalInsightsApi/Requests/HazardToxCast/HazardListToxcastArPathwayModelRequest.cs` |
| `ToxcastArPathwayModelListResponse` | `src/ChemicalInsightsApi/Models/ToxcastArPathwayModelListResponse.cs` |
| `HazardListToxcastArPathwayModelError` | `src/ChemicalInsightsApi/Errors/HazardListToxcastArPathwayModelError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardListToxcastErPathwayModel

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardListToxcastErPathwayModel(HazardListToxcastErPathwayModelRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `ToxcastErPathwayModelListResponse`
- **Result**: `Task<ApiResult<ToxcastErPathwayModelListResponse, HazardListToxcastErPathwayModelError>> HazardListToxcastErPathwayModelAsResult(HazardListToxcastErPathwayModelRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardListToxcastErPathwayModelError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardListToxcastErPathwayModelRequest` | `src/ChemicalInsightsApi/Requests/HazardToxCast/HazardListToxcastErPathwayModelRequest.cs` |
| `ToxcastErPathwayModelListResponse` | `src/ChemicalInsightsApi/Models/ToxcastErPathwayModelListResponse.cs` |
| `HazardListToxcastErPathwayModelError` | `src/ChemicalInsightsApi/Errors/HazardListToxcastErPathwayModelError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardSearchToxcastArPathwayModelByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardSearchToxcastArPathwayModelByCichemId(HazardSearchToxcastArPathwayModelByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Query params (wire ← C#)**: `projection` ← `Projection`
- **Returns**: `IReadOnlyList<ToxcastArPathwayModelProjectionResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<ToxcastArPathwayModelProjectionResponse>, HazardSearchToxcastArPathwayModelByCichemIdError>> HazardSearchToxcastArPathwayModelByCichemIdAsResult(HazardSearchToxcastArPathwayModelByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardSearchToxcastArPathwayModelByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardSearchToxcastArPathwayModelByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/HazardToxCast/HazardSearchToxcastArPathwayModelByCichemIdRequest.cs` |
| `ToxcastArPathwayModelProjection` | `src/ChemicalInsightsApi/Models/Enums/ToxcastArPathwayModelProjection.cs` |
| `ToxcastArPathwayModelProjectionResponse` | `src/ChemicalInsightsApi/Models/OneOf/ToxcastArPathwayModelProjectionResponse.cs` |
| `HazardSearchToxcastArPathwayModelByCichemIdError` | `src/ChemicalInsightsApi/Errors/HazardSearchToxcastArPathwayModelByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardSearchToxcastErPathwayModelByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardSearchToxcastErPathwayModelByCichemId(HazardSearchToxcastErPathwayModelByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Query params (wire ← C#)**: `projection` ← `Projection`
- **Returns**: `IReadOnlyList<ToxcastErPathwayModelProjectionResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<ToxcastErPathwayModelProjectionResponse>, HazardSearchToxcastErPathwayModelByCichemIdError>> HazardSearchToxcastErPathwayModelByCichemIdAsResult(HazardSearchToxcastErPathwayModelByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardSearchToxcastErPathwayModelByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardSearchToxcastErPathwayModelByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/HazardToxCast/HazardSearchToxcastErPathwayModelByCichemIdRequest.cs` |
| `ToxcastErPathwayModelProjection` | `src/ChemicalInsightsApi/Models/Enums/ToxcastErPathwayModelProjection.cs` |
| `ToxcastErPathwayModelProjectionResponse` | `src/ChemicalInsightsApi/Models/OneOf/ToxcastErPathwayModelProjectionResponse.cs` |
| `HazardSearchToxcastErPathwayModelByCichemIdError` | `src/ChemicalInsightsApi/Errors/HazardSearchToxcastErPathwayModelByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

