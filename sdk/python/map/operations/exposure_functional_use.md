<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureFunctionalUse — operations

Accessor: `client.exposure_functional_use` · Source: `chemical_insights_api/apis/exposure_functional_use.py` · 6 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants table covers and are otherwise self-contained, so chunk at block level. Signatures are the sync parsed spelling; the async and raw spellings take the same parameter names, the async ones typing `request_options` as `AsyncRequestOptionsOrDict` (see sdk-map.md). **Type sources** names the module declaring each type an operation mentions, so resolving a body, return or error payload is a lookup rather than a search; the runtime types `RawError` and `ApiResult` are excluded.

### client.exposure_functional_use.exposure_batch_search_collected_functional_use_by_cichem_id

- **Route**: `POST /exposure/use/functional/collected/search/by-cichem-id`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_batch_search_collected_functional_use_by_cichem_id(body: FunctionalUseBatchRequest | FunctionalUseBatchRequestDict, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `body`
- **Params**: `body` — JSON body
- **Returns (parsed)**: `FunctionalUseFullSearchResponse`
- **Returns (raw)**: `ApiResult[FunctionalUseFullSearchResponse, ExposureBatchSearchCollectedFunctionalUseByCichemIdErrorBody]`
- **Error**: `ExposureBatchSearchCollectedFunctionalUseByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 413, 415, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `FunctionalUseBatchRequest` | `chemical_insights_api/models/functional_use_batch_request.py` |
| `FunctionalUseBatchRequestDict` | `chemical_insights_api/models/functional_use_batch_request.py` |
| `FunctionalUseFullSearchResponse` | `chemical_insights_api/models/functional_use_full_search_response.py` |
| `ExposureBatchSearchCollectedFunctionalUseByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_batch_search_collected_functional_use_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_functional_use.exposure_batch_search_predicted_functional_use_by_cichem_id

- **Route**: `POST /exposure/use/functional/predicted/search/by-cichem-id`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_batch_search_predicted_functional_use_by_cichem_id(body: PredictedFunctionalUseBatchRequest | PredictedFunctionalUseBatchRequestDict, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `body`
- **Params**: `body` — JSON body
- **Returns (parsed)**: `PredictedFunctionalUseFullSearchResponse`
- **Returns (raw)**: `ApiResult[PredictedFunctionalUseFullSearchResponse, ExposureBatchSearchPredictedFunctionalUseByCichemIdErrorBody]`
- **Error**: `ExposureBatchSearchPredictedFunctionalUseByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 413, 415, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `PredictedFunctionalUseBatchRequest` | `chemical_insights_api/models/predicted_functional_use_batch_request.py` |
| `PredictedFunctionalUseBatchRequestDict` | `chemical_insights_api/models/predicted_functional_use_batch_request.py` |
| `PredictedFunctionalUseFullSearchResponse` | `chemical_insights_api/models/predicted_functional_use_full_search_response.py` |
| `ExposureBatchSearchPredictedFunctionalUseByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_batch_search_predicted_functional_use_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_functional_use.exposure_list_collected_functional_use

- **Route**: `GET /exposure/use/functional/collected`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_list_collected_functional_use(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `FunctionalUseListResponse`
- **Returns (raw)**: `ApiResult[FunctionalUseListResponse, ExposureListCollectedFunctionalUseErrorBody]`
- **Error**: `ExposureListCollectedFunctionalUseErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `FunctionalUseListResponse` | `chemical_insights_api/models/functional_use_list_response.py` |
| `ExposureListCollectedFunctionalUseErrorBody` | `chemical_insights_api/errors/exposure_list_collected_functional_use_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_functional_use.exposure_list_predicted_functional_use

- **Route**: `GET /exposure/use/functional/predicted`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_list_predicted_functional_use(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `PredictedFunctionalUseListResponse`
- **Returns (raw)**: `ApiResult[PredictedFunctionalUseListResponse, ExposureListPredictedFunctionalUseErrorBody]`
- **Error**: `ExposureListPredictedFunctionalUseErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `PredictedFunctionalUseListResponse` | `chemical_insights_api/models/predicted_functional_use_list_response.py` |
| `ExposureListPredictedFunctionalUseErrorBody` | `chemical_insights_api/errors/exposure_list_predicted_functional_use_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_functional_use.exposure_search_collected_functional_use_by_cichem_id

- **Route**: `GET /exposure/use/functional/collected/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_search_collected_functional_use_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId`
- **Returns (parsed)**: `FunctionalUseResponse`
- **Returns (raw)**: `ApiResult[FunctionalUseResponse, ExposureSearchCollectedFunctionalUseByCichemIdErrorBody]`
- **Error**: `ExposureSearchCollectedFunctionalUseByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `FunctionalUseResponse` | `chemical_insights_api/models/functional_use_response.py` |
| `ExposureSearchCollectedFunctionalUseByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_search_collected_functional_use_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_functional_use.exposure_search_predicted_functional_use_by_cichem_id

- **Route**: `GET /exposure/use/functional/predicted/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_search_predicted_functional_use_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId`
- **Returns (parsed)**: `PredictedFunctionalUseResponse`
- **Returns (raw)**: `ApiResult[PredictedFunctionalUseResponse, ExposureSearchPredictedFunctionalUseByCichemIdErrorBody]`
- **Error**: `ExposureSearchPredictedFunctionalUseByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `PredictedFunctionalUseResponse` | `chemical_insights_api/models/predicted_functional_use_response.py` |
| `ExposureSearchPredictedFunctionalUseByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_search_predicted_functional_use_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

