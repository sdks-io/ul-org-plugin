# ExposureFunctionalUseApi

All URIs are relative to *https://api.chemicalinsights.ul.org*

Method | HTTP request | Description
------------- | ------------- | -------------
[**exposure_batch_search_collected_functional_use_by_cichem_id**](ExposureFunctionalUseApi.md#exposure_batch_search_collected_functional_use_by_cichem_id) | **POST** /exposure/use/functional/collected/search/by-cichem-id | Batch search collected functional use data by cichem_id
[**exposure_batch_search_predicted_functional_use_by_cichem_id**](ExposureFunctionalUseApi.md#exposure_batch_search_predicted_functional_use_by_cichem_id) | **POST** /exposure/use/functional/predicted/search/by-cichem-id | Batch search predicted functional use by cichem_id
[**exposure_list_collected_functional_use**](ExposureFunctionalUseApi.md#exposure_list_collected_functional_use) | **GET** /exposure/use/functional/collected | List collected functional use records
[**exposure_list_predicted_functional_use**](ExposureFunctionalUseApi.md#exposure_list_predicted_functional_use) | **GET** /exposure/use/functional/predicted | List predicted functional use records
[**exposure_search_collected_functional_use_by_cichem_id**](ExposureFunctionalUseApi.md#exposure_search_collected_functional_use_by_cichem_id) | **GET** /exposure/use/functional/collected/search/by-cichem-id/{cichemId} | Search collected functional use data by CIChem ID
[**exposure_search_predicted_functional_use_by_cichem_id**](ExposureFunctionalUseApi.md#exposure_search_predicted_functional_use_by_cichem_id) | **GET** /exposure/use/functional/predicted/search/by-cichem-id/{cichemId} | Search predicted functional use data by CIChem ID


# **exposure_batch_search_collected_functional_use_by_cichem_id**
> FunctionalUseFullSearchResponse exposure_batch_search_collected_functional_use_by_cichem_id(functional_use_batch_request)

Batch search collected functional use data by cichem_id

Returns collected functional use data records for a batch of Chemical Insights Chemical Identifiers.

### Example
```R
library(chemicalinsights)

# Batch search collected functional use data by cichem_id
#
# prepare function argument(s)
var_functional_use_batch_request <- FunctionalUseBatchRequest$new(c("cichemIds_example")) # FunctionalUseBatchRequest | Batch lookup request by cichem_id values

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_functional_use_api$exposure_batch_search_collected_functional_use_by_cichem_id(var_functional_use_batch_request, data_file = "result.txt"),
             api_instance$exposure_functional_use_api$exposure_batch_search_collected_functional_use_by_cichem_id(var_functional_use_batch_request),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_batch_search_collected_functional_use_by_cichem_id`:")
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
 **functional_use_batch_request** | [**FunctionalUseBatchRequest**](FunctionalUseBatchRequest.md)| Batch lookup request by cichem_id values | 

### Return type

[**FunctionalUseFullSearchResponse**](FunctionalUseFullSearchResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Search result wrapper with data, total, and suggestions |  -  |
| **400** | Validation error |  -  |
| **413** | Payload too large |  -  |
| **415** | Request content type is not supported. |  -  |
| **500** | Internal server error |  -  |

# **exposure_batch_search_predicted_functional_use_by_cichem_id**
> PredictedFunctionalUseFullSearchResponse exposure_batch_search_predicted_functional_use_by_cichem_id(predicted_functional_use_batch_request)

Batch search predicted functional use by cichem_id

Returns predicted functional use for a batch of Chemical Insights Chemical Identifiers.

### Example
```R
library(chemicalinsights)

# Batch search predicted functional use by cichem_id
#
# prepare function argument(s)
var_predicted_functional_use_batch_request <- PredictedFunctionalUseBatchRequest$new(c("cichemIds_example")) # PredictedFunctionalUseBatchRequest | Batch lookup request by cichem_id values

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_functional_use_api$exposure_batch_search_predicted_functional_use_by_cichem_id(var_predicted_functional_use_batch_request, data_file = "result.txt"),
             api_instance$exposure_functional_use_api$exposure_batch_search_predicted_functional_use_by_cichem_id(var_predicted_functional_use_batch_request),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_batch_search_predicted_functional_use_by_cichem_id`:")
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
 **predicted_functional_use_batch_request** | [**PredictedFunctionalUseBatchRequest**](PredictedFunctionalUseBatchRequest.md)| Batch lookup request by cichem_id values | 

### Return type

[**PredictedFunctionalUseFullSearchResponse**](PredictedFunctionalUseFullSearchResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Search result wrapper with data, total, and suggestions |  -  |
| **400** | Validation error |  -  |
| **413** | Payload too large |  -  |
| **415** | Request content type is not supported. |  -  |
| **500** | Internal server error |  -  |

# **exposure_list_collected_functional_use**
> FunctionalUseListResponse exposure_list_collected_functional_use(limit = 1000, next_cursor = var.next_cursor)

List collected functional use records

Returns full collected functional use records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

### Example
```R
library(chemicalinsights)

# List collected functional use records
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
             # api_instance$exposure_functional_use_api$exposure_list_collected_functional_use(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$exposure_functional_use_api$exposure_list_collected_functional_use(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_list_collected_functional_use`:")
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

[**FunctionalUseListResponse**](FunctionalUseListResponse.md)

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

# **exposure_list_predicted_functional_use**
> PredictedFunctionalUseListResponse exposure_list_predicted_functional_use(limit = 1000, next_cursor = var.next_cursor)

List predicted functional use records

Returns full predicted functional use records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

### Example
```R
library(chemicalinsights)

# List predicted functional use records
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
             # api_instance$exposure_functional_use_api$exposure_list_predicted_functional_use(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$exposure_functional_use_api$exposure_list_predicted_functional_use(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_list_predicted_functional_use`:")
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

[**PredictedFunctionalUseListResponse**](PredictedFunctionalUseListResponse.md)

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

# **exposure_search_collected_functional_use_by_cichem_id**
> FunctionalUseResponse exposure_search_collected_functional_use_by_cichem_id(cichem_id)

Search collected functional use data by CIChem ID

Returns collected functional use data for a given Chemical Insights Chemical Identifier.

### Example
```R
library(chemicalinsights)

# Search collected functional use data by CIChem ID
#
# prepare function argument(s)
var_cichem_id <- "CICHEM-12345" # character | Chemical Insights Chemical Identifier

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_functional_use_api$exposure_search_collected_functional_use_by_cichem_id(var_cichem_id, data_file = "result.txt"),
             api_instance$exposure_functional_use_api$exposure_search_collected_functional_use_by_cichem_id(var_cichem_id),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_search_collected_functional_use_by_cichem_id`:")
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
 **cichem_id** | **character**| Chemical Insights Chemical Identifier | 

### Return type

[**FunctionalUseResponse**](FunctionalUseResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Search results. Returns 200 with empty array if no records exist for the CIChem ID. |  -  |
| **400** | Validation error |  -  |
| **500** | Unexpected server error. |  -  |

# **exposure_search_predicted_functional_use_by_cichem_id**
> PredictedFunctionalUseResponse exposure_search_predicted_functional_use_by_cichem_id(cichem_id)

Search predicted functional use data by CIChem ID

Returns predicted functional use data for a given Chemical Insights Chemical Identifier.

### Example
```R
library(chemicalinsights)

# Search predicted functional use data by CIChem ID
#
# prepare function argument(s)
var_cichem_id <- "CICHEM-12345" # character | Chemical Insights Chemical Identifier

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_functional_use_api$exposure_search_predicted_functional_use_by_cichem_id(var_cichem_id, data_file = "result.txt"),
             api_instance$exposure_functional_use_api$exposure_search_predicted_functional_use_by_cichem_id(var_cichem_id),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_search_predicted_functional_use_by_cichem_id`:")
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
 **cichem_id** | **character**| Chemical Insights Chemical Identifier | 

### Return type

[**PredictedFunctionalUseResponse**](PredictedFunctionalUseResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Search results. Returns 200 with empty array if no records exist for the CIChem ID. |  -  |
| **400** | Validation error |  -  |
| **500** | Unexpected server error. |  -  |

