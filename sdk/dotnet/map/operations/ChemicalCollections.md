<!-- Generated file — do not edit; regenerated with the SDK. -->

# ChemicalCollections — operations

Accessor: `client.ChemicalCollections` · Source: `src/ChemicalInsightsApi/Api/ChemicalCollections.cs` · 9 operations

**Type sources**: the file declaring each type an operation names (`RawError` excluded — see sdk-map.md).

### ChemicalBatchSearchCollectionById

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ChemicalBatchSearchCollectionById(ChemicalBatchSearchCollectionByIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Body`
- **Returns**: `ChemicalCollectionFullResponse`
- **Result**: `Task<ApiResult<ChemicalCollectionFullResponse, ChemicalBatchSearchCollectionByIdError>> ChemicalBatchSearchCollectionByIdAsResult(ChemicalBatchSearchCollectionByIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ChemicalBatchSearchCollectionByIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 413, 415, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ChemicalBatchSearchCollectionByIdRequest` | `src/ChemicalInsightsApi/Requests/ChemicalCollections/ChemicalBatchSearchCollectionByIdRequest.cs` |
| `ChemicalCollectionByIdRequest` | `src/ChemicalInsightsApi/Models/ChemicalCollectionByIdRequest.cs` |
| `ChemicalCollectionFullResponse` | `src/ChemicalInsightsApi/Models/ChemicalCollectionFullResponse.cs` |
| `ChemicalBatchSearchCollectionByIdError` | `src/ChemicalInsightsApi/Errors/ChemicalBatchSearchCollectionByIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ChemicalBatchSearchCollectionByName

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ChemicalBatchSearchCollectionByName(ChemicalBatchSearchCollectionByNameRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Body`
- **Returns**: `ChemicalCollectionFullResponse`
- **Result**: `Task<ApiResult<ChemicalCollectionFullResponse, ChemicalBatchSearchCollectionByNameError>> ChemicalBatchSearchCollectionByNameAsResult(ChemicalBatchSearchCollectionByNameRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ChemicalBatchSearchCollectionByNameError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 413, 415, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ChemicalBatchSearchCollectionByNameRequest` | `src/ChemicalInsightsApi/Requests/ChemicalCollections/ChemicalBatchSearchCollectionByNameRequest.cs` |
| `ChemicalCollectionByNameRequest` | `src/ChemicalInsightsApi/Models/ChemicalCollectionByNameRequest.cs` |
| `ChemicalCollectionFullResponse` | `src/ChemicalInsightsApi/Models/ChemicalCollectionFullResponse.cs` |
| `ChemicalBatchSearchCollectionByNameError` | `src/ChemicalInsightsApi/Errors/ChemicalBatchSearchCollectionByNameError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ChemicalBatchSearchCollectionChemicalByCollectionGroups

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ChemicalBatchSearchCollectionChemicalByCollectionGroups(ChemicalBatchSearchCollectionChemicalByCollectionGroupsRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Body`
- **Returns**: `IReadOnlyList<CollectionChemicalIntegrateResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<CollectionChemicalIntegrateResponse>, ChemicalBatchSearchCollectionChemicalByCollectionGroupsError>> ChemicalBatchSearchCollectionChemicalByCollectionGroupsAsResult(ChemicalBatchSearchCollectionChemicalByCollectionGroupsRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ChemicalBatchSearchCollectionChemicalByCollectionGroupsError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 413, 415, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ChemicalBatchSearchCollectionChemicalByCollectionGroupsRequest` | `src/ChemicalInsightsApi/Requests/ChemicalCollections/ChemicalBatchSearchCollectionChemicalByCollectionGroupsRequest.cs` |
| `CollectionChemicalIntegrateRequest` | `src/ChemicalInsightsApi/Models/CollectionChemicalIntegrateRequest.cs` |
| `CollectionChemicalIntegrateResponse` | `src/ChemicalInsightsApi/Models/CollectionChemicalIntegrateResponse.cs` |
| `ChemicalBatchSearchCollectionChemicalByCollectionGroupsError` | `src/ChemicalInsightsApi/Errors/ChemicalBatchSearchCollectionChemicalByCollectionGroupsError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ChemicalGetCollectionById

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ChemicalGetCollectionById(ChemicalGetCollectionByIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Id`
- **Returns**: `ChemicalCollectionFullResponse`
- **Result**: `Task<ApiResult<ChemicalCollectionFullResponse, ChemicalGetCollectionByIdError>> ChemicalGetCollectionByIdAsResult(ChemicalGetCollectionByIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ChemicalGetCollectionByIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ChemicalGetCollectionByIdRequest` | `src/ChemicalInsightsApi/Requests/ChemicalCollections/ChemicalGetCollectionByIdRequest.cs` |
| `ChemicalCollectionFullResponse` | `src/ChemicalInsightsApi/Models/ChemicalCollectionFullResponse.cs` |
| `ChemicalGetCollectionByIdError` | `src/ChemicalInsightsApi/Errors/ChemicalGetCollectionByIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ChemicalListCollection

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ChemicalListCollection(ChemicalListCollectionRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `projection` ← `Projection`, `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `ChemicalCollectionsResponse`
- **Result**: `Task<ApiResult<ChemicalCollectionsResponse, ChemicalListCollectionError>> ChemicalListCollectionAsResult(ChemicalListCollectionRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ChemicalListCollectionError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ChemicalListCollectionRequest` | `src/ChemicalInsightsApi/Requests/ChemicalCollections/ChemicalListCollectionRequest.cs` |
| `CollectionCatalogProjection` | `src/ChemicalInsightsApi/Models/Enums/CollectionCatalogProjection.cs` |
| `ChemicalCollectionsResponse` | `src/ChemicalInsightsApi/Models/AnyOf/ChemicalCollectionsResponse.cs` |
| `ChemicalListCollectionError` | `src/ChemicalInsightsApi/Errors/ChemicalListCollectionError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ChemicalListCollectionChemical

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ChemicalListCollectionChemical(ChemicalListCollectionChemicalRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `CollectionChemicalListResponse`
- **Result**: `Task<ApiResult<CollectionChemicalListResponse, ChemicalListCollectionChemicalError>> ChemicalListCollectionChemicalAsResult(ChemicalListCollectionChemicalRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ChemicalListCollectionChemicalError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ChemicalListCollectionChemicalRequest` | `src/ChemicalInsightsApi/Requests/ChemicalCollections/ChemicalListCollectionChemicalRequest.cs` |
| `CollectionChemicalListResponse` | `src/ChemicalInsightsApi/Models/CollectionChemicalListResponse.cs` |
| `ChemicalListCollectionChemicalError` | `src/ChemicalInsightsApi/Errors/ChemicalListCollectionChemicalError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ChemicalSearchCollectionByName

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ChemicalSearchCollectionByName(ChemicalSearchCollectionByNameRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Name`
- **Returns**: `ChemicalCollectionFullResponse`
- **Result**: `Task<ApiResult<ChemicalCollectionFullResponse, ChemicalSearchCollectionByNameError>> ChemicalSearchCollectionByNameAsResult(ChemicalSearchCollectionByNameRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ChemicalSearchCollectionByNameError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ChemicalSearchCollectionByNameRequest` | `src/ChemicalInsightsApi/Requests/ChemicalCollections/ChemicalSearchCollectionByNameRequest.cs` |
| `ChemicalCollectionFullResponse` | `src/ChemicalInsightsApi/Models/ChemicalCollectionFullResponse.cs` |
| `ChemicalSearchCollectionByNameError` | `src/ChemicalInsightsApi/Errors/ChemicalSearchCollectionByNameError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ChemicalSearchCollectionChemicalByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ChemicalSearchCollectionChemicalByCichemId(ChemicalSearchCollectionChemicalByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Query params (wire ← C#)**: `projection` ← `Projection`
- **Returns**: `IReadOnlyList<CollectionChemicalByCichemResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<CollectionChemicalByCichemResponse>, ChemicalSearchCollectionChemicalByCichemIdError>> ChemicalSearchCollectionChemicalByCichemIdAsResult(ChemicalSearchCollectionChemicalByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ChemicalSearchCollectionChemicalByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ChemicalSearchCollectionChemicalByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ChemicalCollections/ChemicalSearchCollectionChemicalByCichemIdRequest.cs` |
| `CollectionChemicalByCichemProjection` | `src/ChemicalInsightsApi/Models/Enums/CollectionChemicalByCichemProjection.cs` |
| `CollectionChemicalByCichemResponse` | `src/ChemicalInsightsApi/Models/OneOf/CollectionChemicalByCichemResponse.cs` |
| `ChemicalSearchCollectionChemicalByCichemIdError` | `src/ChemicalInsightsApi/Errors/ChemicalSearchCollectionChemicalByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ChemicalSearchCollectionChemicalByCollectionId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ChemicalSearchCollectionChemicalByCollectionId(ChemicalSearchCollectionChemicalByCollectionIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CollectionId`
- **Query params (wire ← C#)**: `projection` ← `Projection`
- **Returns**: `IReadOnlyList<CollectionChemicalByCollectionResponse>`
- **Result**: `Task<ApiResult<IReadOnlyList<CollectionChemicalByCollectionResponse>, ChemicalSearchCollectionChemicalByCollectionIdError>> ChemicalSearchCollectionChemicalByCollectionIdAsResult(ChemicalSearchCollectionChemicalByCollectionIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ChemicalSearchCollectionChemicalByCollectionIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ChemicalSearchCollectionChemicalByCollectionIdRequest` | `src/ChemicalInsightsApi/Requests/ChemicalCollections/ChemicalSearchCollectionChemicalByCollectionIdRequest.cs` |
| `CollectionChemicalByCollectionProjection` | `src/ChemicalInsightsApi/Models/Enums/CollectionChemicalByCollectionProjection.cs` |
| `CollectionChemicalByCollectionResponse` | `src/ChemicalInsightsApi/Models/OneOf/CollectionChemicalByCollectionResponse.cs` |
| `ChemicalSearchCollectionChemicalByCollectionIdError` | `src/ChemicalInsightsApi/Errors/ChemicalSearchCollectionChemicalByCollectionIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

