<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureListPresence — operations

Accessor: `client.exposure_list_presence` · Source: `chemical_insights_api/apis/exposure_list_presence.py` · 3 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants table covers and are otherwise self-contained, so chunk at block level. Signatures are the sync parsed spelling; the async and raw spellings take the same parameter names, the async ones typing `request_options` as `AsyncRequestOptionsOrDict` (see sdk-map.md). **Type sources** names the module declaring each type an operation mentions, so resolving a body, return or error payload is a lookup rather than a search; the runtime types `RawError` and `ApiResult` are excluded.

### client.exposure_list_presence.exposure_batch_search_list_presence_by_cichem_id

- **Route**: `POST /exposure/use/list-presence/search/by-cichem-id`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_batch_search_list_presence_by_cichem_id(body: ListPresenceBatchRequest | ListPresenceBatchRequestDict, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `body`
- **Params**: `body` — JSON body
- **Returns (parsed)**: `ListPresenceFullSearchResponse`
- **Returns (raw)**: `ApiResult[ListPresenceFullSearchResponse, ExposureBatchSearchListPresenceByCichemIdErrorBody]`
- **Error**: `ExposureBatchSearchListPresenceByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 413, 415, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ListPresenceBatchRequest` | `chemical_insights_api/models/list_presence_batch_request.py` |
| `ListPresenceBatchRequestDict` | `chemical_insights_api/models/list_presence_batch_request.py` |
| `ListPresenceFullSearchResponse` | `chemical_insights_api/models/list_presence_full_search_response.py` |
| `ExposureBatchSearchListPresenceByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_batch_search_list_presence_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_list_presence.exposure_list_list_presence

- **Route**: `GET /exposure/use/list-presence`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_list_list_presence(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `ListPresenceListResponse`
- **Returns (raw)**: `ApiResult[ListPresenceListResponse, ExposureListListPresenceErrorBody]`
- **Error**: `ExposureListListPresenceErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ListPresenceListResponse` | `chemical_insights_api/models/list_presence_list_response.py` |
| `ExposureListListPresenceErrorBody` | `chemical_insights_api/errors/exposure_list_list_presence_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_list_presence.exposure_search_list_presence_by_cichem_id

- **Route**: `GET /exposure/use/list-presence/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_search_list_presence_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId`
- **Returns (parsed)**: `ListPresenceResponse`
- **Returns (raw)**: `ApiResult[ListPresenceResponse, ExposureSearchListPresenceByCichemIdErrorBody]`
- **Error**: `ExposureSearchListPresenceByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ListPresenceResponse` | `chemical_insights_api/models/list_presence_response.py` |
| `ExposureSearchListPresenceByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_search_list_presence_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

