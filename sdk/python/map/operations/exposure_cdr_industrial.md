<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureCdrIndustrial — operations

Accessor: `client.exposure_cdr_industrial` · Source: `chemical_insights_api/apis/exposure_cdr_industrial.py` · 6 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants table covers and are otherwise self-contained, so chunk at block level. Signatures are the sync parsed spelling; the async and raw spellings take the same parameter names, the async ones typing `request_options` as `AsyncRequestOptionsOrDict` (see sdk-map.md). **Type sources** names the module declaring each type an operation mentions, so resolving a body, return or error payload is a lookup rather than a search; the runtime types `RawError` and `ApiResult` are excluded.

### client.exposure_cdr_industrial.exposure_batch_search_cdr_industrial_data_by_cichem_id

- **Route**: `POST /exposure/use/cdr/industrial/search/by-cichem-id`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_batch_search_cdr_industrial_data_by_cichem_id(body: CdrIndustrialDataBatchRequest | CdrIndustrialDataBatchRequestDict, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `body`
- **Params**: `body` — JSON body
- **Returns (parsed)**: `CdrIndustrialDataFullSearchResponse`
- **Returns (raw)**: `ApiResult[CdrIndustrialDataFullSearchResponse, ExposureBatchSearchCdrIndustrialDataByCichemIdErrorBody]`
- **Error**: `ExposureBatchSearchCdrIndustrialDataByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 413, 415, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `CdrIndustrialDataBatchRequest` | `chemical_insights_api/models/cdr_industrial_data_batch_request.py` |
| `CdrIndustrialDataBatchRequestDict` | `chemical_insights_api/models/cdr_industrial_data_batch_request.py` |
| `CdrIndustrialDataFullSearchResponse` | `chemical_insights_api/models/cdr_industrial_data_full_search_response.py` |
| `ExposureBatchSearchCdrIndustrialDataByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_batch_search_cdr_industrial_data_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_cdr_industrial.exposure_batch_search_cdr_industrial_summary_by_cichem_id

- **Route**: `POST /exposure/use/cdr/industrial/summary/search/by-cichem-id`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_batch_search_cdr_industrial_summary_by_cichem_id(body: CdrIndustrialSummaryBatchRequest | CdrIndustrialSummaryBatchRequestDict, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `body`
- **Params**: `body` — JSON body
- **Returns (parsed)**: `CdrIndustrialSummaryFullSearchResponse`
- **Returns (raw)**: `ApiResult[CdrIndustrialSummaryFullSearchResponse, ExposureBatchSearchCdrIndustrialSummaryByCichemIdErrorBody]`
- **Error**: `ExposureBatchSearchCdrIndustrialSummaryByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 413, 415, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `CdrIndustrialSummaryBatchRequest` | `chemical_insights_api/models/cdr_industrial_summary_batch_request.py` |
| `CdrIndustrialSummaryBatchRequestDict` | `chemical_insights_api/models/cdr_industrial_summary_batch_request.py` |
| `CdrIndustrialSummaryFullSearchResponse` | `chemical_insights_api/models/cdr_industrial_summary_full_search_response.py` |
| `ExposureBatchSearchCdrIndustrialSummaryByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_batch_search_cdr_industrial_summary_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_cdr_industrial.exposure_list_cdr_industrial_data

- **Route**: `GET /exposure/use/cdr/industrial`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_list_cdr_industrial_data(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `CdrIndustrialDataListResponse`
- **Returns (raw)**: `ApiResult[CdrIndustrialDataListResponse, ExposureListCdrIndustrialDataErrorBody]`
- **Error**: `ExposureListCdrIndustrialDataErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `CdrIndustrialDataListResponse` | `chemical_insights_api/models/cdr_industrial_data_list_response.py` |
| `ExposureListCdrIndustrialDataErrorBody` | `chemical_insights_api/errors/exposure_list_cdr_industrial_data_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_cdr_industrial.exposure_list_cdr_industrial_summary

- **Route**: `GET /exposure/use/cdr/industrial/summary`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_list_cdr_industrial_summary(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `CdrIndustrialSummaryListResponse`
- **Returns (raw)**: `ApiResult[CdrIndustrialSummaryListResponse, ExposureListCdrIndustrialSummaryErrorBody]`
- **Error**: `ExposureListCdrIndustrialSummaryErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `CdrIndustrialSummaryListResponse` | `chemical_insights_api/models/cdr_industrial_summary_list_response.py` |
| `ExposureListCdrIndustrialSummaryErrorBody` | `chemical_insights_api/errors/exposure_list_cdr_industrial_summary_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_cdr_industrial.exposure_search_cdr_industrial_data_by_cichem_id

- **Route**: `GET /exposure/use/cdr/industrial/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_search_cdr_industrial_data_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId`
- **Returns (parsed)**: `CdrIndustrialDataResponse`
- **Returns (raw)**: `ApiResult[CdrIndustrialDataResponse, ExposureSearchCdrIndustrialDataByCichemIdErrorBody]`
- **Error**: `ExposureSearchCdrIndustrialDataByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `CdrIndustrialDataResponse` | `chemical_insights_api/models/cdr_industrial_data_response.py` |
| `ExposureSearchCdrIndustrialDataByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_search_cdr_industrial_data_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_cdr_industrial.exposure_search_cdr_industrial_summary_by_cichem_id

- **Route**: `GET /exposure/use/cdr/industrial/summary/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_search_cdr_industrial_summary_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId`
- **Returns (parsed)**: `CdrIndustrialSummaryResponse`
- **Returns (raw)**: `ApiResult[CdrIndustrialSummaryResponse, ExposureSearchCdrIndustrialSummaryByCichemIdErrorBody]`
- **Error**: `ExposureSearchCdrIndustrialSummaryByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `CdrIndustrialSummaryResponse` | `chemical_insights_api/models/cdr_industrial_summary_response.py` |
| `ExposureSearchCdrIndustrialSummaryByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_search_cdr_industrial_summary_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

