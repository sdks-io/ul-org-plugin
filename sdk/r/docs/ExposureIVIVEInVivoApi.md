# ExposureIVIVEInVivoApi

All URIs are relative to *https://api.chemicalinsights.ul.org*

Method | HTTP request | Description
------------- | ------------- | -------------
[**exposure_batch_search_ivive_in_vivo_by_cichem_id**](ExposureIVIVEInVivoApi.md#exposure_batch_search_ivive_in_vivo_by_cichem_id) | **POST** /exposure/ivive/invivo/search/by-cichem-id | Batch search in vivo data by CiChem ID
[**exposure_list_ivive_in_vivo**](ExposureIVIVEInVivoApi.md#exposure_list_ivive_in_vivo) | **GET** /exposure/ivive/invivo | List in vivo records
[**exposure_search_ivive_in_vivo_by_cichem_id**](ExposureIVIVEInVivoApi.md#exposure_search_ivive_in_vivo_by_cichem_id) | **GET** /exposure/ivive/invivo/search/by-cichem-id/{cichemId} | Search in vivo data by CiChem ID


# **exposure_batch_search_ivive_in_vivo_by_cichem_id**
> array[IviveInVivoFullResponse] exposure_batch_search_ivive_in_vivo_by_cichem_id(ivive_in_vivo_batch_request)

Batch search in vivo data by CiChem ID

Returns in vivo experimental measurements of toxicokinetic properties, mostly from animal studies, for multiple Chemical Insights identifiers. Human data are used by default when available.

### Example
```R
library(chemicalinsights)

# Batch search in vivo data by CiChem ID
#
# prepare function argument(s)
var_ivive_in_vivo_batch_request <- IviveInVivoBatchRequest$new(c("cichemIds_example")) # IviveInVivoBatchRequest | Batch search request with CiChem IDs

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_ivivein_vivo_api$exposure_batch_search_ivive_in_vivo_by_cichem_id(var_ivive_in_vivo_batch_request, data_file = "result.txt"),
             api_instance$exposure_ivivein_vivo_api$exposure_batch_search_ivive_in_vivo_by_cichem_id(var_ivive_in_vivo_batch_request),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_batch_search_ivive_in_vivo_by_cichem_id`:")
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
 **ivive_in_vivo_batch_request** | [**IviveInVivoBatchRequest**](IviveInVivoBatchRequest.md)| Batch search request with CiChem IDs | 

### Return type

[**array[IviveInVivoFullResponse]**](IviveInVivoFullResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | In vivo records found (may be empty array) |  -  |
| **400** | Validation error (empty list or exceeds batch size) |  -  |
| **413** | Request body exceeds the maximum allowed size. |  -  |
| **415** | Request content type is not supported. |  -  |
| **500** | Internal server error |  -  |

# **exposure_list_ivive_in_vivo**
> IviveInVivoListResponse exposure_list_ivive_in_vivo(limit = 1000, next_cursor = var.next_cursor)

List in vivo records

Returns full in vivo records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

### Example
```R
library(chemicalinsights)

# List in vivo records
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
             # api_instance$exposure_ivivein_vivo_api$exposure_list_ivive_in_vivo(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$exposure_ivivein_vivo_api$exposure_list_ivive_in_vivo(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_list_ivive_in_vivo`:")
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

[**IviveInVivoListResponse**](IviveInVivoListResponse.md)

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

# **exposure_search_ivive_in_vivo_by_cichem_id**
> array[IviveInVivoFullResponse] exposure_search_ivive_in_vivo_by_cichem_id(cichem_id)

Search in vivo data by CiChem ID

Returns in vivo experimental measurements of toxicokinetic properties, mostly from animal studies, for a specific Chemical Insights identifier. Human data are used by default when available. 

### Example
```R
library(chemicalinsights)

# Search in vivo data by CiChem ID
#
# prepare function argument(s)
var_cichem_id <- "CICHEM000255695" # character | Internal chemical identifier used by Chemical Insights.

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_ivivein_vivo_api$exposure_search_ivive_in_vivo_by_cichem_id(var_cichem_id, data_file = "result.txt"),
             api_instance$exposure_ivivein_vivo_api$exposure_search_ivive_in_vivo_by_cichem_id(var_cichem_id),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_search_ivive_in_vivo_by_cichem_id`:")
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
 **cichem_id** | **character**| Internal chemical identifier used by Chemical Insights. | 

### Return type

[**array[IviveInVivoFullResponse]**](IviveInVivoFullResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | In vivo records found (may be empty array) |  -  |
| **400** | Invalid request parameters |  -  |
| **500** | Internal server error |  -  |

