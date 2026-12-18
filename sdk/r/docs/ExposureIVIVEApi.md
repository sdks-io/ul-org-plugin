# ExposureIVIVEApi

All URIs are relative to *https://api.chemicalinsights.ul.org*

Method | HTTP request | Description
------------- | ------------- | -------------
[**exposure_batch_search_ivive_by_cichem_id**](ExposureIVIVEApi.md#exposure_batch_search_ivive_by_cichem_id) | **POST** /exposure/ivive/search/by-cichem-id | Batch search IVIVE data by CiChem ID
[**exposure_batch_search_ivive_chemical_by_cichem_id**](ExposureIVIVEApi.md#exposure_batch_search_ivive_chemical_by_cichem_id) | **POST** /exposure/ivive/chemicals/search/by-cichem-id | Batch search IVIVE chemicals by cichem_id values
[**exposure_list_ivive**](ExposureIVIVEApi.md#exposure_list_ivive) | **GET** /exposure/ivive | List IVIVE records
[**exposure_list_ivive_chemical**](ExposureIVIVEApi.md#exposure_list_ivive_chemical) | **GET** /exposure/ivive/chemicals | List IVIVE chemical property records
[**exposure_search_ivive_by_cichem_id**](ExposureIVIVEApi.md#exposure_search_ivive_by_cichem_id) | **GET** /exposure/ivive/search/by-cichem-id/{cichemId} | Search IVIVE data by CiChem ID
[**exposure_search_ivive_chemical_by_cichem_id**](ExposureIVIVEApi.md#exposure_search_ivive_chemical_by_cichem_id) | **GET** /exposure/ivive/chemicals/search/by-cichem-id/{cichemId} | Search IVIVE chemicals by cichem_id


# **exposure_batch_search_ivive_by_cichem_id**
> array[IviveFullResponse] exposure_batch_search_ivive_by_cichem_id(ivive_batch_request)

Batch search IVIVE data by CiChem ID

Returns IVIVE factors predicted with HTTK for multiple Chemical Insights identifiers. These factors convert in vitro bioactive concentrations into administered equivalent doses.

### Example
```R
library(chemicalinsights)

# Batch search IVIVE data by CiChem ID
#
# prepare function argument(s)
var_ivive_batch_request <- IviveBatchRequest$new(c("cichemIds_example")) # IviveBatchRequest | Batch search request with CiChem IDs

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_ivive_api$exposure_batch_search_ivive_by_cichem_id(var_ivive_batch_request, data_file = "result.txt"),
             api_instance$exposure_ivive_api$exposure_batch_search_ivive_by_cichem_id(var_ivive_batch_request),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_batch_search_ivive_by_cichem_id`:")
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
 **ivive_batch_request** | [**IviveBatchRequest**](IviveBatchRequest.md)| Batch search request with CiChem IDs | 

### Return type

[**array[IviveFullResponse]**](IviveFullResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | IVIVE records found (may be empty array) |  -  |
| **400** | Validation error (empty list or exceeds batch size) |  -  |
| **413** | Request body exceeds the maximum allowed size. |  -  |
| **415** | Request content type is not supported. |  -  |
| **500** | Internal server error |  -  |

# **exposure_batch_search_ivive_chemical_by_cichem_id**
> array[IviveChemicalProjectionResponse] exposure_batch_search_ivive_chemical_by_cichem_id(ivive_chemical_batch_request, projection = var.projection)

Batch search IVIVE chemicals by cichem_id values

Returns physico-chemical property records matching the provided Chemical Insights identifiers. Supports detail (default) and cipher-ivive-chemicals projections, selected by the projection query parameter. The cipher-ivive-chemicals projection uses property-specific ordering. This dataset is intended to be replaced with the ROCprop API.

### Example
```R
library(chemicalinsights)

# Batch search IVIVE chemicals by cichem_id values
#
# prepare function argument(s)
var_ivive_chemical_batch_request <- IviveChemicalBatchRequest$new(c("cichemIds_example")) # IviveChemicalBatchRequest | Batch search request with cichem_id values. The cipher-ivive-chemicals projection uses property-specific ordering.
var_projection <- IviveChemicalProjection$new() # IviveChemicalProjection | Response projection. Allowed values: detail (all columns), cipher-ivive-chemicals (with display-formatted values). Case-insensitive. Default: detail. (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_ivive_api$exposure_batch_search_ivive_chemical_by_cichem_id(var_ivive_chemical_batch_request, projection = var_projection, data_file = "result.txt"),
             api_instance$exposure_ivive_api$exposure_batch_search_ivive_chemical_by_cichem_id(var_ivive_chemical_batch_request, projection = var_projection),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_batch_search_ivive_chemical_by_cichem_id`:")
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
 **ivive_chemical_batch_request** | [**IviveChemicalBatchRequest**](IviveChemicalBatchRequest.md)| Batch search request with cichem_id values. The cipher-ivive-chemicals projection uses property-specific ordering. | 
 **projection** | [**IviveChemicalProjection**](.md)| Response projection. Allowed values: detail (all columns), cipher-ivive-chemicals (with display-formatted values). Case-insensitive. Default: detail. | [optional] 

### Return type

[**array[IviveChemicalProjectionResponse]**](IviveChemicalProjectionResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | IVIVE chemical records found (or empty array if none match) |  -  |
| **400** | Validation error (batch size, invalid projection) |  -  |
| **413** | Request body exceeds the maximum allowed size. |  -  |
| **415** | Request content type is not supported. |  -  |
| **500** | Unexpected server error. |  -  |

# **exposure_list_ivive**
> IviveListResponse exposure_list_ivive(limit = 1000, next_cursor = var.next_cursor)

List IVIVE records

Returns full IVIVE records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

### Example
```R
library(chemicalinsights)

# List IVIVE records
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
             # api_instance$exposure_ivive_api$exposure_list_ivive(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$exposure_ivive_api$exposure_list_ivive(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_list_ivive`:")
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

[**IviveListResponse**](IviveListResponse.md)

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

# **exposure_list_ivive_chemical**
> IviveChemicalListResponse exposure_list_ivive_chemical(limit = 1000, next_cursor = var.next_cursor)

List IVIVE chemical property records

Returns full IVIVE chemical property records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

### Example
```R
library(chemicalinsights)

# List IVIVE chemical property records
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
             # api_instance$exposure_ivive_api$exposure_list_ivive_chemical(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$exposure_ivive_api$exposure_list_ivive_chemical(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_list_ivive_chemical`:")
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

[**IviveChemicalListResponse**](IviveChemicalListResponse.md)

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

# **exposure_search_ivive_by_cichem_id**
> array[IviveFullResponse] exposure_search_ivive_by_cichem_id(cichem_id)

Search IVIVE data by CiChem ID

Returns IVIVE factors predicted with HTTK for a specific Chemical Insights identifier. These factors convert in vitro bioactive concentrations into administered equivalent doses. 

### Example
```R
library(chemicalinsights)

# Search IVIVE data by CiChem ID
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
             # api_instance$exposure_ivive_api$exposure_search_ivive_by_cichem_id(var_cichem_id, data_file = "result.txt"),
             api_instance$exposure_ivive_api$exposure_search_ivive_by_cichem_id(var_cichem_id),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_search_ivive_by_cichem_id`:")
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

[**array[IviveFullResponse]**](IviveFullResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | IVIVE records found (may be empty array) |  -  |
| **400** | Invalid request parameters |  -  |
| **500** | Internal server error |  -  |

# **exposure_search_ivive_chemical_by_cichem_id**
> array[IviveChemicalProjectionResponse] exposure_search_ivive_chemical_by_cichem_id(cichem_id, projection = var.projection)

Search IVIVE chemicals by cichem_id

Returns physico-chemical property records matching the specified Chemical Insights identifier. Supports detail (default) and cipher-ivive-chemicals projections. This dataset is intended to be replaced with the ROCprop API.

### Example
```R
library(chemicalinsights)

# Search IVIVE chemicals by cichem_id
#
# prepare function argument(s)
var_cichem_id <- "CICHEM000255695" # character | Internal chemical identifier used by Chemical Insights.
var_projection <- IviveChemicalProjection$new() # IviveChemicalProjection | Response projection. Allowed values: detail (all columns), cipher-ivive-chemicals (with display-formatted values). Case-insensitive. Default: detail. (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_ivive_api$exposure_search_ivive_chemical_by_cichem_id(var_cichem_id, projection = var_projection, data_file = "result.txt"),
             api_instance$exposure_ivive_api$exposure_search_ivive_chemical_by_cichem_id(var_cichem_id, projection = var_projection),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_search_ivive_chemical_by_cichem_id`:")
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
 **projection** | [**IviveChemicalProjection**](.md)| Response projection. Allowed values: detail (all columns), cipher-ivive-chemicals (with display-formatted values). Case-insensitive. Default: detail. | [optional] 

### Return type

[**array[IviveChemicalProjectionResponse]**](IviveChemicalProjectionResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | IVIVE chemical records found (or empty array if none match) |  -  |
| **400** | Invalid projection value |  -  |
| **500** | Unexpected server error. |  -  |

