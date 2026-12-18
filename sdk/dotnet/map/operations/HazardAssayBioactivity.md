<!-- Generated file — do not edit; regenerated with the SDK. -->

# HazardAssayBioactivity — operations

Accessor: `client.HazardAssayBioactivity` · Source: `src/ChemicalInsightsApi/Api/HazardAssayBioactivity.cs` · 11 operations

**Type sources**: the file declaring each type an operation names (`RawError` excluded — see sdk-map.md).

### HazardListBioactivity

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardListBioactivity(HazardListBioactivityRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `BioactivityListResponse`
- **Result**: `Task<ApiResult<BioactivityListResponse, HazardListBioactivityError>> HazardListBioactivityAsResult(HazardListBioactivityRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardListBioactivityError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardListBioactivityRequest` | `src/ChemicalInsightsApi/Requests/HazardAssayBioactivity/HazardListBioactivityRequest.cs` |
| `BioactivityListResponse` | `src/ChemicalInsightsApi/Models/BioactivityListResponse.cs` |
| `HazardListBioactivityError` | `src/ChemicalInsightsApi/Errors/HazardListBioactivityError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardListBioactivityAssayList

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardListBioactivityAssayList(HazardListBioactivityAssayListRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `BioactivityAssayListListResponse`
- **Result**: `Task<ApiResult<BioactivityAssayListListResponse, HazardListBioactivityAssayListError>> HazardListBioactivityAssayListAsResult(HazardListBioactivityAssayListRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardListBioactivityAssayListError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardListBioactivityAssayListRequest` | `src/ChemicalInsightsApi/Requests/HazardAssayBioactivity/HazardListBioactivityAssayListRequest.cs` |
| `BioactivityAssayListListResponse` | `src/ChemicalInsightsApi/Models/BioactivityAssayListListResponse.cs` |
| `HazardListBioactivityAssayListError` | `src/ChemicalInsightsApi/Errors/HazardListBioactivityAssayListError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardListBioactivitySummary

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardListBioactivitySummary(HazardListBioactivitySummaryRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `BioactivitySummaryListResponse`
- **Result**: `Task<ApiResult<BioactivitySummaryListResponse, HazardListBioactivitySummaryError>> HazardListBioactivitySummaryAsResult(HazardListBioactivitySummaryRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardListBioactivitySummaryError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardListBioactivitySummaryRequest` | `src/ChemicalInsightsApi/Requests/HazardAssayBioactivity/HazardListBioactivitySummaryRequest.cs` |
| `BioactivitySummaryListResponse` | `src/ChemicalInsightsApi/Models/BioactivitySummaryListResponse.cs` |
| `HazardListBioactivitySummaryError` | `src/ChemicalInsightsApi/Errors/HazardListBioactivitySummaryError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardListBioactivitySummaryAssayList

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardListBioactivitySummaryAssayList(HazardListBioactivitySummaryAssayListRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `BioactivitySummaryAssayListListResponse`
- **Result**: `Task<ApiResult<BioactivitySummaryAssayListListResponse, HazardListBioactivitySummaryAssayListError>> HazardListBioactivitySummaryAssayListAsResult(HazardListBioactivitySummaryAssayListRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardListBioactivitySummaryAssayListError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardListBioactivitySummaryAssayListRequest` | `src/ChemicalInsightsApi/Requests/HazardAssayBioactivity/HazardListBioactivitySummaryAssayListRequest.cs` |
| `BioactivitySummaryAssayListListResponse` | `src/ChemicalInsightsApi/Models/BioactivitySummaryAssayListListResponse.cs` |
| `HazardListBioactivitySummaryAssayListError` | `src/ChemicalInsightsApi/Errors/HazardListBioactivitySummaryAssayListError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardListMinimumBioactivity

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardListMinimumBioactivity(HazardListMinimumBioactivityRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `MinimumBioactivityListResponse`
- **Result**: `Task<ApiResult<MinimumBioactivityListResponse, HazardListMinimumBioactivityError>> HazardListMinimumBioactivityAsResult(HazardListMinimumBioactivityRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardListMinimumBioactivityError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardListMinimumBioactivityRequest` | `src/ChemicalInsightsApi/Requests/HazardAssayBioactivity/HazardListMinimumBioactivityRequest.cs` |
| `MinimumBioactivityListResponse` | `src/ChemicalInsightsApi/Models/MinimumBioactivityListResponse.cs` |
| `HazardListMinimumBioactivityError` | `src/ChemicalInsightsApi/Errors/HazardListMinimumBioactivityError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardSearchBioactivityAssayListByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardSearchBioactivityAssayListByCichemId(HazardSearchBioactivityAssayListByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Query params (wire ← C#)**: `projection` ← `Projection`
- **Returns**: `BioactivityAssayListProjectionResponse`
- **Result**: `Task<ApiResult<BioactivityAssayListProjectionResponse, HazardSearchBioactivityAssayListByCichemIdError>> HazardSearchBioactivityAssayListByCichemIdAsResult(HazardSearchBioactivityAssayListByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardSearchBioactivityAssayListByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardSearchBioactivityAssayListByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/HazardAssayBioactivity/HazardSearchBioactivityAssayListByCichemIdRequest.cs` |
| `BioactivityAssayListProjection` | `src/ChemicalInsightsApi/Models/Enums/BioactivityAssayListProjection.cs` |
| `BioactivityAssayListProjectionResponse` | `src/ChemicalInsightsApi/Models/OneOf/BioactivityAssayListProjectionResponse.cs` |
| `HazardSearchBioactivityAssayListByCichemIdError` | `src/ChemicalInsightsApi/Errors/HazardSearchBioactivityAssayListByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardSearchBioactivityByAeid

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardSearchBioactivityByAeid(HazardSearchBioactivityByAeidRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Aeid`
- **Returns**: `BioactivitySearchResponse`
- **Result**: `Task<ApiResult<BioactivitySearchResponse, HazardSearchBioactivityByAeidError>> HazardSearchBioactivityByAeidAsResult(HazardSearchBioactivityByAeidRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardSearchBioactivityByAeidError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardSearchBioactivityByAeidRequest` | `src/ChemicalInsightsApi/Requests/HazardAssayBioactivity/HazardSearchBioactivityByAeidRequest.cs` |
| `BioactivitySearchResponse` | `src/ChemicalInsightsApi/Models/BioactivitySearchResponse.cs` |
| `HazardSearchBioactivityByAeidError` | `src/ChemicalInsightsApi/Errors/HazardSearchBioactivityByAeidError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardSearchBioactivityByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardSearchBioactivityByCichemId(HazardSearchBioactivityByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Query params (wire ← C#)**: `projection` ← `Projection`
- **Returns**: `BioactivityProjectionResponse`
- **Result**: `Task<ApiResult<BioactivityProjectionResponse, HazardSearchBioactivityByCichemIdError>> HazardSearchBioactivityByCichemIdAsResult(HazardSearchBioactivityByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardSearchBioactivityByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardSearchBioactivityByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/HazardAssayBioactivity/HazardSearchBioactivityByCichemIdRequest.cs` |
| `BioactivityProjection` | `src/ChemicalInsightsApi/Models/Enums/BioactivityProjection.cs` |
| `BioactivityProjectionResponse` | `src/ChemicalInsightsApi/Models/OneOf/BioactivityProjectionResponse.cs` |
| `HazardSearchBioactivityByCichemIdError` | `src/ChemicalInsightsApi/Errors/HazardSearchBioactivityByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardSearchBioactivitySummaryAssayListByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardSearchBioactivitySummaryAssayListByCichemId(HazardSearchBioactivitySummaryAssayListByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Query params (wire ← C#)**: `projection` ← `Projection`
- **Returns**: `BioactivitySummaryAssayListProjectionResponse`
- **Result**: `Task<ApiResult<BioactivitySummaryAssayListProjectionResponse, HazardSearchBioactivitySummaryAssayListByCichemIdError>> HazardSearchBioactivitySummaryAssayListByCichemIdAsResult(HazardSearchBioactivitySummaryAssayListByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardSearchBioactivitySummaryAssayListByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardSearchBioactivitySummaryAssayListByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/HazardAssayBioactivity/HazardSearchBioactivitySummaryAssayListByCichemIdRequest.cs` |
| `BioactivitySummaryAssayListProjection` | `src/ChemicalInsightsApi/Models/Enums/BioactivitySummaryAssayListProjection.cs` |
| `BioactivitySummaryAssayListProjectionResponse` | `src/ChemicalInsightsApi/Models/OneOf/BioactivitySummaryAssayListProjectionResponse.cs` |
| `HazardSearchBioactivitySummaryAssayListByCichemIdError` | `src/ChemicalInsightsApi/Errors/HazardSearchBioactivitySummaryAssayListByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardSearchBioactivitySummaryByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardSearchBioactivitySummaryByCichemId(HazardSearchBioactivitySummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Query params (wire ← C#)**: `projection` ← `Projection`
- **Returns**: `BioactivitySummaryProjectionResponse`
- **Result**: `Task<ApiResult<BioactivitySummaryProjectionResponse, HazardSearchBioactivitySummaryByCichemIdError>> HazardSearchBioactivitySummaryByCichemIdAsResult(HazardSearchBioactivitySummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardSearchBioactivitySummaryByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardSearchBioactivitySummaryByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/HazardAssayBioactivity/HazardSearchBioactivitySummaryByCichemIdRequest.cs` |
| `BioactivitySummaryProjection` | `src/ChemicalInsightsApi/Models/Enums/BioactivitySummaryProjection.cs` |
| `BioactivitySummaryProjectionResponse` | `src/ChemicalInsightsApi/Models/OneOf/BioactivitySummaryProjectionResponse.cs` |
| `HazardSearchBioactivitySummaryByCichemIdError` | `src/ChemicalInsightsApi/Errors/HazardSearchBioactivitySummaryByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardSearchMinimumBioactivityByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardSearchMinimumBioactivityByCichemId(HazardSearchMinimumBioactivityByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Returns**: `MinimumBioactivitySearchResponse`
- **Result**: `Task<ApiResult<MinimumBioactivitySearchResponse, HazardSearchMinimumBioactivityByCichemIdError>> HazardSearchMinimumBioactivityByCichemIdAsResult(HazardSearchMinimumBioactivityByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardSearchMinimumBioactivityByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardSearchMinimumBioactivityByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/HazardAssayBioactivity/HazardSearchMinimumBioactivityByCichemIdRequest.cs` |
| `MinimumBioactivitySearchResponse` | `src/ChemicalInsightsApi/Models/MinimumBioactivitySearchResponse.cs` |
| `HazardSearchMinimumBioactivityByCichemIdError` | `src/ChemicalInsightsApi/Errors/HazardSearchMinimumBioactivityByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

