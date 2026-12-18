<!-- Generated file — do not edit; regenerated with the SDK. -->

# ChemicalDetails — operations

Accessor: `client.ChemicalDetails` · Source: `src/ChemicalInsightsApi/Api/ChemicalDetails.cs` · 3 operations

**Type sources**: the file declaring each type an operation names (`RawError` excluded — see sdk-map.md).

### ChemicalBatchSearchDetailByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ChemicalBatchSearchDetailByCichemId(ChemicalBatchSearchDetailByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Body`
- **Returns**: `ChemicalDetailLookupResponse`
- **Result**: `Task<ApiResult<ChemicalDetailLookupResponse, ChemicalBatchSearchDetailByCichemIdError>> ChemicalBatchSearchDetailByCichemIdAsResult(ChemicalBatchSearchDetailByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ChemicalBatchSearchDetailByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 413, 415, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ChemicalBatchSearchDetailByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ChemicalDetails/ChemicalBatchSearchDetailByCichemIdRequest.cs` |
| `ChemicalDetailByCichemIdBatchRequest` | `src/ChemicalInsightsApi/Models/ChemicalDetailByCichemIdBatchRequest.cs` |
| `ChemicalDetailLookupResponse` | `src/ChemicalInsightsApi/Models/ChemicalDetailLookupResponse.cs` |
| `ChemicalBatchSearchDetailByCichemIdError` | `src/ChemicalInsightsApi/Errors/ChemicalBatchSearchDetailByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ChemicalListDetail

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ChemicalListDetail(ChemicalListDetailRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `ChemicalDetailListResponse`
- **Result**: `Task<ApiResult<ChemicalDetailListResponse, ChemicalListDetailError>> ChemicalListDetailAsResult(ChemicalListDetailRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ChemicalListDetailError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ChemicalListDetailRequest` | `src/ChemicalInsightsApi/Requests/ChemicalDetails/ChemicalListDetailRequest.cs` |
| `ChemicalDetailListResponse` | `src/ChemicalInsightsApi/Models/ChemicalDetailListResponse.cs` |
| `ChemicalListDetailError` | `src/ChemicalInsightsApi/Errors/ChemicalListDetailError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ChemicalSearchDetailByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ChemicalSearchDetailByCichemId(ChemicalSearchDetailByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Returns**: `ChemicalDetailLookupResponse`
- **Result**: `Task<ApiResult<ChemicalDetailLookupResponse, ChemicalSearchDetailByCichemIdError>> ChemicalSearchDetailByCichemIdAsResult(ChemicalSearchDetailByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ChemicalSearchDetailByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ChemicalSearchDetailByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ChemicalDetails/ChemicalSearchDetailByCichemIdRequest.cs` |
| `ChemicalDetailLookupResponse` | `src/ChemicalInsightsApi/Models/ChemicalDetailLookupResponse.cs` |
| `ChemicalSearchDetailByCichemIdError` | `src/ChemicalInsightsApi/Errors/ChemicalSearchDetailByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

