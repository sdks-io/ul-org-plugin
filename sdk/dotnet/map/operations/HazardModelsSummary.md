<!-- Generated file — do not edit; regenerated with the SDK. -->

# HazardModelsSummary — operations

Accessor: `client.HazardModelsSummary` · Source: `src/ChemicalInsightsApi/Api/HazardModelsSummary.cs` · 1 operation

**Type sources**: the file declaring each type an operation names (`RawError` excluded — see sdk-map.md).

### HazardSearchModelsExecSummaryByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardSearchModelsExecSummaryByCichemId(HazardSearchModelsExecSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Returns**: `IReadOnlyList<ModelsExecSummaryResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<ModelsExecSummaryResponse>, HazardSearchModelsExecSummaryByCichemIdError>> HazardSearchModelsExecSummaryByCichemIdAsResult(HazardSearchModelsExecSummaryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardSearchModelsExecSummaryByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardSearchModelsExecSummaryByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/HazardModelsSummary/HazardSearchModelsExecSummaryByCichemIdRequest.cs` |
| `ModelsExecSummaryResponse` | `src/ChemicalInsightsApi/Models/ModelsExecSummaryResponse.cs` |
| `HazardSearchModelsExecSummaryByCichemIdError` | `src/ChemicalInsightsApi/Errors/HazardSearchModelsExecSummaryByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

