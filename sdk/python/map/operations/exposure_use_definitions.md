<!-- Generated file — do not edit; regenerated with the SDK. -->

# ExposureUseDefinitions — operations

Accessor: `client.exposure_use_definitions` · Source: `chemical_insights_api/apis/exposure_use_definitions.py` · 6 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants table covers and are otherwise self-contained, so chunk at block level. Signatures are the sync parsed spelling; the async and raw spellings take the same parameter names, the async ones typing `request_options` as `AsyncRequestOptionsOrDict` (see sdk-map.md). **Type sources** names the module declaring each type an operation mentions, so resolving a body, return or error payload is a lookup rather than a search; the runtime types `RawError` and `ApiResult` are excluded.

### client.exposure_use_definitions.exposure_list_function_category_definition

- **Route**: `GET /exposure/use/functional/category-definitions`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_list_function_category_definition(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `FunctionCategoryDefinitionListResponse`
- **Returns (raw)**: `ApiResult[FunctionCategoryDefinitionListResponse, ExposureListFunctionCategoryDefinitionErrorBody]`
- **Error**: `ExposureListFunctionCategoryDefinitionErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `FunctionCategoryDefinitionListResponse` | `chemical_insights_api/models/function_category_definition_list_response.py` |
| `ExposureListFunctionCategoryDefinitionErrorBody` | `chemical_insights_api/errors/exposure_list_function_category_definition_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_use_definitions.exposure_list_list_presence_keyword_definition

- **Route**: `GET /exposure/use/list-presence/keyword-definitions`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_list_list_presence_keyword_definition(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `ListPresenceKeywordDefinitionListResponse`
- **Returns (raw)**: `ApiResult[ListPresenceKeywordDefinitionListResponse, ExposureListListPresenceKeywordDefinitionErrorBody]`
- **Error**: `ExposureListListPresenceKeywordDefinitionErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ListPresenceKeywordDefinitionListResponse` | `chemical_insights_api/models/list_presence_keyword_definition_list_response.py` |
| `ExposureListListPresenceKeywordDefinitionErrorBody` | `chemical_insights_api/errors/exposure_list_list_presence_keyword_definition_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_use_definitions.exposure_list_puc_definition

- **Route**: `GET /exposure/use/puc-definitions`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_list_puc_definition(*, limit: int | None = 1000, next_cursor: str | None = None, request_options: RequestOptionsOrDict | None = None)`
- **Params**: `limit` — query · `next_cursor` — query `nextCursor`
- **Returns (parsed)**: `PucDefinitionListResponse`
- **Returns (raw)**: `ApiResult[PucDefinitionListResponse, ExposureListPucDefinitionErrorBody]`
- **Error**: `ExposureListPucDefinitionErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `PucDefinitionListResponse` | `chemical_insights_api/models/puc_definition_list_response.py` |
| `ExposureListPucDefinitionErrorBody` | `chemical_insights_api/errors/exposure_list_puc_definition_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_use_definitions.exposure_search_function_category_definition_by_function_category

- **Route**: `GET /exposure/use/functional/category-definitions/search/by-function-category/{functionCategory}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_search_function_category_definition_by_function_category(function_category: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `function_category`
- **Params**: `function_category` — path `functionCategory`
- **Returns (parsed)**: `FunctionCategoryDefinitionDetailSearchResponse`
- **Returns (raw)**: `ApiResult[FunctionCategoryDefinitionDetailSearchResponse, ExposureSearchFunctionCategoryDefinitionByFunctionCategoryErrorBody]`
- **Error**: `ExposureSearchFunctionCategoryDefinitionByFunctionCategoryErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `FunctionCategoryDefinitionDetailSearchResponse` | `chemical_insights_api/models/function_category_definition_detail_search_response.py` |
| `ExposureSearchFunctionCategoryDefinitionByFunctionCategoryErrorBody` | `chemical_insights_api/errors/exposure_search_function_category_definition_by_function_category_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_use_definitions.exposure_search_list_presence_keyword_definition_by_keyword

- **Route**: `GET /exposure/use/list-presence/keyword-definitions/search/by-keyword/{keyword}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_search_list_presence_keyword_definition_by_keyword(keyword: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `keyword`
- **Params**: `keyword` — path
- **Returns (parsed)**: `ListPresenceKeywordDefinitionDetailSearchResponse`
- **Returns (raw)**: `ApiResult[ListPresenceKeywordDefinitionDetailSearchResponse, ExposureSearchListPresenceKeywordDefinitionByKeywordErrorBody]`
- **Error**: `ExposureSearchListPresenceKeywordDefinitionByKeywordErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `ListPresenceKeywordDefinitionDetailSearchResponse` | `chemical_insights_api/models/list_presence_keyword_definition_detail_search_response.py` |
| `ExposureSearchListPresenceKeywordDefinitionByKeywordErrorBody` | `chemical_insights_api/errors/exposure_search_list_presence_keyword_definition_by_keyword_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.exposure_use_definitions.exposure_search_puc_definition_by_puc_short

- **Route**: `GET /exposure/use/puc-definitions/search/by-puc-short/{pucShort}`
- **Auth**: `api_key_header` OR `api_key_query`
- **Server**: `default`
- **Signature**: `def exposure_search_puc_definition_by_puc_short(puc_short: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `puc_short`
- **Params**: `puc_short` — path `pucShort`
- **Returns (parsed)**: `PucDefinitionDetailSearchResponse`
- **Returns (raw)**: `ApiResult[PucDefinitionDetailSearchResponse, ExposureSearchPucDefinitionByPucShortErrorBody]`
- **Error**: `ExposureSearchPucDefinitionByPucShortErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `PucDefinitionDetailSearchResponse` | `chemical_insights_api/models/puc_definition_detail_search_response.py` |
| `ExposureSearchPucDefinitionByPucShortErrorBody` | `chemical_insights_api/errors/exposure_search_puc_definition_by_puc_short_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

