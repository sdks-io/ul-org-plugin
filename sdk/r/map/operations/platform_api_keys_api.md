<!-- Generated file — do not edit; regenerated with the SDK by r-plugin/scripts/make-r-map.mjs. -->

# PlatformAPIKeysApi — operations

Accessor: `api$platform_api_keys_api` · Source: `R/platform_api_keys_api.R` · Reference: `docs/PlatformAPIKeysApi.md` · 1 operation

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants cover and are otherwise self-contained. `api` is the `chemicalinsights_api` wrapper (see sdk-map.md). Every signature also has a `<name>_with_http_info()` peer with the same arguments. **Type sources** names the file declaring each generated class an operation mentions.

### api$platform_api_keys_api$request_api_key

Request an API key

- **Route**: `POST /apikey/request`
- **Auth**: **none** — the API does not require a key
- **Signature**: `request_api_key(api_key_request, data_file = NULL, ..., .parse = TRUE)`
  - required: `api_key_request` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `api_key_request` — body, a `ApiKeyRequest` (`ApiKeyRequest$new(...)`) or a JSON string (`application/json`)
- **Returns**: `ApiKeyRequestResponse` — `request_api_key()` returns it; `request_api_key_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 409 (ProblemDetail) · 413 (ProblemDetail) · 415 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ApiKeyRequestResponse` | `R/api_key_request_response.R` |
| `ApiKeyRequest` | `R/api_key_request.R` |
