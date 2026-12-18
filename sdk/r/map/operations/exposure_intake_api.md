<!-- Generated file — do not edit; regenerated with the SDK by r-plugin/scripts/make-r-map.mjs. -->

# ExposureIntakeApi — operations

Accessor: `api$exposure_intake_api` · Source: `R/exposure_intake_api.R` · Reference: `docs/ExposureIntakeApi.md` · 11 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants cover and are otherwise self-contained. `api` is the `chemicalinsights_api` wrapper (see sdk-map.md). Every signature also has a `<name>_with_http_info()` peer with the same arguments. **Type sources** names the file declaring each generated class an operation mentions.

### api$exposure_intake_api$exposure_batch_search_intake_inference_by_cichem_id

Find exposure inferences by list of CiChem IDs

- **Route**: `POST /exposure/intake/inferences/search/by-cichem-id`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_batch_search_intake_inference_by_cichem_id(intake_inference_batch_request, data_file = NULL, ..., .parse = TRUE)`
  - required: `intake_inference_batch_request` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `intake_inference_batch_request` — body, a `IntakeInferenceBatchRequest` (`IntakeInferenceBatchRequest$new(...)`) or a JSON string (`application/json`)
- **Returns**: list of `IntakeInferenceFullResponse` — `exposure_batch_search_intake_inference_by_cichem_id()` returns it; `exposure_batch_search_intake_inference_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 413 (ProblemDetail) · 415 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `IntakeInferenceFullResponse` | `R/intake_inference_full_response.R` |
| `IntakeInferenceBatchRequest` | `R/intake_inference_batch_request.R` |

### api$exposure_intake_api$exposure_batch_search_intake_pathway_by_cichem_id

Batch search exposure pathways by cichem_id

- **Route**: `POST /exposure/intake/pathways/search/by-cichem-id`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_batch_search_intake_pathway_by_cichem_id(intake_pathway_batch_request, data_file = NULL, ..., .parse = TRUE)`
  - required: `intake_pathway_batch_request` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `intake_pathway_batch_request` — body, a `IntakePathwayBatchRequest` (`IntakePathwayBatchRequest$new(...)`) or a JSON string (`application/json`)
- **Returns**: `IntakePathwayFullSearchResponse` — `exposure_batch_search_intake_pathway_by_cichem_id()` returns it; `exposure_batch_search_intake_pathway_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 413 (ProblemDetail) · 415 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `IntakePathwayFullSearchResponse` | `R/intake_pathway_full_search_response.R` |
| `IntakePathwayBatchRequest` | `R/intake_pathway_batch_request.R` |

### api$exposure_intake_api$exposure_batch_search_intake_prediction_by_cichem_id

Find exposure predictions by list of CiChem IDs

