<!-- Generated file — do not edit; regenerated with the SDK. -->

# ChemicalReferenceData — operations

Accessor: `client.ChemicalReferenceData` · Source: `src/ChemicalInsightsApi/Api/ChemicalReferenceData.cs` · 2 operations

**Type sources**: the file declaring each type an operation names (`RawError` excluded — see sdk-map.md).

### ChemicalListIdentifierType

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ChemicalListIdentifierType(RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Returns**: `IReadOnlyList<IdentifierTypeResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<IdentifierTypeResponse>, ChemicalListIdentifierTypeError>> ChemicalListIdentifierTypeAsResult(RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ChemicalListIdentifierTypeError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `IdentifierTypeResponse` | `src/ChemicalInsightsApi/Models/IdentifierTypeResponse.cs` |
| `ChemicalListIdentifierTypeError` | `src/ChemicalInsightsApi/Errors/ChemicalListIdentifierTypeError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ChemicalListQcLevel

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ChemicalListQcLevel(RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Returns**: `IReadOnlyList<QcLevelResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<QcLevelResponse>, ChemicalListQcLevelError>> ChemicalListQcLevelAsResult(RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ChemicalListQcLevelError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `QcLevelResponse` | `src/ChemicalInsightsApi/Models/QcLevelResponse.cs` |
| `ChemicalListQcLevelError` | `src/ChemicalInsightsApi/Errors/ChemicalListQcLevelError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

