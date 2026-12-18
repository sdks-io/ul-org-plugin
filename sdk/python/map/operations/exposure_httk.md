<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureHttk — operations

Accessor: `client.exposure_httk` · Source: `chemical_insights_api/apis/exposure_httk.py` · 3 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants table covers and are otherwise self-contained, so chunk at block level. Signatures are the sync parsed spelling; the async and raw spellings take the same parameter names, the async ones typing `request_options` as `AsyncRequestOptionsOrDict` (see sdk-map.md). **Type sources** names the module declaring each type an operation mentions, so resolving a body, return or error payload is a lookup rather than a search; the runtime types `RawError` and `ApiResult` are excluded.

### client.exposure_httk.exposure_batch_search_httk_by_cichem_id

- **Route**: `POST /exposure/ivive/httk/search/by-cichem-id`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_batch_search_httk_by_cichem_id(body: HttkBatchRequest | HttkBatchRequestDict, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `body`
- **Params**: `body` — JSON body
- **Returns (parsed)**: `list[HttkFullResponse]`
- **Returns (raw)**: `ApiResult[list[HttkFullResponse], ExposureBatchSearchHttkByCichemIdErrorBody]`
- **Error**: `ExposureBatchSearchHttkByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 413, 415, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `HttkBatchRequest` | `chemical_insights_api/models/httk_batch_request.py` |
| `HttkBatchRequestDict` | `chemical_insights_api/models/httk_batch_request.py` |
| `HttkFullResponse` | `chemical_insights_api/models/httk_full_response.py` |
| `ExposureBatchSearchHttkByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_batch_search_httk_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_httk.exposure_list_httk

- **Route**: `GET /exposure/ivive/httk`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_list_httk(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `HttkListResponse`
- **Returns (raw)**: `ApiResult[HttkListResponse, ExposureListHttkErrorBody]`
- **Error**: `ExposureListHttkErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `HttkListResponse` | `chemical_insights_api/models/httk_list_response.py` |
| `ExposureListHttkErrorBody` | `chemical_insights_api/errors/exposure_list_httk_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_httk.exposure_search_httk_by_cichem_id

- **Route**: `GET /exposure/ivive/httk/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_search_httk_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId`
- **Returns (parsed)**: `list[HttkFullResponse]`
- **Returns (raw)**: `ApiResult[list[HttkFullResponse], ExposureSearchHttkByCichemIdErrorBody]`
- **Error**: `ExposureSearchHttkByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `HttkFullResponse` | `chemical_insights_api/models/httk_full_response.py` |
| `ExposureSearchHttkByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_search_httk_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

