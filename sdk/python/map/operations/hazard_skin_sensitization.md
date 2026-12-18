<!-- Generated file — do not edit; regenerated with the SDK. -->

# HazardSkinSensitization — operations

Accessor: `client.hazard_skin_sensitization` · Source: `chemical_insights_api/apis/hazard_skin_sensitization.py` · 4 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants table covers and are otherwise self-contained, so chunk at block level. Signatures are the sync parsed spelling; the async and raw spellings take the same parameter names, the async ones typing `request_options` as `AsyncRequestOptionsOrDict` (see sdk-map.md). **Type sources** names the module declaring each type an operation mentions, so resolving a body, return or error payload is a lookup rather than a search; the runtime types `RawError` and `ApiResult` are excluded.

### client.hazard_skin_sensitization.hazard_batch_search_skin_sensitization_by_cichem_id

- **Route**: `POST /hazard/skin-sensitization/search/by-cichem-id`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_batch_search_skin_sensitization_by_cichem_id(body: SkinSensitizationByCichemIdBatchRequest | SkinSensitizationByCichemIdBatchRequestDict, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `body`
- **Params**: `body` — JSON body
- **Returns (parsed)**: `SkinSensitizationSummarySearchResponse`
- **Returns (raw)**: `ApiResult[SkinSensitizationSummarySearchResponse, HazardBatchSearchSkinSensitizationByCichemIdErrorBody]`
- **Error**: `HazardBatchSearchSkinSensitizationByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 413, 415, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `SkinSensitizationByCichemIdBatchRequest` | `chemical_insights_api/models/skin_sensitization_by_cichem_id_batch_request.py` |
| `SkinSensitizationByCichemIdBatchRequestDict` | `chemical_insights_api/models/skin_sensitization_by_cichem_id_batch_request.py` |
| `SkinSensitizationSummarySearchResponse` | `chemical_insights_api/models/skin_sensitization_summary_search_response.py` |
| `HazardBatchSearchSkinSensitizationByCichemIdErrorBody` | `chemical_insights_api/errors/hazard_batch_search_skin_sensitization_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_skin_sensitization.hazard_list_skin_sensitization

- **Route**: `GET /hazard/skin-sensitization`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_list_skin_sensitization(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `SkinSensitizationListResponse`
- **Returns (raw)**: `ApiResult[SkinSensitizationListResponse, HazardListSkinSensitizationErrorBody]`
- **Error**: `HazardListSkinSensitizationErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `SkinSensitizationListResponse` | `chemical_insights_api/models/skin_sensitization_list_response.py` |
| `HazardListSkinSensitizationErrorBody` | `chemical_insights_api/errors/hazard_list_skin_sensitization_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_skin_sensitization.hazard_search_skin_sensitization

- **Route**: `GET /hazard/skin-sensitization/search`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_search_skin_sensitization(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — query `cichemId`
- **Returns (parsed)**: `SkinSensitizationSummarySearchResponse`
- **Returns (raw)**: `ApiResult[SkinSensitizationSummarySearchResponse, HazardSearchSkinSensitizationErrorBody]`
- **Error**: `HazardSearchSkinSensitizationErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `SkinSensitizationSummarySearchResponse` | `chemical_insights_api/models/skin_sensitization_summary_search_response.py` |
| `HazardSearchSkinSensitizationErrorBody` | `chemical_insights_api/errors/hazard_search_skin_sensitization_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_skin_sensitization.hazard_search_skin_sensitization_by_cichem_id

- **Route**: `GET /hazard/skin-sensitization/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_search_skin_sensitization_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId`
- **Returns (parsed)**: `SkinSensitizationSummarySearchResponse`
- **Returns (raw)**: `ApiResult[SkinSensitizationSummarySearchResponse, HazardSearchSkinSensitizationByCichemIdErrorBody]`
- **Error**: `HazardSearchSkinSensitizationByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `SkinSensitizationSummarySearchResponse` | `chemical_insights_api/models/skin_sensitization_summary_search_response.py` |
| `HazardSearchSkinSensitizationByCichemIdErrorBody` | `chemical_insights_api/errors/hazard_search_skin_sensitization_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

