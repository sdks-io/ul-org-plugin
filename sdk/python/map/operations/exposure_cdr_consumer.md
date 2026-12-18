<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureCdrConsumer — operations

Accessor: `client.exposure_cdr_consumer` · Source: `chemical_insights_api/apis/exposure_cdr_consumer.py` · 6 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants table covers and are otherwise self-contained, so chunk at block level. Signatures are the sync parsed spelling; the async and raw spellings take the same parameter names, the async ones typing `request_options` as `AsyncRequestOptionsOrDict` (see sdk-map.md). **Type sources** names the module declaring each type an operation mentions, so resolving a body, return or error payload is a lookup rather than a search; the runtime types `RawError` and `ApiResult` are excluded.

### client.exposure_cdr_consumer.exposure_batch_search_cdr_consumer_data_by_cichem_id

- **Route**: `POST /exposure/use/cdr/consumer/search/by-cichem-id`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_batch_search_cdr_consumer_data_by_cichem_id(body: CdrConsumerDataBatchRequest | CdrConsumerDataBatchRequestDict, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `body`
- **Params**: `body` — JSON body
- **Returns (parsed)**: `CdrConsumerDataFullSearchResponse`
- **Returns (raw)**: `ApiResult[CdrConsumerDataFullSearchResponse, ExposureBatchSearchCdrConsumerDataByCichemIdErrorBody]`
- **Error**: `ExposureBatchSearchCdrConsumerDataByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 413, 415, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `CdrConsumerDataBatchRequest` | `chemical_insights_api/models/cdr_consumer_data_batch_request.py` |
| `CdrConsumerDataBatchRequestDict` | `chemical_insights_api/models/cdr_consumer_data_batch_request.py` |
| `CdrConsumerDataFullSearchResponse` | `chemical_insights_api/models/cdr_consumer_data_full_search_response.py` |
| `ExposureBatchSearchCdrConsumerDataByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_batch_search_cdr_consumer_data_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_cdr_consumer.exposure_batch_search_cdr_consumer_summary_by_cichem_id

- **Route**: `POST /exposure/use/cdr/consumer/summary/search/by-cichem-id`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_batch_search_cdr_consumer_summary_by_cichem_id(body: CdrConsumerSummaryBatchRequest | CdrConsumerSummaryBatchRequestDict, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `body`
- **Params**: `body` — JSON body
- **Returns (parsed)**: `CdrConsumerSummaryFullSearchResponse`
- **Returns (raw)**: `ApiResult[CdrConsumerSummaryFullSearchResponse, ExposureBatchSearchCdrConsumerSummaryByCichemIdErrorBody]`
- **Error**: `ExposureBatchSearchCdrConsumerSummaryByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 413, 415, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `CdrConsumerSummaryBatchRequest` | `chemical_insights_api/models/cdr_consumer_summary_batch_request.py` |
| `CdrConsumerSummaryBatchRequestDict` | `chemical_insights_api/models/cdr_consumer_summary_batch_request.py` |
| `CdrConsumerSummaryFullSearchResponse` | `chemical_insights_api/models/cdr_consumer_summary_full_search_response.py` |
| `ExposureBatchSearchCdrConsumerSummaryByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_batch_search_cdr_consumer_summary_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_cdr_consumer.exposure_list_cdr_consumer_data

- **Route**: `GET /exposure/use/cdr/consumer`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_list_cdr_consumer_data(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `CdrConsumerDataListResponse`
- **Returns (raw)**: `ApiResult[CdrConsumerDataListResponse, ExposureListCdrConsumerDataErrorBody]`
- **Error**: `ExposureListCdrConsumerDataErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `CdrConsumerDataListResponse` | `chemical_insights_api/models/cdr_consumer_data_list_response.py` |
| `ExposureListCdrConsumerDataErrorBody` | `chemical_insights_api/errors/exposure_list_cdr_consumer_data_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_cdr_consumer.exposure_list_cdr_consumer_summary

- **Route**: `GET /exposure/use/cdr/consumer/summary`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_list_cdr_consumer_summary(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `CdrConsumerSummaryListResponse`
- **Returns (raw)**: `ApiResult[CdrConsumerSummaryListResponse, ExposureListCdrConsumerSummaryErrorBody]`
- **Error**: `ExposureListCdrConsumerSummaryErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `CdrConsumerSummaryListResponse` | `chemical_insights_api/models/cdr_consumer_summary_list_response.py` |
| `ExposureListCdrConsumerSummaryErrorBody` | `chemical_insights_api/errors/exposure_list_cdr_consumer_summary_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_cdr_consumer.exposure_search_cdr_consumer_data_by_cichem_id

- **Route**: `GET /exposure/use/cdr/consumer/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_search_cdr_consumer_data_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId`
- **Returns (parsed)**: `CdrConsumerDataResponse`
- **Returns (raw)**: `ApiResult[CdrConsumerDataResponse, ExposureSearchCdrConsumerDataByCichemIdErrorBody]`
- **Error**: `ExposureSearchCdrConsumerDataByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `CdrConsumerDataResponse` | `chemical_insights_api/models/cdr_consumer_data_response.py` |
| `ExposureSearchCdrConsumerDataByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_search_cdr_consumer_data_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_cdr_consumer.exposure_search_cdr_consumer_summary_by_cichem_id

- **Route**: `GET /exposure/use/cdr/consumer/summary/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_search_cdr_consumer_summary_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId`
- **Returns (parsed)**: `CdrConsumerSummaryResponse`
- **Returns (raw)**: `ApiResult[CdrConsumerSummaryResponse, ExposureSearchCdrConsumerSummaryByCichemIdErrorBody]`
- **Error**: `ExposureSearchCdrConsumerSummaryByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `CdrConsumerSummaryResponse` | `chemical_insights_api/models/cdr_consumer_summary_response.py` |
| `ExposureSearchCdrConsumerSummaryByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_search_cdr_consumer_summary_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

