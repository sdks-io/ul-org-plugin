<!-- Generated file — do not edit; regenerated with the SDK by r-plugin/scripts/make-r-map.mjs. -->

# HazardAssessmentsApi — operations

Accessor: `api$hazard_assessments_api` · Source: `R/hazard_assessments_api.R` · Reference: `docs/HazardAssessmentsApi.md` · 6 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants cover and are otherwise self-contained. `api` is the `chemicalinsights_api` wrapper (see sdk-map.md). Every signature also has a `<name>_with_http_info()` peer with the same arguments. **Type sources** names the file declaring each generated class an operation mentions.

### api$hazard_assessments_api$hazard_batch_search_assessment_by_cichem_id

Batch search assessments by cichem_id

- **Route**: `POST /hazard/assessments/search/by-cichem-id`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_batch_search_assessment_by_cichem_id(assessment_batch_by_cichem_id_request, projection = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `assessment_batch_by_cichem_id_request` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `assessment_batch_by_cichem_id_request` — body, a `AssessmentBatchByCichemIdRequest` (`AssessmentBatchByCichemIdRequest$new(...)`) or a JSON string (`application/json`) · `projection` — query
- **Returns**: `AssessmentProjectionResponse` — `hazard_batch_search_assessment_by_cichem_id()` returns it; `hazard_batch_search_assessment_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses into a **oneOf wrapper**: `$actual_type` names the model it holds (`AssessmentCancerPotencySearchResponse`, `AssessmentDetailSearchResponse`, `AssessmentNavigatorSearchResponse`, `AssessmentNoncancerSearchResponse`; `projection` decides which) and `$actual_instance` is that model — read `$data` there, not on the wrapper
- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 413 (ProblemDetail) · 415 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `AssessmentProjectionResponse` | `R/assessment_projection_response.R` |
| `AssessmentBatchByCichemIdRequest` | `R/assessment_batch_by_cichem_id_request.R` |

### api$hazard_assessments_api$hazard_batch_search_carcinogenic_classification_by_cichem_id

Batch search carcinogenic classification by cichem_id

- **Route**: `POST /hazard/carcinogenic-classifications/search/by-cichem-id`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_batch_search_carcinogenic_classification_by_cichem_id(carcinogenic_classification_batch_by_cichem_id_request, data_file = NULL, ..., .parse = TRUE)`
  - required: `carcinogenic_classification_batch_by_cichem_id_request` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `carcinogenic_classification_batch_by_cichem_id_request` — body, a `CarcinogenicClassificationBatchByCichemIdRequest` (`CarcinogenicClassificationBatchByCichemIdRequest$new(...)`) or a JSON string (`application/json`)
- **Returns**: `CarcinogenicClassificationSearchResponse` — `hazard_batch_search_carcinogenic_classification_by_cichem_id()` returns it; `hazard_batch_search_carcinogenic_classification_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 413 (ProblemDetail) · 415 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `CarcinogenicClassificationSearchResponse` | `R/carcinogenic_classification_search_response.R` |
| `CarcinogenicClassificationBatchByCichemIdRequest` | `R/carcinogenic_classification_batch_by_cichem_id_request.R` |

### api$hazard_assessments_api$hazard_list_assessment

List assessments

- **Route**: `GET /hazard/assessments`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_list_assessment(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `AssessmentListResponse` — `hazard_list_assessment()` returns it; `hazard_list_assessment_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `AssessmentListResponse` | `R/assessment_list_response.R` |

### api$hazard_assessments_api$hazard_list_carcinogenic_classification

List carcinogenic classifications

- **Route**: `GET /hazard/carcinogenic-classifications`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_list_carcinogenic_classification(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `CarcinogenicClassificationListResponse` — `hazard_list_carcinogenic_classification()` returns it; `hazard_list_carcinogenic_classification_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `CarcinogenicClassificationListResponse` | `R/carcinogenic_classification_list_response.R` |

### api$hazard_assessments_api$hazard_search_assessment_by_cichem_id

Search assessments by cichem_id

- **Route**: `GET /hazard/assessments/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_search_assessment_by_cichem_id(cichem_id, projection = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns**: `AssessmentProjectionResponse` — `hazard_search_assessment_by_cichem_id()` returns it; `hazard_search_assessment_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses into a **oneOf wrapper**: `$actual_type` names the model it holds (`AssessmentCancerPotencySearchResponse`, `AssessmentDetailSearchResponse`, `AssessmentNavigatorSearchResponse`, `AssessmentNoncancerSearchResponse`; `projection` decides which) and `$actual_instance` is that model — read `$data` there, not on the wrapper
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `AssessmentProjectionResponse` | `R/assessment_projection_response.R` |

### api$hazard_assessments_api$hazard_search_carcinogenic_classification_by_cichem_id

Search carcinogenic classification by cichem_id

- **Route**: `GET /hazard/carcinogenic-classifications/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `hazard_search_carcinogenic_classification_by_cichem_id(cichem_id, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId`
- **Returns**: `CarcinogenicClassificationSearchResponse` — `hazard_search_carcinogenic_classification_by_cichem_id()` returns it; `hazard_search_carcinogenic_classification_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `CarcinogenicClassificationSearchResponse` | `R/carcinogenic_classification_search_response.R` |
