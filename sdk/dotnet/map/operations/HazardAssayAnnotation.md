<!-- Generated file — do not edit; regenerated with the SDK. -->

# HazardAssayAnnotation — operations

Accessor: `client.HazardAssayAnnotation` · Source: `src/ChemicalInsightsApi/Api/HazardAssayAnnotation.cs` · 9 operations

**Type sources**: the file declaring each type an operation names (`RawError` excluded — see sdk-map.md).

### HazardListAssayAnnotation

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardListAssayAnnotation(HazardListAssayAnnotationRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `AssayAnnotationListResponse`
- **Result**: `Task<ApiResult<AssayAnnotationListResponse, HazardListAssayAnnotationError>> HazardListAssayAnnotationAsResult(HazardListAssayAnnotationRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardListAssayAnnotationError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardListAssayAnnotationRequest` | `src/ChemicalInsightsApi/Requests/HazardAssayAnnotation/HazardListAssayAnnotationRequest.cs` |
| `AssayAnnotationListResponse` | `src/ChemicalInsightsApi/Models/AssayAnnotationListResponse.cs` |
| `HazardListAssayAnnotationError` | `src/ChemicalInsightsApi/Errors/HazardListAssayAnnotationError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardListAssayList

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardListAssayList(HazardListAssayListRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `AssayListListResponse`
- **Result**: `Task<ApiResult<AssayListListResponse, HazardListAssayListError>> HazardListAssayListAsResult(HazardListAssayListRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardListAssayListError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardListAssayListRequest` | `src/ChemicalInsightsApi/Requests/HazardAssayAnnotation/HazardListAssayListRequest.cs` |
| `AssayListListResponse` | `src/ChemicalInsightsApi/Models/AssayListListResponse.cs` |
| `HazardListAssayListError` | `src/ChemicalInsightsApi/Errors/HazardListAssayListError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardSearchAssayAnnotationByAeid

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardSearchAssayAnnotationByAeid(HazardSearchAssayAnnotationByAeidRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Aeid`
- **Returns**: `AssayAnnotationSearchResponse`
- **Result**: `Task<ApiResult<AssayAnnotationSearchResponse, HazardSearchAssayAnnotationByAeidError>> HazardSearchAssayAnnotationByAeidAsResult(HazardSearchAssayAnnotationByAeidRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardSearchAssayAnnotationByAeidError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardSearchAssayAnnotationByAeidRequest` | `src/ChemicalInsightsApi/Requests/HazardAssayAnnotation/HazardSearchAssayAnnotationByAeidRequest.cs` |
| `AssayAnnotationSearchResponse` | `src/ChemicalInsightsApi/Models/AssayAnnotationSearchResponse.cs` |
| `HazardSearchAssayAnnotationByAeidError` | `src/ChemicalInsightsApi/Errors/HazardSearchAssayAnnotationByAeidError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardSearchAssayAnnotationByAssayName

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardSearchAssayAnnotationByAssayName(HazardSearchAssayAnnotationByAssayNameRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `AssayName`
- **Returns**: `AssayAnnotationSearchResponse`
- **Result**: `Task<ApiResult<AssayAnnotationSearchResponse, HazardSearchAssayAnnotationByAssayNameError>> HazardSearchAssayAnnotationByAssayNameAsResult(HazardSearchAssayAnnotationByAssayNameRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardSearchAssayAnnotationByAssayNameError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardSearchAssayAnnotationByAssayNameRequest` | `src/ChemicalInsightsApi/Requests/HazardAssayAnnotation/HazardSearchAssayAnnotationByAssayNameRequest.cs` |
| `AssayAnnotationSearchResponse` | `src/ChemicalInsightsApi/Models/AssayAnnotationSearchResponse.cs` |
| `HazardSearchAssayAnnotationByAssayNameError` | `src/ChemicalInsightsApi/Errors/HazardSearchAssayAnnotationByAssayNameError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardSearchAssayAnnotationByNcbiTaxonId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardSearchAssayAnnotationByNcbiTaxonId(HazardSearchAssayAnnotationByNcbiTaxonIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `NcbiTaxonId`
- **Returns**: `AssayAnnotationSearchResponse`
- **Result**: `Task<ApiResult<AssayAnnotationSearchResponse, HazardSearchAssayAnnotationByNcbiTaxonIdError>> HazardSearchAssayAnnotationByNcbiTaxonIdAsResult(HazardSearchAssayAnnotationByNcbiTaxonIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardSearchAssayAnnotationByNcbiTaxonIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardSearchAssayAnnotationByNcbiTaxonIdRequest` | `src/ChemicalInsightsApi/Requests/HazardAssayAnnotation/HazardSearchAssayAnnotationByNcbiTaxonIdRequest.cs` |
| `AssayAnnotationSearchResponse` | `src/ChemicalInsightsApi/Models/AssayAnnotationSearchResponse.cs` |
| `HazardSearchAssayAnnotationByNcbiTaxonIdError` | `src/ChemicalInsightsApi/Errors/HazardSearchAssayAnnotationByNcbiTaxonIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardSearchAssayAnnotationByOfficialSymbol

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardSearchAssayAnnotationByOfficialSymbol(HazardSearchAssayAnnotationByOfficialSymbolRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Symbol`
- **Returns**: `AssayAnnotationSearchResponse`
- **Result**: `Task<ApiResult<AssayAnnotationSearchResponse, HazardSearchAssayAnnotationByOfficialSymbolError>> HazardSearchAssayAnnotationByOfficialSymbolAsResult(HazardSearchAssayAnnotationByOfficialSymbolRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardSearchAssayAnnotationByOfficialSymbolError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardSearchAssayAnnotationByOfficialSymbolRequest` | `src/ChemicalInsightsApi/Requests/HazardAssayAnnotation/HazardSearchAssayAnnotationByOfficialSymbolRequest.cs` |
| `AssayAnnotationSearchResponse` | `src/ChemicalInsightsApi/Models/AssayAnnotationSearchResponse.cs` |
| `HazardSearchAssayAnnotationByOfficialSymbolError` | `src/ChemicalInsightsApi/Errors/HazardSearchAssayAnnotationByOfficialSymbolError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardSearchAssayAnnotationByTissue

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardSearchAssayAnnotationByTissue(HazardSearchAssayAnnotationByTissueRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Tissue`
- **Returns**: `AssayAnnotationSearchResponse`
- **Result**: `Task<ApiResult<AssayAnnotationSearchResponse, HazardSearchAssayAnnotationByTissueError>> HazardSearchAssayAnnotationByTissueAsResult(HazardSearchAssayAnnotationByTissueRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardSearchAssayAnnotationByTissueError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardSearchAssayAnnotationByTissueRequest` | `src/ChemicalInsightsApi/Requests/HazardAssayAnnotation/HazardSearchAssayAnnotationByTissueRequest.cs` |
| `AssayAnnotationSearchResponse` | `src/ChemicalInsightsApi/Models/AssayAnnotationSearchResponse.cs` |
| `HazardSearchAssayAnnotationByTissueError` | `src/ChemicalInsightsApi/Errors/HazardSearchAssayAnnotationByTissueError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardSearchAssayListByAeid

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardSearchAssayListByAeid(HazardSearchAssayListByAeidRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Aeid`
- **Returns**: `AssayListSearchResponse`
- **Result**: `Task<ApiResult<AssayListSearchResponse, HazardSearchAssayListByAeidError>> HazardSearchAssayListByAeidAsResult(HazardSearchAssayListByAeidRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardSearchAssayListByAeidError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardSearchAssayListByAeidRequest` | `src/ChemicalInsightsApi/Requests/HazardAssayAnnotation/HazardSearchAssayListByAeidRequest.cs` |
| `AssayListSearchResponse` | `src/ChemicalInsightsApi/Models/AssayListSearchResponse.cs` |
| `HazardSearchAssayListByAeidError` | `src/ChemicalInsightsApi/Errors/HazardSearchAssayListByAeidError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### HazardSearchAssayListByName

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `HazardSearchAssayListByName(HazardSearchAssayListByNameRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Name`
- **Returns**: `AssayListSearchResponse`
- **Result**: `Task<ApiResult<AssayListSearchResponse, HazardSearchAssayListByNameError>> HazardSearchAssayListByNameAsResult(HazardSearchAssayListByNameRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<HazardSearchAssayListByNameError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `HazardSearchAssayListByNameRequest` | `src/ChemicalInsightsApi/Requests/HazardAssayAnnotation/HazardSearchAssayListByNameRequest.cs` |
| `AssayListSearchResponse` | `src/ChemicalInsightsApi/Models/AssayListSearchResponse.cs` |
| `HazardSearchAssayListByNameError` | `src/ChemicalInsightsApi/Errors/HazardSearchAssayListByNameError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