- **Route**: `POST /exposure/intake/predictions/search/by-cichem-id`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_batch_search_intake_prediction_by_cichem_id(intake_prediction_batch_request, projection = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `intake_prediction_batch_request` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `intake_prediction_batch_request` — body, a `IntakePredictionBatchRequest` (`IntakePredictionBatchRequest$new(...)`) or a JSON string (`application/json`) · `projection` — query
- **Returns**: list of `IntakePredictionLookupProjectionResponse` — `exposure_batch_search_intake_prediction_by_cichem_id()` returns it; `exposure_batch_search_intake_prediction_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses into a **oneOf wrapper**: `$actual_type` names the model it holds (`IntakePredictionDetailResponse`, `IntakePredictionSeem3ConsensusPathTilesResponse`; `projection` decides which) and `$actual_instance` is that model — read `$data` there, not on the wrapper
- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 413 (ProblemDetail) · 415 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `IntakePredictionLookupProjectionResponse` | `R/intake_prediction_lookup_projection_response.R` |
| `IntakePredictionBatchRequest` | `R/intake_prediction_batch_request.R` |

### api$exposure_intake_api$exposure_list_intake_inference

List exposure inferences

- **Route**: `GET /exposure/intake/inferences`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_list_intake_inference(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `IntakeInferenceListResponse` — `exposure_list_intake_inference()` returns it; `exposure_list_intake_inference_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `IntakeInferenceListResponse` | `R/intake_inference_list_response.R` |

### api$exposure_intake_api$exposure_list_intake_pathway

List exposure pathways

- **Route**: `GET /exposure/intake/pathways`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_list_intake_pathway(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `IntakePathwayListResponse` — `exposure_list_intake_pathway()` returns it; `exposure_list_intake_pathway_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `IntakePathwayListResponse` | `R/intake_pathway_list_response.R` |

### api$exposure_intake_api$exposure_list_intake_prediction

List exposure predictions

- **Route**: `GET /exposure/intake/predictions`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_list_intake_prediction(projection = NULL, limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `projection` — query · `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `ExposureListIntakePrediction200Response` — `exposure_list_intake_prediction()` returns it; `exposure_list_intake_prediction_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses into a **oneOf wrapper**: `$actual_type` names the model it holds (`IntakePredictionListResponse`; `projection` decides which) and `$actual_instance` is that model — read `$data` there, not on the wrapper
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `ExposureListIntakePrediction200Response` | `R/exposure_list_intake_prediction200_response.R` |

### api$exposure_intake_api$exposure_list_intake_summary

List exposure-intake summaries

- **Route**: `GET /exposure/intake/summary`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_list_intake_summary(limit = 1000, next_cursor = NULL, data_file = NULL, ..., .parse = TRUE)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns**: `IntakeSummaryListResponse` — `exposure_list_intake_summary()` returns it; `exposure_list_intake_summary_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `IntakeSummaryListResponse` | `R/intake_summary_list_response.R` |

### api$exposure_intake_api$exposure_search_intake_inference_by_cichem_id

Find exposure inferences by CiChem ID

- **Route**: `GET /exposure/intake/inferences/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_search_intake_inference_by_cichem_id(cichem_id, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId`
- **Returns**: list of `IntakeInferenceFullResponse` — `exposure_search_intake_inference_by_cichem_id()` returns it; `exposure_search_intake_inference_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `IntakeInferenceFullResponse` | `R/intake_inference_full_response.R` |

### api$exposure_intake_api$exposure_search_intake_pathway_by_cichem_id

Search exposure pathways by CiChem ID

- **Route**: `GET /exposure/intake/pathways/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_search_intake_pathway_by_cichem_id(cichem_id, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId`
- **Returns**: `IntakePathwayFullSearchResponse` — `exposure_search_intake_pathway_by_cichem_id()` returns it; `exposure_search_intake_pathway_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `IntakePathwayFullSearchResponse` | `R/intake_pathway_full_search_response.R` |

### api$exposure_intake_api$exposure_search_intake_prediction_by_cichem_id

Find exposure predictions by CiChem ID

- **Route**: `GET /exposure/intake/predictions/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_search_intake_prediction_by_cichem_id(cichem_id, projection = NULL, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns**: list of `IntakePredictionLookupProjectionResponse` — `exposure_search_intake_prediction_by_cichem_id()` returns it; `exposure_search_intake_prediction_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses into a **oneOf wrapper**: `$actual_type` names the model it holds (`IntakePredictionDetailResponse`, `IntakePredictionSeem3ConsensusPathTilesResponse`; `projection` decides which) and `$actual_instance` is that model — read `$data` there, not on the wrapper
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `IntakePredictionLookupProjectionResponse` | `R/intake_prediction_lookup_projection_response.R` |

### api$exposure_intake_api$exposure_search_intake_summary_by_cichem_id

Get exposure-intake summary by CIChem ID

- **Route**: `GET /exposure/intake/search/by-cichem-id/{cichemId}`
- **Auth**: `api_keys[["api_key"]]` OR `api_keys[["x-api-key"]]` — set on the `ApiClient`; sent on every call that names it
- **Signature**: `exposure_search_intake_summary_by_cichem_id(cichem_id, data_file = NULL, ..., .parse = TRUE)`
  - required: `cichem_id` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `cichem_id` — path `cichemId`
- **Returns**: list of `IntakeSummaryResponse` — `exposure_search_intake_summary_by_cichem_id()` returns it; `exposure_search_intake_summary_by_cichem_id_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `IntakeSummaryResponse` | `R/intake_summary_response.R` |
