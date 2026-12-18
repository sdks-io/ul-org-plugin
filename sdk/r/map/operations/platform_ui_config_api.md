<!-- Generated file — do not edit; regenerated with the SDK by r-plugin/scripts/make-r-map.mjs. -->

# PlatformUIConfigApi — operations

Accessor: `api$platform_ui_config_api` · Source: `R/platform_ui_config_api.R` · Reference: `docs/PlatformUIConfigApi.md` · 5 operations

Each `###` block is one operation and assumes `sdk-map.md` is loaded: blocks omit what its invariants cover and are otherwise self-contained. `api` is the `chemicalinsights_api` wrapper (see sdk-map.md). Every signature also has a `<name>_with_http_info()` peer with the same arguments. **Type sources** names the file declaring each generated class an operation mentions.

### api$platform_ui_config_api$create_columns

Create one or more columns for an existing grid

- **Route**: `POST /ui-config/grid/{gridKey}/columns`
- **Auth**: **none** — the API does not require a key
- **Signature**: `create_columns(grid_key, grid_column_config_request, data_file = NULL, ..., .parse = TRUE)`
  - required: `grid_key`, `grid_column_config_request` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `grid_key` — path `gridKey` · `grid_column_config_request` — body, a list of `GridColumnConfigRequest` objects, sent as a JSON array (`application/json`)
- **Returns**: list of `GridColumnCreatedResponse` — `create_columns()` returns it; `create_columns_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 404 (ProblemDetail) · 409 (ProblemDetail) · 413 (ProblemDetail) · 415 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `GridColumnCreatedResponse` | `R/grid_column_created_response.R` |
| `GridColumnConfigRequest` | `R/grid_column_config_request.R` |

### api$platform_ui_config_api$create_grid

Create a grid configuration

- **Route**: `POST /ui-config/grid`
- **Auth**: **none** — the API does not require a key
- **Signature**: `create_grid(grid_config_request, data_file = NULL, ..., .parse = TRUE)`
  - required: `grid_config_request` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `grid_config_request` — body, a `GridConfigRequest` (`GridConfigRequest$new(...)`) or a JSON string (`application/json`)
- **Returns**: `GridConfigResponse` — `create_grid()` returns it; `create_grid_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Content-Type**: `application/json`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 409 (ProblemDetail) · 413 (ProblemDetail) · 415 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `GridConfigResponse` | `R/grid_config_response.R` |
| `GridConfigRequest` | `R/grid_config_request.R` |

### api$platform_ui_config_api$get_all_help_content

Get all UI help content records

- **Route**: `GET /ui-config/help-content`
- **Auth**: **none** — the API does not require a key
- **Signature**: `get_all_help_content(data_file = NULL, ..., .parse = TRUE)`
- **Returns**: list of `HelpContentResponse` — `get_all_help_content()` returns it; `get_all_help_content_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `HelpContentResponse` | `R/help_content_response.R` |

### api$platform_ui_config_api$get_all_link_specs

Get all active UI link specifications

- **Route**: `GET /ui-config/link-specs`
- **Auth**: **none** — the API does not require a key
- **Signature**: `get_all_link_specs(data_file = NULL, ..., .parse = TRUE)`
- **Returns**: list of `LinkSpecResponse` — `get_all_link_specs()` returns it; `get_all_link_specs_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: parses
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `LinkSpecResponse` | `R/link_spec_response.R` |

### api$platform_ui_config_api$get_by_grid_key

Get grid configuration by grid key

- **Route**: `GET /ui-config/grid/search/by-grid-key/{gridKey}`
- **Auth**: **none** — the API does not require a key
- **Signature**: `get_by_grid_key(grid_key, data_file = NULL, ..., .parse = TRUE)`
  - required: `grid_key` — leaving one out aborts with an `ApiException` (status `0`) before any request
- **Params**: `grid_key` — path `gridKey`
- **Returns**: `GridConfigResponse` — `get_by_grid_key()` returns it; `get_by_grid_key_with_http_info()` returns an `ApiResponse` whose `$content` holds it
- **Decode**: unparseable — the model cannot hold the body (found against production); call with `.parse = FALSE`
- **Accept**: `application/json`, `application/problem+json`
- **Errors** (declared in the API definition): 400 (ProblemDetail) · 500 (ProblemDetail) — every one arrives as an `ApiException` condition; the body is JSON text in `$body`

| Type | Source |
| --- | --- |
| `GridConfigResponse` | `R/grid_config_response.R` |
