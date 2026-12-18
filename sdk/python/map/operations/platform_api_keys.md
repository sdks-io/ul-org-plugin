<!-- Generated file — do not edit; regenerated with the SDK. -->

# PlatformApiKeys — operations

Accessor: `client.platform_api_keys` · Source: `chemical_insights_api/apis/platform_api_keys.py` · 1 operation

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants table covers and are otherwise self-contained, so chunk at block level. Signatures are the sync parsed spelling; the async and raw spellings take the same parameter names, the async ones typing `request_options` as `AsyncRequestOptionsOrDict` (see sdk-map.md). **Type sources** names the module declaring each type an operation mentions, so resolving a body, return or error payload is a lookup rather than a search; the runtime types `RawError` and `ApiResult` are excluded.

### client.platform_api_keys.request_api_key

- **Route**: `POST /apikey/request`
- **Server**: `default`
- **Signature**: `def request_api_key(body: ApiKeyRequest | ApiKeyRequestDict, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `body`
- **Params**: `body` — JSON body
- **Returns (parsed)**: `ApiKeyRequestResponse`
- **Returns (raw)**: `ApiResult[ApiKeyRequestResponse, RequestApiKeyErrorBody]`
- **Error**: `RequestApiKeyErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 409, 413, 415, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ApiKeyRequest` | `chemical_insights_api/models/api_key_request.py` |
| `ApiKeyRequestDict` | `chemical_insights_api/models/api_key_request.py` |
| `ApiKeyRequestResponse` | `chemical_insights_api/models/api_key_request_response.py` |
| `RequestApiKeyErrorBody` | `chemical_insights_api/errors/request_api_key_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

