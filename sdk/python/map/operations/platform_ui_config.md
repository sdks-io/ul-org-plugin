<!-- Generated file — do not edit; regenerated with the SDK. -->

# PlatformUiConfig — operations

Accessor: `client.platform_ui_config` · Source: `chemical_insights_api/apis/platform_ui_config.py` · 5 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants table covers and are otherwise self-contained, so chunk at block level. Signatures are the sync parsed spelling; the async and raw spellings take the same parameter names, the async ones typing `request_options` as `AsyncRequestOptionsOrDict` (see sdk-map.md). **Type sources** names the module declaring each type an operation mentions, so resolving a body, return or error payload is a lookup rather than a search; the runtime types `RawError` and `ApiResult` are excluded.

### client.platform_ui_config.create_columns

- **Route**: `POST /ui-config/grid/{gridKey}/columns`
- **Server**: `default`
- **Signature**: `def create_columns(grid_key: str, body: list[GridColumnConfigRequest | GridColumnConfigRequestDict], *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `grid_key`, `body`
- **Params**: `grid_key` — path `gridKey` · `body` — JSON body
- **Returns (parsed)**: `list[GridColumnCreatedResponse]`
- **Returns (raw)**: `ApiResult[list[GridColumnCreatedResponse], CreateColumnsErrorBody]`
- **Error**: `CreateColumnsErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 404, 409, 413, 415, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `GridColumnConfigRequest` | `chemical_insights_api/models/grid_column_config_request.py` |
| `GridColumnConfigRequestDict` | `chemical_insights_api/models/grid_column_config_request.py` |
| `GridColumnCreatedResponse` | `chemical_insights_api/models/grid_column_created_response.py` |
| `CreateColumnsErrorBody` | `chemical_insights_api/errors/create_columns_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.platform_ui_config.create_grid

- **Route**: `POST /ui-config/grid`
- **Server**: `default`
- **Signature**: `def create_grid(body: GridConfigRequest | GridConfigRequestDict, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `body`
- **Params**: `body` — JSON body
- **Returns (parsed)**: `GridConfigResponse`
- **Returns (raw)**: `ApiResult[GridConfigResponse, CreateGridErrorBody]`
- **Error**: `CreateGridErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 409, 413, 415, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `GridConfigRequest` | `chemical_insights_api/models/grid_config_request.py` |
| `GridConfigRequestDict` | `chemical_insights_api/models/grid_config_request.py` |
| `GridConfigResponse` | `chemical_insights_api/models/grid_config_response.py` |
| `CreateGridErrorBody` | `chemical_insights_api/errors/create_grid_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.platform_ui_config.get_all_help_content

- **Route**: `GET /ui-config/help-content`
- **Server**: `default`
- **Signature**: `def get_all_help_content(*, request_options: RequestOptionsOrDict | None = None)`
- **Returns (parsed)**: `list[HelpContentResponse]`
- **Returns (raw)**: `ApiResult[list[HelpContentResponse], GetAllHelpContentErrorBody]`
- **Error**: `GetAllHelpContentErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `HelpContentResponse` | `chemical_insights_api/models/help_content_response.py` |
| `GetAllHelpContentErrorBody` | `chemical_insights_api/errors/get_all_help_content_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.platform_ui_config.get_all_link_specs

- **Route**: `GET /ui-config/link-specs`
- **Server**: `default`
- **Signature**: `def get_all_link_specs(*, request_options: RequestOptionsOrDict | None = None)`
- **Returns (parsed)**: `list[LinkSpecResponse]`
- **Returns (raw)**: `ApiResult[list[LinkSpecResponse], GetAllLinkSpecsErrorBody]`
- **Error**: `GetAllLinkSpecsErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `LinkSpecResponse` | `chemical_insights_api/models/link_spec_response.py` |
| `GetAllLinkSpecsErrorBody` | `chemical_insights_api/errors/get_all_link_specs_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

### client.platform_ui_config.get_by_grid_key

- **Route**: `GET /ui-config/grid/search/by-grid-key/{gridKey}`
- **Server**: `default`
- **Signature**: `def get_by_grid_key(grid_key: str, *, request_options: RequestOptionsOrDict | None = None)`
  - required, positional: `grid_key`
- **Params**: `grid_key` — path `gridKey`
- **Returns (parsed)**: `GridConfigResponse`
- **Returns (raw)**: `ApiResult[GridConfigResponse, GetByGridKeyErrorBody]`
- **Error**: `GetByGridKeyErrorBody` — **Case A (typed)**
- **Error arms**: `ProblemDetail` [400, 500] · `RawError` [anything unmapped]

| Type | Source |
| --- | --- |
| `GridConfigResponse` | `chemical_insights_api/models/grid_config_response.py` |
| `GetByGridKeyErrorBody` | `chemical_insights_api/errors/get_by_grid_key_error.py` |
| `ProblemDetail` | `chemical_insights_api/models/problem_detail.py` |

