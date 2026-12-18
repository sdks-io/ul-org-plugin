<!-- Generated file — do not edit; regenerated with the SDK. -->

# HazardAssaySc — operations

Accessor: `client.hazard_assay_sc` · Source: `chemical_insights_api/apis/hazard_assay_sc.py` · 12 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants table covers and are otherwise self-contained, so chunk at block level. Signatures are the sync parsed spelling; the async and raw spellings take the same parameter names, the async ones typing `request_options` as `AsyncRequestOptionsOrDict` (see sdk-map.md). **Type sources** names the module declaring each type an operation mentions, so resolving a body, return or error payload is a lookup rather than a search; the runtime types `RawError` and `ApiResult` are excluded.

### client.hazard_assay_sc.hazard_list_sc_all_data

- **Route**: `GET /hazard/targeted-assays/bioactivity/sc`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_list_sc_all_data(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `ScAllDataListResponse`
- **Returns (raw)**: `ApiResult[ScAllDataListResponse, HazardListScAllDataErrorBody]`
- **Error**: `HazardListScAllDataErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ScAllDataListResponse` | `chemical_insights_api/models/sc_all_data_list_response.py` |
| `HazardListScAllDataErrorBody` | `chemical_insights_api/errors/hazard_list_sc_all_data_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assay_sc.hazard_list_sc_representative_sample

- **Route**: `GET /hazard/targeted-assays/bioactivity/sc/representative`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_list_sc_representative_sample(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `ScRepresentativeSampleListResponse`
- **Returns (raw)**: `ApiResult[ScRepresentativeSampleListResponse, HazardListScRepresentativeSampleErrorBody]`
- **Error**: `HazardListScRepresentativeSampleErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ScRepresentativeSampleListResponse` | `chemical_insights_api/models/sc_representative_sample_list_response.py` |
| `HazardListScRepresentativeSampleErrorBody` | `chemical_insights_api/errors/hazard_list_sc_representative_sample_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assay_sc.hazard_list_sc_summary

- **Route**: `GET /hazard/targeted-assays/bioactivity/sc/summary`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_list_sc_summary(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `ScSummaryListResponse`
- **Returns (raw)**: `ApiResult[ScSummaryListResponse, HazardListScSummaryErrorBody]`
- **Error**: `HazardListScSummaryErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ScSummaryListResponse` | `chemical_insights_api/models/sc_summary_list_response.py` |
| `HazardListScSummaryErrorBody` | `chemical_insights_api/errors/hazard_list_sc_summary_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assay_sc.hazard_list_sc_summary_assay_list

- **Route**: `GET /hazard/targeted-assays/bioactivity/sc/summary/assay-list`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_list_sc_summary_assay_list(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `ScSummaryAssayListListResponse`
- **Returns (raw)**: `ApiResult[ScSummaryAssayListListResponse, HazardListScSummaryAssayListErrorBody]`
- **Error**: `HazardListScSummaryAssayListErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ScSummaryAssayListListResponse` | `chemical_insights_api/models/sc_summary_assay_list_list_response.py` |
| `HazardListScSummaryAssayListErrorBody` | `chemical_insights_api/errors/hazard_list_sc_summary_assay_list_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assay_sc.hazard_search_sc_all_data_by_aeid

- **Route**: `GET /hazard/targeted-assays/bioactivity/sc/search/by-aeid/{aeid}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_search_sc_all_data_by_aeid(aeid: int, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `aeid`
- **Params**: `aeid` — path
- **Returns (parsed)**: `ScAllDataSearchResponse`
- **Returns (raw)**: `ApiResult[ScAllDataSearchResponse, HazardSearchScAllDataByAeidErrorBody]`
- **Error**: `HazardSearchScAllDataByAeidErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ScAllDataSearchResponse` | `chemical_insights_api/models/sc_all_data_search_response.py` |
| `HazardSearchScAllDataByAeidErrorBody` | `chemical_insights_api/errors/hazard_search_sc_all_data_by_aeid_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assay_sc.hazard_search_sc_all_data_by_cichem_id

- **Route**: `GET /hazard/targeted-assays/bioactivity/sc/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_search_sc_all_data_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId`
- **Returns (parsed)**: `ScAllDataSearchResponse`
- **Returns (raw)**: `ApiResult[ScAllDataSearchResponse, HazardSearchScAllDataByCichemIdErrorBody]`
- **Error**: `HazardSearchScAllDataByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ScAllDataSearchResponse` | `chemical_insights_api/models/sc_all_data_search_response.py` |
| `HazardSearchScAllDataByCichemIdErrorBody` | `chemical_insights_api/errors/hazard_search_sc_all_data_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assay_sc.hazard_search_sc_representative_sample_by_aeid

- **Route**: `GET /hazard/targeted-assays/bioactivity/sc/representative/search/by-aeid/{aeid}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_search_sc_representative_sample_by_aeid(aeid: int, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `aeid`
- **Params**: `aeid` — path
- **Returns (parsed)**: `ScRepresentativeSampleSearchResponse`
- **Returns (raw)**: `ApiResult[ScRepresentativeSampleSearchResponse, HazardSearchScRepresentativeSampleByAeidErrorBody]`
- **Error**: `HazardSearchScRepresentativeSampleByAeidErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ScRepresentativeSampleSearchResponse` | `chemical_insights_api/models/sc_representative_sample_search_response.py` |
| `HazardSearchScRepresentativeSampleByAeidErrorBody` | `chemical_insights_api/errors/hazard_search_sc_representative_sample_by_aeid_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assay_sc.hazard_search_sc_representative_sample_by_cichem_id

- **Route**: `GET /hazard/targeted-assays/bioactivity/sc/representative/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_search_sc_representative_sample_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId`
- **Returns (parsed)**: `ScRepresentativeSampleSearchResponse`
- **Returns (raw)**: `ApiResult[ScRepresentativeSampleSearchResponse, HazardSearchScRepresentativeSampleByCichemIdErrorBody]`
- **Error**: `HazardSearchScRepresentativeSampleByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ScRepresentativeSampleSearchResponse` | `chemical_insights_api/models/sc_representative_sample_search_response.py` |
| `HazardSearchScRepresentativeSampleByCichemIdErrorBody` | `chemical_insights_api/errors/hazard_search_sc_representative_sample_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assay_sc.hazard_search_sc_summary_assay_list_by_cichem_id

- **Route**: `GET /hazard/targeted-assays/bioactivity/sc/summary/assay-list/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_search_sc_summary_assay_list_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId`
- **Returns (parsed)**: `ScSummaryAssayListSearchResponse`
- **Returns (raw)**: `ApiResult[ScSummaryAssayListSearchResponse, HazardSearchScSummaryAssayListByCichemIdErrorBody]`
- **Error**: `HazardSearchScSummaryAssayListByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ScSummaryAssayListSearchResponse` | `chemical_insights_api/models/sc_summary_assay_list_search_response.py` |
| `HazardSearchScSummaryAssayListByCichemIdErrorBody` | `chemical_insights_api/errors/hazard_search_sc_summary_assay_list_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assay_sc.hazard_search_sc_summary_assay_list_by_id

- **Route**: `GET /hazard/targeted-assays/bioactivity/sc/summary/assay-list/search/by-assay-list-id/{assayListId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_search_sc_summary_assay_list_by_id(assay_list_id: int, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `assay_list_id`
- **Params**: `assay_list_id` — path `assayListId`
- **Returns (parsed)**: `ScSummaryAssayListSearchResponse`
- **Returns (raw)**: `ApiResult[ScSummaryAssayListSearchResponse, HazardSearchScSummaryAssayListByIdErrorBody]`
- **Error**: `HazardSearchScSummaryAssayListByIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ScSummaryAssayListSearchResponse` | `chemical_insights_api/models/sc_summary_assay_list_search_response.py` |
| `HazardSearchScSummaryAssayListByIdErrorBody` | `chemical_insights_api/errors/hazard_search_sc_summary_assay_list_by_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assay_sc.hazard_search_sc_summary_assay_list_by_name

- **Route**: `GET /hazard/targeted-assays/bioactivity/sc/summary/assay-list/search/by-assay-list-name/{assayListName}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_search_sc_summary_assay_list_by_name(assay_list_name: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `assay_list_name`
- **Params**: `assay_list_name` — path `assayListName`
- **Returns (parsed)**: `ScSummaryAssayListSearchResponse`
- **Returns (raw)**: `ApiResult[ScSummaryAssayListSearchResponse, HazardSearchScSummaryAssayListByNameErrorBody]`
- **Error**: `HazardSearchScSummaryAssayListByNameErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ScSummaryAssayListSearchResponse` | `chemical_insights_api/models/sc_summary_assay_list_search_response.py` |
| `HazardSearchScSummaryAssayListByNameErrorBody` | `chemical_insights_api/errors/hazard_search_sc_summary_assay_list_by_name_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assay_sc.hazard_search_sc_summary_by_cichem_id

- **Route**: `GET /hazard/targeted-assays/bioactivity/sc/summary/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_search_sc_summary_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId`
- **Returns (parsed)**: `ScSummarySearchResponse`
- **Returns (raw)**: `ApiResult[ScSummarySearchResponse, HazardSearchScSummaryByCichemIdErrorBody]`
- **Error**: `HazardSearchScSummaryByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ScSummarySearchResponse` | `chemical_insights_api/models/sc_summary_search_response.py` |
| `HazardSearchScSummaryByCichemIdErrorBody` | `chemical_insights_api/errors/hazard_search_sc_summary_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

