<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureListPresence — operations

Accessor: `client.ExposureListPresence` · Source: `src/ChemicalInsightsApi/Api/ExposureListPresence.cs` · 3 operations

**Type sources**: the file declaring each type an operation names (`RawError` excluded — see sdk-map.md).

### ExposureBatchSearchListPresenceByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureBatchSearchListPresenceByCichemId(ExposureBatchSearchListPresenceByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Body`
- **Returns**: `ListPresenceFullSearchResponse`
- **Result**: `Task<ApiResult<ListPresenceFullSearchResponse, ExposureBatchSearchListPresenceByCichemIdError>> ExposureBatchSearchListPresenceByCichemIdAsResult(ExposureBatchSearchListPresenceByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureBatchSearchListPresenceByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 413, 415, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureBatchSearchListPresenceByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureListPresence/ExposureBatchSearchListPresenceByCichemIdRequest.cs` |
| `ListPresenceBatchRequest` | `src/ChemicalInsightsApi/Models/ListPresenceBatchRequest.cs` |
| `ListPresenceFullSearchResponse` | `src/ChemicalInsightsApi/Models/ListPresenceFullSearchResponse.cs` |
| `ExposureBatchSearchListPresenceByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureBatchSearchListPresenceByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureListListPresence

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureListListPresence(ExposureListListPresenceRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Query params (wire ← C#)**: `limit` ← `Limit`, `nextCursor` ← `NextCursor`
- **Returns**: `ListPresenceListResponse`
- **Result**: `Task<ApiResult<ListPresenceListResponse, ExposureListListPresenceError>> ExposureListListPresenceAsResult(ExposureListListPresenceRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureListListPresenceError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureListListPresenceRequest` | `src/ChemicalInsightsApi/Requests/ExposureListPresence/ExposureListListPresenceRequest.cs` |
| `ListPresenceListResponse` | `src/ChemicalInsightsApi/Models/ListPresenceListResponse.cs` |
| `ExposureListListPresenceError` | `src/ChemicalInsightsApi/Errors/ExposureListListPresenceError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

### ExposureSearchListPresenceByCichemId

- **Auth**: `options.ApiKeyHeader` OR `options.ApiKeyQuery`
- **Signature**: `ExposureSearchListPresenceByCichemId(ExposureSearchListPresenceByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `CichemId`
- **Returns**: `ListPresenceResponse`
- **Result**: `Task<ApiResult<ListPresenceResponse, ExposureSearchListPresenceByCichemIdError>> ExposureSearchListPresenceByCichemIdAsResult(ExposureSearchListPresenceByCichemIdRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<ExposureSearchListPresenceByCichemIdError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `ExposureSearchListPresenceByCichemIdRequest` | `src/ChemicalInsightsApi/Requests/ExposureListPresence/ExposureSearchListPresenceByCichemIdRequest.cs` |
| `ListPresenceResponse` | `src/ChemicalInsightsApi/Models/ListPresenceResponse.cs` |
| `ExposureSearchListPresenceByCichemIdError` | `src/ChemicalInsightsApi/Errors/ExposureSearchListPresenceByCichemIdError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

