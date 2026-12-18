<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureMedia — operations

Accessor: `client.exposure_media` · Source: `chemical_insights_api/apis/exposure_media.py` · 8 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants table covers and are otherwise self-contained, so chunk at block level. Signatures are the sync parsed spelling; the async and raw spellings take the same parameter names, the async ones typing `request_options` as `AsyncRequestOptionsOrDict` (see sdk-map.md). **Type sources** names the module declaring each type an operation mentions, so resolving a body, return or error payload is a lookup rather than a search; the runtime types `RawError` and `ApiResult` are excluded.

### client.exposure_media.exposure_batch_search_sample_summary_by_cichem_id

- **Route**: `POST /exposure/media/sample-summary/search/by-cichem-id`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_batch_search_sample_summary_by_cichem_id(body: SampleSummaryBatchRequest | SampleSummaryBatchRequestDict, *, projection: SampleSummaryProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `body`
- **Params**: `projection` — query · `body` — JSON body
- **Returns (parsed)**: `list[SampleSummaryProjectionResponse]`
- **Returns (raw)**: `ApiResult[list[SampleSummaryProjectionResponse], ExposureBatchSearchSampleSummaryByCichemIdErrorBody]`
- **Error**: `ExposureBatchSearchSampleSummaryByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 413, 415, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `SampleSummaryBatchRequest` | `chemical_insights_api/models/sample_summary_batch_request.py` |
| `SampleSummaryBatchRequestDict` | `chemical_insights_api/models/sample_summary_batch_request.py` |
| `SampleSummaryProjectionOrStr` | `chemical_insights_api/models/enums/sample_summary_projection.py` |
| `SampleSummaryProjectionResponse` | `chemical_insights_api/models/unions/sample_summary_projection_response.py` |
| `ExposureBatchSearchSampleSummaryByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_batch_search_sample_summary_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_media.exposure_batch_search_study_detection_by_cichem_id

- **Route**: `POST /exposure/media/study-detections/search/by-cichem-id`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_batch_search_study_detection_by_cichem_id(body: StudyDetectionBatchRequest | StudyDetectionBatchRequestDict, *, projection: StudyDetectionProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `body`
- **Params**: `projection` — query · `body` — JSON body
- **Returns (parsed)**: `list[StudyDetectionProjectionResponse]`
- **Returns (raw)**: `ApiResult[list[StudyDetectionProjectionResponse], ExposureBatchSearchStudyDetectionByCichemIdErrorBody]`
- **Error**: `ExposureBatchSearchStudyDetectionByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 413, 415, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `StudyDetectionBatchRequest` | `chemical_insights_api/models/study_detection_batch_request.py` |
| `StudyDetectionBatchRequestDict` | `chemical_insights_api/models/study_detection_batch_request.py` |
| `StudyDetectionProjectionOrStr` | `chemical_insights_api/models/enums/study_detection_projection.py` |
| `StudyDetectionProjectionResponse` | `chemical_insights_api/models/unions/study_detection_projection_response.py` |
| `ExposureBatchSearchStudyDetectionByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_batch_search_study_detection_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_media.exposure_get_media_by_cichem_id

- **Route**: `GET /exposure/media/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_get_media_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId`
- **Returns (parsed)**: `list[MediaResponse]`
- **Returns (raw)**: `ApiResult[list[MediaResponse], ExposureGetMediaByCichemIdErrorBody]`
- **Error**: `ExposureGetMediaByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `MediaResponse` | `chemical_insights_api/models/media_response.py` |
| `ExposureGetMediaByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_get_media_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_media.exposure_get_sample_summary_by_cichem_id

- **Route**: `GET /exposure/media/sample-summary/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_get_sample_summary_by_cichem_id(cichem_id: str, *, projection: SampleSummaryProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns (parsed)**: `list[SampleSummaryProjectionResponse]`
- **Returns (raw)**: `ApiResult[list[SampleSummaryProjectionResponse], ExposureGetSampleSummaryByCichemIdErrorBody]`
- **Error**: `ExposureGetSampleSummaryByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `SampleSummaryProjectionOrStr` | `chemical_insights_api/models/enums/sample_summary_projection.py` |
| `SampleSummaryProjectionResponse` | `chemical_insights_api/models/unions/sample_summary_projection_response.py` |
| `ExposureGetSampleSummaryByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_get_sample_summary_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_media.exposure_get_study_detection_by_cichem_id

- **Route**: `GET /exposure/media/study-detections/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_get_study_detection_by_cichem_id(cichem_id: str, *, projection: StudyDetectionProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns (parsed)**: `list[StudyDetectionProjectionResponse]`
- **Returns (raw)**: `ApiResult[list[StudyDetectionProjectionResponse], ExposureGetStudyDetectionByCichemIdErrorBody]`
- **Error**: `ExposureGetStudyDetectionByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `StudyDetectionProjectionOrStr` | `chemical_insights_api/models/enums/study_detection_projection.py` |
| `StudyDetectionProjectionResponse` | `chemical_insights_api/models/unions/study_detection_projection_response.py` |
| `ExposureGetStudyDetectionByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_get_study_detection_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_media.exposure_list_media

- **Route**: `GET /exposure/media`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_list_media(*, request_options: RequestOptionsOrDict | None = None)`
- **Returns (parsed)**: `list[MediaResponse]`
- **Returns (raw)**: `ApiResult[list[MediaResponse], ExposureListMediaErrorBody]`
- **Error**: `ExposureListMediaErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `MediaResponse` | `chemical_insights_api/models/media_response.py` |
| `ExposureListMediaErrorBody` | `chemical_insights_api/errors/exposure_list_media_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_media.exposure_list_sample_summary

- **Route**: `GET /exposure/media/sample-summary`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_list_sample_summary(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `SampleSummaryListResponse`
- **Returns (raw)**: `ApiResult[SampleSummaryListResponse, ExposureListSampleSummaryErrorBody]`
- **Error**: `ExposureListSampleSummaryErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `SampleSummaryListResponse` | `chemical_insights_api/models/sample_summary_list_response.py` |
| `ExposureListSampleSummaryErrorBody` | `chemical_insights_api/errors/exposure_list_sample_summary_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_media.exposure_list_study_detection

- **Route**: `GET /exposure/media/study-detections`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_list_study_detection(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `StudyDetectionListResponse`
- **Returns (raw)**: `ApiResult[StudyDetectionListResponse, ExposureListStudyDetectionErrorBody]`
- **Error**: `ExposureListStudyDetectionErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `StudyDetectionListResponse` | `chemical_insights_api/models/study_detection_list_response.py` |
| `ExposureListStudyDetectionErrorBody` | `chemical_insights_api/errors/exposure_list_study_detection_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

