# ExposureUseDefinitionsApi

All URIs are relative to *https://api.chemicalinsights.ul.org*

Method | HTTP request | Description
------------- | ------------- | -------------
[**exposure_list_function_category_definition**](ExposureUseDefinitionsApi.md#exposure_list_function_category_definition) | **GET** /exposure/use/functional/category-definitions | List function category definitions
[**exposure_list_list_presence_keyword_definition**](ExposureUseDefinitionsApi.md#exposure_list_list_presence_keyword_definition) | **GET** /exposure/use/list-presence/keyword-definitions | List list presence keyword definitions
[**exposure_list_puc_definition**](ExposureUseDefinitionsApi.md#exposure_list_puc_definition) | **GET** /exposure/use/puc-definitions | List PUC definitions
[**exposure_search_function_category_definition_by_function_category**](ExposureUseDefinitionsApi.md#exposure_search_function_category_definition_by_function_category) | **GET** /exposure/use/functional/category-definitions/search/by-function-category/{functionCategory} | Search function category definitions by function category
[**exposure_search_list_presence_keyword_definition_by_keyword**](ExposureUseDefinitionsApi.md#exposure_search_list_presence_keyword_definition_by_keyword) | **GET** /exposure/use/list-presence/keyword-definitions/search/by-keyword/{keyword} | Search list presence keyword definitions by keyword
[**exposure_search_puc_definition_by_puc_short**](ExposureUseDefinitionsApi.md#exposure_search_puc_definition_by_puc_short) | **GET** /exposure/use/puc-definitions/search/by-puc-short/{pucShort} | Search PUC definitions by short name


# **exposure_list_function_category_definition**
> FunctionCategoryDefinitionListResponse exposure_list_function_category_definition(limit = 1000, next_cursor = var.next_cursor)

List function category definitions

Returns function category definition records ordered by id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

### Example
```R
library(chemicalinsights)

# List function category definitions
#
# prepare function argument(s)
var_limit <- 1000 # integer | Maximum records per page (1–10000; default 1000) (Optional)
var_next_cursor <- "next_cursor_example" # character | Opaque cursor returned by the preceding page (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_use_definitions_api$exposure_list_function_category_definition(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$exposure_use_definitions_api$exposure_list_function_category_definition(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_list_function_category_definition`:")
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
 **limit** | **integer**| Maximum records per page (1–10000; default 1000) | [optional] [default to 1000]
 **next_cursor** | **character**| Opaque cursor returned by the preceding page | [optional] 

### Return type

[**FunctionCategoryDefinitionListResponse**](FunctionCategoryDefinitionListResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Page of records; nextCursor is null on the last page |  -  |
| **400** | Invalid pagination parameter |  -  |
| **500** | Unexpected server error |  -  |

# **exposure_list_list_presence_keyword_definition**
> ListPresenceKeywordDefinitionListResponse exposure_list_list_presence_keyword_definition(limit = 1000, next_cursor = var.next_cursor)

List list presence keyword definitions

Returns list presence keyword definitions records ordered by id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

### Example
```R
library(chemicalinsights)

# List list presence keyword definitions
#
# prepare function argument(s)
var_limit <- 1000 # integer | Maximum records per page (1–10000; default 1000) (Optional)
var_next_cursor <- "next_cursor_example" # character | Opaque cursor returned by the preceding page (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_use_definitions_api$exposure_list_list_presence_keyword_definition(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$exposure_use_definitions_api$exposure_list_list_presence_keyword_definition(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_list_list_presence_keyword_definition`:")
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
 **limit** | **integer**| Maximum records per page (1–10000; default 1000) | [optional] [default to 1000]
 **next_cursor** | **character**| Opaque cursor returned by the preceding page | [optional] 

### Return type

[**ListPresenceKeywordDefinitionListResponse**](ListPresenceKeywordDefinitionListResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Page of records; nextCursor is null on the last page |  -  |
| **400** | Invalid pagination parameter |  -  |
| **500** | Unexpected server error |  -  |

# **exposure_list_puc_definition**
> PucDefinitionListResponse exposure_list_puc_definition(limit = 1000, next_cursor = var.next_cursor)

List PUC definitions

Returns PUC definitions records ordered by id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

### Example
```R
library(chemicalinsights)

# List PUC definitions
#
# prepare function argument(s)
var_limit <- 1000 # integer | Maximum records per page (1–10000; default 1000) (Optional)
var_next_cursor <- "next_cursor_example" # character | Opaque cursor returned by the preceding page (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_use_definitions_api$exposure_list_puc_definition(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$exposure_use_definitions_api$exposure_list_puc_definition(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_list_puc_definition`:")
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
 **limit** | **integer**| Maximum records per page (1–10000; default 1000) | [optional] [default to 1000]
 **next_cursor** | **character**| Opaque cursor returned by the preceding page | [optional] 

### Return type

[**PucDefinitionListResponse**](PucDefinitionListResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Page of records; nextCursor is null on the last page |  -  |
| **400** | Invalid pagination parameter |  -  |
| **500** | Unexpected server error |  -  |

# **exposure_search_function_category_definition_by_function_category**
> FunctionCategoryDefinitionDetailSearchResponse exposure_search_function_category_definition_by_function_category(function_category)

Search function category definitions by function category

Returns function category definition records for a given function category value.

### Example
```R
library(chemicalinsights)

# Search function category definitions by function category
#
# prepare function argument(s)
var_function_category <- "Adhesives and Sealants" # character | The chemical function category to search for

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_use_definitions_api$exposure_search_function_category_definition_by_function_category(var_function_category, data_file = "result.txt"),
             api_instance$exposure_use_definitions_api$exposure_search_function_category_definition_by_function_category(var_function_category),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_search_function_category_definition_by_function_category`:")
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
 **function_category** | **character**| The chemical function category to search for | 

### Return type

[**FunctionCategoryDefinitionDetailSearchResponse**](FunctionCategoryDefinitionDetailSearchResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Search result wrapper with data, total, and suggestions. Empty matches return data&#x3D;[]. |  -  |
| **400** | Validation error |  -  |
| **500** | Internal server error |  -  |

# **exposure_search_list_presence_keyword_definition_by_keyword**
> ListPresenceKeywordDefinitionDetailSearchResponse exposure_search_list_presence_keyword_definition_by_keyword(keyword)

Search list presence keyword definitions by keyword

Returns list presence keyword definition records for a given list presence keyword value (exact match).

### Example
```R
library(chemicalinsights)

# Search list presence keyword definitions by keyword
#
# prepare function argument(s)
var_keyword <- "Cosmetics" # character | The list presence keyword to search for (exact match)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_use_definitions_api$exposure_search_list_presence_keyword_definition_by_keyword(var_keyword, data_file = "result.txt"),
             api_instance$exposure_use_definitions_api$exposure_search_list_presence_keyword_definition_by_keyword(var_keyword),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_search_list_presence_keyword_definition_by_keyword`:")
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
 **keyword** | **character**| The list presence keyword to search for (exact match) | 

### Return type

[**ListPresenceKeywordDefinitionDetailSearchResponse**](ListPresenceKeywordDefinitionDetailSearchResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Search result wrapper with data, total, and suggestions. Empty matches return data&#x3D;[]. |  -  |
| **400** | Validation error |  -  |
| **500** | Internal server error |  -  |

# **exposure_search_puc_definition_by_puc_short**
> PucDefinitionDetailSearchResponse exposure_search_puc_definition_by_puc_short(puc_short)

Search PUC definitions by short name

Returns PUC definition records for a given PUC short name value (exact match, uses index).

### Example
```R
library(chemicalinsights)

# Search PUC definitions by short name
#
# prepare function argument(s)
var_puc_short <- "Arts, Crafts, and Office Supplies_art and craft supplies_paints and finishes" # character | The PUC short name to search for (exact match)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_use_definitions_api$exposure_search_puc_definition_by_puc_short(var_puc_short, data_file = "result.txt"),
             api_instance$exposure_use_definitions_api$exposure_search_puc_definition_by_puc_short(var_puc_short),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_search_puc_definition_by_puc_short`:")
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
 **puc_short** | **character**| The PUC short name to search for (exact match) | 

### Return type

[**PucDefinitionDetailSearchResponse**](PucDefinitionDetailSearchResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Search result wrapper with data, total, and suggestions. Empty matches return data&#x3D;[]. |  -  |
| **400** | Validation error |  -  |
| **500** | Internal server error |  -  |

