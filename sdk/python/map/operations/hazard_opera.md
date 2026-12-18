<!-- Generated file — do not edit; regenerated with the SDK. -->

# HazardOpera — operations

Accessor: `client.hazard_opera` · Source: `chemical_insights_api/apis/hazard_opera.py` · 6 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants table covers and are otherwise self-contained, so chunk at block level. Signatures are the sync parsed spelling; the async and raw spellings take the same parameter names, the async ones typing `request_options` as `AsyncRequestOptionsOrDict` (see sdk-map.md). **Type sources** names the module declaring each type an operation mentions, so resolving a body, return or error payload is a lookup rather than a search; the runtime types `RawError` and `ApiResult` are excluded.

### client.hazard_opera.hazard_batch_search_opera_catmos_endpoint_by_cichem_id

- **Route**: `POST /hazard/models/catmos/search/by-cichem-id`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_batch_search_opera_catmos_endpoint_by_cichem_id(body: OperaCatmosEndpointBatchRequest | OperaCatmosEndpointBatchRequestDict, *, projection: OperaCatmosEndpointProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `body`
- **Params**: `projection` — query · `body` — JSON body
- **Returns (parsed)**: `list[OperaCatmosEndpointProjectionResponse]`
- **Returns (raw)**: `ApiResult[list[OperaCatmosEndpointProjectionResponse], HazardBatchSearchOperaCatmosEndpointByCichemIdErrorBody]`
- **Error**: `HazardBatchSearchOperaCatmosEndpointByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 413, 415, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `OperaCatmosEndpointBatchRequest` | `chemical_insights_api/models/opera_catmos_endpoint_batch_request.py` |
| `OperaCatmosEndpointBatchRequestDict` | `chemical_insights_api/models/opera_catmos_endpoint_batch_request.py` |
| `OperaCatmosEndpointProjectionOrStr` | `chemical_insights_api/models/enums/opera_catmos_endpoint_projection.py` |
| `OperaCatmosEndpointProjectionResponse` | `chemical_insights_api/models/unions/opera_catmos_endpoint_projection_response.py` |
| `HazardBatchSearchOperaCatmosEndpointByCichemIdErrorBody` | `chemical_insights_api/errors/hazard_batch_search_opera_catmos_endpoint_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_opera.hazard_batch_search_opera_cerapp_compara_endpoint_by_cichem_id

- **Route**: `POST /hazard/models/compara/search/by-cichem-id`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_batch_search_opera_cerapp_compara_endpoint_by_cichem_id(body: OperaCerappComparaEndpointBatchRequest | OperaCerappComparaEndpointBatchRequestDict, *, projection: OperaCerappComparaEndpointProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `body`
- **Params**: `projection` — query · `body` — JSON body
- **Returns (parsed)**: `list[OperaCerappComparaEndpointProjectionResponse]`
- **Returns (raw)**: `ApiResult[list[OperaCerappComparaEndpointProjectionResponse], HazardBatchSearchOperaCerappComparaEndpointByCichemIdErrorBody]`
- **Error**: `HazardBatchSearchOperaCerappComparaEndpointByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 413, 415, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `OperaCerappComparaEndpointBatchRequest` | `chemical_insights_api/models/opera_cerapp_compara_endpoint_batch_request.py` |
| `OperaCerappComparaEndpointBatchRequestDict` | `chemical_insights_api/models/opera_cerapp_compara_endpoint_batch_request.py` |
| `OperaCerappComparaEndpointProjectionOrStr` | `chemical_insights_api/models/enums/opera_cerapp_compara_endpoint_projection.py` |
| `OperaCerappComparaEndpointProjectionResponse` | `chemical_insights_api/models/unions/opera_cerapp_compara_endpoint_projection_response.py` |
| `HazardBatchSearchOperaCerappComparaEndpointByCichemIdErrorBody` | `chemical_insights_api/errors/hazard_batch_search_opera_cerapp_compara_endpoint_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_opera.hazard_list_opera_catmos_endpoint

- **Route**: `GET /hazard/models/catmos`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_list_opera_catmos_endpoint(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `OperaCatmosEndpointListResponse`
- **Returns (raw)**: `ApiResult[OperaCatmosEndpointListResponse, HazardListOperaCatmosEndpointErrorBody]`
- **Error**: `HazardListOperaCatmosEndpointErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `OperaCatmosEndpointListResponse` | `chemical_insights_api/models/opera_catmos_endpoint_list_response.py` |
| `HazardListOperaCatmosEndpointErrorBody` | `chemical_insights_api/errors/hazard_list_opera_catmos_endpoint_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_opera.hazard_list_opera_cerapp_compara_endpoint

- **Route**: `GET /hazard/models/compara`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_list_opera_cerapp_compara_endpoint(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `OperaCerappComparaEndpointListResponse`
- **Returns (raw)**: `ApiResult[OperaCerappComparaEndpointListResponse, HazardListOperaCerappComparaEndpointErrorBody]`
- **Error**: `HazardListOperaCerappComparaEndpointErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `OperaCerappComparaEndpointListResponse` | `chemical_insights_api/models/opera_cerapp_compara_endpoint_list_response.py` |
| `HazardListOperaCerappComparaEndpointErrorBody` | `chemical_insights_api/errors/hazard_list_opera_cerapp_compara_endpoint_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_opera.hazard_search_opera_catmos_endpoint_by_cichem_id

- **Route**: `GET /hazard/models/catmos/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_search_opera_catmos_endpoint_by_cichem_id(cichem_id: str, *, projection: OperaCatmosEndpointProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns (parsed)**: `list[OperaCatmosEndpointProjectionResponse]`
- **Returns (raw)**: `ApiResult[list[OperaCatmosEndpointProjectionResponse], HazardSearchOperaCatmosEndpointByCichemIdErrorBody]`
- **Error**: `HazardSearchOperaCatmosEndpointByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `OperaCatmosEndpointProjectionOrStr` | `chemical_insights_api/models/enums/opera_catmos_endpoint_projection.py` |
| `OperaCatmosEndpointProjectionResponse` | `chemical_insights_api/models/unions/opera_catmos_endpoint_projection_response.py` |
| `HazardSearchOperaCatmosEndpointByCichemIdErrorBody` | `chemical_insights_api/errors/hazard_search_opera_catmos_endpoint_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_opera.hazard_search_opera_cerapp_compara_endpoint_by_cichem_id

- **Route**: `GET /hazard/models/compara/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_search_opera_cerapp_compara_endpoint_by_cichem_id(cichem_id: str, *, projection: OperaCerappComparaEndpointProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns (parsed)**: `list[OperaCerappComparaEndpointProjectionResponse]`
- **Returns (raw)**: `ApiResult[list[OperaCerappComparaEndpointProjectionResponse], HazardSearchOperaCerappComparaEndpointByCichemIdErrorBody]`
- **Error**: `HazardSearchOperaCerappComparaEndpointByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `OperaCerappComparaEndpointProjectionOrStr` | `chemical_insights_api/models/enums/opera_cerapp_compara_endpoint_projection.py` |
| `OperaCerappComparaEndpointProjectionResponse` | `chemical_insights_api/models/unions/opera_cerapp_compara_endpoint_projection_response.py` |
| `HazardSearchOperaCerappComparaEndpointByCichemIdErrorBody` | `chemical_insights_api/errors/hazard_search_opera_cerapp_compara_endpoint_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

