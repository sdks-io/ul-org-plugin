<!-- Generated file — do not edit; regenerated with the SDK. -->

# HazardAssessments — operations

Accessor: `client.hazard_assessments` · Source: `chemical_insights_api/apis/hazard_assessments.py` · 6 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants table covers and are otherwise self-contained, so chunk at block level. Signatures are the sync parsed spelling; the async and raw spellings take the same parameter names, the async ones typing `request_options` as `AsyncRequestOptionsOrDict` (see sdk-map.md). **Type sources** names the module declaring each type an operation mentions, so resolving a body, return or error payload is a lookup rather than a search; the runtime types `RawError` and `ApiResult` are excluded.

### client.hazard_assessments.hazard_batch_search_assessment_by_cichem_id

- **Route**: `POST /hazard/assessments/search/by-cichem-id`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_batch_search_assessment_by_cichem_id(body: AssessmentBatchByCichemIdRequest | AssessmentBatchByCichemIdRequestDict, *, projection: AssessmentProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `body`
- **Params**: `projection` — query · `body` — JSON body
- **Returns (parsed)**: `AssessmentProjectionResponse`
- **Returns (raw)**: `ApiResult[AssessmentProjectionResponse, HazardBatchSearchAssessmentByCichemIdErrorBody]`
- **Error**: `HazardBatchSearchAssessmentByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 413, 415, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `AssessmentBatchByCichemIdRequest` | `chemical_insights_api/models/assessment_batch_by_cichem_id_request.py` |
| `AssessmentBatchByCichemIdRequestDict` | `chemical_insights_api/models/assessment_batch_by_cichem_id_request.py` |
| `AssessmentProjectionOrStr` | `chemical_insights_api/models/enums/assessment_projection.py` |
| `AssessmentProjectionResponse` | `chemical_insights_api/models/unions/assessment_projection_response.py` |
| `HazardBatchSearchAssessmentByCichemIdErrorBody` | `chemical_insights_api/errors/hazard_batch_search_assessment_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assessments.hazard_batch_search_carcinogenic_classification_by_cichem_id

- **Route**: `POST /hazard/carcinogenic-classifications/search/by-cichem-id`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_batch_search_carcinogenic_classification_by_cichem_id(body: CarcinogenicClassificationBatchByCichemIdRequest | CarcinogenicClassificationBatchByCichemIdRequestDict, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `body`
- **Params**: `body` — JSON body
- **Returns (parsed)**: `CarcinogenicClassificationSearchResponse`
- **Returns (raw)**: `ApiResult[CarcinogenicClassificationSearchResponse, HazardBatchSearchCarcinogenicClassificationByCichemIdErrorBody]`
- **Error**: `HazardBatchSearchCarcinogenicClassificationByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 413, 415, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `CarcinogenicClassificationBatchByCichemIdRequest` | `chemical_insights_api/models/carcinogenic_classification_batch_by_cichem_id_request.py` |
| `CarcinogenicClassificationBatchByCichemIdRequestDict` | `chemical_insights_api/models/carcinogenic_classification_batch_by_cichem_id_request.py` |
| `CarcinogenicClassificationSearchResponse` | `chemical_insights_api/models/carcinogenic_classification_search_response.py` |
| `HazardBatchSearchCarcinogenicClassificationByCichemIdErrorBody` | `chemical_insights_api/errors/hazard_batch_search_carcinogenic_classification_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assessments.hazard_list_assessment

- **Route**: `GET /hazard/assessments`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_list_assessment(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `AssessmentListResponse`
- **Returns (raw)**: `ApiResult[AssessmentListResponse, HazardListAssessmentErrorBody]`
- **Error**: `HazardListAssessmentErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `AssessmentListResponse` | `chemical_insights_api/models/assessment_list_response.py` |
| `HazardListAssessmentErrorBody` | `chemical_insights_api/errors/hazard_list_assessment_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assessments.hazard_list_carcinogenic_classification

- **Route**: `GET /hazard/carcinogenic-classifications`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_list_carcinogenic_classification(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `CarcinogenicClassificationListResponse`
- **Returns (raw)**: `ApiResult[CarcinogenicClassificationListResponse, HazardListCarcinogenicClassificationErrorBody]`
- **Error**: `HazardListCarcinogenicClassificationErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `CarcinogenicClassificationListResponse` | `chemical_insights_api/models/carcinogenic_classification_list_response.py` |
| `HazardListCarcinogenicClassificationErrorBody` | `chemical_insights_api/errors/hazard_list_carcinogenic_classification_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assessments.hazard_search_assessment_by_cichem_id

- **Route**: `GET /hazard/assessments/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_search_assessment_by_cichem_id(cichem_id: str, *, projection: AssessmentProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns (parsed)**: `AssessmentProjectionResponse`
- **Returns (raw)**: `ApiResult[AssessmentProjectionResponse, HazardSearchAssessmentByCichemIdErrorBody]`
- **Error**: `HazardSearchAssessmentByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `AssessmentProjectionOrStr` | `chemical_insights_api/models/enums/assessment_projection.py` |
| `AssessmentProjectionResponse` | `chemical_insights_api/models/unions/assessment_projection_response.py` |
| `HazardSearchAssessmentByCichemIdErrorBody` | `chemical_insights_api/errors/hazard_search_assessment_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.hazard_assessments.hazard_search_carcinogenic_classification_by_cichem_id

- **Route**: `GET /hazard/carcinogenic-classifications/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def hazard_search_carcinogenic_classification_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId`
- **Returns (parsed)**: `CarcinogenicClassificationSearchResponse`
- **Returns (raw)**: `ApiResult[CarcinogenicClassificationSearchResponse, HazardSearchCarcinogenicClassificationByCichemIdErrorBody]`
- **Error**: `HazardSearchCarcinogenicClassificationByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `CarcinogenicClassificationSearchResponse` | `chemical_insights_api/models/carcinogenic_classification_search_response.py` |
| `HazardSearchCarcinogenicClassificationByCichemIdErrorBody` | `chemical_insights_api/errors/hazard_search_carcinogenic_classification_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

