<!-- Generated file — do not edit; regenerated with the SDK. -->

# HazardAssaySc — operations

Accessor: `client.HazardAssaySc` · Source: `src/ChemicalInsightsApi/Api/HazardAssaySc.cs` · 12 operations

**Type sources**: the file declaring each type an operation names (`RawError` excluded — see sdk-map.md).

### HazardListScAllData

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardListScAllData(HazardListScAllDataRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `ScAllDataListResponse`
- **Result**: `Task<ApiResult<ScAllDataListResponse, HazardListScAllDataError>> HazardListScAllDataAsResult(HazardListScAllDataRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardListScAllDataError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardListScAllDataRequest` | `src/ChemicalInsightsApi/Requests/HazardAssaySc/HazardListScAllDataRequest.cs` |
| `ScAllDataListResponse` | `src/ChemicalInsightsApi/Models/ScAllDataListResponse.cs` |
| `HazardListScAllDataError` | `src/ChemicalInsightsApi/Errors/HazardListScAllDataError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardListScRepresentativeSample

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardListScRepresentativeSample(HazardListScRepresentativeSampleRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `ScRepresentativeSampleListResponse`
- **Result**: `Task<ApiResult<ScRepresentativeSampleListResponse, HazardListScRepresentativeSampleError>> HazardListScRepresentativeSampleAsResult(HazardListScRepresentativeSampleRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardListScRepresentativeSampleError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardListScRepresentativeSampleRequest` | `src/ChemicalInsightsApi/Requests/HazardAssaySc/HazardListScRepresentativeSampleRequest.cs` |
| `ScRepresentativeSampleListResponse` | `src/ChemicalInsightsApi/Models/ScRepresentativeSampleListResponse.cs` |
| `HazardListScRepresentativeSampleError` | `src/ChemicalInsightsApi/Errors/HazardListScRepresentativeSampleError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardListScSummary

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardListScSummary(HazardListScSummaryRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `ScSummaryListResponse`
- **Result**: `Task<ApiResult<ScSummaryListResponse, HazardListScSummaryError>> HazardListScSummaryAsResult(HazardListScSummaryRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardListScSummaryError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardListScSummaryRequest` | `src/ChemicalInsightsApi/Requests/HazardAssaySc/HazardListScSummaryRequest.cs` |
| `ScSummaryListResponse` | `src/ChemicalInsightsApi/Models/ScSummaryListResponse.cs` |
| `HazardListScSummaryError` | `src/ChemicalInsightsApi/Errors/HazardListScSummaryError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardListScSummaryAssayList

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardListScSummaryAssayList(HazardListScSummaryAssayListRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `ScSummaryAssayListListResponse`
- **Result**: `Task<ApiResult<ScSummaryAssayListListResponse, HazardListScSummaryAssayListError>> HazardListScSummaryAssayListAsResult(HazardListScSummaryAssayListRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardListScSummaryAssayListError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardListScSummaryAssayListRequest` | `src/ChemicalInsightsApi/Requests/HazardAssaySc/HazardListScSummaryAssayListRequest.cs` |
| `ScSummaryAssayListListResponse` | `src/ChemicalInsightsApi/Models/ScSummaryAssayListListResponse.cs` |
| `HazardListScSummaryAssayListError` | `src/ChemicalInsightsApi/Errors/HazardListScSummaryAssayListError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardSearchScAllDataByAeid

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardSearchScAllDataByAeid(HazardSearchScAllDataByAeidRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Aeid`
- **Returns**: `ScAllDataSearchResponse`
- **Result**: `Task<ApiResult<ScAllDataSearchResponse, HazardSearchScAllDataByAeidError>> HazardSearchScAllDataByAeidAsResult(HazardSearchScAllDataByAeidRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardSearchScAllDataByAeidError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardSearchScAllDataByAeidRequest` | `src/ChemicalInsightsApi/Requests/HazardAssaySc/HazardSearchScAllDataByAeidRequest.cs` |
| `ScAllDataSearchResponse` | `src/ChemicalInsightsApi/Models/ScAllDataSearchResponse.cs` |
| `HazardSearchScAllDataByAeidError` | `src/ChemicalInsightsApi/Errors/HazardSearchScAllDataByAeidError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardSearchScAllDataByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardSearchScAllDataByCichemId(HazardSearchScAllDataByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Returns**: `ScAllDataSearchResponse`
- **Result**: `Task<ApiResult<ScAllDataSearchResponse, HazardSearchScAllDataByCichemIdError>> HazardSearchScAllDataByCichemIdAsResult(HazardSearchScAllDataByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardSearchScAllDataByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardSearchScAllDataByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/HazardAssaySc/HazardSearchScAllDataByCichemIdRequest.cs` |
| `ScAllDataSearchResponse` | `src/ChemicalInsightsApi/Models/ScAllDataSearchResponse.cs` |
| `HazardSearchScAllDataByCichemIdError` | `src/ChemicalInsightsApi/Errors/HazardSearchScAllDataByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardSearchScRepresentativeSampleByAeid

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardSearchScRepresentativeSampleByAeid(HazardSearchScRepresentativeSampleByAeidRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Aeid`
- **Returns**: `ScRepresentativeSampleSearchResponse`
- **Result**: `Task<ApiResult<ScRepresentativeSampleSearchResponse, HazardSearchScRepresentativeSampleByAeidError>> HazardSearchScRepresentativeSampleByAeidAsResult(HazardSearchScRepresentativeSampleByAeidRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardSearchScRepresentativeSampleByAeidError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardSearchScRepresentativeSampleByAeidRequest` | `src/ChemicalInsightsApi/Requests/HazardAssaySc/HazardSearchScRepresentativeSampleByAeidRequest.cs` |
| `ScRepresentativeSampleSearchResponse` | `src/ChemicalInsightsApi/Models/ScRepresentativeSampleSearchResponse.cs` |
| `HazardSearchScRepresentativeSampleByAeidError` | `src/ChemicalInsightsApi/Errors/HazardSearchScRepresentativeSampleByAeidError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardSearchScRepresentativeSampleByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardSearchScRepresentativeSampleByCichemId(HazardSearchScRepresentativeSampleByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Returns**: `ScRepresentativeSampleSearchResponse`
- **Result**: `Task<ApiResult<ScRepresentativeSampleSearchResponse, HazardSearchScRepresentativeSampleByCichemIdError>> HazardSearchScRepresentativeSampleByCichemIdAsResult(HazardSearchScRepresentativeSampleByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardSearchScRepresentativeSampleByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardSearchScRepresentativeSampleByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/HazardAssaySc/HazardSearchScRepresentativeSampleByCichemIdRequest.cs` |
| `ScRepresentativeSampleSearchResponse` | `src/ChemicalInsightsApi/Models/ScRepresentativeSampleSearchResponse.cs` |
| `HazardSearchScRepresentativeSampleByCichemIdError` | `src/ChemicalInsightsApi/Errors/HazardSearchScRepresentativeSampleByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardSearchScSummaryAssayListByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardSearchScSummaryAssayListByCichemId(HazardSearchScSummaryAssayListByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Returns**: `ScSummaryAssayListSearchResponse`
- **Result**: `Task<ApiResult<ScSummaryAssayListSearchResponse, HazardSearchScSummaryAssayListByCichemIdError>> HazardSearchScSummaryAssayListByCichemIdAsResult(HazardSearchScSummaryAssayListByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardSearchScSummaryAssayListByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardSearchScSummaryAssayListByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/HazardAssaySc/HazardSearchScSummaryAssayListByCichemIdRequest.cs` |
| `ScSummaryAssayListSearchResponse` | `src/ChemicalInsightsApi/Models/ScSummaryAssayListSearchResponse.cs` |
| `HazardSearchScSummaryAssayListByCichemIdError` | `src/ChemicalInsightsApi/Errors/HazardSearchScSummaryAssayListByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardSearchScSummaryAssayListById

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardSearchScSummaryAssayListById(HazardSearchScSummaryAssayListByIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `AssayListId`
- **Returns**: `ScSummaryAssayListSearchResponse`
- **Result**: `Task<ApiResult<ScSummaryAssayListSearchResponse, HazardSearchScSummaryAssayListByIdError>> HazardSearchScSummaryAssayListByIdAsResult(HazardSearchScSummaryAssayListByIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardSearchScSummaryAssayListByIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardSearchScSummaryAssayListByIdRequest` | `src/ChemicalInsightsApi/Requests/HazardAssaySc/HazardSearchScSummaryAssayListByIdRequest.cs` |
| `ScSummaryAssayListSearchResponse` | `src/ChemicalInsightsApi/Models/ScSummaryAssayListSearchResponse.cs` |
| `HazardSearchScSummaryAssayListByIdError` | `src/ChemicalInsightsApi/Errors/HazardSearchScSummaryAssayListByIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardSearchScSummaryAssayListByName

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardSearchScSummaryAssayListByName(HazardSearchScSummaryAssayListByNameRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `AssayListName`
- **Returns**: `ScSummaryAssayListSearchResponse`
- **Result**: `Task<ApiResult<ScSummaryAssayListSearchResponse, HazardSearchScSummaryAssayListByNameError>> HazardSearchScSummaryAssayListByNameAsResult(HazardSearchScSummaryAssayListByNameRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardSearchScSummaryAssayListByNameError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardSearchScSummaryAssayListByNameRequest` | `src/ChemicalInsightsApi/Requests/HazardAssaySc/HazardSearchScSummaryAssayListByNameRequest.cs` |
| `ScSummaryAssayListSearchResponse` | `src/ChemicalInsightsApi/Models/ScSummaryAssayListSearchResponse.cs` |
| `HazardSearchScSummaryAssayListByNameError` | `src/ChemicalInsightsApi/Errors/HazardSearchScSummaryAssayListByNameError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardSearchScSummaryByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardSearchScSummaryByCichemId(HazardSearchScSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Returns**: `ScSummarySearchResponse`
- **Result**: `Task<ApiResult<ScSummarySearchResponse, HazardSearchScSummaryByCichemIdError>> HazardSearchScSummaryByCichemIdAsResult(HazardSearchScSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardSearchScSummaryByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardSearchScSummaryByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/HazardAssaySc/HazardSearchScSummaryByCichemIdRequest.cs` |
| `ScSummarySearchResponse` | `src/ChemicalInsightsApi/Models/ScSummarySearchResponse.cs` |
| `HazardSearchScSummaryByCichemIdError` | `src/ChemicalInsightsApi/Errors/HazardSearchScSummaryByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

