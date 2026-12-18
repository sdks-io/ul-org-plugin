<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureUseDefinitions — operations

Accessor: `client.ExposureUseDefinitions` · Source: `src/ChemicalInsightsApi/Api/ExposureUseDefinitions.cs` · 6 operations

**Type sources**: the file declaring each type an operation names (`RawError` excluded — see sdk-map.md).

### ExposureListFunctionCategoryDefinition

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureListFunctionCategoryDefinition(ExposureListFunctionCategoryDefinitionRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `FunctionCategoryDefinitionListResponse`
- **Result**: `Task<ApiResult<FunctionCategoryDefinitionListResponse, ExposureListFunctionCategoryDefinitionError>> ExposureListFunctionCategoryDefinitionAsResult(ExposureListFunctionCategoryDefinitionRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureListFunctionCategoryDefinitionError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureListFunctionCategoryDefinitionRequest` | `src/ChemicalInsightsApi/Requests/ExposureUseDefinitions/ExposureListFunctionCategoryDefinitionRequest.cs` |
| `FunctionCategoryDefinitionListResponse` | `src/ChemicalInsightsApi/Models/FunctionCategoryDefinitionListResponse.cs` |
| `ExposureListFunctionCategoryDefinitionError` | `src/ChemicalInsightsApi/Errors/ExposureListFunctionCategoryDefinitionError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureListListPresenceKeywordDefinition

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureListListPresenceKeywordDefinition(ExposureListListPresenceKeywordDefinitionRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `ListPresenceKeywordDefinitionListResponse`
- **Result**: `Task<ApiResult<ListPresenceKeywordDefinitionListResponse, ExposureListListPresenceKeywordDefinitionError>> ExposureListListPresenceKeywordDefinitionAsResult(ExposureListListPresenceKeywordDefinitionRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureListListPresenceKeywordDefinitionError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureListListPresenceKeywordDefinitionRequest` | `src/ChemicalInsightsApi/Requests/ExposureUseDefinitions/ExposureListListPresenceKeywordDefinitionRequest.cs` |
| `ListPresenceKeywordDefinitionListResponse` | `src/ChemicalInsightsApi/Models/ListPresenceKeywordDefinitionListResponse.cs` |
| `ExposureListListPresenceKeywordDefinitionError` | `src/ChemicalInsightsApi/Errors/ExposureListListPresenceKeywordDefinitionError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureListPucDefinition

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureListPucDefinition(ExposureListPucDefinitionRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `PucDefinitionListResponse`
- **Result**: `Task<ApiResult<PucDefinitionListResponse, ExposureListPucDefinitionError>> ExposureListPucDefinitionAsResult(ExposureListPucDefinitionRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureListPucDefinitionError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureListPucDefinitionRequest` | `src/ChemicalInsightsApi/Requests/ExposureUseDefinitions/ExposureListPucDefinitionRequest.cs` |
| `PucDefinitionListResponse` | `src/ChemicalInsightsApi/Models/PucDefinitionListResponse.cs` |
| `ExposureListPucDefinitionError` | `src/ChemicalInsightsApi/Errors/ExposureListPucDefinitionError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureSearchFunctionCategoryDefinitionByFunctionCategory

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureSearchFunctionCategoryDefinitionByFunctionCategory(ExposureSearchFunctionCategoryDefinitionByFunctionCategoryRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `FunctionCategory`
- **Returns**: `FunctionCategoryDefinitionDetailSearchResponse`
- **Result**: `Task<ApiResult<FunctionCategoryDefinitionDetailSearchResponse, ExposureSearchFunctionCategoryDefinitionByFunctionCategoryError>> ExposureSearchFunctionCategoryDefinitionByFunctionCategoryAsResult(ExposureSearchFunctionCategoryDefinitionByFunctionCategoryRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureSearchFunctionCategoryDefinitionByFunctionCategoryError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureSearchFunctionCategoryDefinitionByFunctionCategoryRequest` | `src/ChemicalInsightsApi/Requests/ExposureUseDefinitions/ExposureSearchFunctionCategoryDefinitionByFunctionCategoryRequest.cs` |
| `FunctionCategoryDefinitionDetailSearchResponse` | `src/ChemicalInsightsApi/Models/FunctionCategoryDefinitionDetailSearchResponse.cs` |
| `ExposureSearchFunctionCategoryDefinitionByFunctionCategoryError` | `src/ChemicalInsightsApi/Errors/ExposureSearchFunctionCategoryDefinitionByFunctionCategoryError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureSearchListPresenceKeywordDefinitionByKeyword

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureSearchListPresenceKeywordDefinitionByKeyword(ExposureSearchListPresenceKeywordDefinitionByKeywordRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Keyword`
- **Returns**: `ListPresenceKeywordDefinitionDetailSearchResponse`
- **Result**: `Task<ApiResult<ListPresenceKeywordDefinitionDetailSearchResponse, ExposureSearchListPresenceKeywordDefinitionByKeywordError>> ExposureSearchListPresenceKeywordDefinitionByKeywordAsResult(ExposureSearchListPresenceKeywordDefinitionByKeywordRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureSearchListPresenceKeywordDefinitionByKeywordError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureSearchListPresenceKeywordDefinitionByKeywordRequest` | `src/ChemicalInsightsApi/Requests/ExposureUseDefinitions/ExposureSearchListPresenceKeywordDefinitionByKeywordRequest.cs` |
| `ListPresenceKeywordDefinitionDetailSearchResponse` | `src/ChemicalInsightsApi/Models/ListPresenceKeywordDefinitionDetailSearchResponse.cs` |
| `ExposureSearchListPresenceKeywordDefinitionByKeywordError` | `src/ChemicalInsightsApi/Errors/ExposureSearchListPresenceKeywordDefinitionByKeywordError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureSearchPucDefinitionByPucShort

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureSearchPucDefinitionByPucShort(ExposureSearchPucDefinitionByPucShortRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `PucShort`
- **Returns**: `PucDefinitionDetailSearchResponse`
- **Result**: `Task<ApiResult<PucDefinitionDetailSearchResponse, ExposureSearchPucDefinitionByPucShortError>> ExposureSearchPucDefinitionByPucShortAsResult(ExposureSearchPucDefinitionByPucShortRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureSearchPucDefinitionByPucShortError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureSearchPucDefinitionByPucShortRequest` | `src/ChemicalInsightsApi/Requests/ExposureUseDefinitions/ExposureSearchPucDefinitionByPucShortRequest.cs` |
| `PucDefinitionDetailSearchResponse` | `src/ChemicalInsightsApi/Models/PucDefinitionDetailSearchResponse.cs` |
| `ExposureSearchPucDefinitionByPucShortError` | `src/ChemicalInsightsApi/Errors/ExposureSearchPucDefinitionByPucShortError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

