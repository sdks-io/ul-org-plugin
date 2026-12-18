<!-- Generated file — do not edit; regenerated with the SDK by r-plugin/scripts/make-r-map.mjs. -->

# ChemicalPropertiesApi — operations

Accessor: `api$chemical_properties_api` · Source: `R/chemical_properties_api.R` · Reference: `docs/ChemicalPropertiesApi.md` · 2 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants cover and are otherwise self-contained. `api` is the `chemicalinsights_api` wrapper (see sdk-map.md). Every signature also has a `<name>_with_http_info()` peer with the same arguments. **Type sources** names the file declaring each generated class an operation mentions.

### api$chemical_properties_api$chemical_list_property

List raw chemical properties

- **Route**: `GET /chemical/properties`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `chemical_list_property(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `ChemicalPropertyListResponse` — `chemical_list_property()` returns it; `chemical_list_property_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: unparseable — the model cannot hold the body (found against production); call with `.parse = FALSE`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ChemicalPropertyListResponse` | `R/chemical_property_list_response.R` |

### api$chemical_properties_api$chemical_search_property_by_cichem_id

Get chemical properties by cichem_id

- **Route**: `GET /chemical/properties/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `chemical_search_property_by_cichem_id(cichem_id, projection = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns**: list of `ChemicalPropertyProjectionResponse` — `chemical_search_property_by_cichem_id()` returns it; `chemical_search_property_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: unparseable — the model cannot hold the body (found against production); call with `.parse = FALSE`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ChemicalPropertyProjectionResponse` | `R/chemical_property_projection_response.R` |
