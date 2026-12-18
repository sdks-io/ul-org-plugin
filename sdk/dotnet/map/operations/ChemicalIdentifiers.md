<!-- Generated file — do not edit; regenerated with the SDK. -->

# ChemicalIdentifiers — operations

Accessor: `client.ChemicalIdentifiers` · Source: `src/ChemicalInsightsApi/Api/ChemicalIdentifiers.cs` · 1 operation

**Type sources**: the file declaring each type an operation names (`RawError` excluded — see sdk-map.md).

### ChemicalSearchIdentifierByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ChemicalSearchIdentifierByCichemId(ChemicalSearchIdentifierByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Query params (wire ← C#)**: `projection` ← `Projection`
- **Returns**: `IReadOnlyList<ChemicalIdentifierResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<ChemicalIdentifierResponse>, ChemicalSearchIdentifierByCichemIdError>> ChemicalSearchIdentifierByCichemIdAsResult(ChemicalSearchIdentifierByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ChemicalSearchIdentifierByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ChemicalSearchIdentifierByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ChemicalIdentifiers/ChemicalSearchIdentifierByCichemIdRequest.cs` |
| `ChemicalIdentifierProjection` | `src/ChemicalInsightsApi/Models/Enums/ChemicalIdentifierProjection.cs` |
| `ChemicalIdentifierResponse` | `src/ChemicalInsightsApi/Models/OneOf/ChemicalIdentifierResponse.cs` |
| `ChemicalSearchIdentifierByCichemIdError` | `src/ChemicalInsightsApi/Errors/ChemicalSearchIdentifierByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

