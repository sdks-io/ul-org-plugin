<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureIvive — operations

Accessor: `client.exposure_ivive` · Source: `chemical_insights_api/apis/exposure_ivive.py` · 6 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants table covers and are otherwise self-contained, so chunk at block level. Signatures are the sync parsed spelling; the async and raw spellings take the same parameter names, the async ones typing `request_options` as `AsyncRequestOptionsOrDict` (see sdk-map.md). **Type sources** names the module declaring each type an operation mentions, so resolving a body, return or error payload is a lookup rather than a search; the runtime types `RawError` and `ApiResult` are excluded.

### client.exposure_ivive.exposure_batch_search_ivive_by_cichem_id

- **Route**: `POST /exposure/ivive/search/by-cichem-id`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_batch_search_ivive_by_cichem_id(body: IviveBatchRequest | IviveBatchRequestDict, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `body`
- **Params**: `body` — JSON body
- **Returns (parsed)**: `list[IviveFullResponse]`
- **Returns (raw)**: `ApiResult[list[IviveFullResponse], ExposureBatchSearchIviveByCichemIdErrorBody]`
- **Error**: `ExposureBatchSearchIviveByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 413, 415, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `IviveBatchRequest` | `chemical_insights_api/models/ivive_batch_request.py` |
| `IviveBatchRequestDict` | `chemical_insights_api/models/ivive_batch_request.py` |
| `IviveFullResponse` | `chemical_insights_api/models/ivive_full_response.py` |
| `ExposureBatchSearchIviveByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_batch_search_ivive_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_ivive.exposure_batch_search_ivive_chemical_by_cichem_id

- **Route**: `POST /exposure/ivive/chemicals/search/by-cichem-id`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_batch_search_ivive_chemical_by_cichem_id(body: IviveChemicalBatchRequest | IviveChemicalBatchRequestDict, *, projection: IviveChemicalProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `body`
- **Params**: `projection` — query · `body` — JSON body
- **Returns (parsed)**: `list[IviveChemicalProjectionResponse]`
- **Returns (raw)**: `ApiResult[list[IviveChemicalProjectionResponse], ExposureBatchSearchIviveChemicalByCichemIdErrorBody]`
- **Error**: `ExposureBatchSearchIviveChemicalByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 413, 415, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `IviveChemicalBatchRequest` | `chemical_insights_api/models/ivive_chemical_batch_request.py` |
| `IviveChemicalBatchRequestDict` | `chemical_insights_api/models/ivive_chemical_batch_request.py` |
| `IviveChemicalProjectionOrStr` | `chemical_insights_api/models/enums/ivive_chemical_projection.py` |
| `IviveChemicalProjectionResponse` | `chemical_insights_api/models/unions/ivive_chemical_projection_response.py` |
| `ExposureBatchSearchIviveChemicalByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_batch_search_ivive_chemical_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_ivive.exposure_list_ivive

- **Route**: `GET /exposure/ivive`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_list_ivive(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `IviveListResponse`
- **Returns (raw)**: `ApiResult[IviveListResponse, ExposureListIviveErrorBody]`
- **Error**: `ExposureListIviveErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `IviveListResponse` | `chemical_insights_api/models/ivive_list_response.py` |
| `ExposureListIviveErrorBody` | `chemical_insights_api/errors/exposure_list_ivive_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_ivive.exposure_list_ivive_chemical

- **Route**: `GET /exposure/ivive/chemicals`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_list_ivive_chemical(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `IviveChemicalListResponse`
- **Returns (raw)**: `ApiResult[IviveChemicalListResponse, ExposureListIviveChemicalErrorBody]`
- **Error**: `ExposureListIviveChemicalErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `IviveChemicalListResponse` | `chemical_insights_api/models/ivive_chemical_list_response.py` |
| `ExposureListIviveChemicalErrorBody` | `chemical_insights_api/errors/exposure_list_ivive_chemical_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_ivive.exposure_search_ivive_by_cichem_id

- **Route**: `GET /exposure/ivive/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_search_ivive_by_cichem_id(cichem_id: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId`
- **Returns (parsed)**: `list[IviveFullResponse]`
- **Returns (raw)**: `ApiResult[list[IviveFullResponse], ExposureSearchIviveByCichemIdErrorBody]`
- **Error**: `ExposureSearchIviveByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `IviveFullResponse` | `chemical_insights_api/models/ivive_full_response.py` |
| `ExposureSearchIviveByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_search_ivive_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_ivive.exposure_search_ivive_chemical_by_cichem_id

- **Route**: `GET /exposure/ivive/chemicals/search/by-cichem-id/{cichemId}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_search_ivive_chemical_by_cichem_id(cichem_id: str, *, projection: IviveChemicalProjectionOrStr | None = None, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `cichem_id`
- **Params**: `cichem_id` — path `cichemId` · `projection` — query
- **Returns (parsed)**: `list[IviveChemicalProjectionResponse]`
- **Returns (raw)**: `ApiResult[list[IviveChemicalProjectionResponse], ExposureSearchIviveChemicalByCichemIdErrorBody]`
- **Error**: `ExposureSearchIviveChemicalByCichemIdErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `IviveChemicalProjectionOrStr` | `chemical_insights_api/models/enums/ivive_chemical_projection.py` |
| `IviveChemicalProjectionResponse` | `chemical_insights_api/models/unions/ivive_chemical_projection_response.py` |
| `ExposureSearchIviveChemicalByCichemIdErrorBody` | `chemical_insights_api/errors/exposure_search_ivive_chemical_by_cichem_id_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

