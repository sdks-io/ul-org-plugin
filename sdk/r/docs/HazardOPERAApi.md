# HazardOPERAApi

All URIs are relative to *https://api.chemicalinsights.ul.org*

Method | HTTP request | Description
------------- | ------------- | -------------
[**hazard_batch_search_opera_catmos_endpoint_by_cichem_id**](HazardOPERAApi.md#hazard_batch_search_opera_catmos_endpoint_by_cichem_id) | **POST** /hazard/models/catmos/search/by-cichem-id | Batch find OPERA CatMOS endpoint predictions by cichem_id list
[**hazard_batch_search_opera_cerapp_compara_endpoint_by_cichem_id**](HazardOPERAApi.md#hazard_batch_search_opera_cerapp_compara_endpoint_by_cichem_id) | **POST** /hazard/models/compara/search/by-cichem-id | Batch find OPERA CERAPP or CoMPARA endpoint predictions by cichem_id list
[**hazard_list_opera_catmos_endpoint**](HazardOPERAApi.md#hazard_list_opera_catmos_endpoint) | **GET** /hazard/models/catmos | List OperaCatmosEndpoint records
[**hazard_list_opera_cerapp_compara_endpoint**](HazardOPERAApi.md#hazard_list_opera_cerapp_compara_endpoint) | **GET** /hazard/models/compara | List OperaCerappComparaEndpoint records
[**hazard_search_opera_catmos_endpoint_by_cichem_id**](HazardOPERAApi.md#hazard_search_opera_catmos_endpoint_by_cichem_id) | **GET** /hazard/models/catmos/search/by-cichem-id/{cichemId} | Find OPERA CatMOS endpoint predictions by cichem_id
[**hazard_search_opera_cerapp_compara_endpoint_by_cichem_id**](HazardOPERAApi.md#hazard_search_opera_cerapp_compara_endpoint_by_cichem_id) | **GET** /hazard/models/compara/search/by-cichem-id/{cichemId} | Find OPERA CERAPP or CoMPARA endpoint predictions by cichem_id


# **hazard_batch_search_opera_catmos_endpoint_by_cichem_id**
> array[OperaCatmosEndpointProjectionResponse] hazard_batch_search_opera_catmos_endpoint_by_cichem_id(opera_catmos_endpoint_batch_request, projection = var.projection)

Batch find OPERA CatMOS endpoint predictions by cichem_id list

Returns all OPERA CatMOS endpoint prediction records for the provided list of cichem_id values. Supports optional 'projection' query parameter. Allowed projection values: detail (default), cipher-catmos. Returns an empty list when no records match (not an error). 

### Example
```R
library(chemicalinsights)

# Batch find OPERA CatMOS endpoint predictions by cichem_id list
#
# prepare function argument(s)
var_opera_catmos_endpoint_batch_request <- OperaCatmosEndpointBatchRequest$new(c("cichemIds_example")) # OperaCatmosEndpointBatchRequest | Batch lookup request by cichem_id
var_projection <- OperaCatmosEndpointProjection$new() # OperaCatmosEndpointProjection | Response projection. Allowed values: detail (default), cipher-catmos. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_opera_api$hazard_batch_search_opera_catmos_endpoint_by_cichem_id(var_opera_catmos_endpoint_batch_request, projection = var_projection, data_file = "result.txt"),
             api_instance$hazard_opera_api$hazard_batch_search_opera_catmos_endpoint_by_cichem_id(var_opera_catmos_endpoint_batch_request, projection = var_projection),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_batch_search_opera_catmos_endpoint_by_cichem_id`:")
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
 **opera_catmos_endpoint_batch_request** | [**OperaCatmosEndpointBatchRequest**](OperaCatmosEndpointBatchRequest.md)| Batch lookup request by cichem_id | 
 **projection** | [**OperaCatmosEndpointProjection**](.md)| Response projection. Allowed values: detail (default), cipher-catmos. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. | [optional] 

### Return type

[**array[OperaCatmosEndpointProjectionResponse]**](OperaCatmosEndpointProjectionResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | List of OPERA CatMOS endpoint predictions for the given cichem_id values. Empty list when none found. |  -  |
| **400** | Validation error — empty cichemIds list, batch size exceeds the maximum, or invalid projection. |  -  |
| **413** | Request body exceeds the maximum allowed size. |  -  |
| **415** | Request content type is not supported. |  -  |
| **500** | Unexpected server error. |  -  |

# **hazard_batch_search_opera_cerapp_compara_endpoint_by_cichem_id**
> array[OperaCerappComparaEndpointProjectionResponse] hazard_batch_search_opera_cerapp_compara_endpoint_by_cichem_id(opera_cerapp_compara_endpoint_batch_request, projection = var.projection)

Batch find OPERA CERAPP or CoMPARA endpoint predictions by cichem_id list

Returns all OPERA CERAPP/CoMPARA endpoint prediction records for the provided list of cichem_id values. Supports optional 'projection' query parameter. Allowed projection values: detail (default), cipher-compara. Returns an empty list when no records match (not an error). 

### Example
```R
library(chemicalinsights)

# Batch find OPERA CERAPP or CoMPARA endpoint predictions by cichem_id list
#
# prepare function argument(s)
var_opera_cerapp_compara_endpoint_batch_request <- OperaCerappComparaEndpointBatchRequest$new(c("cichemIds_example")) # OperaCerappComparaEndpointBatchRequest | Batch lookup request by cichem_id
var_projection <- OperaCerappComparaEndpointProjection$new() # OperaCerappComparaEndpointProjection | Response projection. Allowed values: detail (default), cipher-compara. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_opera_api$hazard_batch_search_opera_cerapp_compara_endpoint_by_cichem_id(var_opera_cerapp_compara_endpoint_batch_request, projection = var_projection, data_file = "result.txt"),
             api_instance$hazard_opera_api$hazard_batch_search_opera_cerapp_compara_endpoint_by_cichem_id(var_opera_cerapp_compara_endpoint_batch_request, projection = var_projection),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_batch_search_opera_cerapp_compara_endpoint_by_cichem_id`:")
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
 **opera_cerapp_compara_endpoint_batch_request** | [**OperaCerappComparaEndpointBatchRequest**](OperaCerappComparaEndpointBatchRequest.md)| Batch lookup request by cichem_id | 
 **projection** | [**OperaCerappComparaEndpointProjection**](.md)| Response projection. Allowed values: detail (default), cipher-compara. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. | [optional] 

### Return type

[**array[OperaCerappComparaEndpointProjectionResponse]**](OperaCerappComparaEndpointProjectionResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | List of OPERA CERAPP/CoMPARA endpoint predictions for the given cichem_id values. Empty list when none found. |  -  |
| **400** | Validation error — empty cichemIds list, batch size exceeds the maximum, or invalid projection. |  -  |
| **413** | Request body exceeds the maximum allowed size. |  -  |
| **415** | Request content type is not supported. |  -  |
| **500** | Unexpected server error. |  -  |

# **hazard_list_opera_catmos_endpoint**
> OperaCatmosEndpointListResponse hazard_list_opera_catmos_endpoint(limit = 1000, next_cursor = var.next_cursor)

List OperaCatmosEndpoint records

Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

### Example
```R
library(chemicalinsights)

# List OperaCatmosEndpoint records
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
             # api_instance$hazard_opera_api$hazard_list_opera_catmos_endpoint(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$hazard_opera_api$hazard_list_opera_catmos_endpoint(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_list_opera_catmos_endpoint`:")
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

[**OperaCatmosEndpointListResponse**](OperaCatmosEndpointListResponse.md)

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

# **hazard_list_opera_cerapp_compara_endpoint**
> OperaCerappComparaEndpointListResponse hazard_list_opera_cerapp_compara_endpoint(limit = 1000, next_cursor = var.next_cursor)

List OperaCerappComparaEndpoint records

Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

### Example
```R
library(chemicalinsights)

# List OperaCerappComparaEndpoint records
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
             # api_instance$hazard_opera_api$hazard_list_opera_cerapp_compara_endpoint(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$hazard_opera_api$hazard_list_opera_cerapp_compara_endpoint(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_list_opera_cerapp_compara_endpoint`:")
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

[**OperaCerappComparaEndpointListResponse**](OperaCerappComparaEndpointListResponse.md)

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

# **hazard_search_opera_catmos_endpoint_by_cichem_id**
> array[OperaCatmosEndpointProjectionResponse] hazard_search_opera_catmos_endpoint_by_cichem_id(cichem_id, projection = var.projection)

Find OPERA CatMOS endpoint predictions by cichem_id

Returns all OPERA CatMOS endpoint prediction records for the given cichem_id. Supports optional 'projection' query parameter to control response shape: - detail (default): all fields including neighbor arrays - cipher-catmos: optimized fields for Navigator UI (includes neighbor arrays) Returns an empty list when no records are found (not an error). 

### Example
```R
library(chemicalinsights)

# Find OPERA CatMOS endpoint predictions by cichem_id
#
# prepare function argument(s)
var_cichem_id <- "CICHEM-001" # character | Chemical identifier (cichem_id)
var_projection <- OperaCatmosEndpointProjection$new() # OperaCatmosEndpointProjection | Response projection. Allowed values: detail (default), cipher-catmos. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_opera_api$hazard_search_opera_catmos_endpoint_by_cichem_id(var_cichem_id, projection = var_projection, data_file = "result.txt"),
             api_instance$hazard_opera_api$hazard_search_opera_catmos_endpoint_by_cichem_id(var_cichem_id, projection = var_projection),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_search_opera_catmos_endpoint_by_cichem_id`:")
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
 **cichem_id** | **character**| Chemical identifier (cichem_id) | 
 **projection** | [**OperaCatmosEndpointProjection**](.md)| Response projection. Allowed values: detail (default), cipher-catmos. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. | [optional] 

### Return type

[**array[OperaCatmosEndpointProjectionResponse]**](OperaCatmosEndpointProjectionResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | List of OPERA CatMOS endpoint predictions for the given cichem_id. Empty list when not found. |  -  |
| **400** | Validation error — invalid projection. |  -  |
| **500** | Unexpected server error. |  -  |

# **hazard_search_opera_cerapp_compara_endpoint_by_cichem_id**
> array[OperaCerappComparaEndpointProjectionResponse] hazard_search_opera_cerapp_compara_endpoint_by_cichem_id(cichem_id, projection = var.projection)

Find OPERA CERAPP or CoMPARA endpoint predictions by cichem_id

Returns all OPERA CERAPP/CoMPARA endpoint prediction records for the given cichem_id. Supports optional 'projection' query parameter to control response shape: - detail (default): all fields including neighbor arrays - cipher-compara: optimized fields for Navigator UI (includes neighbor arrays) Returns an empty list when no records are found (not an error). 

### Example
```R
library(chemicalinsights)

# Find OPERA CERAPP or CoMPARA endpoint predictions by cichem_id
#
# prepare function argument(s)
var_cichem_id <- "CICHEM-001" # character | Chemical identifier (cichem_id)
var_projection <- OperaCerappComparaEndpointProjection$new() # OperaCerappComparaEndpointProjection | Response projection. Allowed values: detail (default), cipher-compara. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_opera_api$hazard_search_opera_cerapp_compara_endpoint_by_cichem_id(var_cichem_id, projection = var_projection, data_file = "result.txt"),
             api_instance$hazard_opera_api$hazard_search_opera_cerapp_compara_endpoint_by_cichem_id(var_cichem_id, projection = var_projection),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_search_opera_cerapp_compara_endpoint_by_cichem_id`:")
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
 **cichem_id** | **character**| Chemical identifier (cichem_id) | 
 **projection** | [**OperaCerappComparaEndpointProjection**](.md)| Response projection. Allowed values: detail (default), cipher-compara. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. | [optional] 

### Return type

[**array[OperaCerappComparaEndpointProjectionResponse]**](OperaCerappComparaEndpointProjectionResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | List of OPERA CERAPP/CoMPARA endpoint predictions for the given cichem_id. Empty list when not found. |  -  |
| **400** | Validation error — invalid projection. |  -  |
| **500** | Unexpected server error. |  -  |

