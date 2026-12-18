<!-- Generated file — do not edit; regenerated with the SDK by r-plugin/scripts/make-r-map.mjs. -->

# ExposureTKSummaryApi — operations

Accessor: `api$exposure_tk_summary_api` · Source: `R/exposure_tk_summary_api.R` · Reference: `docs/ExposureTKSummaryApi.md` · 2 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants cover and are otherwise self-contained. `api` is the `chemicalinsights_api` wrapper (see sdk-map.md). Every signature also has a `<name>_with_http_info()` peer with the same arguments. **Type sources** names the file declaring each generated class an operation mentions.

### api$exposure_tk_summary_api$exposure_list_tk_exec_summary

Get HTTK and IVIVE metrics

- **Route**: `GET /exposure/ivive/tk/exec-summary`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_list_tk_exec_summary(data_file = NULL, ..., .parse = TRUE)`
- **Returns**: list of `HttkMetricsResponse` — `exposure_list_tk_exec_summary()` returns it; `exposure_list_tk_exec_summary_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `HttkMetricsResponse` | `R/httk_metrics_response.R` |

### api$exposure_tk_summary_api$exposure_search_tk_exec_summary_by_cichem_id

Search TK data availability by CiChem ID

- **Route**: `GET /exposure/ivive/tk/exec-summary/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_search_tk_exec_summary_by_cichem_id(cichem_id, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId`
- **Returns**: list of `TkExecSummaryResponse` — `exposure_search_tk_exec_summary_by_cichem_id()` returns it; `exposure_search_tk_exec_summary_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `TkExecSummaryResponse` | `R/tk_exec_summary_response.R` |
