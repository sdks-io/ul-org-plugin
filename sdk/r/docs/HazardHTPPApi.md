# HazardHTPPApi

All URIs are relative to *https://api.chemicalinsights.ul.org*

Method | HTTP request | Description
------------- | ------------- | -------------
[**hazard_batch_search_htpp_category_by_cichem_id**](HazardHTPPApi.md#hazard_batch_search_htpp_category_by_cichem_id) | **POST** /hazard/profiling/htpp/category/search/by-cichem-id | Batch search HTPP category by cichem_id
[**hazard_batch_search_htpp_feature_by_cichem_id**](HazardHTPPApi.md#hazard_batch_search_htpp_feature_by_cichem_id) | **POST** /hazard/profiling/htpp/feature/search/by-cichem-id | Batch search HTPP feature by cichem_id
[**hazard_batch_search_htpp_pod_by_cichem_id**](HazardHTPPApi.md#hazard_batch_search_htpp_pod_by_cichem_id) | **POST** /hazard/profiling/htpp/pod/search/by-cichem-id | Batch search HTPP POD by cichem_id
[**hazard_list_htpp_category**](HazardHTPPApi.md#hazard_list_htpp_category) | **GET** /hazard/profiling/htpp/category | List HTPP category records
[**hazard_list_htpp_feature**](HazardHTPPApi.md#hazard_list_htpp_feature) | **GET** /hazard/profiling/htpp/feature | List HTPP feature records
[**hazard_list_htpp_pod**](HazardHTPPApi.md#hazard_list_htpp_pod) | **GET** /hazard/profiling/htpp/pod | List HTPP POD records
[**hazard_search_htpp_category_by_cichem_id**](HazardHTPPApi.md#hazard_search_htpp_category_by_cichem_id) | **GET** /hazard/profiling/htpp/category/search/by-cichem-id/{cichemId} | Search HTPP category by cichem_id
[**hazard_search_htpp_feature_by_cichem_id**](HazardHTPPApi.md#hazard_search_htpp_feature_by_cichem_id) | **GET** /hazard/profiling/htpp/feature/search/by-cichem-id/{cichemId} | Search HTPP feature by cichem_id
[**hazard_search_htpp_pod_by_cichem_id**](HazardHTPPApi.md#hazard_search_htpp_pod_by_cichem_id) | **GET** /hazard/profiling/htpp/pod/search/by-cichem-id/{cichemId} | Search HTPP POD by cichem_id


# **hazard_batch_search_htpp_category_by_cichem_id**
> array[HtppCategoryResponse] hazard_batch_search_htpp_category_by_cichem_id(htpp_category_batch_request)

Batch search HTPP category by cichem_id

Returns HTPP category records for a batch of Chemical Insights Unique Chemical IDs.

### Example
```R
library(chemicalinsights)

# Batch search HTPP category by cichem_id
#
# prepare function argument(s)
var_htpp_category_batch_request <- HtppCategoryBatchRequest$new(c("cichemIds_example")) # HtppCategoryBatchRequest | Batch lookup request by cichem_id values

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_htpp_api$hazard_batch_search_htpp_category_by_cichem_id(var_htpp_category_batch_request, data_file = "result.txt"),
             api_instance$hazard_htpp_api$hazard_batch_search_htpp_category_by_cichem_id(var_htpp_category_batch_request),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_batch_search_htpp_category_by_cichem_id`:")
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
 **htpp_category_batch_request** | [**HtppCategoryBatchRequest**](HtppCategoryBatchRequest.md)| Batch lookup request by cichem_id values | 

### Return type

[**array[HtppCategoryResponse]**](HtppCategoryResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | List of HTPP category records |  -  |
| **400** | Validation error |  -  |
| **413** | Payload too large |  -  |
| **415** | Request content type is not supported. |  -  |
| **500** | Internal server error |  -  |

# **hazard_batch_search_htpp_feature_by_cichem_id**
> array[HtppFeatureProjectionResponse] hazard_batch_search_htpp_feature_by_cichem_id(htpp_feature_batch_request, projection = var.projection)

Batch search HTPP feature by cichem_id

Returns HTPP feature records for a batch of Chemical Insights Unique Chemical IDs. Supported projections: detail (default), cipher-htpp-feature.

### Example
```R
library(chemicalinsights)

# Batch search HTPP feature by cichem_id
#
# prepare function argument(s)
var_htpp_feature_batch_request <- HtppFeatureBatchRequest$new(c("cichemIds_example")) # HtppFeatureBatchRequest | Batch lookup request by cichem_id values
var_projection <- HtppFeatureProjection$new() # HtppFeatureProjection | Response projection. Allowed values: detail (default) or cipher-htpp-feature. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_htpp_api$hazard_batch_search_htpp_feature_by_cichem_id(var_htpp_feature_batch_request, projection = var_projection, data_file = "result.txt"),
             api_instance$hazard_htpp_api$hazard_batch_search_htpp_feature_by_cichem_id(var_htpp_feature_batch_request, projection = var_projection),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_batch_search_htpp_feature_by_cichem_id`:")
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
 **htpp_feature_batch_request** | [**HtppFeatureBatchRequest**](HtppFeatureBatchRequest.md)| Batch lookup request by cichem_id values | 
 **projection** | [**HtppFeatureProjection**](.md)| Response projection. Allowed values: detail (default) or cipher-htpp-feature. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. | [optional] 

### Return type

[**array[HtppFeatureProjectionResponse]**](HtppFeatureProjectionResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | List of HTPP feature records |  -  |
| **400** | Validation error |  -  |
| **413** | Payload too large |  -  |
| **415** | Request content type is not supported. |  -  |
| **500** | Internal server error |  -  |

# **hazard_batch_search_htpp_pod_by_cichem_id**
> array[HtppPodProjectionResponse] hazard_batch_search_htpp_pod_by_cichem_id(htpp_pod_batch_request, projection = var.projection)

Batch search HTPP POD by cichem_id

Returns HTPP POD records for a batch of Chemical Insights Unique Chemical IDs. Supported projections: detail (default), cipher-pod.

### Example
```R
library(chemicalinsights)

# Batch search HTPP POD by cichem_id
#
# prepare function argument(s)
var_htpp_pod_batch_request <- HtppPodBatchRequest$new(c("cichemIds_example")) # HtppPodBatchRequest | Batch lookup request by cichem_id values
var_projection <- HtppPodProjection$new() # HtppPodProjection | Response projection. Allowed values: detail (default) or cipher-pod. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_htpp_api$hazard_batch_search_htpp_pod_by_cichem_id(var_htpp_pod_batch_request, projection = var_projection, data_file = "result.txt"),
             api_instance$hazard_htpp_api$hazard_batch_search_htpp_pod_by_cichem_id(var_htpp_pod_batch_request, projection = var_projection),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_batch_search_htpp_pod_by_cichem_id`:")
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
 **htpp_pod_batch_request** | [**HtppPodBatchRequest**](HtppPodBatchRequest.md)| Batch lookup request by cichem_id values | 
 **projection** | [**HtppPodProjection**](.md)| Response projection. Allowed values: detail (default) or cipher-pod. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. | [optional] 

### Return type

[**array[HtppPodProjectionResponse]**](HtppPodProjectionResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | List of HTPP POD records |  -  |
| **400** | Validation error |  -  |
| **413** | Payload too large |  -  |
| **415** | Request content type is not supported. |  -  |
| **500** | Internal server error |  -  |

# **hazard_list_htpp_category**
> HtppCategoryListResponse hazard_list_htpp_category(limit = 1000, next_cursor = var.next_cursor)

List HTPP category records

Returns full HTPP category records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

### Example
```R
library(chemicalinsights)

# List HTPP category records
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
             # api_instance$hazard_htpp_api$hazard_list_htpp_category(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$hazard_htpp_api$hazard_list_htpp_category(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_list_htpp_category`:")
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

[**HtppCategoryListResponse**](HtppCategoryListResponse.md)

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

# **hazard_list_htpp_feature**
> HtppFeatureListResponse hazard_list_htpp_feature(limit = 1000, next_cursor = var.next_cursor)

List HTPP feature records

Returns full HTPP feature records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

### Example
```R
library(chemicalinsights)

# List HTPP feature records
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
             # api_instance$hazard_htpp_api$hazard_list_htpp_feature(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$hazard_htpp_api$hazard_list_htpp_feature(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_list_htpp_feature`:")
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

[**HtppFeatureListResponse**](HtppFeatureListResponse.md)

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

# **hazard_list_htpp_pod**
> HtppPodListResponse hazard_list_htpp_pod(limit = 1000, next_cursor = var.next_cursor)

List HTPP POD records

Returns full HTPP POD records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

### Example
```R
library(chemicalinsights)

# List HTPP POD records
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
             # api_instance$hazard_htpp_api$hazard_list_htpp_pod(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$hazard_htpp_api$hazard_list_htpp_pod(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_list_htpp_pod`:")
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

[**HtppPodListResponse**](HtppPodListResponse.md)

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

# **hazard_search_htpp_category_by_cichem_id**
> array[HtppCategoryResponse] hazard_search_htpp_category_by_cichem_id(cichem_id)

Search HTPP category by cichem_id

Returns HTPP category records for one Chemical Insights Unique Chemical ID. Empty matches return empty list.

### Example
```R
library(chemicalinsights)

# Search HTPP category by cichem_id
#
# prepare function argument(s)
var_cichem_id <- "CICHEM010365120" # character | Chemical Insights Unique Chemical ID

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_htpp_api$hazard_search_htpp_category_by_cichem_id(var_cichem_id, data_file = "result.txt"),
             api_instance$hazard_htpp_api$hazard_search_htpp_category_by_cichem_id(var_cichem_id),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_search_htpp_category_by_cichem_id`:")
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

[**array[HtppCategoryResponse]**](HtppCategoryResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | List of HTPP category records |  -  |
| **400** | Validation error |  -  |
| **500** | Internal server error |  -  |

# **hazard_search_htpp_feature_by_cichem_id**
> array[HtppFeatureProjectionResponse] hazard_search_htpp_feature_by_cichem_id(cichem_id, projection = var.projection)

Search HTPP feature by cichem_id

Returns HTPP feature records for one Chemical Insights Unique Chemical ID. Empty matches return empty list.

### Example
```R
library(chemicalinsights)

# Search HTPP feature by cichem_id
#
# prepare function argument(s)
var_cichem_id <- "CICHEM010365120" # character | Chemical Insights Unique Chemical ID
var_projection <- HtppFeatureProjection$new() # HtppFeatureProjection | Response projection: detail (default) or cipher-htpp-feature. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_htpp_api$hazard_search_htpp_feature_by_cichem_id(var_cichem_id, projection = var_projection, data_file = "result.txt"),
             api_instance$hazard_htpp_api$hazard_search_htpp_feature_by_cichem_id(var_cichem_id, projection = var_projection),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_search_htpp_feature_by_cichem_id`:")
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
 **projection** | [**HtppFeatureProjection**](.md)| Response projection: detail (default) or cipher-htpp-feature. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. | [optional] 

### Return type

[**array[HtppFeatureProjectionResponse]**](HtppFeatureProjectionResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | List of HTPP feature records |  -  |
| **400** | Validation error |  -  |
| **500** | Internal server error |  -  |

# **hazard_search_htpp_pod_by_cichem_id**
> array[HtppPodProjectionResponse] hazard_search_htpp_pod_by_cichem_id(cichem_id, projection = var.projection)

Search HTPP POD by cichem_id

Returns HTPP POD records for one Chemical Insights Unique Chemical ID. Empty matches return empty list.

### Example
```R
library(chemicalinsights)

# Search HTPP POD by cichem_id
#
# prepare function argument(s)
var_cichem_id <- "CICHEM010365120" # character | Chemical Insights Unique Chemical ID
var_projection <- HtppPodProjection$new() # HtppPodProjection | Response projection: detail (default) or cipher-pod. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_htpp_api$hazard_search_htpp_pod_by_cichem_id(var_cichem_id, projection = var_projection, data_file = "result.txt"),
             api_instance$hazard_htpp_api$hazard_search_htpp_pod_by_cichem_id(var_cichem_id, projection = var_projection),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_search_htpp_pod_by_cichem_id`:")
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
 **projection** | [**HtppPodProjection**](.md)| Response projection: detail (default) or cipher-pod. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. | [optional] 

### Return type

[**array[HtppPodProjectionResponse]**](HtppPodProjectionResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | List of HTPP POD records |  -  |
| **400** | Validation error |  -  |
| **500** | Internal server error |  -  |

