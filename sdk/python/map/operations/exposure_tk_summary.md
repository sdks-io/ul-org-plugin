<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureTkSummary — operations

Accessor: `client.exposure_tk_summary` · Source: `chemical_insights_api/apis/exposure_tk_summary.py` · 2 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants table covers and are otherwise self-contained, so chunk at block level. Signatures are the sync parsed spelling; the async and raw spellings take the same parameter names, the async ones typing `request_options` as `AsyncRequestOptionsOrDict` (see sdk-map.md). **Type sources** names the module declaring each type an operation mentions, so resolving a body, return or error payload is a lookup rather than a search; the runtime types `RawError` and `ApiResult` are excluded.

### client.exposure_tk_summary.exposure_list_tk_exec_summary

- **Route**: `GET /exposure/ivive/tk/exec-summary`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_list_tk_exec_summary(*, request_options: RequestOptionsOrDict | None = None)`
- **Returns (parsed)**: `list[HttkMetricsResponse]`
- **Returns (raw)**: `ApiResult[list[HttkMetricsResponse], ExposureListTkExecSummaryErrorBody]`
- **Error**: `ExposureListTkExecSummaryErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `HttkMetricsResponse` | `chemical_insights_api/models/httk_metrics_response.py` |
| `ExposureListTkExecSummaryErrorBody` | `chemical_insights_api/errors/exposure_list_tk_exec_summary_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_tk_summary.exposure_search_tk_exec_summary_by_cichem_id

- **Route**: `GET /exposure/ivive/tk/exec-summary/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_search_tk_exec_summary_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId`
- **Returns (parsed)**: `list[TkExecSummaryResponse]`
- **Returns (raw)**: `ApiResult[list[TkExecSummaryResponse], ExposureSearchTkExecSummaryByCichemIdErrorBody]`
- **Error**: `ExposureSearchTkExecSummaryByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `TkExecSummaryResponse` | `chemical_insights_api/models/tk_exec_summary_response.py` |
| `ExposureSearchTkExecSummaryByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_search_tk_exec_summary_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

