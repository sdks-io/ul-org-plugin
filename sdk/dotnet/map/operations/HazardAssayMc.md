<!-- Generated file — do not edit; regenerated with the SDK. -->

# HazardAssayMc — operations

Accessor: `client.HazardAssayMc` · Source: `src/ChemicalInsightsApi/Api/HazardAssayMc.cs` · 12 operations

**Type sources**: the file declaring each type an operation names (`RawError` excluded — see sdk-map.md).

### HazardListMcAllData

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardListMcAllData(HazardListMcAllDataRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `McAllDataListResponse`
- **Result**: `Task<ApiResult<McAllDataListResponse, HazardListMcAllDataError>> HazardListMcAllDataAsResult(HazardListMcAllDataRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardListMcAllDataError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardListMcAllDataRequest` | `src/ChemicalInsightsApi/Requests/HazardAssayMc/HazardListMcAllDataRequest.cs` |
| `McAllDataListResponse` | `src/ChemicalInsightsApi/Models/McAllDataListResponse.cs` |
| `HazardListMcAllDataError` | `src/ChemicalInsightsApi/Errors/HazardListMcAllDataError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardListMcRepresentativeSample

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardListMcRepresentativeSample(HazardListMcRepresentativeSampleRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `McRepresentativeSampleListResponse`
- **Result**: `Task<ApiResult<McRepresentativeSampleListResponse, HazardListMcRepresentativeSampleError>> HazardListMcRepresentativeSampleAsResult(HazardListMcRepresentativeSampleRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardListMcRepresentativeSampleError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardListMcRepresentativeSampleRequest` | `src/ChemicalInsightsApi/Requests/HazardAssayMc/HazardListMcRepresentativeSampleRequest.cs` |
| `McRepresentativeSampleListResponse` | `src/ChemicalInsightsApi/Models/McRepresentativeSampleListResponse.cs` |
| `HazardListMcRepresentativeSampleError` | `src/ChemicalInsightsApi/Errors/HazardListMcRepresentativeSampleError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardListMcSummary

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardListMcSummary(HazardListMcSummaryRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `projection` ← `Projection`, `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `McSummaryProjectionResponse`
- **Result**: `Task<ApiResult<McSummaryProjectionResponse, HazardListMcSummaryError>> HazardListMcSummaryAsResult(HazardListMcSummaryRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardListMcSummaryError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardListMcSummaryRequest` | `src/ChemicalInsightsApi/Requests/HazardAssayMc/HazardListMcSummaryRequest.cs` |
| `McSummaryProjection` | `src/ChemicalInsightsApi/Models/Enums/McSummaryProjection.cs` |
| `McSummaryProjectionResponse` | `src/ChemicalInsightsApi/Models/OneOf/McSummaryProjectionResponse.cs` |
| `HazardListMcSummaryError` | `src/ChemicalInsightsApi/Errors/HazardListMcSummaryError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardListMcSummaryAssayList

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardListMcSummaryAssayList(HazardListMcSummaryAssayListRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `McSummaryAssayListListResponse`
- **Result**: `Task<ApiResult<McSummaryAssayListListResponse, HazardListMcSummaryAssayListError>> HazardListMcSummaryAssayListAsResult(HazardListMcSummaryAssayListRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardListMcSummaryAssayListError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardListMcSummaryAssayListRequest` | `src/ChemicalInsightsApi/Requests/HazardAssayMc/HazardListMcSummaryAssayListRequest.cs` |
| `McSummaryAssayListListResponse` | `src/ChemicalInsightsApi/Models/McSummaryAssayListListResponse.cs` |
| `HazardListMcSummaryAssayListError` | `src/ChemicalInsightsApi/Errors/HazardListMcSummaryAssayListError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardSearchMcAllDataByAeid

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardSearchMcAllDataByAeid(HazardSearchMcAllDataByAeidRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Aeid`
- **Returns**: `McAllDataSearchResponse`
- **Result**: `Task<ApiResult<McAllDataSearchResponse, HazardSearchMcAllDataByAeidError>> HazardSearchMcAllDataByAeidAsResult(HazardSearchMcAllDataByAeidRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardSearchMcAllDataByAeidError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardSearchMcAllDataByAeidRequest` | `src/ChemicalInsightsApi/Requests/HazardAssayMc/HazardSearchMcAllDataByAeidRequest.cs` |
| `McAllDataSearchResponse` | `src/ChemicalInsightsApi/Models/McAllDataSearchResponse.cs` |
| `HazardSearchMcAllDataByAeidError` | `src/ChemicalInsightsApi/Errors/HazardSearchMcAllDataByAeidError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardSearchMcAllDataByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardSearchMcAllDataByCichemId(HazardSearchMcAllDataByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Returns**: `McAllDataSearchResponse`
- **Result**: `Task<ApiResult<McAllDataSearchResponse, HazardSearchMcAllDataByCichemIdError>> HazardSearchMcAllDataByCichemIdAsResult(HazardSearchMcAllDataByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardSearchMcAllDataByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardSearchMcAllDataByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/HazardAssayMc/HazardSearchMcAllDataByCichemIdRequest.cs` |
| `McAllDataSearchResponse` | `src/ChemicalInsightsApi/Models/McAllDataSearchResponse.cs` |
| `HazardSearchMcAllDataByCichemIdError` | `src/ChemicalInsightsApi/Errors/HazardSearchMcAllDataByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardSearchMcRepresentativeSampleByAeid

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardSearchMcRepresentativeSampleByAeid(HazardSearchMcRepresentativeSampleByAeidRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Aeid`
- **Returns**: `McRepresentativeSampleSearchResponse`
- **Result**: `Task<ApiResult<McRepresentativeSampleSearchResponse, HazardSearchMcRepresentativeSampleByAeidError>> HazardSearchMcRepresentativeSampleByAeidAsResult(HazardSearchMcRepresentativeSampleByAeidRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardSearchMcRepresentativeSampleByAeidError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardSearchMcRepresentativeSampleByAeidRequest` | `src/ChemicalInsightsApi/Requests/HazardAssayMc/HazardSearchMcRepresentativeSampleByAeidRequest.cs` |
| `McRepresentativeSampleSearchResponse` | `src/ChemicalInsightsApi/Models/McRepresentativeSampleSearchResponse.cs` |
| `HazardSearchMcRepresentativeSampleByAeidError` | `src/ChemicalInsightsApi/Errors/HazardSearchMcRepresentativeSampleByAeidError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardSearchMcRepresentativeSampleByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardSearchMcRepresentativeSampleByCichemId(HazardSearchMcRepresentativeSampleByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Query params (wire ← C#)**: `projection` ← `Projection`
- **Returns**: `McRepresentativeSampleProjectionResponse`
- **Result**: `Task<ApiResult<McRepresentativeSampleProjectionResponse, HazardSearchMcRepresentativeSampleByCichemIdError>> HazardSearchMcRepresentativeSampleByCichemIdAsResult(HazardSearchMcRepresentativeSampleByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardSearchMcRepresentativeSampleByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardSearchMcRepresentativeSampleByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/HazardAssayMc/HazardSearchMcRepresentativeSampleByCichemIdRequest.cs` |
| `McRepresentativeSampleProjection` | `src/ChemicalInsightsApi/Models/Enums/McRepresentativeSampleProjection.cs` |
| `McRepresentativeSampleProjectionResponse` | `src/ChemicalInsightsApi/Models/OneOf/McRepresentativeSampleProjectionResponse.cs` |
| `HazardSearchMcRepresentativeSampleByCichemIdError` | `src/ChemicalInsightsApi/Errors/HazardSearchMcRepresentativeSampleByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardSearchMcSummaryAssayListByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardSearchMcSummaryAssayListByCichemId(HazardSearchMcSummaryAssayListByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Returns**: `McSummaryAssayListSearchResponse`
- **Result**: `Task<ApiResult<McSummaryAssayListSearchResponse, HazardSearchMcSummaryAssayListByCichemIdError>> HazardSearchMcSummaryAssayListByCichemIdAsResult(HazardSearchMcSummaryAssayListByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardSearchMcSummaryAssayListByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardSearchMcSummaryAssayListByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/HazardAssayMc/HazardSearchMcSummaryAssayListByCichemIdRequest.cs` |
| `McSummaryAssayListSearchResponse` | `src/ChemicalInsightsApi/Models/McSummaryAssayListSearchResponse.cs` |
| `HazardSearchMcSummaryAssayListByCichemIdError` | `src/ChemicalInsightsApi/Errors/HazardSearchMcSummaryAssayListByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardSearchMcSummaryAssayListById

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardSearchMcSummaryAssayListById(HazardSearchMcSummaryAssayListByIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `AssayListId`
- **Returns**: `McSummaryAssayListSearchResponse`
- **Result**: `Task<ApiResult<McSummaryAssayListSearchResponse, HazardSearchMcSummaryAssayListByIdError>> HazardSearchMcSummaryAssayListByIdAsResult(HazardSearchMcSummaryAssayListByIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardSearchMcSummaryAssayListByIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardSearchMcSummaryAssayListByIdRequest` | `src/ChemicalInsightsApi/Requests/HazardAssayMc/HazardSearchMcSummaryAssayListByIdRequest.cs` |
| `McSummaryAssayListSearchResponse` | `src/ChemicalInsightsApi/Models/McSummaryAssayListSearchResponse.cs` |
| `HazardSearchMcSummaryAssayListByIdError` | `src/ChemicalInsightsApi/Errors/HazardSearchMcSummaryAssayListByIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardSearchMcSummaryAssayListByName

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardSearchMcSummaryAssayListByName(HazardSearchMcSummaryAssayListByNameRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `AssayListName`
- **Returns**: `McSummaryAssayListSearchResponse`
- **Result**: `Task<ApiResult<McSummaryAssayListSearchResponse, HazardSearchMcSummaryAssayListByNameError>> HazardSearchMcSummaryAssayListByNameAsResult(HazardSearchMcSummaryAssayListByNameRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardSearchMcSummaryAssayListByNameError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardSearchMcSummaryAssayListByNameRequest` | `src/ChemicalInsightsApi/Requests/HazardAssayMc/HazardSearchMcSummaryAssayListByNameRequest.cs` |
| `McSummaryAssayListSearchResponse` | `src/ChemicalInsightsApi/Models/McSummaryAssayListSearchResponse.cs` |
| `HazardSearchMcSummaryAssayListByNameError` | `src/ChemicalInsightsApi/Errors/HazardSearchMcSummaryAssayListByNameError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardSearchMcSummaryByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardSearchMcSummaryByCichemId(HazardSearchMcSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Returns**: `McSummarySearchResponse`
- **Result**: `Task<ApiResult<McSummarySearchResponse, HazardSearchMcSummaryByCichemIdError>> HazardSearchMcSummaryByCichemIdAsResult(HazardSearchMcSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardSearchMcSummaryByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardSearchMcSummaryByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/HazardAssayMc/HazardSearchMcSummaryByCichemIdRequest.cs` |
| `McSummarySearchResponse` | `src/ChemicalInsightsApi/Models/McSummarySearchResponse.cs` |
| `HazardSearchMcSummaryByCichemIdError` | `src/ChemicalInsightsApi/Errors/HazardSearchMcSummaryByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

