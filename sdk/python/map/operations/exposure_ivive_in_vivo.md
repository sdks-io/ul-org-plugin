<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureIviveInVivo — operations

Accessor: `client.exposure_ivive_in_vivo` · Source: `chemical_insights_api/apis/exposure_ivive_in_vivo.py` · 3 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants table covers and are otherwise self-contained, so chunk at block level. Signatures are the sync parsed spelling; the async and raw spellings take the same parameter names, the async ones typing `request_options` as `AsyncRequestOptionsOrDict` (see sdk-map.md). **Type sources** names the module declaring each type an operation mentions, so resolving a body, return or error payload is a lookup rather than a search; the runtime types `RawError` and `ApiResult` are excluded.

### client.exposure_ivive_in_vivo.exposure_batch_search_ivive_in_vivo_by_cichem_id

- **Route**: `POST /exposure/ivive/invivo/search/by-cichem-id`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_batch_search_ivive_in_vivo_by_cichem_id(body: IviveInVivoBatchRequest | IviveInVivoBatchRequestDict, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `body`
- **Params**: `body` — JSON body
- **Returns (parsed)**: `list[IviveInVivoFullResponse]`
- **Returns (raw)**: `ApiResult[list[IviveInVivoFullResponse], ExposureBatchSearchIviveInVivoByCichemIdErrorBody]`
- **Error**: `ExposureBatchSearchIviveInVivoByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 413, 415, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `IviveInVivoBatchRequest` | `chemical_insights_api/models/ivive_in_vivo_batch_request.py` |
| `IviveInVivoBatchRequestDict` | `chemical_insights_api/models/ivive_in_vivo_batch_request.py` |
| `IviveInVivoFullResponse` | `chemical_insights_api/models/ivive_in_vivo_full_response.py` |
| `ExposureBatchSearchIviveInVivoByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_batch_search_ivive_in_vivo_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_ivive_in_vivo.exposure_list_ivive_in_vivo

- **Route**: `GET /exposure/ivive/invivo`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_list_ivive_in_vivo(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `IviveInVivoListResponse`
- **Returns (raw)**: `ApiResult[IviveInVivoListResponse, ExposureListIviveInVivoErrorBody]`
- **Error**: `ExposureListIviveInVivoErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `IviveInVivoListResponse` | `chemical_insights_api/models/ivive_in_vivo_list_response.py` |
| `ExposureListIviveInVivoErrorBody` | `chemical_insights_api/errors/exposure_list_ivive_in_vivo_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_ivive_in_vivo.exposure_search_ivive_in_vivo_by_cichem_id

- **Route**: `GET /exposure/ivive/invivo/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_search_ivive_in_vivo_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId`
- **Returns (parsed)**: `list[IviveInVivoFullResponse]`
- **Returns (raw)**: `ApiResult[list[IviveInVivoFullResponse], ExposureSearchIviveInVivoByCichemIdErrorBody]`
- **Error**: `ExposureSearchIviveInVivoByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `IviveInVivoFullResponse` | `chemical_insights_api/models/ivive_in_vivo_full_response.py` |
| `ExposureSearchIviveInVivoByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_search_ivive_in_vivo_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

