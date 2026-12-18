<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureUseSummary — operations

Accessor: `client.exposure_use_summary` · Source: `chemical_insights_api/apis/exposure_use_summary.py` · 1 operation

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants table covers and are otherwise self-contained, so chunk at block level. Signatures are the sync parsed spelling; the async and raw spellings take the same parameter names, the async ones typing `request_options` as `AsyncRequestOptionsOrDict` (see sdk-map.md). **Type sources** names the module declaring each type an operation mentions, so resolving a body, return or error payload is a lookup rather than a search; the runtime types `RawError` and `ApiResult` are excluded.

### client.exposure_use_summary.exposure_search_use_summary_by_cichem_id

- **Route**: `GET /exposure/use/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_search_use_summary_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId`
- **Returns (parsed)**: `list[UseSummaryResponse]`
- **Returns (raw)**: `ApiResult[list[UseSummaryResponse], ExposureSearchUseSummaryByCichemIdErrorBody]`
- **Error**: `ExposureSearchUseSummaryByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `UseSummaryResponse` | `chemical_insights_api/models/use_summary_response.py` |
| `ExposureSearchUseSummaryByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_search_use_summary_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

