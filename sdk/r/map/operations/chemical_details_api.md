<!-- Generated file — do not edit; regenerated with the SDK by r-plugin/scripts/make-r-map.mjs. -->

# ChemicalDetailsApi — operations

Accessor: `api$chemical_details_api` · Source: `R/chemical_details_api.R` · Reference: `docs/ChemicalDetailsApi.md` · 3 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants cover and are otherwise self-contained. `api` is the `chemicalinsights_api` wrapper (see sdk-map.md). Every signature also has a `<name>_with_http_info()` peer with the same arguments. **Type sources** names the file declaring each generated class an operation mentions.

### api$chemical_details_api$chemical_batch_search_detail_by_cichem_id

Batch search chemical details by cichem ids

- **Route**: `POST /chemical/details/search/by-cichem-id`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `chemical_batch_search_detail_by_cichem_id(chemical_detail_by_cichem_id_batch_request, data_file = NULL, ..., .parse = TRUE)`
  - required: `chemical_detail_by_cichem_id_batch_request` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `chemical_detail_by_cichem_id_batch_request` — body, a `ChemicalDetailByCichemIdBatchRequest` (`ChemicalDetailByCichemIdBatchRequest$new(...)`) or a JSON string (`application/json`)
- **Returns**: `ChemicalDetailLookupResponse` — `chemical_batch_search_detail_by_cichem_id()` returns it; `chemical_batch_search_detail_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 413 (ProblemDetail) · 415 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ChemicalDetailLookupResponse` | `R/chemical_detail_lookup_response.R` |
| `ChemicalDetailByCichemIdBatchRequest` | `R/chemical_detail_by_cichem_id_batch_request.R` |

### api$chemical_details_api$chemical_list_detail

List chemical details

- **Route**: `GET /chemical/details`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `chemical_list_detail(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `ChemicalDetailListResponse` — `chemical_list_detail()` returns it; `chemical_list_detail_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ChemicalDetailListResponse` | `R/chemical_detail_list_response.R` |

### api$chemical_details_api$chemical_search_detail_by_cichem_id

Search chemical details by cichem id

- **Route**: `GET /chemical/details/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `chemical_search_detail_by_cichem_id(cichem_id, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId`
- **Returns**: `ChemicalDetailLookupResponse` — `chemical_search_detail_by_cichem_id()` returns it; `chemical_search_detail_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ChemicalDetailLookupResponse` | `R/chemical_detail_lookup_response.R` |
