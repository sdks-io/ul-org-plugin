<!-- Generated file — do not edit; regenerated with the SDK by r-plugin/scripts/make-r-map.mjs. -->

# ExposureListPresenceApi — operations

Accessor: `api$exposure_list_presence_api` · Source: `R/exposure_list_presence_api.R` · Reference: `docs/ExposureListPresenceApi.md` · 3 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants cover and are otherwise self-contained. `api` is the `chemicalinsights_api` wrapper (see sdk-map.md). Every signature also has a `<name>_with_http_info()` peer with the same arguments. **Type sources** names the file declaring each generated class an operation mentions.

### api$exposure_list_presence_api$exposure_batch_search_list_presence_by_cichem_id

Batch search list presence data by cichem_id

- **Route**: `POST /exposure/use/list-presence/search/by-cichem-id`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_batch_search_list_presence_by_cichem_id(list_presence_batch_request, data_file = NULL, ..., .parse = TRUE)`
  - required: `list_presence_batch_request` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `list_presence_batch_request` — body, a `ListPresenceBatchRequest` (`ListPresenceBatchRequest$new(...)`) or a JSON string (`application/json`)
- **Returns**: `ListPresenceFullSearchResponse` — `exposure_batch_search_list_presence_by_cichem_id()` returns it; `exposure_batch_search_list_presence_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 413 (ProblemDetail) · 415 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ListPresenceFullSearchResponse` | `R/list_presence_full_search_response.R` |
| `ListPresenceBatchRequest` | `R/list_presence_batch_request.R` |

### api$exposure_list_presence_api$exposure_list_list_presence

List list presence records

- **Route**: `GET /exposure/use/list-presence`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_list_list_presence(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `ListPresenceListResponse` — `exposure_list_list_presence()` returns it; `exposure_list_list_presence_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ListPresenceListResponse` | `R/list_presence_list_response.R` |

### api$exposure_list_presence_api$exposure_search_list_presence_by_cichem_id

Search list presence data by CIChem ID

- **Route**: `GET /exposure/use/list-presence/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_search_list_presence_by_cichem_id(cichem_id, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId`
- **Returns**: `ListPresenceResponse` — `exposure_search_list_presence_by_cichem_id()` returns it; `exposure_search_list_presence_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ListPresenceResponse` | `R/list_presence_response.R` |
