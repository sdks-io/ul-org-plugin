<!-- Generated file — do not edit; regenerated with the SDK by r-plugin/scripts/make-r-map.mjs. -->

# ExposureMediaApi — operations

Accessor: `api$exposure_media_api` · Source: `R/exposure_media_api.R` · Reference: `docs/ExposureMediaApi.md` · 8 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants cover and are otherwise self-contained. `api` is the `chemicalinsights_api` wrapper (see sdk-map.md). Every signature also has a `<name>_with_http_info()` peer with the same arguments. **Type sources** names the file declaring each generated class an operation mentions.

### api$exposure_media_api$exposure_batch_search_sample_summary_by_cichem_id

Batch search sample summaries by chemical IDs

- **Route**: `POST /exposure/media/sample-summary/search/by-cichem-id`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_batch_search_sample_summary_by_cichem_id(sample_summary_batch_request, projection = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `sample_summary_batch_request` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `sample_summary_batch_request` — body, a `SampleSummaryBatchRequest` (`SampleSummaryBatchRequest$new(...)`) or a JSON string (`application/json`) · `projection` — query
- **Returns**: list of `SampleSummaryProjectionResponse` — `exposure_batch_search_sample_summary_by_cichem_id()` returns it; `exposure_batch_search_sample_summary_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses into a **oneOf wrapper**: `$actual_type` names the model it holds (`SampleSummaryDetailResponse`, `SampleSummaryNavigatorPlotResponse`; `projection` decides which) and `$actual_instance` is that model — read `$data` there, not on the wrapper
- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 413 (ProblemDetail) · 415 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `SampleSummaryProjectionResponse` | `R/sample_summary_projection_response.R` |
| `SampleSummaryBatchRequest` | `R/sample_summary_batch_request.R` |

### api$exposure_media_api$exposure_batch_search_study_detection_by_cichem_id

Batch search study detections by chemical IDs

- **Route**: `POST /exposure/media/study-detections/search/by-cichem-id`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_batch_search_study_detection_by_cichem_id(study_detection_batch_request, projection = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `study_detection_batch_request` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `study_detection_batch_request` — body, a `StudyDetectionBatchRequest` (`StudyDetectionBatchRequest$new(...)`) or a JSON string (`application/json`) · `projection` — query
- **Returns**: list of `StudyDetectionProjectionResponse` — `exposure_batch_search_study_detection_by_cichem_id()` returns it; `exposure_batch_search_study_detection_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses into a **oneOf wrapper**: `$actual_type` names the model it holds (`StudyDetectionDetailResponse`, `StudyDetectionNavigatorByCountryResponse`, `StudyDetectionNavigatorBySourceResponse`; `projection` decides which) and `$actual_instance` is that model — read `$data` there, not on the wrapper
- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 413 (ProblemDetail) · 415 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `StudyDetectionProjectionResponse` | `R/study_detection_projection_response.R` |
| `StudyDetectionBatchRequest` | `R/study_detection_batch_request.R` |

### api$exposure_media_api$exposure_get_media_by_cichem_id

Get distinct harmonized media by CICHEM ID

- **Route**: `GET /exposure/media/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_get_media_by_cichem_id(cichem_id, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId`
- **Returns**: list of `MediaResponse` — `exposure_get_media_by_cichem_id()` returns it; `exposure_get_media_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `MediaResponse` | `R/media_response.R` |

### api$exposure_media_api$exposure_get_sample_summary_by_cichem_id

Search sample summaries by chemical ID

- **Route**: `GET /exposure/media/sample-summary/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_get_sample_summary_by_cichem_id(cichem_id, projection = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns**: list of `SampleSummaryProjectionResponse` — `exposure_get_sample_summary_by_cichem_id()` returns it; `exposure_get_sample_summary_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses into a **oneOf wrapper**: `$actual_type` names the model it holds (`SampleSummaryDetailResponse`, `SampleSummaryNavigatorPlotResponse`; `projection` decides which) and `$actual_instance` is that model — read `$data` there, not on the wrapper
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `SampleSummaryProjectionResponse` | `R/sample_summary_projection_response.R` |

### api$exposure_media_api$exposure_get_study_detection_by_cichem_id

Search study detections by chemical ID

- **Route**: `GET /exposure/media/study-detections/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_get_study_detection_by_cichem_id(cichem_id, projection = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns**: list of `StudyDetectionProjectionResponse` — `exposure_get_study_detection_by_cichem_id()` returns it; `exposure_get_study_detection_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses into a **oneOf wrapper**: `$actual_type` names the model it holds (`StudyDetectionDetailResponse`, `StudyDetectionNavigatorByCountryResponse`, `StudyDetectionNavigatorBySourceResponse`; `projection` decides which) and `$actual_instance` is that model — read `$data` there, not on the wrapper
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `StudyDetectionProjectionResponse` | `R/study_detection_projection_response.R` |

### api$exposure_media_api$exposure_list_media

Get all distinct harmonized media

- **Route**: `GET /exposure/media`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_list_media(data_file = NULL, ..., .parse = TRUE)`
- **Returns**: list of `MediaResponse` — `exposure_list_media()` returns it; `exposure_list_media_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `MediaResponse` | `R/media_response.R` |

### api$exposure_media_api$exposure_list_sample_summary

List sample summaries

- **Route**: `GET /exposure/media/sample-summary`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_list_sample_summary(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `SampleSummaryListResponse` — `exposure_list_sample_summary()` returns it; `exposure_list_sample_summary_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `SampleSummaryListResponse` | `R/sample_summary_list_response.R` |

### api$exposure_media_api$exposure_list_study_detection

List study detections

- **Route**: `GET /exposure/media/study-detections`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_list_study_detection(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `StudyDetectionListResponse` — `exposure_list_study_detection()` returns it; `exposure_list_study_detection_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `StudyDetectionListResponse` | `R/study_detection_list_response.R` |
