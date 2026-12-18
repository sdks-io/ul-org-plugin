<!-- Generated file — do not edit; regenerated with the SDK. -->

# HazardAssayBioactivity — operations

Accessor: `client.hazard_assay_bioactivity` · Source: `chemical_insights_api/apis/hazard_assay_bioactivity.py` · 11 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants table covers and are otherwise self-contained, so chunk at block level. Signatures are the sync parsed spelling; the async and raw spellings take the same parameter names, the async ones typing `request_options` as `AsyncRequestOptionsOrDict` (see sdk-map.md). **Type sources** names the module declaring each type an operation mentions, so resolving a body, return or error payload is a lookup rather than a search; the runtime types `RawError` and `ApiResult` are excluded.

### client.hazard_assay_bioactivity.hazard_list_bioactivity

- **Route**: `GET /hazard/targeted-assays/bioactivity`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_list_bioactivity(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `BioactivityListResponse`
- **Returns (raw)**: `ApiResult[BioactivityListResponse, HazardListBioactivityErrorBody]`
- **Error**: `HazardListBioactivityErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `BioactivityListResponse` | `chemical_insights_api/models/bioactivity_list_response.py` |
| `HazardListBioactivityErrorBody` | `chemical_insights_api/errors/hazard_list_bioactivity_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assay_bioactivity.hazard_list_bioactivity_assay_list

- **Route**: `GET /hazard/targeted-assays/bioactivity/assay-list`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_list_bioactivity_assay_list(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `BioactivityAssayListListResponse`
- **Returns (raw)**: `ApiResult[BioactivityAssayListListResponse, HazardListBioactivityAssayListErrorBody]`
- **Error**: `HazardListBioactivityAssayListErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `BioactivityAssayListListResponse` | `chemical_insights_api/models/bioactivity_assay_list_list_response.py` |
| `HazardListBioactivityAssayListErrorBody` | `chemical_insights_api/errors/hazard_list_bioactivity_assay_list_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assay_bioactivity.hazard_list_bioactivity_summary

- **Route**: `GET /hazard/targeted-assays/bioactivity/summary`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_list_bioactivity_summary(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `BioactivitySummaryListResponse`
- **Returns (raw)**: `ApiResult[BioactivitySummaryListResponse, HazardListBioactivitySummaryErrorBody]`
- **Error**: `HazardListBioactivitySummaryErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `BioactivitySummaryListResponse` | `chemical_insights_api/models/bioactivity_summary_list_response.py` |
| `HazardListBioactivitySummaryErrorBody` | `chemical_insights_api/errors/hazard_list_bioactivity_summary_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assay_bioactivity.hazard_list_bioactivity_summary_assay_list

- **Route**: `GET /hazard/targeted-assays/bioactivity/summary/assay-list`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_list_bioactivity_summary_assay_list(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `BioactivitySummaryAssayListListResponse`
- **Returns (raw)**: `ApiResult[BioactivitySummaryAssayListListResponse, HazardListBioactivitySummaryAssayListErrorBody]`
- **Error**: `HazardListBioactivitySummaryAssayListErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `BioactivitySummaryAssayListListResponse` | `chemical_insights_api/models/bioactivity_summary_assay_list_list_response.py` |
| `HazardListBioactivitySummaryAssayListErrorBody` | `chemical_insights_api/errors/hazard_list_bioactivity_summary_assay_list_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assay_bioactivity.hazard_list_minimum_bioactivity

- **Route**: `GET /hazard/targeted-assays/bioactivity/minimum`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_list_minimum_bioactivity(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `MinimumBioactivityListResponse`
- **Returns (raw)**: `ApiResult[MinimumBioactivityListResponse, HazardListMinimumBioactivityErrorBody]`
- **Error**: `HazardListMinimumBioactivityErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `MinimumBioactivityListResponse` | `chemical_insights_api/models/minimum_bioactivity_list_response.py` |
| `HazardListMinimumBioactivityErrorBody` | `chemical_insights_api/errors/hazard_list_minimum_bioactivity_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assay_bioactivity.hazard_search_bioactivity_assay_list_by_cichem_id

- **Route**: `GET /hazard/targeted-assays/bioactivity/assay-list/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_search_bioactivity_assay_list_by_cichem_id(cichem_id: str, *, projection: BioactivityAssayListProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns (parsed)**: `BioactivityAssayListProjectionResponse`
- **Returns (raw)**: `ApiResult[BioactivityAssayListProjectionResponse, HazardSearchBioactivityAssayListByCichemIdErrorBody]`
- **Error**: `HazardSearchBioactivityAssayListByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `BioactivityAssayListProjectionOrStr` | `chemical_insights_api/models/enums/bioactivity_assay_list_projection.py` |
| `BioactivityAssayListProjectionResponse` | `chemical_insights_api/models/unions/bioactivity_assay_list_projection_response.py` |
| `HazardSearchBioactivityAssayListByCichemIdErrorBody` | `chemical_insights_api/errors/hazard_search_bioactivity_assay_list_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assay_bioactivity.hazard_search_bioactivity_by_aeid

- **Route**: `GET /hazard/targeted-assays/bioactivity/search/by-aeid/{aeid}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_search_bioactivity_by_aeid(aeid: int, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `aeid`
- **Params**: `aeid` — path
- **Returns (parsed)**: `BioactivitySearchResponse`
- **Returns (raw)**: `ApiResult[BioactivitySearchResponse, HazardSearchBioactivityByAeidErrorBody]`
- **Error**: `HazardSearchBioactivityByAeidErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `BioactivitySearchResponse` | `chemical_insights_api/models/bioactivity_search_response.py` |
| `HazardSearchBioactivityByAeidErrorBody` | `chemical_insights_api/errors/hazard_search_bioactivity_by_aeid_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assay_bioactivity.hazard_search_bioactivity_by_cichem_id

- **Route**: `GET /hazard/targeted-assays/bioactivity/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_search_bioactivity_by_cichem_id(cichem_id: str, *, projection: BioactivityProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns (parsed)**: `BioactivityProjectionResponse`
- **Returns (raw)**: `ApiResult[BioactivityProjectionResponse, HazardSearchBioactivityByCichemIdErrorBody]`
- **Error**: `HazardSearchBioactivityByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `BioactivityProjectionOrStr` | `chemical_insights_api/models/enums/bioactivity_projection.py` |
| `BioactivityProjectionResponse` | `chemical_insights_api/models/unions/bioactivity_projection_response.py` |
| `HazardSearchBioactivityByCichemIdErrorBody` | `chemical_insights_api/errors/hazard_search_bioactivity_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assay_bioactivity.hazard_search_bioactivity_summary_assay_list_by_cichem_id

- **Route**: `GET /hazard/targeted-assays/bioactivity/summary/assay-list/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_search_bioactivity_summary_assay_list_by_cichem_id(cichem_id: str, *, projection: BioactivitySummaryAssayListProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns (parsed)**: `BioactivitySummaryAssayListProjectionResponse`
- **Returns (raw)**: `ApiResult[BioactivitySummaryAssayListProjectionResponse, HazardSearchBioactivitySummaryAssayListByCichemIdErrorBody]`
- **Error**: `HazardSearchBioactivitySummaryAssayListByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `BioactivitySummaryAssayListProjectionOrStr` | `chemical_insights_api/models/enums/bioactivity_summary_assay_list_projection.py` |
| `BioactivitySummaryAssayListProjectionResponse` | `chemical_insights_api/models/unions/bioactivity_summary_assay_list_projection_response.py` |
| `HazardSearchBioactivitySummaryAssayListByCichemIdErrorBody` | `chemical_insights_api/errors/hazard_search_bioactivity_summary_assay_list_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assay_bioactivity.hazard_search_bioactivity_summary_by_cichem_id

- **Route**: `GET /hazard/targeted-assays/bioactivity/summary/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_search_bioactivity_summary_by_cichem_id(cichem_id: str, *, projection: BioactivitySummaryProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns (parsed)**: `BioactivitySummaryProjectionResponse`
- **Returns (raw)**: `ApiResult[BioactivitySummaryProjectionResponse, HazardSearchBioactivitySummaryByCichemIdErrorBody]`
- **Error**: `HazardSearchBioactivitySummaryByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `BioactivitySummaryProjectionOrStr` | `chemical_insights_api/models/enums/bioactivity_summary_projection.py` |
| `BioactivitySummaryProjectionResponse` | `chemical_insights_api/models/unions/bioactivity_summary_projection_response.py` |
| `HazardSearchBioactivitySummaryByCichemIdErrorBody` | `chemical_insights_api/errors/hazard_search_bioactivity_summary_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assay_bioactivity.hazard_search_minimum_bioactivity_by_cichem_id

- **Route**: `GET /hazard/targeted-assays/bioactivity/minimum/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_search_minimum_bioactivity_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId`
- **Returns (parsed)**: `MinimumBioactivitySearchResponse`
- **Returns (raw)**: `ApiResult[MinimumBioactivitySearchResponse, HazardSearchMinimumBioactivityByCichemIdErrorBody]`
- **Error**: `HazardSearchMinimumBioactivityByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `MinimumBioactivitySearchResponse` | `chemical_insights_api/models/minimum_bioactivity_search_response.py` |
| `HazardSearchMinimumBioactivityByCichemIdErrorBody` | `chemical_insights_api/errors/hazard_search_minimum_bioactivity_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

