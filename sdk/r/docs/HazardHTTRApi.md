# HazardHTTRApi

All URIs are relative to *https://api.chemicalinsights.ul.org*

Method | HTTP request | Description
------------- | ------------- | -------------
[**hazard_batch_search_httr_pod_by_cichem_id**](HazardHTTRApi.md#hazard_batch_search_httr_pod_by_cichem_id) | **POST** /hazard/profiling/httr/pod/search/by-cichem-id | Batch search HTTR POD by cichem_id
[**hazard_batch_search_httr_signature_by_cichem_id**](HazardHTTRApi.md#hazard_batch_search_httr_signature_by_cichem_id) | **POST** /hazard/profiling/httr/signature/search/by-cichem-id | Batch search HTTR signature by cichem_id
[**hazard_list_httr_pod**](HazardHTTRApi.md#hazard_list_httr_pod) | **GET** /hazard/profiling/httr/pod | List HTTR POD records
[**hazard_list_httr_signature**](HazardHTTRApi.md#hazard_list_httr_signature) | **GET** /hazard/profiling/httr/signature | List HTTR signature records
[**hazard_search_httr_pod_by_cichem_id**](HazardHTTRApi.md#hazard_search_httr_pod_by_cichem_id) | **GET** /hazard/profiling/httr/pod/search/by-cichem-id/{cichemId} | Search HTTR POD by cichem_id
[**hazard_search_httr_signature_by_cichem_id**](HazardHTTRApi.md#hazard_search_httr_signature_by_cichem_id) | **GET** /hazard/profiling/httr/signature/search/by-cichem-id/{cichemId} | Search HTTR signature by cichem_id


# **hazard_batch_search_httr_pod_by_cichem_id**
> array[HttrPodProjectionResponse] hazard_batch_search_httr_pod_by_cichem_id(httr_pod_batch_request, projection = var.projection)

Batch search HTTR POD by cichem_id

Returns HTTR POD records for a batch of Chemical Insights Unique Chemical IDs.

### Example
```R
library(chemicalinsights)

# Batch search HTTR POD by cichem_id
#
# prepare function argument(s)
var_httr_pod_batch_request <- HttrPodBatchRequest$new(c("cichemIds_example")) # HttrPodBatchRequest | Batch lookup request by cichem_id values
var_projection <- HttrPodProjection$new() # HttrPodProjection | Response projection. Allowed values: detail (default) or cipher-httr-pod. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_httr_api$hazard_batch_search_httr_pod_by_cichem_id(var_httr_pod_batch_request, projection = var_projection, data_file = "result.txt"),
             api_instance$hazard_httr_api$hazard_batch_search_httr_pod_by_cichem_id(var_httr_pod_batch_request, projection = var_projection),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_batch_search_httr_pod_by_cichem_id`:")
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
 **httr_pod_batch_request** | [**HttrPodBatchRequest**](HttrPodBatchRequest.md)| Batch lookup request by cichem_id values | 
 **projection** | [**HttrPodProjection**](.md)| Response projection. Allowed values: detail (default) or cipher-httr-pod. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. | [optional] 

### Return type

[**array[HttrPodProjectionResponse]**](HttrPodProjectionResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | List of HTTR POD records |  -  |
| **400** | Validation error |  -  |
| **413** | Payload too large |  -  |
| **415** | Request content type is not supported. |  -  |
| **500** | Internal server error |  -  |

# **hazard_batch_search_httr_signature_by_cichem_id**
> array[HttrSignatureProjectionResponse] hazard_batch_search_httr_signature_by_cichem_id(httr_signature_batch_request, projection = var.projection)

Batch search HTTR signature by cichem_id

Returns HTTR signature records for a batch of Chemical Insights Unique Chemical IDs. The 'cipher-httr-signature' projection returns a wrapper with signatures and celltype nodes.

### Example
```R
library(chemicalinsights)

# Batch search HTTR signature by cichem_id
#
# prepare function argument(s)
var_httr_signature_batch_request <- HttrSignatureBatchRequest$new(c("cichemIds_example")) # HttrSignatureBatchRequest | Batch lookup request by cichem_id values
var_projection <- HttrSignatureProjection$new() # HttrSignatureProjection | Response projection. Allowed values: detail (default) or cipher-httr-signature. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_httr_api$hazard_batch_search_httr_signature_by_cichem_id(var_httr_signature_batch_request, projection = var_projection, data_file = "result.txt"),
             api_instance$hazard_httr_api$hazard_batch_search_httr_signature_by_cichem_id(var_httr_signature_batch_request, projection = var_projection),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_batch_search_httr_signature_by_cichem_id`:")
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
 **httr_signature_batch_request** | [**HttrSignatureBatchRequest**](HttrSignatureBatchRequest.md)| Batch lookup request by cichem_id values | 
 **projection** | [**HttrSignatureProjection**](.md)| Response projection. Allowed values: detail (default) or cipher-httr-signature. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. | [optional] 

### Return type

[**array[HttrSignatureProjectionResponse]**](HttrSignatureProjectionResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | List of HTTR signature records or wrapper object for cipher-httr-signature projection |  -  |
| **400** | Validation error |  -  |
| **413** | Payload too large |  -  |
| **415** | Request content type is not supported. |  -  |
| **500** | Internal server error |  -  |

# **hazard_list_httr_pod**
> HttrPodListResponse hazard_list_httr_pod(limit = 1000, next_cursor = var.next_cursor)

List HTTR POD records

Returns full HTTR POD records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

### Example
```R
library(chemicalinsights)

# List HTTR POD records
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
             # api_instance$hazard_httr_api$hazard_list_httr_pod(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$hazard_httr_api$hazard_list_httr_pod(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_list_httr_pod`:")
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

[**HttrPodListResponse**](HttrPodListResponse.md)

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

# **hazard_list_httr_signature**
> HttrSignatureListResponse hazard_list_httr_signature(limit = 1000, next_cursor = var.next_cursor)

List HTTR signature records

Returns full HTTR signature records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

### Example
```R
library(chemicalinsights)

# List HTTR signature records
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
             # api_instance$hazard_httr_api$hazard_list_httr_signature(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$hazard_httr_api$hazard_list_httr_signature(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_list_httr_signature`:")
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

[**HttrSignatureListResponse**](HttrSignatureListResponse.md)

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

# **hazard_search_httr_pod_by_cichem_id**
> array[HttrPodProjectionResponse] hazard_search_httr_pod_by_cichem_id(cichem_id, projection = var.projection)

Search HTTR POD by cichem_id

Returns HTTR POD records for one Chemical Insights Unique Chemical ID. Empty matches return empty list.

### Example
```R
library(chemicalinsights)

# Search HTTR POD by cichem_id
#
# prepare function argument(s)
var_cichem_id <- "CICHEM010365120" # character | Chemical Insights Unique Chemical ID
var_projection <- HttrPodProjection$new() # HttrPodProjection | Response projection: detail (default) or cipher-httr-pod. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_httr_api$hazard_search_httr_pod_by_cichem_id(var_cichem_id, projection = var_projection, data_file = "result.txt"),
             api_instance$hazard_httr_api$hazard_search_httr_pod_by_cichem_id(var_cichem_id, projection = var_projection),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_search_httr_pod_by_cichem_id`:")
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
 **projection** | [**HttrPodProjection**](.md)| Response projection: detail (default) or cipher-httr-pod. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. | [optional] 

### Return type

[**array[HttrPodProjectionResponse]**](HttrPodProjectionResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | List of HTTR POD records |  -  |
| **400** | Validation error |  -  |
| **500** | Internal server error |  -  |

# **hazard_search_httr_signature_by_cichem_id**
> array[HttrSignatureProjectionResponse] hazard_search_httr_signature_by_cichem_id(cichem_id, projection = var.projection)

Search HTTR signature by cichem_id

Returns HTTR signature records for one Chemical Insights Unique Chemical ID. Empty matches return empty list.

### Example
```R
library(chemicalinsights)

# Search HTTR signature by cichem_id
#
# prepare function argument(s)
var_cichem_id <- "CICHEM010365120" # character | Chemical Insights Unique Chemical ID
var_projection <- HttrSignatureProjection$new() # HttrSignatureProjection | Response projection: detail (default) or cipher-httr-signature. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_httr_api$hazard_search_httr_signature_by_cichem_id(var_cichem_id, projection = var_projection, data_file = "result.txt"),
             api_instance$hazard_httr_api$hazard_search_httr_signature_by_cichem_id(var_cichem_id, projection = var_projection),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_search_httr_signature_by_cichem_id`:")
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
 **projection** | [**HttrSignatureProjection**](.md)| Response projection: detail (default) or cipher-httr-signature. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. | [optional] 

### Return type

[**array[HttrSignatureProjectionResponse]**](HttrSignatureProjectionResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | List of HTTR signature records |  -  |
| **400** | Validation error |  -  |
| **500** | Internal server error |  -  |

