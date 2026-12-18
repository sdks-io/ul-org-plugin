<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureCdrConsumer — operations

Accessor: `client.ExposureCdrConsumer` · Source: `src/ChemicalInsightsApi/Api/ExposureCdrConsumer.cs` · 6 operations

**Type sources**: the file declaring each type an operation names (`RawError` excluded — see sdk-map.md).

### ExposureBatchSearchCdrConsumerDataByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureBatchSearchCdrConsumerDataByCichemId(ExposureBatchSearchCdrConsumerDataByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Body`
- **Returns**: `CdrConsumerDataFullSearchResponse`
- **Result**: `Task<ApiResult<CdrConsumerDataFullSearchResponse, ExposureBatchSearchCdrConsumerDataByCichemIdError>> ExposureBatchSearchCdrConsumerDataByCichemIdAsResult(ExposureBatchSearchCdrConsumerDataByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureBatchSearchCdrConsumerDataByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 413, 415, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureBatchSearchCdrConsumerDataByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureCdrConsumer/ExposureBatchSearchCdrConsumerDataByCichemIdRequest.cs` |
| `CdrConsumerDataBatchRequest` | `src/ChemicalInsightsApi/Models/CdrConsumerDataBatchRequest.cs` |
| `CdrConsumerDataFullSearchResponse` | `src/ChemicalInsightsApi/Models/CdrConsumerDataFullSearchResponse.cs` |
| `ExposureBatchSearchCdrConsumerDataByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureBatchSearchCdrConsumerDataByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureBatchSearchCdrConsumerSummaryByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureBatchSearchCdrConsumerSummaryByCichemId(ExposureBatchSearchCdrConsumerSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Body`
- **Returns**: `CdrConsumerSummaryFullSearchResponse`
- **Result**: `Task<ApiResult<CdrConsumerSummaryFullSearchResponse, ExposureBatchSearchCdrConsumerSummaryByCichemIdError>> ExposureBatchSearchCdrConsumerSummaryByCichemIdAsResult(ExposureBatchSearchCdrConsumerSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureBatchSearchCdrConsumerSummaryByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 413, 415, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureBatchSearchCdrConsumerSummaryByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureCdrConsumer/ExposureBatchSearchCdrConsumerSummaryByCichemIdRequest.cs` |
| `CdrConsumerSummaryBatchRequest` | `src/ChemicalInsightsApi/Models/CdrConsumerSummaryBatchRequest.cs` |
| `CdrConsumerSummaryFullSearchResponse` | `src/ChemicalInsightsApi/Models/CdrConsumerSummaryFullSearchResponse.cs` |
| `ExposureBatchSearchCdrConsumerSummaryByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureBatchSearchCdrConsumerSummaryByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureListCdrConsumerData

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureListCdrConsumerData(ExposureListCdrConsumerDataRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `CdrConsumerDataListResponse`
- **Result**: `Task<ApiResult<CdrConsumerDataListResponse, ExposureListCdrConsumerDataError>> ExposureListCdrConsumerDataAsResult(ExposureListCdrConsumerDataRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureListCdrConsumerDataError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureListCdrConsumerDataRequest` | `src/ChemicalInsightsApi/Requests/ExposureCdrConsumer/ExposureListCdrConsumerDataRequest.cs` |
| `CdrConsumerDataListResponse` | `src/ChemicalInsightsApi/Models/CdrConsumerDataListResponse.cs` |
| `ExposureListCdrConsumerDataError` | `src/ChemicalInsightsApi/Errors/ExposureListCdrConsumerDataError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureListCdrConsumerSummary

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureListCdrConsumerSummary(ExposureListCdrConsumerSummaryRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `CdrConsumerSummaryListResponse`
- **Result**: `Task<ApiResult<CdrConsumerSummaryListResponse, ExposureListCdrConsumerSummaryError>> ExposureListCdrConsumerSummaryAsResult(ExposureListCdrConsumerSummaryRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureListCdrConsumerSummaryError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureListCdrConsumerSummaryRequest` | `src/ChemicalInsightsApi/Requests/ExposureCdrConsumer/ExposureListCdrConsumerSummaryRequest.cs` |
| `CdrConsumerSummaryListResponse` | `src/ChemicalInsightsApi/Models/CdrConsumerSummaryListResponse.cs` |
| `ExposureListCdrConsumerSummaryError` | `src/ChemicalInsightsApi/Errors/ExposureListCdrConsumerSummaryError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureSearchCdrConsumerDataByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureSearchCdrConsumerDataByCichemId(ExposureSearchCdrConsumerDataByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Returns**: `CdrConsumerDataResponse`
- **Result**: `Task<ApiResult<CdrConsumerDataResponse, ExposureSearchCdrConsumerDataByCichemIdError>> ExposureSearchCdrConsumerDataByCichemIdAsResult(ExposureSearchCdrConsumerDataByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureSearchCdrConsumerDataByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureSearchCdrConsumerDataByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureCdrConsumer/ExposureSearchCdrConsumerDataByCichemIdRequest.cs` |
| `CdrConsumerDataResponse` | `src/ChemicalInsightsApi/Models/CdrConsumerDataResponse.cs` |
| `ExposureSearchCdrConsumerDataByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureSearchCdrConsumerDataByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureSearchCdrConsumerSummaryByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureSearchCdrConsumerSummaryByCichemId(ExposureSearchCdrConsumerSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Returns**: `CdrConsumerSummaryResponse`
- **Result**: `Task<ApiResult<CdrConsumerSummaryResponse, ExposureSearchCdrConsumerSummaryByCichemIdError>> ExposureSearchCdrConsumerSummaryByCichemIdAsResult(ExposureSearchCdrConsumerSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureSearchCdrConsumerSummaryByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureSearchCdrConsumerSummaryByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureCdrConsumer/ExposureSearchCdrConsumerSummaryByCichemIdRequest.cs` |
| `CdrConsumerSummaryResponse` | `src/ChemicalInsightsApi/Models/CdrConsumerSummaryResponse.cs` |
| `ExposureSearchCdrConsumerSummaryByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureSearchCdrConsumerSummaryByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

