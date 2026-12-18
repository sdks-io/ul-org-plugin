<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureEmission — operations

Accessor: `client.exposure_emission` · Source: `chemical_insights_api/apis/exposure_emission.py` · 9 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants table covers and are otherwise self-contained, so chunk at block level. Signatures are the sync parsed spelling; the async and raw spellings take the same parameter names, the async ones typing `request_options` as `AsyncRequestOptionsOrDict` (see sdk-map.md). **Type sources** names the module declaring each type an operation mentions, so resolving a body, return or error payload is a lookup rather than a search; the runtime types `RawError` and `ApiResult` are excluded.

### client.exposure_emission.exposure_batch_search_emission_by_cichem_id

- **Route**: `POST /exposure/emission/search/by-cichem-id`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_batch_search_emission_by_cichem_id(body: EmissionCichemIdBatchRequest | EmissionCichemIdBatchRequestDict, *, projection: EmissionProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `body`
- **Params**: `projection` — query · `body` — JSON body
- **Returns (parsed)**: `list[EmissionProjectionResponse]`
- **Returns (raw)**: `ApiResult[list[EmissionProjectionResponse], ExposureBatchSearchEmissionByCichemIdErrorBody]`
- **Error**: `ExposureBatchSearchEmissionByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 413, 415, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `EmissionCichemIdBatchRequest` | `chemical_insights_api/models/emission_cichem_id_batch_request.py` |
| `EmissionCichemIdBatchRequestDict` | `chemical_insights_api/models/emission_cichem_id_batch_request.py` |
| `EmissionProjectionOrStr` | `chemical_insights_api/models/enums/emission_projection.py` |
| `EmissionProjectionResponse` | `chemical_insights_api/models/unions/emission_projection_response.py` |
| `ExposureBatchSearchEmissionByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_batch_search_emission_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_emission.exposure_batch_search_predicted_emission_by_cichem_id

- **Route**: `POST /exposure/emission/predicted/search/by-cichem-id`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_batch_search_predicted_emission_by_cichem_id(body: EmissionCichemIdBatchRequest | EmissionCichemIdBatchRequestDict, *, projection: EmissionProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `body`
- **Params**: `projection` — query · `body` — JSON body
- **Returns (parsed)**: `list[PredictedEmissionProjectionResponse]`
- **Returns (raw)**: `ApiResult[list[PredictedEmissionProjectionResponse], ExposureBatchSearchPredictedEmissionByCichemIdErrorBody]`
- **Error**: `ExposureBatchSearchPredictedEmissionByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 413, 415, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `EmissionCichemIdBatchRequest` | `chemical_insights_api/models/emission_cichem_id_batch_request.py` |
| `EmissionCichemIdBatchRequestDict` | `chemical_insights_api/models/emission_cichem_id_batch_request.py` |
| `EmissionProjectionOrStr` | `chemical_insights_api/models/enums/emission_projection.py` |
| `PredictedEmissionProjectionResponse` | `chemical_insights_api/models/unions/predicted_emission_projection_response.py` |
| `ExposureBatchSearchPredictedEmissionByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_batch_search_predicted_emission_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_emission.exposure_batch_search_production_use_by_cichem_id

- **Route**: `POST /exposure/emission/production-use/search/by-cichem-id`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_batch_search_production_use_by_cichem_id(body: EmissionCichemIdBatchRequest | EmissionCichemIdBatchRequestDict, *, projection: ProductionUseProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `body`
- **Params**: `projection` — query · `body` — JSON body
- **Returns (parsed)**: `list[ProductionUseProjectionResponse]`
- **Returns (raw)**: `ApiResult[list[ProductionUseProjectionResponse], ExposureBatchSearchProductionUseByCichemIdErrorBody]`
- **Error**: `ExposureBatchSearchProductionUseByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 413, 415, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `EmissionCichemIdBatchRequest` | `chemical_insights_api/models/emission_cichem_id_batch_request.py` |
| `EmissionCichemIdBatchRequestDict` | `chemical_insights_api/models/emission_cichem_id_batch_request.py` |
| `ProductionUseProjectionOrStr` | `chemical_insights_api/models/enums/production_use_projection.py` |
| `ProductionUseProjectionResponse` | `chemical_insights_api/models/unions/production_use_projection_response.py` |
| `ExposureBatchSearchProductionUseByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_batch_search_production_use_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_emission.exposure_list_emission

- **Route**: `GET /exposure/emission`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_list_emission(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `EmissionListResponse`
- **Returns (raw)**: `ApiResult[EmissionListResponse, ExposureListEmissionErrorBody]`
- **Error**: `ExposureListEmissionErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `EmissionListResponse` | `chemical_insights_api/models/emission_list_response.py` |
| `ExposureListEmissionErrorBody` | `chemical_insights_api/errors/exposure_list_emission_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_emission.exposure_list_predicted_emission

- **Route**: `GET /exposure/emission/predicted`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_list_predicted_emission(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `PredictedEmissionListResponse`
- **Returns (raw)**: `ApiResult[PredictedEmissionListResponse, ExposureListPredictedEmissionErrorBody]`
- **Error**: `ExposureListPredictedEmissionErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `PredictedEmissionListResponse` | `chemical_insights_api/models/predicted_emission_list_response.py` |
| `ExposureListPredictedEmissionErrorBody` | `chemical_insights_api/errors/exposure_list_predicted_emission_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_emission.exposure_list_production_use

- **Route**: `GET /exposure/emission/production-use`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_list_production_use(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `ProductionUseListResponse`
- **Returns (raw)**: `ApiResult[ProductionUseListResponse, ExposureListProductionUseErrorBody]`
- **Error**: `ExposureListProductionUseErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ProductionUseListResponse` | `chemical_insights_api/models/production_use_list_response.py` |
| `ExposureListProductionUseErrorBody` | `chemical_insights_api/errors/exposure_list_production_use_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_emission.exposure_search_emission_by_cichem_id

- **Route**: `GET /exposure/emission/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_search_emission_by_cichem_id(cichem_id: str, *, projection: EmissionProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns (parsed)**: `list[EmissionProjectionResponse]`
- **Returns (raw)**: `ApiResult[list[EmissionProjectionResponse], ExposureSearchEmissionByCichemIdErrorBody]`
- **Error**: `ExposureSearchEmissionByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `EmissionProjectionOrStr` | `chemical_insights_api/models/enums/emission_projection.py` |
| `EmissionProjectionResponse` | `chemical_insights_api/models/unions/emission_projection_response.py` |
| `ExposureSearchEmissionByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_search_emission_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_emission.exposure_search_predicted_emission_by_cichem_id

- **Route**: `GET /exposure/emission/predicted/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_search_predicted_emission_by_cichem_id(cichem_id: str, *, projection: EmissionProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns (parsed)**: `list[EmissionProjectionResponse]`
- **Returns (raw)**: `ApiResult[list[EmissionProjectionResponse], ExposureSearchPredictedEmissionByCichemIdErrorBody]`
- **Error**: `ExposureSearchPredictedEmissionByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `EmissionProjectionOrStr` | `chemical_insights_api/models/enums/emission_projection.py` |
| `EmissionProjectionResponse` | `chemical_insights_api/models/unions/emission_projection_response.py` |
| `ExposureSearchPredictedEmissionByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_search_predicted_emission_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_emission.exposure_search_production_use_by_cichem_id

- **Route**: `GET /exposure/emission/production-use/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_search_production_use_by_cichem_id(cichem_id: str, *, projection: ProductionUseProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns (parsed)**: `list[ProductionUseProjectionResponse]`
- **Returns (raw)**: `ApiResult[list[ProductionUseProjectionResponse], ExposureSearchProductionUseByCichemIdErrorBody]`
- **Error**: `ExposureSearchProductionUseByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ProductionUseProjectionOrStr` | `chemical_insights_api/models/enums/production_use_projection.py` |
| `ProductionUseProjectionResponse` | `chemical_insights_api/models/unions/production_use_projection_response.py` |
| `ExposureSearchProductionUseByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_search_production_use_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

