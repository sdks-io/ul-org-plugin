<!-- Generated file — do not edit; regenerated with the SDK. -->

# PlatformUiConfig — operations

Accessor: `client.PlatformUiConfig` · Source: `src/ChemicalInsightsApi/Api/PlatformUiConfig.cs` · 5 operations

**Type sources**: the file declaring each type an operation names (`RawError` excluded — see sdk-map.md).

### CreateColumns

- **Signature**: `CreateColumns(CreateColumnsRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `GridKey`, `Body`
- **Returns**: `IReadOnlyList<GridColumnCreatedResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<GridColumnCreatedResponse>, CreateColumnsError>> CreateColumnsAsResult(CreateColumnsRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<CreateColumnsError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 404, 409, 413, 415, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `CreateColumnsRequest` | `src/ChemicalInsightsApi/Requests/PlatformUiConfig/CreateColumnsRequest.cs` |
| `GridColumnConfigRequest` | `src/ChemicalInsightsApi/Models/GridColumnConfigRequest.cs` |
| `GridColumnCreatedResponse` | `src/ChemicalInsightsApi/Models/GridColumnCreatedResponse.cs` |
| `CreateColumnsError` | `src/ChemicalInsightsApi/Errors/CreateColumnsError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### CreateGrid

- **Signature**: `CreateGrid(CreateGridRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Body`
- **Returns**: `GridConfigResponse`
- **Result**: `Task<ApiResult<GridConfigResponse, CreateGridError>> CreateGridAsResult(CreateGridRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<CreateGridError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 409, 413, 415, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `CreateGridRequest` | `src/ChemicalInsightsApi/Requests/PlatformUiConfig/CreateGridRequest.cs` |
| `GridConfigRequest` | `src/ChemicalInsightsApi/Models/GridConfigRequest.cs` |
| `GridConfigResponse` | `src/ChemicalInsightsApi/Models/GridConfigResponse.cs` |
| `CreateGridError` | `src/ChemicalInsightsApi/Errors/CreateGridError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### GetAllHelpContent

- **Signature**: `GetAllHelpContent(RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Returns**: `IReadOnlyList<HelpContentResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<HelpContentResponse>, GetAllHelpContentError>> GetAllHelpContentAsResult(RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<GetAllHelpContentError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HelpContentResponse` | `src/ChemicalInsightsApi/Models/HelpContentResponse.cs` |
| `GetAllHelpContentError` | `src/ChemicalInsightsApi/Errors/GetAllHelpContentError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### GetAllLinkSpecs

- **Signature**: `GetAllLinkSpecs(RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Returns**: `IReadOnlyList<LinkSpecResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<LinkSpecResponse>, GetAllLinkSpecsError>> GetAllLinkSpecsAsResult(RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<GetAllLinkSpecsError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `LinkSpecResponse` | `src/ChemicalInsightsApi/Models/LinkSpecResponse.cs` |
| `GetAllLinkSpecsError` | `src/ChemicalInsightsApi/Errors/GetAllLinkSpecsError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### GetByGridKey

- **Signature**: `GetByGridKey(GetByGridKeyRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `GridKey`
- **Returns**: `GridConfigResponse`
- **Result**: `Task<ApiResult<GridConfigResponse, GetByGridKeyError>> GetByGridKeyAsResult(GetByGridKeyRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<GetByGridKeyError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `GetByGridKeyRequest` | `src/ChemicalInsightsApi/Requests/PlatformUiConfig/GetByGridKeyRequest.cs` |
| `GridConfigResponse` | `src/ChemicalInsightsApi/Models/GridConfigResponse.cs` |
| `GetByGridKeyError` | `src/ChemicalInsightsApi/Errors/GetByGridKeyError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

