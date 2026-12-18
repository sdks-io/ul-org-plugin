<!-- Generated file — do not edit; regenerated with the SDK. -->

# ChemicalSearch — operations

Accessor: `client.ChemicalSearch` · Source: `src/ChemicalInsightsApi/Api/ChemicalSearch.cs` · 4 operations

**Type sources**: the file declaring each type an operation names (`RawError` excluded — see sdk-map.md).

### ChemicalBatchSearchChemicalByEqual

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ChemicalBatchSearchChemicalByEqual(ChemicalBatchSearchChemicalByEqualRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Body`
- **Returns**: `IReadOnlyList<ChemicalBatchSearchResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<ChemicalBatchSearchResponse>, ChemicalBatchSearchChemicalByEqualError>> ChemicalBatchSearchChemicalByEqualAsResult(ChemicalBatchSearchChemicalByEqualRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ChemicalBatchSearchChemicalByEqualError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 413, 415, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ChemicalBatchSearchChemicalByEqualRequest` | `src/ChemicalInsightsApi/Requests/ChemicalSearch/ChemicalBatchSearchChemicalByEqualRequest.cs` |
| `ChemicalBatchSearchResponse` | `src/ChemicalInsightsApi/Models/ChemicalBatchSearchResponse.cs` |
| `ChemicalBatchSearchChemicalByEqualError` | `src/ChemicalInsightsApi/Errors/ChemicalBatchSearchChemicalByEqualError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ChemicalSearchChemicalByContain

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ChemicalSearchChemicalByContain(ChemicalSearchChemicalByContainRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Word`
- **Returns**: `ChemicalSearchStandardSearchResponse`
- **Result**: `Task<ApiResult<ChemicalSearchStandardSearchResponse, ChemicalSearchChemicalByContainError>> ChemicalSearchChemicalByContainAsResult(ChemicalSearchChemicalByContainRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ChemicalSearchChemicalByContainError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ChemicalSearchChemicalByContainRequest` | `src/ChemicalInsightsApi/Requests/ChemicalSearch/ChemicalSearchChemicalByContainRequest.cs` |
| `ChemicalSearchStandardSearchResponse` | `src/ChemicalInsightsApi/Models/ChemicalSearchStandardSearchResponse.cs` |
| `ChemicalSearchChemicalByContainError` | `src/ChemicalInsightsApi/Errors/ChemicalSearchChemicalByContainError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ChemicalSearchChemicalByEqual

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ChemicalSearchChemicalByEqual(ChemicalSearchChemicalByEqualRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Word`
- **Returns**: `ChemicalSearchStandardSearchResponse`
- **Result**: `Task<ApiResult<ChemicalSearchStandardSearchResponse, ChemicalSearchChemicalByEqualError>> ChemicalSearchChemicalByEqualAsResult(ChemicalSearchChemicalByEqualRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ChemicalSearchChemicalByEqualError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ChemicalSearchChemicalByEqualRequest` | `src/ChemicalInsightsApi/Requests/ChemicalSearch/ChemicalSearchChemicalByEqualRequest.cs` |
| `ChemicalSearchStandardSearchResponse` | `src/ChemicalInsightsApi/Models/ChemicalSearchStandardSearchResponse.cs` |
| `ChemicalSearchChemicalByEqualError` | `src/ChemicalInsightsApi/Errors/ChemicalSearchChemicalByEqualError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ChemicalSearchChemicalByStartWith

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ChemicalSearchChemicalByStartWith(ChemicalSearchChemicalByStartWithRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Word`
- **Query params (wire ← C#)**: `top` ← `Top`
- **Returns**: `ChemicalSearchStandardSearchResponse`
- **Result**: `Task<ApiResult<ChemicalSearchStandardSearchResponse, ChemicalSearchChemicalByStartWithError>> ChemicalSearchChemicalByStartWithAsResult(ChemicalSearchChemicalByStartWithRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ChemicalSearchChemicalByStartWithError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ChemicalSearchChemicalByStartWithRequest` | `src/ChemicalInsightsApi/Requests/ChemicalSearch/ChemicalSearchChemicalByStartWithRequest.cs` |
| `ChemicalSearchStandardSearchResponse` | `src/ChemicalInsightsApi/Models/ChemicalSearchStandardSearchResponse.cs` |
| `ChemicalSearchChemicalByStartWithError` | `src/ChemicalInsightsApi/Errors/ChemicalSearchChemicalByStartWithError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

