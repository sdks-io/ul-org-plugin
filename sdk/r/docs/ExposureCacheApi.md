# ExposureCacheApi

All URIs are relative to *https://api.chemicalinsights.ul.org*

Method | HTTP request | Description
------------- | ------------- | -------------
[**get_exposure_cache_statuses**](ExposureCacheApi.md#get_exposure_cache_statuses) | **GET** /exposure/caches | Get exposure cache statuses
[**get_exposure_card_snapshot**](ExposureCacheApi.md#get_exposure_card_snapshot) | **GET** /exposure | Get the exposure card snapshot


# **get_exposure_cache_statuses**
> array[CacheStatusResponse] get_exposure_cache_statuses()

Get exposure cache statuses

Returns the list of exposure cache names, statuses, and last successful refresh timestamps.

### Example
```R
library(chemicalinsights)

# Get exposure cache statuses
#

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_cache_api$get_exposure_cache_statuses(data_file = "result.txt"),
             api_instance$exposure_cache_api$get_exposure_cache_statuses(),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `get_exposure_cache_statuses`:")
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

[**array[CacheStatusResponse]**](CacheStatusResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Exposure cache status list. |  -  |
| **500** | Internal server error |  -  |

# **get_exposure_card_snapshot**
> array[ExposureCardResponse] get_exposure_card_snapshot()

Get the exposure card snapshot

Returns the current exposure card cache snapshot with per-source cichemCount and global totalCount values. During refresh the endpoint returns an empty array.

### Example
```R
library(chemicalinsights)

# Get the exposure card snapshot
#

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_cache_api$get_exposure_card_snapshot(data_file = "result.txt"),
             api_instance$exposure_cache_api$get_exposure_card_snapshot(),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `get_exposure_card_snapshot`:")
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

[**array[ExposureCardResponse]**](ExposureCardResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Exposure card snapshot. Returns an empty array while the cache is loading or not yet ready. |  -  |
| **500** | Internal server error |  -  |

