<!-- Generated file — do not edit; regenerated with the SDK. -->

# HazardOpera — operations

Accessor: `client.HazardOpera` · Source: `src/ChemicalInsightsApi/Api/HazardOpera.cs` · 6 operations

**Type sources**: the file declaring each type an operation names (`RawError` excluded — see sdk-map.md).

### HazardBatchSearchOperaCatmosEndpointByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardBatchSearchOperaCatmosEndpointByCichemId(HazardBatchSearchOperaCatmosEndpointByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Body`
- **Query params (wire ← C#)**: `projection` ← `Projection`
- **Returns**: `IReadOnlyList<OperaCatmosEndpointProjectionResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<OperaCatmosEndpointProjectionResponse>, HazardBatchSearchOperaCatmosEndpointByCichemIdError>> HazardBatchSearchOperaCatmosEndpointByCichemIdAsResult(HazardBatchSearchOperaCatmosEndpointByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardBatchSearchOperaCatmosEndpointByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 413, 415, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardBatchSearchOperaCatmosEndpointByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/HazardOpera/HazardBatchSearchOperaCatmosEndpointByCichemIdRequest.cs` |
| `OperaCatmosEndpointProjection` | `src/ChemicalInsightsApi/Models/Enums/OperaCatmosEndpointProjection.cs` |
| `OperaCatmosEndpointBatchRequest` | `src/ChemicalInsightsApi/Models/OperaCatmosEndpointBatchRequest.cs` |
| `OperaCatmosEndpointProjectionResponse` | `src/ChemicalInsightsApi/Models/OneOf/OperaCatmosEndpointProjectionResponse.cs` |
| `HazardBatchSearchOperaCatmosEndpointByCichemIdError` | `src/ChemicalInsightsApi/Errors/HazardBatchSearchOperaCatmosEndpointByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardBatchSearchOperaCerappComparaEndpointByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardBatchSearchOperaCerappComparaEndpointByCichemId(HazardBatchSearchOperaCerappComparaEndpointByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Body`
- **Query params (wire ← C#)**: `projection` ← `Projection`
- **Returns**: `IReadOnlyList<OperaCerappComparaEndpointProjectionResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<OperaCerappComparaEndpointProjectionResponse>, HazardBatchSearchOperaCerappComparaEndpointByCichemIdError>> HazardBatchSearchOperaCerappComparaEndpointByCichemIdAsResult(HazardBatchSearchOperaCerappComparaEndpointByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardBatchSearchOperaCerappComparaEndpointByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 413, 415, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardBatchSearchOperaCerappComparaEndpointByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/HazardOpera/HazardBatchSearchOperaCerappComparaEndpointByCichemIdRequest.cs` |
| `OperaCerappComparaEndpointProjection` | `src/ChemicalInsightsApi/Models/Enums/OperaCerappComparaEndpointProjection.cs` |
| `OperaCerappComparaEndpointBatchRequest` | `src/ChemicalInsightsApi/Models/OperaCerappComparaEndpointBatchRequest.cs` |
| `OperaCerappComparaEndpointProjectionResponse` | `src/ChemicalInsightsApi/Models/OneOf/OperaCerappComparaEndpointProjectionResponse.cs` |
| `HazardBatchSearchOperaCerappComparaEndpointByCichemIdError` | `src/ChemicalInsightsApi/Errors/HazardBatchSearchOperaCerappComparaEndpointByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardListOperaCatmosEndpoint

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardListOperaCatmosEndpoint(HazardListOperaCatmosEndpointRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `OperaCatmosEndpointListResponse`
- **Result**: `Task<ApiResult<OperaCatmosEndpointListResponse, HazardListOperaCatmosEndpointError>> HazardListOperaCatmosEndpointAsResult(HazardListOperaCatmosEndpointRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardListOperaCatmosEndpointError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardListOperaCatmosEndpointRequest` | `src/ChemicalInsightsApi/Requests/HazardOpera/HazardListOperaCatmosEndpointRequest.cs` |
| `OperaCatmosEndpointListResponse` | `src/ChemicalInsightsApi/Models/OperaCatmosEndpointListResponse.cs` |
| `HazardListOperaCatmosEndpointError` | `src/ChemicalInsightsApi/Errors/HazardListOperaCatmosEndpointError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardListOperaCerappComparaEndpoint

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardListOperaCerappComparaEndpoint(HazardListOperaCerappComparaEndpointRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `OperaCerappComparaEndpointListResponse`
- **Result**: `Task<ApiResult<OperaCerappComparaEndpointListResponse, HazardListOperaCerappComparaEndpointError>> HazardListOperaCerappComparaEndpointAsResult(HazardListOperaCerappComparaEndpointRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardListOperaCerappComparaEndpointError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardListOperaCerappComparaEndpointRequest` | `src/ChemicalInsightsApi/Requests/HazardOpera/HazardListOperaCerappComparaEndpointRequest.cs` |
| `OperaCerappComparaEndpointListResponse` | `src/ChemicalInsightsApi/Models/OperaCerappComparaEndpointListResponse.cs` |
| `HazardListOperaCerappComparaEndpointError` | `src/ChemicalInsightsApi/Errors/HazardListOperaCerappComparaEndpointError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardSearchOperaCatmosEndpointByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardSearchOperaCatmosEndpointByCichemId(HazardSearchOperaCatmosEndpointByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Query params (wire ← C#)**: `projection` ← `Projection`
- **Returns**: `IReadOnlyList<OperaCatmosEndpointProjectionResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<OperaCatmosEndpointProjectionResponse>, HazardSearchOperaCatmosEndpointByCichemIdError>> HazardSearchOperaCatmosEndpointByCichemIdAsResult(HazardSearchOperaCatmosEndpointByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardSearchOperaCatmosEndpointByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardSearchOperaCatmosEndpointByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/HazardOpera/HazardSearchOperaCatmosEndpointByCichemIdRequest.cs` |
| `OperaCatmosEndpointProjection` | `src/ChemicalInsightsApi/Models/Enums/OperaCatmosEndpointProjection.cs` |
| `OperaCatmosEndpointProjectionResponse` | `src/ChemicalInsightsApi/Models/OneOf/OperaCatmosEndpointProjectionResponse.cs` |
| `HazardSearchOperaCatmosEndpointByCichemIdError` | `src/ChemicalInsightsApi/Errors/HazardSearchOperaCatmosEndpointByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardSearchOperaCerappComparaEndpointByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardSearchOperaCerappComparaEndpointByCichemId(HazardSearchOperaCerappComparaEndpointByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Query params (wire ← C#)**: `projection` ← `Projection`
- **Returns**: `IReadOnlyList<OperaCerappComparaEndpointProjectionResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<OperaCerappComparaEndpointProjectionResponse>, HazardSearchOperaCerappComparaEndpointByCichemIdError>> HazardSearchOperaCerappComparaEndpointByCichemIdAsResult(HazardSearchOperaCerappComparaEndpointByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardSearchOperaCerappComparaEndpointByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardSearchOperaCerappComparaEndpointByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/HazardOpera/HazardSearchOperaCerappComparaEndpointByCichemIdRequest.cs` |
| `OperaCerappComparaEndpointProjection` | `src/ChemicalInsightsApi/Models/Enums/OperaCerappComparaEndpointProjection.cs` |
| `OperaCerappComparaEndpointProjectionResponse` | `src/ChemicalInsightsApi/Models/OneOf/OperaCerappComparaEndpointProjectionResponse.cs` |
| `HazardSearchOperaCerappComparaEndpointByCichemIdError` | `src/ChemicalInsightsApi/Errors/HazardSearchOperaCerappComparaEndpointByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

