# HazardToxCastApi

All URIs are relative to *https://api.chemicalinsights.ul.org*

Method | HTTP request | Description
------------- | ------------- | -------------
[**hazard_batch_search_toxcast_ar_pathway_model_by_cichem_id**](HazardToxCastApi.md#hazard_batch_search_toxcast_ar_pathway_model_by_cichem_id) | **POST** /hazard/models/toxcast/ar/search/by-cichem-id | Batch search ToxCast AR pathway models by CIChem IDs
[**hazard_batch_search_toxcast_er_pathway_model_by_cichem_id**](HazardToxCastApi.md#hazard_batch_search_toxcast_er_pathway_model_by_cichem_id) | **POST** /hazard/models/toxcast/er/search/by-cichem-id | Batch search ToxCast ER pathway models by CIChem IDs
[**hazard_list_toxcast_ar_pathway_model**](HazardToxCastApi.md#hazard_list_toxcast_ar_pathway_model) | **GET** /hazard/models/toxcast/ar | List ToxcastArPathwayModel records
[**hazard_list_toxcast_er_pathway_model**](HazardToxCastApi.md#hazard_list_toxcast_er_pathway_model) | **GET** /hazard/models/toxcast/er | List ToxcastErPathwayModel records
[**hazard_search_toxcast_ar_pathway_model_by_cichem_id**](HazardToxCastApi.md#hazard_search_toxcast_ar_pathway_model_by_cichem_id) | **GET** /hazard/models/toxcast/ar/search/by-cichem-id/{cichemId} | Find ToxCast AR pathway models by CIChem ID
[**hazard_search_toxcast_er_pathway_model_by_cichem_id**](HazardToxCastApi.md#hazard_search_toxcast_er_pathway_model_by_cichem_id) | **GET** /hazard/models/toxcast/er/search/by-cichem-id/{cichemId} | Find ToxCast ER pathway models by CIChem ID


# **hazard_batch_search_toxcast_ar_pathway_model_by_cichem_id**
> array[ToxcastArPathwayModelProjectionResponse] hazard_batch_search_toxcast_ar_pathway_model_by_cichem_id(toxcast_ar_pathway_model_batch_request, projection = var.projection)

Batch search ToxCast AR pathway models by CIChem IDs

Returns ToxCast androgen receptor pathway model predictions for multiple CIChem identifiers. Supports optional 'projection' query parameter. Allowed projection values: detail (default), cipher-toxcast-ar. Maximum batch size is 1000. 

### Example
```R
library(chemicalinsights)

# Batch search ToxCast AR pathway models by CIChem IDs
#
# prepare function argument(s)
var_toxcast_ar_pathway_model_batch_request <- ToxcastArPathwayModelBatchRequest$new(c("cichemIds_example")) # ToxcastArPathwayModelBatchRequest | Batch request containing CIChem IDs
var_projection <- ToxcastArPathwayModelProjection$new() # ToxcastArPathwayModelProjection | Response projection. Allowed values: detail (default), cipher-toxcast-ar. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_tox_cast_api$hazard_batch_search_toxcast_ar_pathway_model_by_cichem_id(var_toxcast_ar_pathway_model_batch_request, projection = var_projection, data_file = "result.txt"),
             api_instance$hazard_tox_cast_api$hazard_batch_search_toxcast_ar_pathway_model_by_cichem_id(var_toxcast_ar_pathway_model_batch_request, projection = var_projection),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_batch_search_toxcast_ar_pathway_model_by_cichem_id`:")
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
 **toxcast_ar_pathway_model_batch_request** | [**ToxcastArPathwayModelBatchRequest**](ToxcastArPathwayModelBatchRequest.md)| Batch request containing CIChem IDs | 
 **projection** | [**ToxcastArPathwayModelProjection**](.md)| Response projection. Allowed values: detail (default), cipher-toxcast-ar. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. | [optional] 

### Return type

[**array[ToxcastArPathwayModelProjectionResponse]**](ToxcastArPathwayModelProjectionResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Successful retrieval |  -  |
| **400** | Invalid request, batch size exceeded, or invalid projection |  -  |
| **413** | Payload too large |  -  |
| **415** | Request content type is not supported. |  -  |
| **500** | Internal server error |  -  |

# **hazard_batch_search_toxcast_er_pathway_model_by_cichem_id**
> array[ToxcastErPathwayModelProjectionResponse] hazard_batch_search_toxcast_er_pathway_model_by_cichem_id(toxcast_er_pathway_model_batch_request, projection = var.projection)

Batch search ToxCast ER pathway models by CIChem IDs

Returns ToxCast estrogen receptor pathway model predictions for multiple CIChem identifiers. Supports optional 'projection' query parameter. Allowed projection values: detail (default), cipher-toxcast-er. Maximum batch size is 1000.

### Example
```R
library(chemicalinsights)

# Batch search ToxCast ER pathway models by CIChem IDs
#
# prepare function argument(s)
var_toxcast_er_pathway_model_batch_request <- ToxcastErPathwayModelBatchRequest$new(c("cichemIds_example")) # ToxcastErPathwayModelBatchRequest | Batch request containing CIChem IDs
var_projection <- ToxcastErPathwayModelProjection$new() # ToxcastErPathwayModelProjection | Response projection. Allowed values: detail (default), cipher-toxcast-er. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_tox_cast_api$hazard_batch_search_toxcast_er_pathway_model_by_cichem_id(var_toxcast_er_pathway_model_batch_request, projection = var_projection, data_file = "result.txt"),
             api_instance$hazard_tox_cast_api$hazard_batch_search_toxcast_er_pathway_model_by_cichem_id(var_toxcast_er_pathway_model_batch_request, projection = var_projection),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_batch_search_toxcast_er_pathway_model_by_cichem_id`:")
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
 **toxcast_er_pathway_model_batch_request** | [**ToxcastErPathwayModelBatchRequest**](ToxcastErPathwayModelBatchRequest.md)| Batch request containing CIChem IDs | 
 **projection** | [**ToxcastErPathwayModelProjection**](.md)| Response projection. Allowed values: detail (default), cipher-toxcast-er. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. | [optional] 

### Return type

[**array[ToxcastErPathwayModelProjectionResponse]**](ToxcastErPathwayModelProjectionResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Successful retrieval |  -  |
| **400** | Invalid request, batch size exceeded, or invalid projection |  -  |
| **413** | Payload too large |  -  |
| **415** | Request content type is not supported. |  -  |
| **500** | Internal server error |  -  |

# **hazard_list_toxcast_ar_pathway_model**
> ToxcastArPathwayModelListResponse hazard_list_toxcast_ar_pathway_model(limit = 1000, next_cursor = var.next_cursor)

List ToxcastArPathwayModel records

Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

### Example
```R
library(chemicalinsights)

# List ToxcastArPathwayModel records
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
             # api_instance$hazard_tox_cast_api$hazard_list_toxcast_ar_pathway_model(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$hazard_tox_cast_api$hazard_list_toxcast_ar_pathway_model(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_list_toxcast_ar_pathway_model`:")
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

[**ToxcastArPathwayModelListResponse**](ToxcastArPathwayModelListResponse.md)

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

# **hazard_list_toxcast_er_pathway_model**
> ToxcastErPathwayModelListResponse hazard_list_toxcast_er_pathway_model(limit = 1000, next_cursor = var.next_cursor)

List ToxcastErPathwayModel records

Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

### Example
```R
library(chemicalinsights)

# List ToxcastErPathwayModel records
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
             # api_instance$hazard_tox_cast_api$hazard_list_toxcast_er_pathway_model(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$hazard_tox_cast_api$hazard_list_toxcast_er_pathway_model(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_list_toxcast_er_pathway_model`:")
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

[**ToxcastErPathwayModelListResponse**](ToxcastErPathwayModelListResponse.md)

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

# **hazard_search_toxcast_ar_pathway_model_by_cichem_id**
> array[ToxcastArPathwayModelProjectionResponse] hazard_search_toxcast_ar_pathway_model_by_cichem_id(cichem_id, projection = var.projection)

Find ToxCast AR pathway models by CIChem ID

Returns all ToxCast androgen receptor pathway model predictions for the specified CIChem identifier. Supports optional 'projection' query parameter to control response shape: - detail (default): all fields including confidence intervals, cytotoxicity, and pseudo AC metrics - cipher-toxcast-ar: flattened agonist and antagonist model results Returns an empty list if no results are found. 

### Example
```R
library(chemicalinsights)

# Find ToxCast AR pathway models by CIChem ID
#
# prepare function argument(s)
var_cichem_id <- "CICHEM_12345" # character | CIChem chemical identifier
var_projection <- ToxcastArPathwayModelProjection$new() # ToxcastArPathwayModelProjection | Response projection. Allowed values: detail (default), cipher-toxcast-ar. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_tox_cast_api$hazard_search_toxcast_ar_pathway_model_by_cichem_id(var_cichem_id, projection = var_projection, data_file = "result.txt"),
             api_instance$hazard_tox_cast_api$hazard_search_toxcast_ar_pathway_model_by_cichem_id(var_cichem_id, projection = var_projection),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_search_toxcast_ar_pathway_model_by_cichem_id`:")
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
 **cichem_id** | **character**| CIChem chemical identifier | 
 **projection** | [**ToxcastArPathwayModelProjection**](.md)| Response projection. Allowed values: detail (default), cipher-toxcast-ar. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. | [optional] 

### Return type

[**array[ToxcastArPathwayModelProjectionResponse]**](ToxcastArPathwayModelProjectionResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Successful retrieval |  -  |
| **400** | Invalid request or invalid projection |  -  |
| **500** | Internal server error |  -  |

# **hazard_search_toxcast_er_pathway_model_by_cichem_id**
> array[ToxcastErPathwayModelProjectionResponse] hazard_search_toxcast_er_pathway_model_by_cichem_id(cichem_id, projection = var.projection)

Find ToxCast ER pathway models by CIChem ID

Returns all ToxCast estrogen receptor pathway model predictions for the specified CIChem identifier. Supports optional 'projection' query parameter to control response shape: - detail (default): all fields including threshold values and references - cipher-toxcast-er: fields for the Navigator UI Returns an empty list if no results are found. 

### Example
```R
library(chemicalinsights)

# Find ToxCast ER pathway models by CIChem ID
#
# prepare function argument(s)
var_cichem_id <- "CICHEM_12345" # character | CIChem chemical identifier
var_projection <- ToxcastErPathwayModelProjection$new() # ToxcastErPathwayModelProjection | Response projection. Allowed values: detail (default), cipher-toxcast-er. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_tox_cast_api$hazard_search_toxcast_er_pathway_model_by_cichem_id(var_cichem_id, projection = var_projection, data_file = "result.txt"),
             api_instance$hazard_tox_cast_api$hazard_search_toxcast_er_pathway_model_by_cichem_id(var_cichem_id, projection = var_projection),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_search_toxcast_er_pathway_model_by_cichem_id`:")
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
 **cichem_id** | **character**| CIChem chemical identifier | 
 **projection** | [**ToxcastErPathwayModelProjection**](.md)| Response projection. Allowed values: detail (default), cipher-toxcast-er. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. | [optional] 

### Return type

[**array[ToxcastErPathwayModelProjectionResponse]**](ToxcastErPathwayModelProjectionResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Successful retrieval |  -  |
| **400** | Invalid request or invalid projection |  -  |
| **500** | Internal server error |  -  |

