<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureInVitroTk — operations

Accessor: `client.exposure_in_vitro_tk` · Source: `chemical_insights_api/apis/exposure_in_vitro_tk.py` · 3 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants table covers and are otherwise self-contained, so chunk at block level. Signatures are the sync parsed spelling; the async and raw spellings take the same parameter names, the async ones typing `request_options` as `AsyncRequestOptionsOrDict` (see sdk-map.md). **Type sources** names the module declaring each type an operation mentions, so resolving a body, return or error payload is a lookup rather than a search; the runtime types `RawError` and `ApiResult` are excluded.

### client.exposure_in_vitro_tk.exposure_batch_search_in_vitro_tk_by_cichem_id

- **Route**: `POST /exposure/ivive/invitrotk/search/by-cichem-id`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_batch_search_in_vitro_tk_by_cichem_id(body: InVitroTkBatchRequest | InVitroTkBatchRequestDict, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `body`
- **Params**: `body` — JSON body
- **Returns (parsed)**: `list[InVitroTkFullResponse]`
- **Returns (raw)**: `ApiResult[list[InVitroTkFullResponse], ExposureBatchSearchInVitroTkByCichemIdErrorBody]`
- **Error**: `ExposureBatchSearchInVitroTkByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 413, 415, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `InVitroTkBatchRequest` | `chemical_insights_api/models/in_vitro_tk_batch_request.py` |
| `InVitroTkBatchRequestDict` | `chemical_insights_api/models/in_vitro_tk_batch_request.py` |
| `InVitroTkFullResponse` | `chemical_insights_api/models/in_vitro_tk_full_response.py` |
| `ExposureBatchSearchInVitroTkByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_batch_search_in_vitro_tk_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_in_vitro_tk.exposure_list_in_vitro_tk

- **Route**: `GET /exposure/ivive/invitrotk`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_list_in_vitro_tk(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `InVitroTkListResponse`
- **Returns (raw)**: `ApiResult[InVitroTkListResponse, ExposureListInVitroTkErrorBody]`
- **Error**: `ExposureListInVitroTkErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `InVitroTkListResponse` | `chemical_insights_api/models/in_vitro_tk_list_response.py` |
| `ExposureListInVitroTkErrorBody` | `chemical_insights_api/errors/exposure_list_in_vitro_tk_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_in_vitro_tk.exposure_search_in_vitro_tk_by_cichem_id

- **Route**: `GET /exposure/ivive/invitrotk/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_search_in_vitro_tk_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId`
- **Returns (parsed)**: `list[InVitroTkFullResponse]`
- **Returns (raw)**: `ApiResult[list[InVitroTkFullResponse], ExposureSearchInVitroTkByCichemIdErrorBody]`
- **Error**: `ExposureSearchInVitroTkByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `InVitroTkFullResponse` | `chemical_insights_api/models/in_vitro_tk_full_response.py` |
| `ExposureSearchInVitroTkByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_search_in_vitro_tk_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

