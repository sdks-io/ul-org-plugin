<!-- Generated file — do not edit; regenerated with the SDK by r-plugin/scripts/make-r-map.mjs. -->

# ExposureCacheApi — operations

Accessor: `api$exposure_cache_api` · Source: `R/exposure_cache_api.R` · Reference: `docs/ExposureCacheApi.md` · 2 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants cover and are otherwise self-contained. `api` is the `chemicalinsights_api` wrapper (see sdk-map.md). Every signature also has a `<name>_with_http_info()` peer with the same arguments. **Type sources** names the file declaring each generated class an operation mentions.

### api$exposure_cache_api$get_exposure_cache_statuses

Get exposure cache statuses

- **Route**: `GET /exposure/caches`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `get_exposure_cache_statuses(data_file = NULL, ..., .parse = TRUE)`
- **Returns**: list of `CacheStatusResponse` — `get_exposure_cache_statuses()` returns it; `get_exposure_cache_statuses_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `CacheStatusResponse` | `R/cache_status_response.R` |

### api$exposure_cache_api$get_exposure_card_snapshot

Get the exposure card snapshot

- **Route**: `GET /exposure`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `get_exposure_card_snapshot(data_file = NULL, ..., .parse = TRUE)`
- **Returns**: list of `ExposureCardResponse` — `get_exposure_card_snapshot()` returns it; `get_exposure_card_snapshot_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ExposureCardResponse` | `R/exposure_card_response.R` |
