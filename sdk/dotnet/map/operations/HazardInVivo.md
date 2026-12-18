<!-- Generated file — do not edit; regenerated with the SDK. -->

# HazardInVivo — operations

Accessor: `client.HazardInVivo` · Source: `src/ChemicalInsightsApi/Api/HazardInVivo.cs` · 3 operations

**Type sources**: the file declaring each type an operation names (`RawError` excluded — see sdk-map.md).

### HazardBatchSearchInVivoSummaryByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardBatchSearchInVivoSummaryByCichemId(HazardBatchSearchInVivoSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Body`
- **Query params (wire ← C#)**: `projection` ← `Projection`
- **Returns**: `InVivoSummaryLookupProjectionResponse`
- **Result**: `Task<ApiResult<InVivoSummaryLookupProjectionResponse, HazardBatchSearchInVivoSummaryByCichemIdError>> HazardBatchSearchInVivoSummaryByCichemIdAsResult(HazardBatchSearchInVivoSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardBatchSearchInVivoSummaryByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 413, 415, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardBatchSearchInVivoSummaryByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/HazardInVivo/HazardBatchSearchInVivoSummaryByCichemIdRequest.cs` |
| `InVivoSummaryProjection` | `src/ChemicalInsightsApi/Models/Enums/InVivoSummaryProjection.cs` |
| `InVivoSummaryBatchByCichemIdRequest` | `src/ChemicalInsightsApi/Models/InVivoSummaryBatchByCichemIdRequest.cs` |
| `InVivoSummaryLookupProjectionResponse` | `src/ChemicalInsightsApi/Models/OneOf/InVivoSummaryLookupProjectionResponse.cs` |
| `HazardBatchSearchInVivoSummaryByCichemIdError` | `src/ChemicalInsightsApi/Errors/HazardBatchSearchInVivoSummaryByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardListInVivoSummary

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardListInVivoSummary(HazardListInVivoSummaryRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `InVivoSummaryListResponse`
- **Result**: `Task<ApiResult<InVivoSummaryListResponse, HazardListInVivoSummaryError>> HazardListInVivoSummaryAsResult(HazardListInVivoSummaryRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardListInVivoSummaryError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardListInVivoSummaryRequest` | `src/ChemicalInsightsApi/Requests/HazardInVivo/HazardListInVivoSummaryRequest.cs` |
| `InVivoSummaryListResponse` | `src/ChemicalInsightsApi/Models/InVivoSummaryListResponse.cs` |
| `HazardListInVivoSummaryError` | `src/ChemicalInsightsApi/Errors/HazardListInVivoSummaryError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardSearchInVivoSummaryByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardSearchInVivoSummaryByCichemId(HazardSearchInVivoSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Query params (wire ← C#)**: `projection` ← `Projection`
- **Returns**: `InVivoSummaryLookupProjectionResponse`
- **Result**: `Task<ApiResult<InVivoSummaryLookupProjectionResponse, HazardSearchInVivoSummaryByCichemIdError>> HazardSearchInVivoSummaryByCichemIdAsResult(HazardSearchInVivoSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardSearchInVivoSummaryByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardSearchInVivoSummaryByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/HazardInVivo/HazardSearchInVivoSummaryByCichemIdRequest.cs` |
| `InVivoSummaryProjection` | `src/ChemicalInsightsApi/Models/Enums/InVivoSummaryProjection.cs` |
| `InVivoSummaryLookupProjectionResponse` | `src/ChemicalInsightsApi/Models/OneOf/InVivoSummaryLookupProjectionResponse.cs` |
| `HazardSearchInVivoSummaryByCichemIdError` | `src/ChemicalInsightsApi/Errors/HazardSearchInVivoSummaryByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

