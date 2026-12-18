<!-- Generated file — do not edit; regenerated with the SDK. -->

# ChemicalImage — operations

Accessor: `client.ChemicalImage` · Source: `src/ChemicalInsightsApi/Api/ChemicalImage.cs` · 1 operation

**Type sources**: the file declaring each type an operation names (`RawError` excluded — see sdk-map.md).

### ChemicalGetImageByCichemId

- **Signature**: `ChemicalGetImageByCichemId(ChemicalGetImageByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Query params (wire ← C#)**: `type` ← `Type`
- **Returns**: `BinaryContent`
- **Result**: `Task<ApiResult<BinaryContent, ChemicalGetImageByCichemIdError>> ChemicalGetImageByCichemIdAsResult(ChemicalGetImageByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ChemicalGetImageByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 404, 422, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ChemicalGetImageByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ChemicalImage/ChemicalGetImageByCichemIdRequest.cs` |
| `ImageType` | `src/ChemicalInsightsApi/Models/Enums/ImageType.cs` |
| `ChemicalGetImageByCichemIdError` | `src/ChemicalInsightsApi/Errors/ChemicalGetImageByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

