<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureCdrIndustrial — operations

Accessor: `client.ExposureCdrIndustrial` · Source: `src/ChemicalInsightsApi/Api/ExposureCdrIndustrial.cs` · 6 operations

**Type sources**: the file declaring each type an operation names (`RawError` excluded — see sdk-map.md).

### ExposureBatchSearchCdrIndustrialDataByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureBatchSearchCdrIndustrialDataByCichemId(ExposureBatchSearchCdrIndustrialDataByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Body`
- **Returns**: `CdrIndustrialDataFullSearchResponse`
- **Result**: `Task<ApiResult<CdrIndustrialDataFullSearchResponse, ExposureBatchSearchCdrIndustrialDataByCichemIdError>> ExposureBatchSearchCdrIndustrialDataByCichemIdAsResult(ExposureBatchSearchCdrIndustrialDataByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureBatchSearchCdrIndustrialDataByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 413, 415, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureBatchSearchCdrIndustrialDataByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureCdrIndustrial/ExposureBatchSearchCdrIndustrialDataByCichemIdRequest.cs` |
| `CdrIndustrialDataBatchRequest` | `src/ChemicalInsightsApi/Models/CdrIndustrialDataBatchRequest.cs` |
| `CdrIndustrialDataFullSearchResponse` | `src/ChemicalInsightsApi/Models/CdrIndustrialDataFullSearchResponse.cs` |
| `ExposureBatchSearchCdrIndustrialDataByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureBatchSearchCdrIndustrialDataByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureBatchSearchCdrIndustrialSummaryByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureBatchSearchCdrIndustrialSummaryByCichemId(ExposureBatchSearchCdrIndustrialSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Body`
- **Returns**: `CdrIndustrialSummaryFullSearchResponse`
- **Result**: `Task<ApiResult<CdrIndustrialSummaryFullSearchResponse, ExposureBatchSearchCdrIndustrialSummaryByCichemIdError>> ExposureBatchSearchCdrIndustrialSummaryByCichemIdAsResult(ExposureBatchSearchCdrIndustrialSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureBatchSearchCdrIndustrialSummaryByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 413, 415, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureBatchSearchCdrIndustrialSummaryByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureCdrIndustrial/ExposureBatchSearchCdrIndustrialSummaryByCichemIdRequest.cs` |
| `CdrIndustrialSummaryBatchRequest` | `src/ChemicalInsightsApi/Models/CdrIndustrialSummaryBatchRequest.cs` |
| `CdrIndustrialSummaryFullSearchResponse` | `src/ChemicalInsightsApi/Models/CdrIndustrialSummaryFullSearchResponse.cs` |
| `ExposureBatchSearchCdrIndustrialSummaryByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureBatchSearchCdrIndustrialSummaryByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureListCdrIndustrialData

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureListCdrIndustrialData(ExposureListCdrIndustrialDataRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `CdrIndustrialDataListResponse`
- **Result**: `Task<ApiResult<CdrIndustrialDataListResponse, ExposureListCdrIndustrialDataError>> ExposureListCdrIndustrialDataAsResult(ExposureListCdrIndustrialDataRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureListCdrIndustrialDataError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureListCdrIndustrialDataRequest` | `src/ChemicalInsightsApi/Requests/ExposureCdrIndustrial/ExposureListCdrIndustrialDataRequest.cs` |
| `CdrIndustrialDataListResponse` | `src/ChemicalInsightsApi/Models/CdrIndustrialDataListResponse.cs` |
| `ExposureListCdrIndustrialDataError` | `src/ChemicalInsightsApi/Errors/ExposureListCdrIndustrialDataError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureListCdrIndustrialSummary

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureListCdrIndustrialSummary(ExposureListCdrIndustrialSummaryRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `CdrIndustrialSummaryListResponse`
- **Result**: `Task<ApiResult<CdrIndustrialSummaryListResponse, ExposureListCdrIndustrialSummaryError>> ExposureListCdrIndustrialSummaryAsResult(ExposureListCdrIndustrialSummaryRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureListCdrIndustrialSummaryError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureListCdrIndustrialSummaryRequest` | `src/ChemicalInsightsApi/Requests/ExposureCdrIndustrial/ExposureListCdrIndustrialSummaryRequest.cs` |
| `CdrIndustrialSummaryListResponse` | `src/ChemicalInsightsApi/Models/CdrIndustrialSummaryListResponse.cs` |
| `ExposureListCdrIndustrialSummaryError` | `src/ChemicalInsightsApi/Errors/ExposureListCdrIndustrialSummaryError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureSearchCdrIndustrialDataByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureSearchCdrIndustrialDataByCichemId(ExposureSearchCdrIndustrialDataByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Returns**: `CdrIndustrialDataResponse`
- **Result**: `Task<ApiResult<CdrIndustrialDataResponse, ExposureSearchCdrIndustrialDataByCichemIdError>> ExposureSearchCdrIndustrialDataByCichemIdAsResult(ExposureSearchCdrIndustrialDataByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureSearchCdrIndustrialDataByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureSearchCdrIndustrialDataByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureCdrIndustrial/ExposureSearchCdrIndustrialDataByCichemIdRequest.cs` |
| `CdrIndustrialDataResponse` | `src/ChemicalInsightsApi/Models/CdrIndustrialDataResponse.cs` |
| `ExposureSearchCdrIndustrialDataByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureSearchCdrIndustrialDataByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureSearchCdrIndustrialSummaryByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureSearchCdrIndustrialSummaryByCichemId(ExposureSearchCdrIndustrialSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Returns**: `CdrIndustrialSummaryResponse`
- **Result**: `Task<ApiResult<CdrIndustrialSummaryResponse, ExposureSearchCdrIndustrialSummaryByCichemIdError>> ExposureSearchCdrIndustrialSummaryByCichemIdAsResult(ExposureSearchCdrIndustrialSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureSearchCdrIndustrialSummaryByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureSearchCdrIndustrialSummaryByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureCdrIndustrial/ExposureSearchCdrIndustrialSummaryByCichemIdRequest.cs` |
| `CdrIndustrialSummaryResponse` | `src/ChemicalInsightsApi/Models/CdrIndustrialSummaryResponse.cs` |
| `ExposureSearchCdrIndustrialSummaryByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureSearchCdrIndustrialSummaryByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

