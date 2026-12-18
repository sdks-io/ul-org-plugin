# ExposureProductsApi

All URIs are relative to *https://api.chemicalinsights.ul.org*

Method | HTTP request | Description
------------- | ------------- | -------------
[**exposure_batch_search_product_category_by_cichem_id**](ExposureProductsApi.md#exposure_batch_search_product_category_by_cichem_id) | **POST** /exposure/use/product/category/search/by-cichem-id | Batch search product categories by cichem_id
[**exposure_batch_search_product_composition_by_cichem_id**](ExposureProductsApi.md#exposure_batch_search_product_composition_by_cichem_id) | **POST** /exposure/use/product/composition/search/by-cichem-id | Batch search product compositions by cichem_id
[**exposure_list_product_category**](ExposureProductsApi.md#exposure_list_product_category) | **GET** /exposure/use/product/category | List product category records
[**exposure_list_product_composition**](ExposureProductsApi.md#exposure_list_product_composition) | **GET** /exposure/use/product/composition | List product composition records
[**exposure_search_product_category_by_cichem_id**](ExposureProductsApi.md#exposure_search_product_category_by_cichem_id) | **GET** /exposure/use/product/category/search/by-cichem-id/{cichemId} | Search product categories by CIChem ID
[**exposure_search_product_composition_by_cichem_id**](ExposureProductsApi.md#exposure_search_product_composition_by_cichem_id) | **GET** /exposure/use/product/composition/search/by-cichem-id/{cichemId} | Search product compositions by CIChem ID


# **exposure_batch_search_product_category_by_cichem_id**
> ProductCategoryFullSearchResponse exposure_batch_search_product_category_by_cichem_id(product_category_batch_request)

Batch search product categories by cichem_id

Returns product category records for a batch of Chemical Insights Chemical Identifiers.

### Example
```R
library(chemicalinsights)

# Batch search product categories by cichem_id
#
# prepare function argument(s)
var_product_category_batch_request <- ProductCategoryBatchRequest$new(c("cichemIds_example")) # ProductCategoryBatchRequest | Batch lookup request by cichem_id values

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_products_api$exposure_batch_search_product_category_by_cichem_id(var_product_category_batch_request, data_file = "result.txt"),
             api_instance$exposure_products_api$exposure_batch_search_product_category_by_cichem_id(var_product_category_batch_request),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_batch_search_product_category_by_cichem_id`:")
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
 **product_category_batch_request** | [**ProductCategoryBatchRequest**](ProductCategoryBatchRequest.md)| Batch lookup request by cichem_id values | 

### Return type

[**ProductCategoryFullSearchResponse**](ProductCategoryFullSearchResponse.md)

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

# **exposure_batch_search_product_composition_by_cichem_id**
> ProductCompositionFullSearchResponse exposure_batch_search_product_composition_by_cichem_id(product_composition_batch_request)

Batch search product compositions by cichem_id

Returns product composition records for a batch of Chemical Insights Chemical Identifiers.

### Example
```R
library(chemicalinsights)

# Batch search product compositions by cichem_id
#
# prepare function argument(s)
var_product_composition_batch_request <- ProductCompositionBatchRequest$new(c("cichemIds_example")) # ProductCompositionBatchRequest | Batch lookup request by cichem_id values

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_products_api$exposure_batch_search_product_composition_by_cichem_id(var_product_composition_batch_request, data_file = "result.txt"),
             api_instance$exposure_products_api$exposure_batch_search_product_composition_by_cichem_id(var_product_composition_batch_request),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_batch_search_product_composition_by_cichem_id`:")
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
 **product_composition_batch_request** | [**ProductCompositionBatchRequest**](ProductCompositionBatchRequest.md)| Batch lookup request by cichem_id values | 

### Return type

[**ProductCompositionFullSearchResponse**](ProductCompositionFullSearchResponse.md)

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

# **exposure_list_product_category**
> ProductCategoryListResponse exposure_list_product_category(limit = 1000, next_cursor = var.next_cursor)

List product category records

Returns full product category records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

### Example
```R
library(chemicalinsights)

# List product category records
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
             # api_instance$exposure_products_api$exposure_list_product_category(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$exposure_products_api$exposure_list_product_category(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_list_product_category`:")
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

[**ProductCategoryListResponse**](ProductCategoryListResponse.md)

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

# **exposure_list_product_composition**
> ProductCompositionListResponse exposure_list_product_composition(limit = 1000, next_cursor = var.next_cursor)

List product composition records

Returns full product composition records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

### Example
```R
library(chemicalinsights)

# List product composition records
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
             # api_instance$exposure_products_api$exposure_list_product_composition(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$exposure_products_api$exposure_list_product_composition(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_list_product_composition`:")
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

[**ProductCompositionListResponse**](ProductCompositionListResponse.md)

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

# **exposure_search_product_category_by_cichem_id**
> ProductCategoryResponse exposure_search_product_category_by_cichem_id(cichem_id)

Search product categories by CIChem ID

Returns product categories for a given Chemical Insights Registry of Chemicals Identifier.

### Example
```R
library(chemicalinsights)

# Search product categories by CIChem ID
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
             # api_instance$exposure_products_api$exposure_search_product_category_by_cichem_id(var_cichem_id, data_file = "result.txt"),
             api_instance$exposure_products_api$exposure_search_product_category_by_cichem_id(var_cichem_id),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_search_product_category_by_cichem_id`:")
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

[**ProductCategoryResponse**](ProductCategoryResponse.md)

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

# **exposure_search_product_composition_by_cichem_id**
> ProductCompositionResponse exposure_search_product_composition_by_cichem_id(cichem_id)

Search product compositions by CIChem ID

Returns product compositions for a given Chemical Insights Registry of Chemicals Identifier.

### Example
```R
library(chemicalinsights)

# Search product compositions by CIChem ID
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
             # api_instance$exposure_products_api$exposure_search_product_composition_by_cichem_id(var_cichem_id, data_file = "result.txt"),
             api_instance$exposure_products_api$exposure_search_product_composition_by_cichem_id(var_cichem_id),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_search_product_composition_by_cichem_id`:")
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

[**ProductCompositionResponse**](ProductCompositionResponse.md)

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

