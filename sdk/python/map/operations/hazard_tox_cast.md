<!-- Generated file — do not edit; regenerated with the SDK. -->

# HazardToxCast — operations

Accessor: `client.hazard_tox_cast` · Source: `chemical_insights_api/apis/hazard_tox_cast.py` · 6 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants table covers and are otherwise self-contained, so chunk at block level. Signatures are the sync parsed spelling; the async and raw spellings take the same parameter names, the async ones typing `request_options` as `AsyncRequestOptionsOrDict` (see sdk-map.md). **Type sources** names the module declaring each type an operation mentions, so resolving a body, return or error payload is a lookup rather than a search; the runtime types `RawError` and `ApiResult` are excluded.

### client.hazard_tox_cast.hazard_batch_search_toxcast_ar_pathway_model_by_cichem_id

- **Route**: `POST /hazard/models/toxcast/ar/search/by-cichem-id`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_batch_search_toxcast_ar_pathway_model_by_cichem_id(body: ToxcastArPathwayModelBatchRequest | ToxcastArPathwayModelBatchRequestDict, *, projection: ToxcastArPathwayModelProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `body`
- **Params**: `projection` — query · `body` — JSON body
- **Returns (parsed)**: `list[ToxcastArPathwayModelProjectionResponse]`
- **Returns (raw)**: `ApiResult[list[ToxcastArPathwayModelProjectionResponse], HazardBatchSearchToxcastArPathwayModelByCichemIdErrorBody]`
- **Error**: `HazardBatchSearchToxcastArPathwayModelByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 413, 415, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ToxcastArPathwayModelBatchRequest` | `chemical_insights_api/models/toxcast_ar_pathway_model_batch_request.py` |
| `ToxcastArPathwayModelBatchRequestDict` | `chemical_insights_api/models/toxcast_ar_pathway_model_batch_request.py` |
| `ToxcastArPathwayModelProjectionOrStr` | `chemical_insights_api/models/enums/toxcast_ar_pathway_model_projection.py` |
| `ToxcastArPathwayModelProjectionResponse` | `chemical_insights_api/models/unions/toxcast_ar_pathway_model_projection_response.py` |
| `HazardBatchSearchToxcastArPathwayModelByCichemIdErrorBody` | `chemical_insights_api/errors/hazard_batch_search_toxcast_ar_pathway_model_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_tox_cast.hazard_batch_search_toxcast_er_pathway_model_by_cichem_id

- **Route**: `POST /hazard/models/toxcast/er/search/by-cichem-id`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_batch_search_toxcast_er_pathway_model_by_cichem_id(body: ToxcastErPathwayModelBatchRequest | ToxcastErPathwayModelBatchRequestDict, *, projection: ToxcastErPathwayModelProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `body`
- **Params**: `projection` — query · `body` — JSON body
- **Returns (parsed)**: `list[ToxcastErPathwayModelProjectionResponse]`
- **Returns (raw)**: `ApiResult[list[ToxcastErPathwayModelProjectionResponse], HazardBatchSearchToxcastErPathwayModelByCichemIdErrorBody]`
- **Error**: `HazardBatchSearchToxcastErPathwayModelByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 413, 415, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ToxcastErPathwayModelBatchRequest` | `chemical_insights_api/models/toxcast_er_pathway_model_batch_request.py` |
| `ToxcastErPathwayModelBatchRequestDict` | `chemical_insights_api/models/toxcast_er_pathway_model_batch_request.py` |
| `ToxcastErPathwayModelProjectionOrStr` | `chemical_insights_api/models/enums/toxcast_er_pathway_model_projection.py` |
| `ToxcastErPathwayModelProjectionResponse` | `chemical_insights_api/models/unions/toxcast_er_pathway_model_projection_response.py` |
| `HazardBatchSearchToxcastErPathwayModelByCichemIdErrorBody` | `chemical_insights_api/errors/hazard_batch_search_toxcast_er_pathway_model_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_tox_cast.hazard_list_toxcast_ar_pathway_model

- **Route**: `GET /hazard/models/toxcast/ar`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_list_toxcast_ar_pathway_model(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `ToxcastArPathwayModelListResponse`
- **Returns (raw)**: `ApiResult[ToxcastArPathwayModelListResponse, HazardListToxcastArPathwayModelErrorBody]`
- **Error**: `HazardListToxcastArPathwayModelErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ToxcastArPathwayModelListResponse` | `chemical_insights_api/models/toxcast_ar_pathway_model_list_response.py` |
| `HazardListToxcastArPathwayModelErrorBody` | `chemical_insights_api/errors/hazard_list_toxcast_ar_pathway_model_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_tox_cast.hazard_list_toxcast_er_pathway_model

- **Route**: `GET /hazard/models/toxcast/er`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_list_toxcast_er_pathway_model(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `ToxcastErPathwayModelListResponse`
- **Returns (raw)**: `ApiResult[ToxcastErPathwayModelListResponse, HazardListToxcastErPathwayModelErrorBody]`
- **Error**: `HazardListToxcastErPathwayModelErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ToxcastErPathwayModelListResponse` | `chemical_insights_api/models/toxcast_er_pathway_model_list_response.py` |
| `HazardListToxcastErPathwayModelErrorBody` | `chemical_insights_api/errors/hazard_list_toxcast_er_pathway_model_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_tox_cast.hazard_search_toxcast_ar_pathway_model_by_cichem_id

- **Route**: `GET /hazard/models/toxcast/ar/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_search_toxcast_ar_pathway_model_by_cichem_id(cichem_id: str, *, projection: ToxcastArPathwayModelProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns (parsed)**: `list[ToxcastArPathwayModelProjectionResponse]`
- **Returns (raw)**: `ApiResult[list[ToxcastArPathwayModelProjectionResponse], HazardSearchToxcastArPathwayModelByCichemIdErrorBody]`
- **Error**: `HazardSearchToxcastArPathwayModelByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ToxcastArPathwayModelProjectionOrStr` | `chemical_insights_api/models/enums/toxcast_ar_pathway_model_projection.py` |
| `ToxcastArPathwayModelProjectionResponse` | `chemical_insights_api/models/unions/toxcast_ar_pathway_model_projection_response.py` |
| `HazardSearchToxcastArPathwayModelByCichemIdErrorBody` | `chemical_insights_api/errors/hazard_search_toxcast_ar_pathway_model_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_tox_cast.hazard_search_toxcast_er_pathway_model_by_cichem_id

- **Route**: `GET /hazard/models/toxcast/er/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_search_toxcast_er_pathway_model_by_cichem_id(cichem_id: str, *, projection: ToxcastErPathwayModelProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns (parsed)**: `list[ToxcastErPathwayModelProjectionResponse]`
- **Returns (raw)**: `ApiResult[list[ToxcastErPathwayModelProjectionResponse], HazardSearchToxcastErPathwayModelByCichemIdErrorBody]`
- **Error**: `HazardSearchToxcastErPathwayModelByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ToxcastErPathwayModelProjectionOrStr` | `chemical_insights_api/models/enums/toxcast_er_pathway_model_projection.py` |
| `ToxcastErPathwayModelProjectionResponse` | `chemical_insights_api/models/unions/toxcast_er_pathway_model_projection_response.py` |
| `HazardSearchToxcastErPathwayModelByCichemIdErrorBody` | `chemical_insights_api/errors/hazard_search_toxcast_er_pathway_model_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

