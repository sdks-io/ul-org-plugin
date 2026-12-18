# ExposureCDRConsumerApi

All URIs are relative to *https://api.chemicalinsights.ul.org*

Method | HTTP request | Description
------------- | ------------- | -------------
[**exposure_batch_search_cdr_consumer_data_by_cichem_id**](ExposureCDRConsumerApi.md#exposure_batch_search_cdr_consumer_data_by_cichem_id) | **POST** /exposure/use/cdr/consumer/search/by-cichem-id | Batch search CDR consumer data by cichem_id
[**exposure_batch_search_cdr_consumer_summary_by_cichem_id**](ExposureCDRConsumerApi.md#exposure_batch_search_cdr_consumer_summary_by_cichem_id) | **POST** /exposure/use/cdr/consumer/summary/search/by-cichem-id | Batch search CDR consumer summary by cichem_id
[**exposure_list_cdr_consumer_data**](ExposureCDRConsumerApi.md#exposure_list_cdr_consumer_data) | **GET** /exposure/use/cdr/consumer | List CDR consumer data records
[**exposure_list_cdr_consumer_summary**](ExposureCDRConsumerApi.md#exposure_list_cdr_consumer_summary) | **GET** /exposure/use/cdr/consumer/summary | List CDR consumer summary records
[**exposure_search_cdr_consumer_data_by_cichem_id**](ExposureCDRConsumerApi.md#exposure_search_cdr_consumer_data_by_cichem_id) | **GET** /exposure/use/cdr/consumer/search/by-cichem-id/{cichemId} | Search CDR consumer data by CIChem ID
[**exposure_search_cdr_consumer_summary_by_cichem_id**](ExposureCDRConsumerApi.md#exposure_search_cdr_consumer_summary_by_cichem_id) | **GET** /exposure/use/cdr/consumer/summary/search/by-cichem-id/{cichemId} | Search CDR consumer summary by CIChem ID


# **exposure_batch_search_cdr_consumer_data_by_cichem_id**
> CdrConsumerDataFullSearchResponse exposure_batch_search_cdr_consumer_data_by_cichem_id(cdr_consumer_data_batch_request)

Batch search CDR consumer data by cichem_id

Returns CDR consumer data records for a batch of Chemical Insights Chemical Identifiers.

### Example
```R
library(chemicalinsights)

# Batch search CDR consumer data by cichem_id
#
# prepare function argument(s)
var_cdr_consumer_data_batch_request <- CdrConsumerDataBatchRequest$new(c("cichemIds_example")) # CdrConsumerDataBatchRequest | Batch lookup request by cichem_id values

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_cdr_consumer_api$exposure_batch_search_cdr_consumer_data_by_cichem_id(var_cdr_consumer_data_batch_request, data_file = "result.txt"),
             api_instance$exposure_cdr_consumer_api$exposure_batch_search_cdr_consumer_data_by_cichem_id(var_cdr_consumer_data_batch_request),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_batch_search_cdr_consumer_data_by_cichem_id`:")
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
 **cdr_consumer_data_batch_request** | [**CdrConsumerDataBatchRequest**](CdrConsumerDataBatchRequest.md)| Batch lookup request by cichem_id values | 

### Return type

[**CdrConsumerDataFullSearchResponse**](CdrConsumerDataFullSearchResponse.md)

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

# **exposure_batch_search_cdr_consumer_summary_by_cichem_id**
> CdrConsumerSummaryFullSearchResponse exposure_batch_search_cdr_consumer_summary_by_cichem_id(cdr_consumer_summary_batch_request)

Batch search CDR consumer summary by cichem_id

Returns CDR consumer summary records for a batch of Chemical Insights Chemical Identifiers.

### Example
```R
library(chemicalinsights)

# Batch search CDR consumer summary by cichem_id
#
# prepare function argument(s)
var_cdr_consumer_summary_batch_request <- CdrConsumerSummaryBatchRequest$new(c("cichemIds_example")) # CdrConsumerSummaryBatchRequest | Batch lookup request by cichem_id values

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_cdr_consumer_api$exposure_batch_search_cdr_consumer_summary_by_cichem_id(var_cdr_consumer_summary_batch_request, data_file = "result.txt"),
             api_instance$exposure_cdr_consumer_api$exposure_batch_search_cdr_consumer_summary_by_cichem_id(var_cdr_consumer_summary_batch_request),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_batch_search_cdr_consumer_summary_by_cichem_id`:")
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
 **cdr_consumer_summary_batch_request** | [**CdrConsumerSummaryBatchRequest**](CdrConsumerSummaryBatchRequest.md)| Batch lookup request by cichem_id values | 

### Return type

[**CdrConsumerSummaryFullSearchResponse**](CdrConsumerSummaryFullSearchResponse.md)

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

# **exposure_list_cdr_consumer_data**
> CdrConsumerDataListResponse exposure_list_cdr_consumer_data(limit = 1000, next_cursor = var.next_cursor)

List CDR consumer data records

Returns full CDR consumer data records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

### Example
```R
library(chemicalinsights)

# List CDR consumer data records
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
             # api_instance$exposure_cdr_consumer_api$exposure_list_cdr_consumer_data(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$exposure_cdr_consumer_api$exposure_list_cdr_consumer_data(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_list_cdr_consumer_data`:")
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

[**CdrConsumerDataListResponse**](CdrConsumerDataListResponse.md)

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

# **exposure_list_cdr_consumer_summary**
> CdrConsumerSummaryListResponse exposure_list_cdr_consumer_summary(limit = 1000, next_cursor = var.next_cursor)

List CDR consumer summary records

Returns full CDR consumer summary records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

### Example
```R
library(chemicalinsights)

# List CDR consumer summary records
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
             # api_instance$exposure_cdr_consumer_api$exposure_list_cdr_consumer_summary(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$exposure_cdr_consumer_api$exposure_list_cdr_consumer_summary(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_list_cdr_consumer_summary`:")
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

[**CdrConsumerSummaryListResponse**](CdrConsumerSummaryListResponse.md)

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

# **exposure_search_cdr_consumer_data_by_cichem_id**
> CdrConsumerDataResponse exposure_search_cdr_consumer_data_by_cichem_id(cichem_id)

Search CDR consumer data by CIChem ID

Returns CDR consumer and commercial use data for a given Chemical Insights Registry of Chemicals Identifier.

### Example
```R
library(chemicalinsights)

# Search CDR consumer data by CIChem ID
#
# prepare function argument(s)
var_cichem_id <- "CICHEM-12345" # character | Chemical Insights Registry of Chemicals Identifier

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_cdr_consumer_api$exposure_search_cdr_consumer_data_by_cichem_id(var_cichem_id, data_file = "result.txt"),
             api_instance$exposure_cdr_consumer_api$exposure_search_cdr_consumer_data_by_cichem_id(var_cichem_id),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_search_cdr_consumer_data_by_cichem_id`:")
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
 **cichem_id** | **character**| Chemical Insights Registry of Chemicals Identifier | 

### Return type

[**CdrConsumerDataResponse**](CdrConsumerDataResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Search results. Returns 200 with empty data array if no records exist for the CIChem ID. |  -  |
| **400** | Validation error |  -  |
| **500** | Unexpected server error. |  -  |

# **exposure_search_cdr_consumer_summary_by_cichem_id**
> CdrConsumerSummaryResponse exposure_search_cdr_consumer_summary_by_cichem_id(cichem_id)

Search CDR consumer summary by CIChem ID

Returns summary of commercial or consumer use categories for a given Chemical Insights Registry of Chemicals Identifier.

### Example
```R
library(chemicalinsights)

# Search CDR consumer summary by CIChem ID
#
# prepare function argument(s)
var_cichem_id <- "CICHEM-12345" # character | Chemical Insights Registry of Chemicals Identifier

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_cdr_consumer_api$exposure_search_cdr_consumer_summary_by_cichem_id(var_cichem_id, data_file = "result.txt"),
             api_instance$exposure_cdr_consumer_api$exposure_search_cdr_consumer_summary_by_cichem_id(var_cichem_id),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_search_cdr_consumer_summary_by_cichem_id`:")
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
 **cichem_id** | **character**| Chemical Insights Registry of Chemicals Identifier | 

### Return type

[**CdrConsumerSummaryResponse**](CdrConsumerSummaryResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Search results. Returns 200 with empty data array if no records exist for the CIChem ID. |  -  |
| **400** | Validation error |  -  |
| **500** | Unexpected server error. |  -  |

