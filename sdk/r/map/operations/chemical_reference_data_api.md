<!-- Generated file — do not edit; regenerated with the SDK by r-plugin/scripts/make-r-map.mjs. -->

# ChemicalReferenceDataApi — operations

Accessor: `api$chemical_reference_data_api` · Source: `R/chemical_reference_data_api.R` · Reference: `docs/ChemicalReferenceDataApi.md` · 2 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants cover and are otherwise self-contained. `api` is the `chemicalinsights_api` wrapper (see sdk-map.md). Every signature also has a `<name>_with_http_info()` peer with the same arguments. **Type sources** names the file declaring each generated class an operation mentions.

### api$chemical_reference_data_api$chemical_list_identifier_type

Get all identifier types

- **Route**: `GET /chemical/identifier-types`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `chemical_list_identifier_type(data_file = NULL, ..., .parse = TRUE)`
- **Returns**: list of `IdentifierTypeResponse` — `chemical_list_identifier_type()` returns it; `chemical_list_identifier_type_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `IdentifierTypeResponse` | `R/identifier_type_response.R` |

### api$chemical_reference_data_api$chemical_list_qc_level

Get all QC levels

- **Route**: `GET /chemical/qc-level`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `chemical_list_qc_level(data_file = NULL, ..., .parse = TRUE)`
- **Returns**: list of `QcLevelResponse` — `chemical_list_qc_level()` returns it; `chemical_list_qc_level_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `QcLevelResponse` | `R/qc_level_response.R` |
