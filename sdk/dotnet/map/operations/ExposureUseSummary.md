<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureUseSummary — operations

Accessor: `client.ExposureUseSummary` · Source: `src/ChemicalInsightsApi/Api/ExposureUseSummary.cs` · 1 operation

**Type sources**: the file declaring each type an operation names (`RawError` excluded — see sdk-map.md).

### ExposureSearchUseSummaryByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureSearchUseSummaryByCichemId(ExposureSearchUseSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Returns**: `IReadOnlyList<UseSummaryResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<UseSummaryResponse>, ExposureSearchUseSummaryByCichemIdError>> ExposureSearchUseSummaryByCichemIdAsResult(ExposureSearchUseSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureSearchUseSummaryByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureSearchUseSummaryByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureUseSummary/ExposureSearchUseSummaryByCichemIdRequest.cs` |
| `UseSummaryResponse` | `src/ChemicalInsightsApi/Models/UseSummaryResponse.cs` |
| `ExposureSearchUseSummaryByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureSearchUseSummaryByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

