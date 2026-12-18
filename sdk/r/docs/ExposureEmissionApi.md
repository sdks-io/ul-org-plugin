# ExposureEmissionApi

All URIs are relative to *https://api.chemicalinsights.ul.org*

Method | HTTP request | Description
------------- | ------------- | -------------
[**exposure_batch_search_emission_by_cichem_id**](ExposureEmissionApi.md#exposure_batch_search_emission_by_cichem_id) | **POST** /exposure/emission/search/by-cichem-id | Batch search emissions by chemical IDs
[**exposure_batch_search_predicted_emission_by_cichem_id**](ExposureEmissionApi.md#exposure_batch_search_predicted_emission_by_cichem_id) | **POST** /exposure/emission/predicted/search/by-cichem-id | Batch search predicted emissions by chemical IDs
[**exposure_batch_search_production_use_by_cichem_id**](ExposureEmissionApi.md#exposure_batch_search_production_use_by_cichem_id) | **POST** /exposure/emission/production-use/search/by-cichem-id | Batch search production and use records by chemical IDs
[**exposure_list_emission**](ExposureEmissionApi.md#exposure_list_emission) | **GET** /exposure/emission | List emissions
[**exposure_list_predicted_emission**](ExposureEmissionApi.md#exposure_list_predicted_emission) | **GET** /exposure/emission/predicted | List predicted emissions
[**exposure_list_production_use**](ExposureEmissionApi.md#exposure_list_production_use) | **GET** /exposure/emission/production-use | List production use records
[**exposure_search_emission_by_cichem_id**](ExposureEmissionApi.md#exposure_search_emission_by_cichem_id) | **GET** /exposure/emission/search/by-cichem-id/{cichemId} | Search emissions by chemical ID
[**exposure_search_predicted_emission_by_cichem_id**](ExposureEmissionApi.md#exposure_search_predicted_emission_by_cichem_id) | **GET** /exposure/emission/predicted/search/by-cichem-id/{cichemId} | Search predicted emissions by chemical ID
[**exposure_search_production_use_by_cichem_id**](ExposureEmissionApi.md#exposure_search_production_use_by_cichem_id) | **GET** /exposure/emission/production-use/search/by-cichem-id/{cichemId} | Search production and use records by chemical ID


# **exposure_batch_search_emission_by_cichem_id**
> array[EmissionProjectionResponse] exposure_batch_search_emission_by_cichem_id(emission_cichem_id_batch_request, projection = var.projection)

Batch search emissions by chemical IDs

Returns emission records for multiple chemical IDs. Supports projection selection through the projection query parameter (default detail).

### Example
```R
library(chemicalinsights)

# Batch search emissions by chemical IDs
#
# prepare function argument(s)
var_emission_cichem_id_batch_request <- EmissionCichemIdBatchRequest$new(c("cichemIds_example")) # EmissionCichemIdBatchRequest | Batch request with chemical IDs
var_projection <- EmissionProjection$new() # EmissionProjection | Case-insensitive response projection. Values: detail (default), cipher-emission-summary. The uppercase enum name CIPHER_EMISSION_SUMMARY is also accepted. (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_emission_api$exposure_batch_search_emission_by_cichem_id(var_emission_cichem_id_batch_request, projection = var_projection, data_file = "result.txt"),
             api_instance$exposure_emission_api$exposure_batch_search_emission_by_cichem_id(var_emission_cichem_id_batch_request, projection = var_projection),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_batch_search_emission_by_cichem_id`:")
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
 **emission_cichem_id_batch_request** | [**EmissionCichemIdBatchRequest**](EmissionCichemIdBatchRequest.md)| Batch request with chemical IDs | 
 **projection** | [**EmissionProjection**](.md)| Case-insensitive response projection. Values: detail (default), cipher-emission-summary. The uppercase enum name CIPHER_EMISSION_SUMMARY is also accepted. | [optional] 

### Return type

[**array[EmissionProjectionResponse]**](EmissionProjectionResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Successful response. Returns empty array when no results found. |  -  |
| **400** | Validation error (empty list, batch size exceeded, invalid projection) |  -  |
| **413** | Request body exceeds the maximum allowed size. |  -  |
| **415** | Request content type is not supported. |  -  |
| **500** | Unexpected server error. |  -  |

# **exposure_batch_search_predicted_emission_by_cichem_id**
> array[PredictedEmissionProjectionResponse] exposure_batch_search_predicted_emission_by_cichem_id(emission_cichem_id_batch_request, projection = var.projection)

Batch search predicted emissions by chemical IDs

Returns predicted emission records for multiple chemical IDs. Supports projection selection through the projection query parameter (default detail).

### Example
```R
library(chemicalinsights)

# Batch search predicted emissions by chemical IDs
#
# prepare function argument(s)
var_emission_cichem_id_batch_request <- EmissionCichemIdBatchRequest$new(c("cichemIds_example")) # EmissionCichemIdBatchRequest | Batch request with chemical IDs
var_projection <- EmissionProjection$new() # EmissionProjection | Case-insensitive response projection. Values: detail (default), cipher-emission-summary. The uppercase enum name CIPHER_EMISSION_SUMMARY is also accepted. (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_emission_api$exposure_batch_search_predicted_emission_by_cichem_id(var_emission_cichem_id_batch_request, projection = var_projection, data_file = "result.txt"),
             api_instance$exposure_emission_api$exposure_batch_search_predicted_emission_by_cichem_id(var_emission_cichem_id_batch_request, projection = var_projection),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_batch_search_predicted_emission_by_cichem_id`:")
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
 **emission_cichem_id_batch_request** | [**EmissionCichemIdBatchRequest**](EmissionCichemIdBatchRequest.md)| Batch request with chemical IDs | 
 **projection** | [**EmissionProjection**](.md)| Case-insensitive response projection. Values: detail (default), cipher-emission-summary. The uppercase enum name CIPHER_EMISSION_SUMMARY is also accepted. | [optional] 

### Return type

[**array[PredictedEmissionProjectionResponse]**](PredictedEmissionProjectionResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Successful response. Returns empty array when no results found. |  -  |
| **400** | Validation error (empty list, batch size exceeded, invalid projection) |  -  |
| **413** | Request body exceeds the maximum allowed size. |  -  |
| **415** | Request content type is not supported. |  -  |
| **500** | Unexpected server error. |  -  |

# **exposure_batch_search_production_use_by_cichem_id**
> array[ProductionUseProjectionResponse] exposure_batch_search_production_use_by_cichem_id(emission_cichem_id_batch_request, projection = var.projection)

Batch search production and use records by chemical IDs

Returns production and use volume records for multiple chemical IDs. Supports projection selection through the projection query parameter (default detail).

### Example
```R
library(chemicalinsights)

# Batch search production and use records by chemical IDs
#
# prepare function argument(s)
var_emission_cichem_id_batch_request <- EmissionCichemIdBatchRequest$new(c("cichemIds_example")) # EmissionCichemIdBatchRequest | Batch request with chemical IDs
var_projection <- ProductionUseProjection$new() # ProductionUseProjection | Case-insensitive response projection. Values: detail (default), cipher-emission-summary, cipher-prod-vol. The uppercase enum names CIPHER_EMISSION_SUMMARY and CIPHER_PROD_VOL are also accepted. (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_emission_api$exposure_batch_search_production_use_by_cichem_id(var_emission_cichem_id_batch_request, projection = var_projection, data_file = "result.txt"),
             api_instance$exposure_emission_api$exposure_batch_search_production_use_by_cichem_id(var_emission_cichem_id_batch_request, projection = var_projection),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_batch_search_production_use_by_cichem_id`:")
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
 **emission_cichem_id_batch_request** | [**EmissionCichemIdBatchRequest**](EmissionCichemIdBatchRequest.md)| Batch request with chemical IDs | 
 **projection** | [**ProductionUseProjection**](.md)| Case-insensitive response projection. Values: detail (default), cipher-emission-summary, cipher-prod-vol. The uppercase enum names CIPHER_EMISSION_SUMMARY and CIPHER_PROD_VOL are also accepted. | [optional] 

### Return type

[**array[ProductionUseProjectionResponse]**](ProductionUseProjectionResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Successful response. Returns empty array when no results found. |  -  |
| **400** | Validation error (empty list, batch size exceeded, invalid projection) |  -  |
| **413** | Request body exceeds the maximum allowed size. |  -  |
| **415** | Request content type is not supported. |  -  |
| **500** | Unexpected server error. |  -  |

# **exposure_list_emission**
> EmissionListResponse exposure_list_emission(limit = 1000, next_cursor = var.next_cursor)

List emissions

Returns full emission records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

### Example
```R
library(chemicalinsights)

# List emissions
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
             # api_instance$exposure_emission_api$exposure_list_emission(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$exposure_emission_api$exposure_list_emission(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_list_emission`:")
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

[**EmissionListResponse**](EmissionListResponse.md)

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

# **exposure_list_predicted_emission**
> PredictedEmissionListResponse exposure_list_predicted_emission(limit = 1000, next_cursor = var.next_cursor)

List predicted emissions

Returns full predicted emission records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

### Example
```R
library(chemicalinsights)

# List predicted emissions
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
             # api_instance$exposure_emission_api$exposure_list_predicted_emission(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$exposure_emission_api$exposure_list_predicted_emission(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_list_predicted_emission`:")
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

[**PredictedEmissionListResponse**](PredictedEmissionListResponse.md)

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

# **exposure_list_production_use**
> ProductionUseListResponse exposure_list_production_use(limit = 1000, next_cursor = var.next_cursor)

List production use records

Returns full production use records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

### Example
```R
library(chemicalinsights)

# List production use records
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
             # api_instance$exposure_emission_api$exposure_list_production_use(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$exposure_emission_api$exposure_list_production_use(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_list_production_use`:")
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

[**ProductionUseListResponse**](ProductionUseListResponse.md)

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

# **exposure_search_emission_by_cichem_id**
> array[EmissionProjectionResponse] exposure_search_emission_by_cichem_id(cichem_id, projection = var.projection)

Search emissions by chemical ID

Returns emission records for the given chemical ID. Supports optional projection parameter to control response detail level (default detail).

### Example
```R
library(chemicalinsights)

# Search emissions by chemical ID
#
# prepare function argument(s)
var_cichem_id <- "DTXCID..." # character | Chemical identifier
var_projection <- EmissionProjection$new() # EmissionProjection | Case-insensitive response projection. Values: detail (default), cipher-emission-summary. The uppercase enum name CIPHER_EMISSION_SUMMARY is also accepted. (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_emission_api$exposure_search_emission_by_cichem_id(var_cichem_id, projection = var_projection, data_file = "result.txt"),
             api_instance$exposure_emission_api$exposure_search_emission_by_cichem_id(var_cichem_id, projection = var_projection),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_search_emission_by_cichem_id`:")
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
 **cichem_id** | **character**| Chemical identifier | 
 **projection** | [**EmissionProjection**](.md)| Case-insensitive response projection. Values: detail (default), cipher-emission-summary. The uppercase enum name CIPHER_EMISSION_SUMMARY is also accepted. | [optional] 

### Return type

[**array[EmissionProjectionResponse]**](EmissionProjectionResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Successful response. Returns empty array when no results found. |  -  |
| **400** | Invalid projection value |  -  |
| **500** | Unexpected server error. |  -  |

# **exposure_search_predicted_emission_by_cichem_id**
> array[EmissionProjectionResponse] exposure_search_predicted_emission_by_cichem_id(cichem_id, projection = var.projection)

Search predicted emissions by chemical ID

Returns predicted emission records for the given chemical ID. Supports optional projection parameter to control response detail level.

### Example
```R
library(chemicalinsights)

# Search predicted emissions by chemical ID
#
# prepare function argument(s)
var_cichem_id <- "DTXCID..." # character | Chemical identifier
var_projection <- EmissionProjection$new() # EmissionProjection | Case-insensitive response projection. Values: detail (default), cipher-emission-summary. The uppercase enum name CIPHER_EMISSION_SUMMARY is also accepted. (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_emission_api$exposure_search_predicted_emission_by_cichem_id(var_cichem_id, projection = var_projection, data_file = "result.txt"),
             api_instance$exposure_emission_api$exposure_search_predicted_emission_by_cichem_id(var_cichem_id, projection = var_projection),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_search_predicted_emission_by_cichem_id`:")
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
 **cichem_id** | **character**| Chemical identifier | 
 **projection** | [**EmissionProjection**](.md)| Case-insensitive response projection. Values: detail (default), cipher-emission-summary. The uppercase enum name CIPHER_EMISSION_SUMMARY is also accepted. | [optional] 

### Return type

[**array[EmissionProjectionResponse]**](EmissionProjectionResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Successful response. Returns empty array when no results found. |  -  |
| **400** | Invalid projection value |  -  |
| **500** | Unexpected server error. |  -  |

# **exposure_search_production_use_by_cichem_id**
> array[ProductionUseProjectionResponse] exposure_search_production_use_by_cichem_id(cichem_id, projection = var.projection)

Search production and use records by chemical ID

Returns production and use volume records for the given chemical ID. Supports optional projection parameter to control response detail level.

### Example
```R
library(chemicalinsights)

# Search production and use records by chemical ID
#
# prepare function argument(s)
var_cichem_id <- "DTXCID..." # character | Chemical identifier
var_projection <- ProductionUseProjection$new() # ProductionUseProjection | Case-insensitive response projection. Values: detail (default), cipher-emission-summary, cipher-prod-vol. The uppercase enum names CIPHER_EMISSION_SUMMARY and CIPHER_PROD_VOL are also accepted. (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_emission_api$exposure_search_production_use_by_cichem_id(var_cichem_id, projection = var_projection, data_file = "result.txt"),
             api_instance$exposure_emission_api$exposure_search_production_use_by_cichem_id(var_cichem_id, projection = var_projection),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_search_production_use_by_cichem_id`:")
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
 **cichem_id** | **character**| Chemical identifier | 
 **projection** | [**ProductionUseProjection**](.md)| Case-insensitive response projection. Values: detail (default), cipher-emission-summary, cipher-prod-vol. The uppercase enum names CIPHER_EMISSION_SUMMARY and CIPHER_PROD_VOL are also accepted. | [optional] 

### Return type

[**array[ProductionUseProjectionResponse]**](ProductionUseProjectionResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Successful response. Returns empty array when no results found. |  -  |
| **400** | Invalid projection value |  -  |
| **500** | Unexpected server error. |  -  |

