<!-- Generated file — do not edit; regenerated with the SDK. -->

# HazardHttr — operations

Accessor: `client.hazard_httr` · Source: `chemical_insights_api/apis/hazard_httr.py` · 6 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants table covers and are otherwise self-contained, so chunk at block level. Signatures are the sync parsed spelling; the async and raw spellings take the same parameter names, the async ones typing `request_options` as `AsyncRequestOptionsOrDict` (see sdk-map.md). **Type sources** names the module declaring each type an operation mentions, so resolving a body, return or error payload is a lookup rather than a search; the runtime types `RawError` and `ApiResult` are excluded.

### client.hazard_httr.hazard_batch_search_httr_pod_by_cichem_id

- **Route**: `POST /hazard/profiling/httr/pod/search/by-cichem-id`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_batch_search_httr_pod_by_cichem_id(body: HttrPodBatchRequest | HttrPodBatchRequestDict, *, projection: HttrPodProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `body`
- **Params**: `projection` — query · `body` — JSON body
- **Returns (parsed)**: `list[HttrPodProjectionResponse]`
- **Returns (raw)**: `ApiResult[list[HttrPodProjectionResponse], HazardBatchSearchHttrPodByCichemIdErrorBody]`
- **Error**: `HazardBatchSearchHttrPodByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 413, 415, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `HttrPodBatchRequest` | `chemical_insights_api/models/httr_pod_batch_request.py` |
| `HttrPodBatchRequestDict` | `chemical_insights_api/models/httr_pod_batch_request.py` |
| `HttrPodProjectionOrStr` | `chemical_insights_api/models/enums/httr_pod_projection.py` |
| `HttrPodProjectionResponse` | `chemical_insights_api/models/unions/httr_pod_projection_response.py` |
| `HazardBatchSearchHttrPodByCichemIdErrorBody` | `chemical_insights_api/errors/hazard_batch_search_httr_pod_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_httr.hazard_batch_search_httr_signature_by_cichem_id

- **Route**: `POST /hazard/profiling/httr/signature/search/by-cichem-id`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_batch_search_httr_signature_by_cichem_id(body: HttrSignatureBatchRequest | HttrSignatureBatchRequestDict, *, projection: HttrSignatureProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `body`
- **Params**: `projection` — query · `body` — JSON body
- **Returns (parsed)**: `list[HttrSignatureProjectionResponse]`
- **Returns (raw)**: `ApiResult[list[HttrSignatureProjectionResponse], HazardBatchSearchHttrSignatureByCichemIdErrorBody]`
- **Error**: `HazardBatchSearchHttrSignatureByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 413, 415, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `HttrSignatureBatchRequest` | `chemical_insights_api/models/httr_signature_batch_request.py` |
| `HttrSignatureBatchRequestDict` | `chemical_insights_api/models/httr_signature_batch_request.py` |
| `HttrSignatureProjectionOrStr` | `chemical_insights_api/models/enums/httr_signature_projection.py` |
| `HttrSignatureProjectionResponse` | `chemical_insights_api/models/unions/httr_signature_projection_response.py` |
| `HazardBatchSearchHttrSignatureByCichemIdErrorBody` | `chemical_insights_api/errors/hazard_batch_search_httr_signature_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_httr.hazard_list_httr_pod

- **Route**: `GET /hazard/profiling/httr/pod`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_list_httr_pod(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `HttrPodListResponse`
- **Returns (raw)**: `ApiResult[HttrPodListResponse, HazardListHttrPodErrorBody]`
- **Error**: `HazardListHttrPodErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `HttrPodListResponse` | `chemical_insights_api/models/httr_pod_list_response.py` |
| `HazardListHttrPodErrorBody` | `chemical_insights_api/errors/hazard_list_httr_pod_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_httr.hazard_list_httr_signature

- **Route**: `GET /hazard/profiling/httr/signature`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_list_httr_signature(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `HttrSignatureListResponse`
- **Returns (raw)**: `ApiResult[HttrSignatureListResponse, HazardListHttrSignatureErrorBody]`
- **Error**: `HazardListHttrSignatureErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `HttrSignatureListResponse` | `chemical_insights_api/models/httr_signature_list_response.py` |
| `HazardListHttrSignatureErrorBody` | `chemical_insights_api/errors/hazard_list_httr_signature_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_httr.hazard_search_httr_pod_by_cichem_id

- **Route**: `GET /hazard/profiling/httr/pod/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_search_httr_pod_by_cichem_id(cichem_id: str, *, projection: HttrPodProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns (parsed)**: `list[HttrPodProjectionResponse]`
- **Returns (raw)**: `ApiResult[list[HttrPodProjectionResponse], HazardSearchHttrPodByCichemIdErrorBody]`
- **Error**: `HazardSearchHttrPodByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `HttrPodProjectionOrStr` | `chemical_insights_api/models/enums/httr_pod_projection.py` |
| `HttrPodProjectionResponse` | `chemical_insights_api/models/unions/httr_pod_projection_response.py` |
| `HazardSearchHttrPodByCichemIdErrorBody` | `chemical_insights_api/errors/hazard_search_httr_pod_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_httr.hazard_search_httr_signature_by_cichem_id

- **Route**: `GET /hazard/profiling/httr/signature/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_search_httr_signature_by_cichem_id(cichem_id: str, *, projection: HttrSignatureProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns (parsed)**: `list[HttrSignatureProjectionResponse]`
- **Returns (raw)**: `ApiResult[list[HttrSignatureProjectionResponse], HazardSearchHttrSignatureByCichemIdErrorBody]`
- **Error**: `HazardSearchHttrSignatureByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `HttrSignatureProjectionOrStr` | `chemical_insights_api/models/enums/httr_signature_projection.py` |
| `HttrSignatureProjectionResponse` | `chemical_insights_api/models/unions/httr_signature_projection_response.py` |
| `HazardSearchHttrSignatureByCichemIdErrorBody` | `chemical_insights_api/errors/hazard_search_httr_signature_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

