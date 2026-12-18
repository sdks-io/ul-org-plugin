<!-- Generated file — do not edit; regenerated with the SDK. -->

# ChemicalProperties — operations

Accessor: `client.ChemicalProperties` · Source: `src/ChemicalInsightsApi/Api/ChemicalProperties.cs` · 2 operations

**Type sources**: the file declaring each type an operation names (`RawError` excluded — see sdk-map.md).

### ChemicalListProperty

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ChemicalListProperty(ChemicalListPropertyRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `ChemicalPropertyListResponse`
- **Result**: `Task<ApiResult<ChemicalPropertyListResponse, ChemicalListPropertyError>> ChemicalListPropertyAsResult(ChemicalListPropertyRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ChemicalListPropertyError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ChemicalListPropertyRequest` | `src/ChemicalInsightsApi/Requests/ChemicalProperties/ChemicalListPropertyRequest.cs` |
| `ChemicalPropertyListResponse` | `src/ChemicalInsightsApi/Models/ChemicalPropertyListResponse.cs` |
| `ChemicalListPropertyError` | `src/ChemicalInsightsApi/Errors/ChemicalListPropertyError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ChemicalSearchPropertyByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ChemicalSearchPropertyByCichemId(ChemicalSearchPropertyByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Query params (wire ← C#)**: `projection` ← `Projection`
- **Returns**: `IReadOnlyList<ChemicalPropertyProjectionResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<ChemicalPropertyProjectionResponse>, ChemicalSearchPropertyByCichemIdError>> ChemicalSearchPropertyByCichemIdAsResult(ChemicalSearchPropertyByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ChemicalSearchPropertyByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ChemicalSearchPropertyByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ChemicalProperties/ChemicalSearchPropertyByCichemIdRequest.cs` |
| `ChemicalPropertiesProjection` | `src/ChemicalInsightsApi/Models/Enums/ChemicalPropertiesProjection.cs` |
| `ChemicalPropertyProjectionResponse` | `src/ChemicalInsightsApi/Models/OneOf/ChemicalPropertyProjectionResponse.cs` |
| `ChemicalSearchPropertyByCichemIdError` | `src/ChemicalInsightsApi/Errors/ChemicalSearchPropertyByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

