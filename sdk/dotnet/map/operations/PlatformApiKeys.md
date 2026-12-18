<!-- Generated file — do not edit; regenerated with the SDK. -->

# PlatformApiKeys — operations

Accessor: `client.PlatformApiKeys` · Source: `src/ChemicalInsightsApi/Api/PlatformApiKeys.cs` · 1 operation

**Type sources**: the file declaring each type an operation names (`RawError` excluded — see sdk-map.md).

### RequestApiKey

- **Signature**: `RequestApiKey(RequestApiKeyRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
  - required: `Body`
- **Returns**: `ApiKeyRequestResponse`
- **Result**: `Task<ApiResult<ApiKeyRequestResponse, RequestApiKeyError>> RequestApiKeyAsResult(RequestApiKeyRequest request, RequestOptions? requestOptions = null, CancellationToken cancellationToken = default)`
- **Error**: `ApiException<RequestApiKeyError>` — **Case A (typed)**
- **Error accessors**: `TryGetProblemDetail([NotNullWhen(true)] out ProblemDetail? value)` [400, 409, 413, 415, 500] · `TryGetRawError([NotNullWhen(true)] out RawError? error)` [fallback]

| Type | Source |
| --- | --- |
| `RequestApiKeyRequest` | `src/ChemicalInsightsApi/Requests/PlatformApiKeys/RequestApiKeyRequest.cs` |
| `ApiKeyRequest` | `src/ChemicalInsightsApi/Models/ApiKeyRequest.cs` |
| `ApiKeyRequestResponse` | `src/ChemicalInsightsApi/Models/ApiKeyRequestResponse.cs` |
| `RequestApiKeyError` | `src/ChemicalInsightsApi/Errors/RequestApiKeyError.cs` |
| `ProblemDetail` | `src/ChemicalInsightsApi/Models/ProblemDetail.cs` |

