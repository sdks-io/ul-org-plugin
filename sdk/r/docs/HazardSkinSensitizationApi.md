# HazardSkinSensitizationApi

All URIs are relative to *https://api.chemicalinsights.ul.org*

Method | HTTP request | Description
------------- | ------------- | -------------
[**hazard_batch_search_skin_sensitization_by_cichem_id**](HazardSkinSensitizationApi.md#hazard_batch_search_skin_sensitization_by_cichem_id) | **POST** /hazard/skin-sensitization/search/by-cichem-id | Batch search skin sensitization by cichem_id
[**hazard_list_skin_sensitization**](HazardSkinSensitizationApi.md#hazard_list_skin_sensitization) | **GET** /hazard/skin-sensitization | List skin sensitization records
[**hazard_search_skin_sensitization**](HazardSkinSensitizationApi.md#hazard_search_skin_sensitization) | **GET** /hazard/skin-sensitization/search | Search skin sensitization by indexed query parameters
[**hazard_search_skin_sensitization_by_cichem_id**](HazardSkinSensitizationApi.md#hazard_search_skin_sensitization_by_cichem_id) | **GET** /hazard/skin-sensitization/search/by-cichem-id/{cichemId} | Search skin sensitization by cichem_id


# **hazard_batch_search_skin_sensitization_by_cichem_id**
> SkinSensitizationSummarySearchResponse hazard_batch_search_skin_sensitization_by_cichem_id(skin_sensitization_by_cichem_id_batch_request)

Batch search skin sensitization by cichem_id

Returns all skin sensitization records for a batch of Chemical Insights Unique Chemical IDs. Results have no guaranteed order.

### Example
```R
library(chemicalinsights)

# Batch search skin sensitization by cichem_id
#
# prepare function argument(s)
var_skin_sensitization_by_cichem_id_batch_request <- SkinSensitizationByCichemIdBatchRequest$new(c("cichemIds_example")) # SkinSensitizationByCichemIdBatchRequest | Batch lookup request by cichem_id values

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_skin_sensitization_api$hazard_batch_search_skin_sensitization_by_cichem_id(var_skin_sensitization_by_cichem_id_batch_request, data_file = "result.txt"),
             api_instance$hazard_skin_sensitization_api$hazard_batch_search_skin_sensitization_by_cichem_id(var_skin_sensitization_by_cichem_id_batch_request),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_batch_search_skin_sensitization_by_cichem_id`:")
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
 **skin_sensitization_by_cichem_id_batch_request** | [**SkinSensitizationByCichemIdBatchRequest**](SkinSensitizationByCichemIdBatchRequest.md)| Batch lookup request by cichem_id values | 

### Return type

[**SkinSensitizationSummarySearchResponse**](SkinSensitizationSummarySearchResponse.md)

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

# **hazard_list_skin_sensitization**
> SkinSensitizationListResponse hazard_list_skin_sensitization(limit = 1000, next_cursor = var.next_cursor)

List skin sensitization records

Returns skin sensitization records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

### Example
```R
library(chemicalinsights)

# List skin sensitization records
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
             # api_instance$hazard_skin_sensitization_api$hazard_list_skin_sensitization(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$hazard_skin_sensitization_api$hazard_list_skin_sensitization(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_list_skin_sensitization`:")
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

[**SkinSensitizationListResponse**](SkinSensitizationListResponse.md)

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

# **hazard_search_skin_sensitization**
> SkinSensitizationSummarySearchResponse hazard_search_skin_sensitization(cichem_id)

Search skin sensitization by indexed query parameters

Returns all skin sensitization records filtered by cichem_id. Results have no guaranteed order.

### Example
```R
library(chemicalinsights)

# Search skin sensitization by indexed query parameters
#
# prepare function argument(s)
var_cichem_id <- "CICHEM000278713" # character | Chemical Insights Unique Chemical ID

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_skin_sensitization_api$hazard_search_skin_sensitization(var_cichem_id, data_file = "result.txt"),
             api_instance$hazard_skin_sensitization_api$hazard_search_skin_sensitization(var_cichem_id),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_search_skin_sensitization`:")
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
 **cichem_id** | **character**| Chemical Insights Unique Chemical ID | 

### Return type

[**SkinSensitizationSummarySearchResponse**](SkinSensitizationSummarySearchResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Search result wrapper with data, total, and suggestions |  -  |
| **400** | Validation error |  -  |
| **500** | Internal server error |  -  |

# **hazard_search_skin_sensitization_by_cichem_id**
> SkinSensitizationSummarySearchResponse hazard_search_skin_sensitization_by_cichem_id(cichem_id)

Search skin sensitization by cichem_id

Returns all skin sensitization records for one Chemical Insights Unique Chemical ID. Results have no guaranteed order. Empty matches return data=[].

### Example
```R
library(chemicalinsights)

# Search skin sensitization by cichem_id
#
# prepare function argument(s)
var_cichem_id <- "CICHEM000278713" # character | Chemical Insights Unique Chemical ID

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_skin_sensitization_api$hazard_search_skin_sensitization_by_cichem_id(var_cichem_id, data_file = "result.txt"),
             api_instance$hazard_skin_sensitization_api$hazard_search_skin_sensitization_by_cichem_id(var_cichem_id),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_search_skin_sensitization_by_cichem_id`:")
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
 **cichem_id** | **character**| Chemical Insights Unique Chemical ID | 

### Return type

[**SkinSensitizationSummarySearchResponse**](SkinSensitizationSummarySearchResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Search result wrapper with data, total, and suggestions |  -  |
| **400** | Validation error |  -  |
| **500** | Internal server error |  -  |

