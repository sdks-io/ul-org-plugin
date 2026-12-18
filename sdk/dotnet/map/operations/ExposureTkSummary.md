<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureTkSummary — operations

Accessor: `client.ExposureTkSummary` · Source: `src/ChemicalInsightsApi/Api/ExposureTkSummary.cs` · 2 operations

**Type sources**: the file declaring each type an operation names (`RawError` excluded — see sdk-map.md).

### ExposureListTkExecSummary

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureListTkExecSummary(RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Returns**: `IReadOnlyList<HttkMetricsResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<HttkMetricsResponse>, ExposureListTkExecSummaryError>> ExposureListTkExecSummaryAsResult(RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureListTkExecSummaryError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HttkMetricsResponse` | `src/ChemicalInsightsApi/Models/HttkMetricsResponse.cs` |
| `ExposureListTkExecSummaryError` | `src/ChemicalInsightsApi/Errors/ExposureListTkExecSummaryError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureSearchTkExecSummaryByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureSearchTkExecSummaryByCichemId(ExposureSearchTkExecSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Returns**: `IReadOnlyList<TkExecSummaryResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<TkExecSummaryResponse>, ExposureSearchTkExecSummaryByCichemIdError>> ExposureSearchTkExecSummaryByCichemIdAsResult(ExposureSearchTkExecSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureSearchTkExecSummaryByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureSearchTkExecSummaryByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureTkSummary/ExposureSearchTkExecSummaryByCichemIdRequest.cs` |
| `TkExecSummaryResponse` | `src/ChemicalInsightsApi/Models/TkExecSummaryResponse.cs` |
| `ExposureSearchTkExecSummaryByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureSearchTkExecSummaryByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

