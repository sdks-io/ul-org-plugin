<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureIntake — operations

Accessor: `client.exposure_intake` · Source: `chemical_insights_api/apis/exposure_intake.py` · 11 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants table covers and are otherwise self-contained, so chunk at block level. Signatures are the sync parsed spelling; the async and raw spellings take the same parameter names, the async ones typing `request_options` as `AsyncRequestOptionsOrDict` (see sdk-map.md). **Type sources** names the module declaring each type an operation mentions, so resolving a body, return or error payload is a lookup rather than a search; the runtime types `RawError` and `ApiResult` are excluded.

### client.exposure_intake.exposure_batch_search_intake_inference_by_cichem_id

- **Route**: `POST /exposure/intake/inferences/search/by-cichem-id`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_batch_search_intake_inference_by_cichem_id(body: IntakeInferenceBatchRequest | IntakeInferenceBatchRequestDict, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `body`
- **Params**: `body` — JSON body
- **Returns (parsed)**: `list[IntakeInferenceFullResponse]`
- **Returns (raw)**: `ApiResult[list[IntakeInferenceFullResponse], ExposureBatchSearchIntakeInferenceByCichemIdErrorBody]`
- **Error**: `ExposureBatchSearchIntakeInferenceByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 413, 415, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `IntakeInferenceBatchRequest` | `chemical_insights_api/models/intake_inference_batch_request.py` |
| `IntakeInferenceBatchRequestDict` | `chemical_insights_api/models/intake_inference_batch_request.py` |
| `IntakeInferenceFullResponse` | `chemical_insights_api/models/intake_inference_full_response.py` |
| `ExposureBatchSearchIntakeInferenceByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_batch_search_intake_inference_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_intake.exposure_batch_search_intake_pathway_by_cichem_id

- **Route**: `POST /exposure/intake/pathways/search/by-cichem-id`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_batch_search_intake_pathway_by_cichem_id(body: IntakePathwayBatchRequest | IntakePathwayBatchRequestDict, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `body`
- **Params**: `body` — JSON body
- **Returns (parsed)**: `IntakePathwayFullSearchResponse`
- **Returns (raw)**: `ApiResult[IntakePathwayFullSearchResponse, ExposureBatchSearchIntakePathwayByCichemIdErrorBody]`
- **Error**: `ExposureBatchSearchIntakePathwayByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 413, 415, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `IntakePathwayBatchRequest` | `chemical_insights_api/models/intake_pathway_batch_request.py` |
| `IntakePathwayBatchRequestDict` | `chemical_insights_api/models/intake_pathway_batch_request.py` |
| `IntakePathwayFullSearchResponse` | `chemical_insights_api/models/intake_pathway_full_search_response.py` |
| `ExposureBatchSearchIntakePathwayByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_batch_search_intake_pathway_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_intake.exposure_batch_search_intake_prediction_by_cichem_id

- **Route**: `POST /exposure/intake/predictions/search/by-cichem-id`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_batch_search_intake_prediction_by_cichem_id(body: IntakePredictionBatchRequest | IntakePredictionBatchRequestDict, *, projection: IntakePredictionLookupProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `body`
- **Params**: `projection` — query · `body` — JSON body
- **Returns (parsed)**: `list[IntakePredictionLookupProjectionResponse]`
- **Returns (raw)**: `ApiResult[list[IntakePredictionLookupProjectionResponse], ExposureBatchSearchIntakePredictionByCichemIdErrorBody]`
- **Error**: `ExposureBatchSearchIntakePredictionByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 413, 415, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `IntakePredictionBatchRequest` | `chemical_insights_api/models/intake_prediction_batch_request.py` |
| `IntakePredictionBatchRequestDict` | `chemical_insights_api/models/intake_prediction_batch_request.py` |
| `IntakePredictionLookupProjectionOrStr` | `chemical_insights_api/models/enums/intake_prediction_lookup_projection.py` |
| `IntakePredictionLookupProjectionResponse` | `chemical_insights_api/models/unions/intake_prediction_lookup_projection_response.py` |
| `ExposureBatchSearchIntakePredictionByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_batch_search_intake_prediction_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_intake.exposure_list_intake_inference

- **Route**: `GET /exposure/intake/inferences`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_list_intake_inference(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `IntakeInferenceListResponse`
- **Returns (raw)**: `ApiResult[IntakeInferenceListResponse, ExposureListIntakeInferenceErrorBody]`
- **Error**: `ExposureListIntakeInferenceErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `IntakeInferenceListResponse` | `chemical_insights_api/models/intake_inference_list_response.py` |
| `ExposureListIntakeInferenceErrorBody` | `chemical_insights_api/errors/exposure_list_intake_inference_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_intake.exposure_list_intake_pathway

- **Route**: `GET /exposure/intake/pathways`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_list_intake_pathway(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `IntakePathwayListResponse`
- **Returns (raw)**: `ApiResult[IntakePathwayListResponse, ExposureListIntakePathwayErrorBody]`
- **Error**: `ExposureListIntakePathwayErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `IntakePathwayListResponse` | `chemical_insights_api/models/intake_pathway_list_response.py` |
| `ExposureListIntakePathwayErrorBody` | `chemical_insights_api/errors/exposure_list_intake_pathway_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_intake.exposure_list_intake_prediction

- **Route**: `GET /exposure/intake/predictions`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_list_intake_prediction(*, projection: IntakePredictionListProjectionOrStr | None = None, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `projection` — query · `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `ExposureIntakePredictionsResponse`
- **Returns (raw)**: `ApiResult[ExposureIntakePredictionsResponse, ExposureListIntakePredictionErrorBody]`
- **Error**: `ExposureListIntakePredictionErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `IntakePredictionListProjectionOrStr` | `chemical_insights_api/models/enums/intake_prediction_list_projection.py` |
| `ExposureIntakePredictionsResponse` | `chemical_insights_api/models/unions/exposure_intake_predictions_response.py` |
| `ExposureListIntakePredictionErrorBody` | `chemical_insights_api/errors/exposure_list_intake_prediction_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_intake.exposure_list_intake_summary

- **Route**: `GET /exposure/intake/summary`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_list_intake_summary(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `IntakeSummaryListResponse`
- **Returns (raw)**: `ApiResult[IntakeSummaryListResponse, ExposureListIntakeSummaryErrorBody]`
- **Error**: `ExposureListIntakeSummaryErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `IntakeSummaryListResponse` | `chemical_insights_api/models/intake_summary_list_response.py` |
| `ExposureListIntakeSummaryErrorBody` | `chemical_insights_api/errors/exposure_list_intake_summary_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_intake.exposure_search_intake_inference_by_cichem_id

- **Route**: `GET /exposure/intake/inferences/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_search_intake_inference_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId`
- **Returns (parsed)**: `list[IntakeInferenceFullResponse]`
- **Returns (raw)**: `ApiResult[list[IntakeInferenceFullResponse], ExposureSearchIntakeInferenceByCichemIdErrorBody]`
- **Error**: `ExposureSearchIntakeInferenceByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `IntakeInferenceFullResponse` | `chemical_insights_api/models/intake_inference_full_response.py` |
| `ExposureSearchIntakeInferenceByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_search_intake_inference_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_intake.exposure_search_intake_pathway_by_cichem_id

- **Route**: `GET /exposure/intake/pathways/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_search_intake_pathway_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId`
- **Returns (parsed)**: `IntakePathwayFullSearchResponse`
- **Returns (raw)**: `ApiResult[IntakePathwayFullSearchResponse, ExposureSearchIntakePathwayByCichemIdErrorBody]`
- **Error**: `ExposureSearchIntakePathwayByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `IntakePathwayFullSearchResponse` | `chemical_insights_api/models/intake_pathway_full_search_response.py` |
| `ExposureSearchIntakePathwayByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_search_intake_pathway_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_intake.exposure_search_intake_prediction_by_cichem_id

- **Route**: `GET /exposure/intake/predictions/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_search_intake_prediction_by_cichem_id(cichem_id: str, *, projection: IntakePredictionLookupProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns (parsed)**: `list[IntakePredictionLookupProjectionResponse]`
- **Returns (raw)**: `ApiResult[list[IntakePredictionLookupProjectionResponse], ExposureSearchIntakePredictionByCichemIdErrorBody]`
- **Error**: `ExposureSearchIntakePredictionByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `IntakePredictionLookupProjectionOrStr` | `chemical_insights_api/models/enums/intake_prediction_lookup_projection.py` |
| `IntakePredictionLookupProjectionResponse` | `chemical_insights_api/models/unions/intake_prediction_lookup_projection_response.py` |
| `ExposureSearchIntakePredictionByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_search_intake_prediction_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_intake.exposure_search_intake_summary_by_cichem_id

- **Route**: `GET /exposure/intake/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_search_intake_summary_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId`
- **Returns (parsed)**: `list[IntakeSummaryResponse]`
- **Returns (raw)**: `ApiResult[list[IntakeSummaryResponse], ExposureSearchIntakeSummaryByCichemIdErrorBody]`
- **Error**: `ExposureSearchIntakeSummaryByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `IntakeSummaryResponse` | `chemical_insights_api/models/intake_summary_response.py` |
| `ExposureSearchIntakeSummaryByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_search_intake_summary_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

