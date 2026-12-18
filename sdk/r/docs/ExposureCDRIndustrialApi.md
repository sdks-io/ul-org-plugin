# ExposureCDRIndustrialApi

All URIs are relative to *https://api.chemicalinsights.ul.org*

Method | HTTP request | Description
------------- | ------------- | -------------
[**exposure_batch_search_cdr_industrial_data_by_cichem_id**](ExposureCDRIndustrialApi.md#exposure_batch_search_cdr_industrial_data_by_cichem_id) | **POST** /exposure/use/cdr/industrial/search/by-cichem-id | Batch search CDR industrial data by cichem_id
[**exposure_batch_search_cdr_industrial_summary_by_cichem_id**](ExposureCDRIndustrialApi.md#exposure_batch_search_cdr_industrial_summary_by_cichem_id) | **POST** /exposure/use/cdr/industrial/summary/search/by-cichem-id | Batch search CDR industrial summary by cichem_id
[**exposure_list_cdr_industrial_data**](ExposureCDRIndustrialApi.md#exposure_list_cdr_industrial_data) | **GET** /exposure/use/cdr/industrial | List CDR industrial data records
[**exposure_list_cdr_industrial_summary**](ExposureCDRIndustrialApi.md#exposure_list_cdr_industrial_summary) | **GET** /exposure/use/cdr/industrial/summary | List CDR industrial summary records
[**exposure_search_cdr_industrial_data_by_cichem_id**](ExposureCDRIndustrialApi.md#exposure_search_cdr_industrial_data_by_cichem_id) | **GET** /exposure/use/cdr/industrial/search/by-cichem-id/{cichemId} | Search CDR industrial data by CIChem ID
[**exposure_search_cdr_industrial_summary_by_cichem_id**](ExposureCDRIndustrialApi.md#exposure_search_cdr_industrial_summary_by_cichem_id) | **GET** /exposure/use/cdr/industrial/summary/search/by-cichem-id/{cichemId} | Search CDR industrial summary by CIChem ID


# **exposure_batch_search_cdr_industrial_data_by_cichem_id**
> CdrIndustrialDataFullSearchResponse exposure_batch_search_cdr_industrial_data_by_cichem_id(cdr_industrial_data_batch_request)

Batch search CDR industrial data by cichem_id

Returns CDR industrial data records for a batch of Chemical Insights Chemical Identifiers.

### Example
```R
library(chemicalinsights)

# Batch search CDR industrial data by cichem_id
#
# prepare function argument(s)
var_cdr_industrial_data_batch_request <- CdrIndustrialDataBatchRequest$new(c("cichemIds_example")) # CdrIndustrialDataBatchRequest | Batch lookup request by cichem_id values

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_cdr_industrial_api$exposure_batch_search_cdr_industrial_data_by_cichem_id(var_cdr_industrial_data_batch_request, data_file = "result.txt"),
             api_instance$exposure_cdr_industrial_api$exposure_batch_search_cdr_industrial_data_by_cichem_id(var_cdr_industrial_data_batch_request),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_batch_search_cdr_industrial_data_by_cichem_id`:")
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
 **cdr_industrial_data_batch_request** | [**CdrIndustrialDataBatchRequest**](CdrIndustrialDataBatchRequest.md)| Batch lookup request by cichem_id values | 

### Return type

[**CdrIndustrialDataFullSearchResponse**](CdrIndustrialDataFullSearchResponse.md)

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

# **exposure_batch_search_cdr_industrial_summary_by_cichem_id**
> CdrIndustrialSummaryFullSearchResponse exposure_batch_search_cdr_industrial_summary_by_cichem_id(cdr_industrial_summary_batch_request)

Batch search CDR industrial summary by cichem_id

Returns CDR industrial summary records for a batch of Chemical Insights Chemical Identifiers.

### Example
```R
library(chemicalinsights)

# Batch search CDR industrial summary by cichem_id
#
# prepare function argument(s)
var_cdr_industrial_summary_batch_request <- CdrIndustrialSummaryBatchRequest$new(c("cichemIds_example")) # CdrIndustrialSummaryBatchRequest | Batch lookup request by cichem_id values

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_cdr_industrial_api$exposure_batch_search_cdr_industrial_summary_by_cichem_id(var_cdr_industrial_summary_batch_request, data_file = "result.txt"),
             api_instance$exposure_cdr_industrial_api$exposure_batch_search_cdr_industrial_summary_by_cichem_id(var_cdr_industrial_summary_batch_request),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_batch_search_cdr_industrial_summary_by_cichem_id`:")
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
 **cdr_industrial_summary_batch_request** | [**CdrIndustrialSummaryBatchRequest**](CdrIndustrialSummaryBatchRequest.md)| Batch lookup request by cichem_id values | 

### Return type

[**CdrIndustrialSummaryFullSearchResponse**](CdrIndustrialSummaryFullSearchResponse.md)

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

# **exposure_list_cdr_industrial_data**
> CdrIndustrialDataListResponse exposure_list_cdr_industrial_data(limit = 1000, next_cursor = var.next_cursor)

List CDR industrial data records

Returns full CDR industrial data records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

### Example
```R
library(chemicalinsights)

# List CDR industrial data records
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
             # api_instance$exposure_cdr_industrial_api$exposure_list_cdr_industrial_data(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$exposure_cdr_industrial_api$exposure_list_cdr_industrial_data(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_list_cdr_industrial_data`:")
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

[**CdrIndustrialDataListResponse**](CdrIndustrialDataListResponse.md)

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

# **exposure_list_cdr_industrial_summary**
> CdrIndustrialSummaryListResponse exposure_list_cdr_industrial_summary(limit = 1000, next_cursor = var.next_cursor)

List CDR industrial summary records

Returns full CDR industrial summary records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

### Example
```R
library(chemicalinsights)

# List CDR industrial summary records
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
             # api_instance$exposure_cdr_industrial_api$exposure_list_cdr_industrial_summary(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$exposure_cdr_industrial_api$exposure_list_cdr_industrial_summary(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_list_cdr_industrial_summary`:")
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

[**CdrIndustrialSummaryListResponse**](CdrIndustrialSummaryListResponse.md)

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

# **exposure_search_cdr_industrial_data_by_cichem_id**
> CdrIndustrialDataResponse exposure_search_cdr_industrial_data_by_cichem_id(cichem_id)

Search CDR industrial data by CIChem ID

Returns CDR industrial use data for a given Chemical Insights Registry of Chemicals Identifier.

### Example
```R
library(chemicalinsights)

# Search CDR industrial data by CIChem ID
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
             # api_instance$exposure_cdr_industrial_api$exposure_search_cdr_industrial_data_by_cichem_id(var_cichem_id, data_file = "result.txt"),
             api_instance$exposure_cdr_industrial_api$exposure_search_cdr_industrial_data_by_cichem_id(var_cichem_id),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_search_cdr_industrial_data_by_cichem_id`:")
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

[**CdrIndustrialDataResponse**](CdrIndustrialDataResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Search results. Returns 200 with empty list if no records exist for the CIChem ID. |  -  |
| **400** | Validation error |  -  |
| **500** | Unexpected server error. |  -  |

# **exposure_search_cdr_industrial_summary_by_cichem_id**
> CdrIndustrialSummaryResponse exposure_search_cdr_industrial_summary_by_cichem_id(cichem_id)

Search CDR industrial summary by CIChem ID

Returns summary of industrial use NAICS categories for a given Chemical Insights Registry of Chemicals Identifier.

### Example
```R
library(chemicalinsights)

# Search CDR industrial summary by CIChem ID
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
             # api_instance$exposure_cdr_industrial_api$exposure_search_cdr_industrial_summary_by_cichem_id(var_cichem_id, data_file = "result.txt"),
             api_instance$exposure_cdr_industrial_api$exposure_search_cdr_industrial_summary_by_cichem_id(var_cichem_id),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_search_cdr_industrial_summary_by_cichem_id`:")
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

[**CdrIndustrialSummaryResponse**](CdrIndustrialSummaryResponse.md)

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

