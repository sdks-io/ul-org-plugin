# ExposureListPresenceApi

All URIs are relative to *https://api.chemicalinsights.ul.org*

Method | HTTP request | Description
------------- | ------------- | -------------
[**exposure_batch_search_list_presence_by_cichem_id**](ExposureListPresenceApi.md#exposure_batch_search_list_presence_by_cichem_id) | **POST** /exposure/use/list-presence/search/by-cichem-id | Batch search list presence data by cichem_id
[**exposure_list_list_presence**](ExposureListPresenceApi.md#exposure_list_list_presence) | **GET** /exposure/use/list-presence | List list presence records
[**exposure_search_list_presence_by_cichem_id**](ExposureListPresenceApi.md#exposure_search_list_presence_by_cichem_id) | **GET** /exposure/use/list-presence/search/by-cichem-id/{cichemId} | Search list presence data by CIChem ID


# **exposure_batch_search_list_presence_by_cichem_id**
> ListPresenceFullSearchResponse exposure_batch_search_list_presence_by_cichem_id(list_presence_batch_request)

Batch search list presence data by cichem_id

Returns list presence data records for a batch of Chemical Insights Chemical Identifiers.

### Example
```R
library(chemicalinsights)

# Batch search list presence data by cichem_id
#
# prepare function argument(s)
var_list_presence_batch_request <- ListPresenceBatchRequest$new(c("cichemIds_example")) # ListPresenceBatchRequest | Batch lookup request by cichem_id values

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_list_presence_api$exposure_batch_search_list_presence_by_cichem_id(var_list_presence_batch_request, data_file = "result.txt"),
             api_instance$exposure_list_presence_api$exposure_batch_search_list_presence_by_cichem_id(var_list_presence_batch_request),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_batch_search_list_presence_by_cichem_id`:")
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
 **list_presence_batch_request** | [**ListPresenceBatchRequest**](ListPresenceBatchRequest.md)| Batch lookup request by cichem_id values | 

### Return type

[**ListPresenceFullSearchResponse**](ListPresenceFullSearchResponse.md)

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

# **exposure_list_list_presence**
> ListPresenceListResponse exposure_list_list_presence(limit = 1000, next_cursor = var.next_cursor)

List list presence records

Returns full list presence records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

### Example
```R
library(chemicalinsights)

# List list presence records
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
             # api_instance$exposure_list_presence_api$exposure_list_list_presence(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$exposure_list_presence_api$exposure_list_list_presence(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_list_list_presence`:")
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

[**ListPresenceListResponse**](ListPresenceListResponse.md)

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

# **exposure_search_list_presence_by_cichem_id**
> ListPresenceResponse exposure_search_list_presence_by_cichem_id(cichem_id)

Search list presence data by CIChem ID

Returns list presence data for a given Chemical Insights Registry of Chemicals Identifier.

### Example
```R
library(chemicalinsights)

# Search list presence data by CIChem ID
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
             # api_instance$exposure_list_presence_api$exposure_search_list_presence_by_cichem_id(var_cichem_id, data_file = "result.txt"),
             api_instance$exposure_list_presence_api$exposure_search_list_presence_by_cichem_id(var_cichem_id),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_search_list_presence_by_cichem_id`:")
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

[**ListPresenceResponse**](ListPresenceResponse.md)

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

