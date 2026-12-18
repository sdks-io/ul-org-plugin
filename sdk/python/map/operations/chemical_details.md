<!-- Generated file — do not edit; regenerated with the SDK. -->

# ChemicalDetails — operations

Accessor: `client.chemical_details` · Source: `chemical_insights_api/apis/chemical_details.py` · 3 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants table covers and are otherwise self-contained, so chunk at block level. Signatures are the sync parsed spelling; the async and raw spellings take the same parameter names, the async ones typing `request_options` as `AsyncRequestOptionsOrDict` (see sdk-map.md). **Type sources** names the module declaring each type an operation mentions, so resolving a body, return or error payload is a lookup rather than a search; the runtime types `RawError` and `ApiResult` are excluded.

### client.chemical_details.chemical_batch_search_detail_by_cichem_id

- **Route**: `POST /chemical/details/search/by-cichem-id`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def chemical_batch_search_detail_by_cichem_id(body: ChemicalDetailByCichemIdBatchRequest | ChemicalDetailByCichemIdBatchRequestDict, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `body`
- **Params**: `body` — JSON body
- **Returns (parsed)**: `ChemicalDetailLookupResponse`
- **Returns (raw)**: `ApiResult[ChemicalDetailLookupResponse, ChemicalBatchSearchDetailByCichemIdErrorBody]`
- **Error**: `ChemicalBatchSearchDetailByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 413, 415, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ChemicalDetailByCichemIdBatchRequest` | `chemical_insights_api/models/chemical_detail_by_cichem_id_batch_request.py` |
| `ChemicalDetailByCichemIdBatchRequestDict` | `chemical_insights_api/models/chemical_detail_by_cichem_id_batch_request.py` |
| `ChemicalDetailLookupResponse` | `chemical_insights_api/models/chemical_detail_lookup_response.py` |
| `ChemicalBatchSearchDetailByCichemIdErrorBody` | `chemical_insights_api/errors/chemical_batch_search_detail_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.chemical_details.chemical_list_detail

- **Route**: `GET /chemical/details`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def chemical_list_detail(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `ChemicalDetailListResponse`
- **Returns (raw)**: `ApiResult[ChemicalDetailListResponse, ChemicalListDetailErrorBody]`
- **Error**: `ChemicalListDetailErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ChemicalDetailListResponse` | `chemical_insights_api/models/chemical_detail_list_response.py` |
| `ChemicalListDetailErrorBody` | `chemical_insights_api/errors/chemical_list_detail_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.chemical_details.chemical_search_detail_by_cichem_id

- **Route**: `GET /chemical/details/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def chemical_search_detail_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId`
- **Returns (parsed)**: `ChemicalDetailLookupResponse`
- **Returns (raw)**: `ApiResult[ChemicalDetailLookupResponse, ChemicalSearchDetailByCichemIdErrorBody]`
- **Error**: `ChemicalSearchDetailByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ChemicalDetailLookupResponse` | `chemical_insights_api/models/chemical_detail_lookup_response.py` |
| `ChemicalSearchDetailByCichemIdErrorBody` | `chemical_insights_api/errors/chemical_search_detail_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

