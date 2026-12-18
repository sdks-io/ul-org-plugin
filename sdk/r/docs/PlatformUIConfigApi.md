# PlatformUIConfigApi

All URIs are relative to *https://api.chemicalinsights.ul.org*

Method | HTTP request | Description
------------- | ------------- | -------------
[**create_columns**](PlatformUIConfigApi.md#create_columns) | **POST** /ui-config/grid/{gridKey}/columns | Create one or more columns for an existing grid
[**create_grid**](PlatformUIConfigApi.md#create_grid) | **POST** /ui-config/grid | Create a grid configuration
[**get_all_help_content**](PlatformUIConfigApi.md#get_all_help_content) | **GET** /ui-config/help-content | Get all UI help content records
[**get_all_link_specs**](PlatformUIConfigApi.md#get_all_link_specs) | **GET** /ui-config/link-specs | Get all active UI link specifications
[**get_by_grid_key**](PlatformUIConfigApi.md#get_by_grid_key) | **GET** /ui-config/grid/search/by-grid-key/{gridKey} | Get grid configuration by grid key


# **create_columns**
> array[GridColumnCreatedResponse] create_columns(grid_key, grid_column_config_request)

Create one or more columns for an existing grid

Creates column definitions in ui.ui_grid_column for the given grid. Accepts a non-empty array of column definitions. All columns are validated before any are inserted (all-or-nothing). fieldName, displayOrder, and rowGroupIndex must be unique within the submitted array and across existing columns.

### Example
```R
library(chemicalinsights)

# Create one or more columns for an existing grid
#
# prepare function argument(s)
var_grid_key <- "study-results" # character | Unique logical identifier for the parent grid.
var_grid_column_config_request <- c(GridColumnConfigRequest$new("fieldName_example", "headerName_example", 123, "dataType_example", "visibleDefault_example", "sortable_example", "resizable_example", "filterable_example", "filterType_example", 123, 123, 123, 123, "pinned_example", "editable_example", "wrapText_example", "autoHeight_example", "rowGroup_example", 123, "sortDefaultDirection_example", 123, "tooltipField_example", "headerTooltip_example", "exportLabel_example", "isActive_example")) # array[GridColumnConfigRequest] | Non-empty array of column definitions to create.

api_instance <- chemicalinsights_api$new()
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$platform_ui_config_api$create_columns(var_grid_key, var_grid_column_config_request, data_file = "result.txt"),
             api_instance$platform_ui_config_api$create_columns(var_grid_key, var_grid_column_config_request),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `create_columns`:")
  dput(result$ApiException$toString())
} else {
  # deserialized response object
  print("The response is ...")
  dput(result$toString())
}

```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **grid_key** | **character**| Unique logical identifier for the parent grid. | 
 **grid_column_config_request** | list( [**GridColumnConfigRequest**](GridColumnConfigRequest.md) )| Non-empty array of column definitions to create. | 

### Return type

[**array[GridColumnCreatedResponse]**](GridColumnCreatedResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | All columns created successfully. |  -  |
| **400** | Validation error — array is empty, required fields missing, or invalid values. |  -  |
| **404** | Grid not found — the specified gridKey does not exist. |  -  |
| **409** | Conflict — fieldName, displayOrder, or rowGroupIndex already exists in this grid or is duplicated within the request. |  -  |
| **413** | Request body exceeds the maximum allowed size. |  -  |
| **415** | Request content type is not supported. |  -  |
| **500** | Internal server error |  -  |

# **create_grid**
> GridConfigResponse create_grid(grid_config_request)

Create a grid configuration

Creates a new grid record in ui.ui_grid. Returns the created grid with an empty columns list.

### Example
```R
library(chemicalinsights)

# Create a grid configuration
#
# prepare function argument(s)
var_grid_config_request <- GridConfigRequest$new("gridKey_example", "gridName_example", "description_example", "datasetKey_example", 123, "status_example", "isActive_example", "paginationEnabled_example", 123, 123, "rowSelectionMode_example", "defaultSortEnabled_example", "groupDisplayType_example", "detailGridKey_example") # GridConfigRequest | Grid configuration to create.

api_instance <- chemicalinsights_api$new()
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$platform_ui_config_api$create_grid(var_grid_config_request, data_file = "result.txt"),
             api_instance$platform_ui_config_api$create_grid(var_grid_config_request),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `create_grid`:")
  dput(result$ApiException$toString())
} else {
  # deserialized response object
  print("The response is ...")
  dput(result$toString())
}

```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **grid_config_request** | [**GridConfigRequest**](GridConfigRequest.md)| Grid configuration to create. | 

### Return type

[**GridConfigResponse**](GridConfigResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | Grid created successfully. |  -  |
| **400** | Validation error — required fields missing or invalid values. |  -  |
| **409** | Conflict — a grid with the same gridKey already exists. |  -  |
| **413** | Request body exceeds the maximum allowed size. |  -  |
| **415** | Request content type is not supported. |  -  |
| **500** | Internal server error |  -  |

# **get_all_help_content**
> array[HelpContentResponse] get_all_help_content()

Get all UI help content records

Returns all help content records from ui.ui_help_content, ordered by lookup_key. The frontend loads this at startup and resolves tooltip or panel help by lookupKey. Returns an empty array when no records are configured.

### Example
```R
library(chemicalinsights)

# Get all UI help content records
#

api_instance <- chemicalinsights_api$new()
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$platform_ui_config_api$get_all_help_content(data_file = "result.txt"),
             api_instance$platform_ui_config_api$get_all_help_content(),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `get_all_help_content`:")
  dput(result$ApiException$toString())
} else {
  # deserialized response object
  print("The response is ...")
  dput(result$toString())
}

```

### Parameters
This endpoint does not need any parameter.

### Return type

[**array[HelpContentResponse]**](HelpContentResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Successful response. Returns all help content records, or an empty array when none are configured. |  -  |
| **500** | Internal server error |  -  |

# **get_all_link_specs**
> array[LinkSpecResponse] get_all_link_specs()

Get all active UI link specifications

Returns all active link specifications from ui.ui_link_spec, ordered by link_key. Only rows where is_active = true are returned. The frontend loads this at startup and resolves link behavior by linkKey. Returns an empty array when no active records are configured.

### Example
```R
library(chemicalinsights)

# Get all active UI link specifications
#

api_instance <- chemicalinsights_api$new()
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$platform_ui_config_api$get_all_link_specs(data_file = "result.txt"),
             api_instance$platform_ui_config_api$get_all_link_specs(),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `get_all_link_specs`:")
  dput(result$ApiException$toString())
} else {
  # deserialized response object
  print("The response is ...")
  dput(result$toString())
}

```

### Parameters
This endpoint does not need any parameter.

### Return type

[**array[LinkSpecResponse]**](LinkSpecResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Successful response. Returns active link specs ordered by linkKey, or an empty array when none are active. |  -  |
| **500** | Internal server error |  -  |

# **get_by_grid_key**
> GridConfigResponse get_by_grid_key(grid_key)

Get grid configuration by grid key

Returns the grid configuration including ordered active column definitions for the given unique grid key. Only active grids and active columns are returned. Columns are ordered by display order. When detailGridKey is set, the detail grid is loaded and included one level deep.

### Example
```R
library(chemicalinsights)

# Get grid configuration by grid key
#
# prepare function argument(s)
var_grid_key <- "traditional-toxicity-results" # character | Unique logical identifier for the grid (ui_grid.grid_key).

api_instance <- chemicalinsights_api$new()
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$platform_ui_config_api$get_by_grid_key(var_grid_key, data_file = "result.txt"),
             api_instance$platform_ui_config_api$get_by_grid_key(var_grid_key),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `get_by_grid_key`:")
  dput(result$ApiException$toString())
} else {
  # deserialized response object
  print("The response is ...")
  dput(result$toString())
}

```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **grid_key** | **character**| Unique logical identifier for the grid (ui_grid.grid_key). | 

### Return type

[**GridConfigResponse**](GridConfigResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Successful response. Returns the grid config, or an empty body when no active grid matches the key. |  -  |
| **400** | Validation error |  -  |
| **500** | Internal server error |  -  |

