<!-- Generated file — do not edit; regenerated with the SDK by r-plugin/scripts/make-r-map.mjs. -->

# ChemicalIdentifiersApi — operations

Accessor: `api$chemical_identifiers_api` · Source: `R/chemical_identifiers_api.R` · Reference: `docs/ChemicalIdentifiersApi.md` · 1 operation

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants cover and are otherwise self-contained. `api` is the `chemicalinsights_api` wrapper (see sdk-map.md). Every signature also has a `<name>_with_http_info()` peer with the same arguments. **Type sources** names the file declaring each generated class an operation mentions.

### api$chemical_identifiers_api$chemical_search_identifier_by_cichem_id

Search chemical identifiers by cichem id

- **Route**: `GET /chemical/identifiers/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `chemical_search_identifier_by_cichem_id(cichem_id, projection = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns**: list of `ChemicalIdentifierResponse` — `chemical_search_identifier_by_cichem_id()` returns it; `chemical_search_identifier_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses into a **oneOf wrapper**: `$actual_type` names the model it holds (`ChemicalIdentifierFullResponse`, `ChemicalIdentifierHeaderResponse`, `ChemicalIdentifierSynonymsResponse`; `projection` decides which) and `$actual_instance` is that model — read `$data` there, not on the wrapper
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ChemicalIdentifierResponse` | `R/chemical_identifier_response.R` |
