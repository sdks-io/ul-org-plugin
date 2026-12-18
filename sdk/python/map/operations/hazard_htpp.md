<!-- Generated file — do not edit; regenerated with the SDK. -->

# HazardHtpp — operations

Accessor: `client.hazard_htpp` · Source: `chemical_insights_api/apis/hazard_htpp.py` · 9 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants table covers and are otherwise self-contained, so chunk at block level. Signatures are the sync parsed spelling; the async and raw spellings take the same parameter names, the async ones typing `request_options` as `AsyncRequestOptionsOrDict` (see sdk-map.md). **Type sources** names the module declaring each type an operation mentions, so resolving a body, return or error payload is a lookup rather than a search; the runtime types `RawError` and `ApiResult` are excluded.

### client.hazard_htpp.hazard_batch_search_htpp_category_by_cichem_id

- **Route**: `POST /hazard/profiling/htpp/category/search/by-cichem-id`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_batch_search_htpp_category_by_cichem_id(body: HtppCategoryBatchRequest | HtppCategoryBatchRequestDict, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `body`
- **Params**: `body` — JSON body
- **Returns (parsed)**: `list[HtppCategoryResponse]`
- **Returns (raw)**: `ApiResult[list[HtppCategoryResponse], HazardBatchSearchHtppCategoryByCichemIdErrorBody]`
- **Error**: `HazardBatchSearchHtppCategoryByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 413, 415, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `HtppCategoryBatchRequest` | `chemical_insights_api/models/htpp_category_batch_request.py` |
| `HtppCategoryBatchRequestDict` | `chemical_insights_api/models/htpp_category_batch_request.py` |
| `HtppCategoryResponse` | `chemical_insights_api/models/htpp_category_response.py` |
| `HazardBatchSearchHtppCategoryByCichemIdErrorBody` | `chemical_insights_api/errors/hazard_batch_search_htpp_category_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_htpp.hazard_batch_search_htpp_feature_by_cichem_id

- **Route**: `POST /hazard/profiling/htpp/feature/search/by-cichem-id`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_batch_search_htpp_feature_by_cichem_id(body: HtppFeatureBatchRequest | HtppFeatureBatchRequestDict, *, projection: HtppFeatureProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `body`
- **Params**: `projection` — query · `body` — JSON body
- **Returns (parsed)**: `list[HtppFeatureProjectionResponse]`
- **Returns (raw)**: `ApiResult[list[HtppFeatureProjectionResponse], HazardBatchSearchHtppFeatureByCichemIdErrorBody]`
- **Error**: `HazardBatchSearchHtppFeatureByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 413, 415, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `HtppFeatureBatchRequest` | `chemical_insights_api/models/htpp_feature_batch_request.py` |
| `HtppFeatureBatchRequestDict` | `chemical_insights_api/models/htpp_feature_batch_request.py` |
| `HtppFeatureProjectionOrStr` | `chemical_insights_api/models/enums/htpp_feature_projection.py` |
| `HtppFeatureProjectionResponse` | `chemical_insights_api/models/unions/htpp_feature_projection_response.py` |
| `HazardBatchSearchHtppFeatureByCichemIdErrorBody` | `chemical_insights_api/errors/hazard_batch_search_htpp_feature_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_htpp.hazard_batch_search_htpp_pod_by_cichem_id

- **Route**: `POST /hazard/profiling/htpp/pod/search/by-cichem-id`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_batch_search_htpp_pod_by_cichem_id(body: HtppPodBatchRequest | HtppPodBatchRequestDict, *, projection: HtppPodProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `body`
- **Params**: `projection` — query · `body` — JSON body
- **Returns (parsed)**: `list[HtppPodProjectionResponse]`
- **Returns (raw)**: `ApiResult[list[HtppPodProjectionResponse], HazardBatchSearchHtppPodByCichemIdErrorBody]`
- **Error**: `HazardBatchSearchHtppPodByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 413, 415, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `HtppPodBatchRequest` | `chemical_insights_api/models/htpp_pod_batch_request.py` |
| `HtppPodBatchRequestDict` | `chemical_insights_api/models/htpp_pod_batch_request.py` |
| `HtppPodProjectionOrStr` | `chemical_insights_api/models/enums/htpp_pod_projection.py` |
| `HtppPodProjectionResponse` | `chemical_insights_api/models/unions/htpp_pod_projection_response.py` |
| `HazardBatchSearchHtppPodByCichemIdErrorBody` | `chemical_insights_api/errors/hazard_batch_search_htpp_pod_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_htpp.hazard_list_htpp_category

- **Route**: `GET /hazard/profiling/htpp/category`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_list_htpp_category(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `HtppCategoryListResponse`
- **Returns (raw)**: `ApiResult[HtppCategoryListResponse, HazardListHtppCategoryErrorBody]`
- **Error**: `HazardListHtppCategoryErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `HtppCategoryListResponse` | `chemical_insights_api/models/htpp_category_list_response.py` |
| `HazardListHtppCategoryErrorBody` | `chemical_insights_api/errors/hazard_list_htpp_category_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_htpp.hazard_list_htpp_feature

- **Route**: `GET /hazard/profiling/htpp/feature`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_list_htpp_feature(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `HtppFeatureListResponse`
- **Returns (raw)**: `ApiResult[HtppFeatureListResponse, HazardListHtppFeatureErrorBody]`
- **Error**: `HazardListHtppFeatureErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `HtppFeatureListResponse` | `chemical_insights_api/models/htpp_feature_list_response.py` |
| `HazardListHtppFeatureErrorBody` | `chemical_insights_api/errors/hazard_list_htpp_feature_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_htpp.hazard_list_htpp_pod

- **Route**: `GET /hazard/profiling/htpp/pod`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_list_htpp_pod(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `HtppPodListResponse`
- **Returns (raw)**: `ApiResult[HtppPodListResponse, HazardListHtppPodErrorBody]`
- **Error**: `HazardListHtppPodErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `HtppPodListResponse` | `chemical_insights_api/models/htpp_pod_list_response.py` |
| `HazardListHtppPodErrorBody` | `chemical_insights_api/errors/hazard_list_htpp_pod_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_htpp.hazard_search_htpp_category_by_cichem_id

- **Route**: `GET /hazard/profiling/htpp/category/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_search_htpp_category_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId`
- **Returns (parsed)**: `list[HtppCategoryResponse]`
- **Returns (raw)**: `ApiResult[list[HtppCategoryResponse], HazardSearchHtppCategoryByCichemIdErrorBody]`
- **Error**: `HazardSearchHtppCategoryByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `HtppCategoryResponse` | `chemical_insights_api/models/htpp_category_response.py` |
| `HazardSearchHtppCategoryByCichemIdErrorBody` | `chemical_insights_api/errors/hazard_search_htpp_category_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_htpp.hazard_search_htpp_feature_by_cichem_id

- **Route**: `GET /hazard/profiling/htpp/feature/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_search_htpp_feature_by_cichem_id(cichem_id: str, *, projection: HtppFeatureProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns (parsed)**: `list[HtppFeatureProjectionResponse]`
- **Returns (raw)**: `ApiResult[list[HtppFeatureProjectionResponse], HazardSearchHtppFeatureByCichemIdErrorBody]`
- **Error**: `HazardSearchHtppFeatureByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `HtppFeatureProjectionOrStr` | `chemical_insights_api/models/enums/htpp_feature_projection.py` |
| `HtppFeatureProjectionResponse` | `chemical_insights_api/models/unions/htpp_feature_projection_response.py` |
| `HazardSearchHtppFeatureByCichemIdErrorBody` | `chemical_insights_api/errors/hazard_search_htpp_feature_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_htpp.hazard_search_htpp_pod_by_cichem_id

- **Route**: `GET /hazard/profiling/htpp/pod/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_search_htpp_pod_by_cichem_id(cichem_id: str, *, projection: HtppPodProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns (parsed)**: `list[HtppPodProjectionResponse]`
- **Returns (raw)**: `ApiResult[list[HtppPodProjectionResponse], HazardSearchHtppPodByCichemIdErrorBody]`
- **Error**: `HazardSearchHtppPodByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `HtppPodProjectionOrStr` | `chemical_insights_api/models/enums/htpp_pod_projection.py` |
| `HtppPodProjectionResponse` | `chemical_insights_api/models/unions/htpp_pod_projection_response.py` |
| `HazardSearchHtppPodByCichemIdErrorBody` | `chemical_insights_api/errors/hazard_search_htpp_pod_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

