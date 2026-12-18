<!-- Generated file — do not edit; regenerated with the SDK. -->

# HazardAssayMc — operations

Accessor: `client.hazard_assay_mc` · Source: `chemical_insights_api/apis/hazard_assay_mc.py` · 12 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants table covers and are otherwise self-contained, so chunk at block level. Signatures are the sync parsed spelling; the async and raw spellings take the same parameter names, the async ones typing `request_options` as `AsyncRequestOptionsOrDict` (see sdk-map.md). **Type sources** names the module declaring each type an operation mentions, so resolving a body, return or error payload is a lookup rather than a search; the runtime types `RawError` and `ApiResult` are excluded.

### client.hazard_assay_mc.hazard_list_mc_all_data

- **Route**: `GET /hazard/targeted-assays/bioactivity/mc`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_list_mc_all_data(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `McAllDataListResponse`
- **Returns (raw)**: `ApiResult[McAllDataListResponse, HazardListMcAllDataErrorBody]`
- **Error**: `HazardListMcAllDataErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `McAllDataListResponse` | `chemical_insights_api/models/mc_all_data_list_response.py` |
| `HazardListMcAllDataErrorBody` | `chemical_insights_api/errors/hazard_list_mc_all_data_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assay_mc.hazard_list_mc_representative_sample

- **Route**: `GET /hazard/targeted-assays/bioactivity/mc/representative`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_list_mc_representative_sample(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `McRepresentativeSampleListResponse`
- **Returns (raw)**: `ApiResult[McRepresentativeSampleListResponse, HazardListMcRepresentativeSampleErrorBody]`
- **Error**: `HazardListMcRepresentativeSampleErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `McRepresentativeSampleListResponse` | `chemical_insights_api/models/mc_representative_sample_list_response.py` |
| `HazardListMcRepresentativeSampleErrorBody` | `chemical_insights_api/errors/hazard_list_mc_representative_sample_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assay_mc.hazard_list_mc_summary

- **Route**: `GET /hazard/targeted-assays/bioactivity/mc/summary`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_list_mc_summary(*, projection: McSummaryProjectionOrStr | None = None, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `projection` — query · `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `McSummaryProjectionResponse`
- **Returns (raw)**: `ApiResult[McSummaryProjectionResponse, HazardListMcSummaryErrorBody]`
- **Error**: `HazardListMcSummaryErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `McSummaryProjectionOrStr` | `chemical_insights_api/models/enums/mc_summary_projection.py` |
| `McSummaryProjectionResponse` | `chemical_insights_api/models/unions/mc_summary_projection_response.py` |
| `HazardListMcSummaryErrorBody` | `chemical_insights_api/errors/hazard_list_mc_summary_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assay_mc.hazard_list_mc_summary_assay_list

- **Route**: `GET /hazard/targeted-assays/bioactivity/mc/summary/assay-list`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_list_mc_summary_assay_list(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `McSummaryAssayListListResponse`
- **Returns (raw)**: `ApiResult[McSummaryAssayListListResponse, HazardListMcSummaryAssayListErrorBody]`
- **Error**: `HazardListMcSummaryAssayListErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `McSummaryAssayListListResponse` | `chemical_insights_api/models/mc_summary_assay_list_list_response.py` |
| `HazardListMcSummaryAssayListErrorBody` | `chemical_insights_api/errors/hazard_list_mc_summary_assay_list_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assay_mc.hazard_search_mc_all_data_by_aeid

- **Route**: `GET /hazard/targeted-assays/bioactivity/mc/search/by-aeid/{aeid}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_search_mc_all_data_by_aeid(aeid: int, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `aeid`
- **Params**: `aeid` — path
- **Returns (parsed)**: `McAllDataSearchResponse`
- **Returns (raw)**: `ApiResult[McAllDataSearchResponse, HazardSearchMcAllDataByAeidErrorBody]`
- **Error**: `HazardSearchMcAllDataByAeidErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `McAllDataSearchResponse` | `chemical_insights_api/models/mc_all_data_search_response.py` |
| `HazardSearchMcAllDataByAeidErrorBody` | `chemical_insights_api/errors/hazard_search_mc_all_data_by_aeid_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assay_mc.hazard_search_mc_all_data_by_cichem_id

- **Route**: `GET /hazard/targeted-assays/bioactivity/mc/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_search_mc_all_data_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId`
- **Returns (parsed)**: `McAllDataSearchResponse`
- **Returns (raw)**: `ApiResult[McAllDataSearchResponse, HazardSearchMcAllDataByCichemIdErrorBody]`
- **Error**: `HazardSearchMcAllDataByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `McAllDataSearchResponse` | `chemical_insights_api/models/mc_all_data_search_response.py` |
| `HazardSearchMcAllDataByCichemIdErrorBody` | `chemical_insights_api/errors/hazard_search_mc_all_data_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assay_mc.hazard_search_mc_representative_sample_by_aeid

- **Route**: `GET /hazard/targeted-assays/bioactivity/mc/representative/search/by-aeid/{aeid}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_search_mc_representative_sample_by_aeid(aeid: int, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `aeid`
- **Params**: `aeid` — path
- **Returns (parsed)**: `McRepresentativeSampleSearchResponse`
- **Returns (raw)**: `ApiResult[McRepresentativeSampleSearchResponse, HazardSearchMcRepresentativeSampleByAeidErrorBody]`
- **Error**: `HazardSearchMcRepresentativeSampleByAeidErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `McRepresentativeSampleSearchResponse` | `chemical_insights_api/models/mc_representative_sample_search_response.py` |
| `HazardSearchMcRepresentativeSampleByAeidErrorBody` | `chemical_insights_api/errors/hazard_search_mc_representative_sample_by_aeid_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assay_mc.hazard_search_mc_representative_sample_by_cichem_id

- **Route**: `GET /hazard/targeted-assays/bioactivity/mc/representative/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_search_mc_representative_sample_by_cichem_id(cichem_id: str, *, projection: McRepresentativeSampleProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns (parsed)**: `McRepresentativeSampleProjectionResponse`
- **Returns (raw)**: `ApiResult[McRepresentativeSampleProjectionResponse, HazardSearchMcRepresentativeSampleByCichemIdErrorBody]`
- **Error**: `HazardSearchMcRepresentativeSampleByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `McRepresentativeSampleProjectionOrStr` | `chemical_insights_api/models/enums/mc_representative_sample_projection.py` |
| `McRepresentativeSampleProjectionResponse` | `chemical_insights_api/models/unions/mc_representative_sample_projection_response.py` |
| `HazardSearchMcRepresentativeSampleByCichemIdErrorBody` | `chemical_insights_api/errors/hazard_search_mc_representative_sample_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assay_mc.hazard_search_mc_summary_assay_list_by_cichem_id

- **Route**: `GET /hazard/targeted-assays/bioactivity/mc/summary/assay-list/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_search_mc_summary_assay_list_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId`
- **Returns (parsed)**: `McSummaryAssayListSearchResponse`
- **Returns (raw)**: `ApiResult[McSummaryAssayListSearchResponse, HazardSearchMcSummaryAssayListByCichemIdErrorBody]`
- **Error**: `HazardSearchMcSummaryAssayListByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `McSummaryAssayListSearchResponse` | `chemical_insights_api/models/mc_summary_assay_list_search_response.py` |
| `HazardSearchMcSummaryAssayListByCichemIdErrorBody` | `chemical_insights_api/errors/hazard_search_mc_summary_assay_list_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assay_mc.hazard_search_mc_summary_assay_list_by_id

- **Route**: `GET /hazard/targeted-assays/bioactivity/mc/summary/assay-list/search/by-assay-list-id/{assayListId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_search_mc_summary_assay_list_by_id(assay_list_id: int, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `assay_list_id`
- **Params**: `assay_list_id` — path `assayListId`
- **Returns (parsed)**: `McSummaryAssayListSearchResponse`
- **Returns (raw)**: `ApiResult[McSummaryAssayListSearchResponse, HazardSearchMcSummaryAssayListByIdErrorBody]`
- **Error**: `HazardSearchMcSummaryAssayListByIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `McSummaryAssayListSearchResponse` | `chemical_insights_api/models/mc_summary_assay_list_search_response.py` |
| `HazardSearchMcSummaryAssayListByIdErrorBody` | `chemical_insights_api/errors/hazard_search_mc_summary_assay_list_by_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assay_mc.hazard_search_mc_summary_assay_list_by_name

- **Route**: `GET /hazard/targeted-assays/bioactivity/mc/summary/assay-list/search/by-assay-list-name/{assayListName}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_search_mc_summary_assay_list_by_name(assay_list_name: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `assay_list_name`
- **Params**: `assay_list_name` — path `assayListName`
- **Returns (parsed)**: `McSummaryAssayListSearchResponse`
- **Returns (raw)**: `ApiResult[McSummaryAssayListSearchResponse, HazardSearchMcSummaryAssayListByNameErrorBody]`
- **Error**: `HazardSearchMcSummaryAssayListByNameErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `McSummaryAssayListSearchResponse` | `chemical_insights_api/models/mc_summary_assay_list_search_response.py` |
| `HazardSearchMcSummaryAssayListByNameErrorBody` | `chemical_insights_api/errors/hazard_search_mc_summary_assay_list_by_name_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assay_mc.hazard_search_mc_summary_by_cichem_id

- **Route**: `GET /hazard/targeted-assays/bioactivity/mc/summary/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_search_mc_summary_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId`
- **Returns (parsed)**: `McSummarySearchResponse`
- **Returns (raw)**: `ApiResult[McSummarySearchResponse, HazardSearchMcSummaryByCichemIdErrorBody]`
- **Error**: `HazardSearchMcSummaryByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `McSummarySearchResponse` | `chemical_insights_api/models/mc_summary_search_response.py` |
| `HazardSearchMcSummaryByCichemIdErrorBody` | `chemical_insights_api/errors/hazard_search_mc_summary_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

