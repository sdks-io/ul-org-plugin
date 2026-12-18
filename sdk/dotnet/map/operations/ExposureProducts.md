<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureProducts — operations

Accessor: `client.ExposureProducts` · Source: `src/ChemicalInsightsApi/Api/ExposureProducts.cs` · 6 operations

**Type sources**: the file declaring each type an operation names (`RawError` excluded — see sdk-map.md).

### ExposureBatchSearchProductCategoryByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureBatchSearchProductCategoryByCichemId(ExposureBatchSearchProductCategoryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Body`
- **Returns**: `ProductCategoryFullSearchResponse`
- **Result**: `Task<ApiResult<ProductCategoryFullSearchResponse, ExposureBatchSearchProductCategoryByCichemIdError>> ExposureBatchSearchProductCategoryByCichemIdAsResult(ExposureBatchSearchProductCategoryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureBatchSearchProductCategoryByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 413, 415, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureBatchSearchProductCategoryByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureProducts/ExposureBatchSearchProductCategoryByCichemIdRequest.cs` |
| `ProductCategoryBatchRequest` | `src/ChemicalInsightsApi/Models/ProductCategoryBatchRequest.cs` |
| `ProductCategoryFullSearchResponse` | `src/ChemicalInsightsApi/Models/ProductCategoryFullSearchResponse.cs` |
| `ExposureBatchSearchProductCategoryByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureBatchSearchProductCategoryByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureBatchSearchProductCompositionByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureBatchSearchProductCompositionByCichemId(ExposureBatchSearchProductCompositionByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Body`
- **Returns**: `ProductCompositionFullSearchResponse`
- **Result**: `Task<ApiResult<ProductCompositionFullSearchResponse, ExposureBatchSearchProductCompositionByCichemIdError>> ExposureBatchSearchProductCompositionByCichemIdAsResult(ExposureBatchSearchProductCompositionByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureBatchSearchProductCompositionByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 413, 415, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureBatchSearchProductCompositionByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureProducts/ExposureBatchSearchProductCompositionByCichemIdRequest.cs` |
| `ProductCompositionBatchRequest` | `src/ChemicalInsightsApi/Models/ProductCompositionBatchRequest.cs` |
| `ProductCompositionFullSearchResponse` | `src/ChemicalInsightsApi/Models/ProductCompositionFullSearchResponse.cs` |
| `ExposureBatchSearchProductCompositionByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureBatchSearchProductCompositionByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureListProductCategory

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureListProductCategory(ExposureListProductCategoryRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `ProductCategoryListResponse`
- **Result**: `Task<ApiResult<ProductCategoryListResponse, ExposureListProductCategoryError>> ExposureListProductCategoryAsResult(ExposureListProductCategoryRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureListProductCategoryError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureListProductCategoryRequest` | `src/ChemicalInsightsApi/Requests/ExposureProducts/ExposureListProductCategoryRequest.cs` |
| `ProductCategoryListResponse` | `src/ChemicalInsightsApi/Models/ProductCategoryListResponse.cs` |
| `ExposureListProductCategoryError` | `src/ChemicalInsightsApi/Errors/ExposureListProductCategoryError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureListProductComposition

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureListProductComposition(ExposureListProductCompositionRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `ProductCompositionListResponse`
- **Result**: `Task<ApiResult<ProductCompositionListResponse, ExposureListProductCompositionError>> ExposureListProductCompositionAsResult(ExposureListProductCompositionRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureListProductCompositionError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureListProductCompositionRequest` | `src/ChemicalInsightsApi/Requests/ExposureProducts/ExposureListProductCompositionRequest.cs` |
| `ProductCompositionListResponse` | `src/ChemicalInsightsApi/Models/ProductCompositionListResponse.cs` |
| `ExposureListProductCompositionError` | `src/ChemicalInsightsApi/Errors/ExposureListProductCompositionError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureSearchProductCategoryByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureSearchProductCategoryByCichemId(ExposureSearchProductCategoryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Returns**: `ProductCategoryResponse`
- **Result**: `Task<ApiResult<ProductCategoryResponse, ExposureSearchProductCategoryByCichemIdError>> ExposureSearchProductCategoryByCichemIdAsResult(ExposureSearchProductCategoryByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureSearchProductCategoryByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureSearchProductCategoryByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureProducts/ExposureSearchProductCategoryByCichemIdRequest.cs` |
| `ProductCategoryResponse` | `src/ChemicalInsightsApi/Models/ProductCategoryResponse.cs` |
| `ExposureSearchProductCategoryByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureSearchProductCategoryByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureSearchProductCompositionByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureSearchProductCompositionByCichemId(ExposureSearchProductCompositionByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Returns**: `ProductCompositionResponse`
- **Result**: `Task<ApiResult<ProductCompositionResponse, ExposureSearchProductCompositionByCichemIdError>> ExposureSearchProductCompositionByCichemIdAsResult(ExposureSearchProductCompositionByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureSearchProductCompositionByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureSearchProductCompositionByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureProducts/ExposureSearchProductCompositionByCichemIdRequest.cs` |
| `ProductCompositionResponse` | `src/ChemicalInsightsApi/Models/ProductCompositionResponse.cs` |
| `ExposureSearchProductCompositionByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureSearchProductCompositionByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

