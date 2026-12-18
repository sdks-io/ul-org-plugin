<!-- Generated file — do not edit; regenerated with the SDK. -->

# HazardInVivo — operations

Accessor: `client.hazard_in_vivo` · Source: `chemical_insights_api/apis/hazard_in_vivo.py` · 3 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants table covers and are otherwise self-contained, so chunk at block level. Signatures are the sync parsed spelling; the async and raw spellings take the same parameter names, the async ones typing `request_options` as `AsyncRequestOptionsOrDict` (see sdk-map.md). **Type sources** names the module declaring each type an operation mentions, so resolving a body, return or error payload is a lookup rather than a search; the runtime types `RawError` and `ApiResult` are excluded.

### client.hazard_in_vivo.hazard_batch_search_in_vivo_summary_by_cichem_id

- **Route**: `POST /hazard/in-vivo/summaries/search/by-cichem-id`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_batch_search_in_vivo_summary_by_cichem_id(body: InVivoSummaryBatchByCichemIdRequest | InVivoSummaryBatchByCichemIdRequestDict, *, projection: InVivoSummaryProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `body`
- **Params**: `projection` — query · `body` — JSON body
- **Returns (parsed)**: `InVivoSummaryLookupProjectionResponse`
- **Returns (raw)**: `ApiResult[InVivoSummaryLookupProjectionResponse, HazardBatchSearchInVivoSummaryByCichemIdErrorBody]`
- **Error**: `HazardBatchSearchInVivoSummaryByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 413, 415, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `InVivoSummaryBatchByCichemIdRequest` | `chemical_insights_api/models/in_vivo_summary_batch_by_cichem_id_request.py` |
| `InVivoSummaryBatchByCichemIdRequestDict` | `chemical_insights_api/models/in_vivo_summary_batch_by_cichem_id_request.py` |
| `InVivoSummaryProjectionOrStr` | `chemical_insights_api/models/enums/in_vivo_summary_projection.py` |
| `InVivoSummaryLookupProjectionResponse` | `chemical_insights_api/models/unions/in_vivo_summary_lookup_projection_response.py` |
| `HazardBatchSearchInVivoSummaryByCichemIdErrorBody` | `chemical_insights_api/errors/hazard_batch_search_in_vivo_summary_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_in_vivo.hazard_list_in_vivo_summary

- **Route**: `GET /hazard/in-vivo/summaries`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_list_in_vivo_summary(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `InVivoSummaryListResponse`
- **Returns (raw)**: `ApiResult[InVivoSummaryListResponse, HazardListInVivoSummaryErrorBody]`
- **Error**: `HazardListInVivoSummaryErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `InVivoSummaryListResponse` | `chemical_insights_api/models/in_vivo_summary_list_response.py` |
| `HazardListInVivoSummaryErrorBody` | `chemical_insights_api/errors/hazard_list_in_vivo_summary_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_in_vivo.hazard_search_in_vivo_summary_by_cichem_id

- **Route**: `GET /hazard/in-vivo/summaries/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_search_in_vivo_summary_by_cichem_id(cichem_id: str, *, projection: InVivoSummaryProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns (parsed)**: `InVivoSummaryLookupProjectionResponse`
- **Returns (raw)**: `ApiResult[InVivoSummaryLookupProjectionResponse, HazardSearchInVivoSummaryByCichemIdErrorBody]`
- **Error**: `HazardSearchInVivoSummaryByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `InVivoSummaryProjectionOrStr` | `chemical_insights_api/models/enums/in_vivo_summary_projection.py` |
| `InVivoSummaryLookupProjectionResponse` | `chemical_insights_api/models/unions/in_vivo_summary_lookup_projection_response.py` |
| `HazardSearchInVivoSummaryByCichemIdErrorBody` | `chemical_insights_api/errors/hazard_search_in_vivo_summary_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

