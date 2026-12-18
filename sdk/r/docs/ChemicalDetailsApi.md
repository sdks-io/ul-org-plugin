# ChemicalDetailsApi

All URIs are relative to *https://api.chemicalinsights.ul.org*

Method | HTTP request | Description
------------- | ------------- | -------------
[**chemical_batch_search_detail_by_cichem_id**](ChemicalDetailsApi.md#chemical_batch_search_detail_by_cichem_id) | **POST** /chemical/details/search/by-cichem-id | Batch search chemical details by cichem ids
[**chemical_list_detail**](ChemicalDetailsApi.md#chemical_list_detail) | **GET** /chemical/details | List chemical details
[**chemical_search_detail_by_cichem_id**](ChemicalDetailsApi.md#chemical_search_detail_by_cichem_id) | **GET** /chemical/details/search/by-cichem-id/{cichemId} | Search chemical details by cichem id


# **chemical_batch_search_detail_by_cichem_id**
> ChemicalDetailLookupResponse chemical_batch_search_detail_by_cichem_id(chemical_detail_by_cichem_id_batch_request)

Batch search chemical details by cichem ids

### Example
```R
library(chemicalinsights)

# Batch search chemical details by cichem ids
#
# prepare function argument(s)
var_chemical_detail_by_cichem_id_batch_request <- ChemicalDetailByCichemIdBatchRequest$new(c("cichemIds_example")) # ChemicalDetailByCichemIdBatchRequest | Batch lookup request by cichem_id

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$chemical_details_api$chemical_batch_search_detail_by_cichem_id(var_chemical_detail_by_cichem_id_batch_request, data_file = "result.txt"),
             api_instance$chemical_details_api$chemical_batch_search_detail_by_cichem_id(var_chemical_detail_by_cichem_id_batch_request),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `chemical_batch_search_detail_by_cichem_id`:")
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
 **chemical_detail_by_cichem_id_batch_request** | [**ChemicalDetailByCichemIdBatchRequest**](ChemicalDetailByCichemIdBatchRequest.md)| Batch lookup request by cichem_id | 

### Return type

[**ChemicalDetailLookupResponse**](ChemicalDetailLookupResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Lookup result wrapper with data, total and suggestions. |  -  |
| **400** | Validation error |  -  |
| **413** | Request body exceeds the maximum allowed size. |  -  |
| **415** | Request content type is not supported. |  -  |
| **500** | Unexpected server error. |  -  |

# **chemical_list_detail**
> ChemicalDetailListResponse chemical_list_detail(limit = 1000, next_cursor = var.next_cursor)

List chemical details

Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

### Example
```R
library(chemicalinsights)

# List chemical details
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
             # api_instance$chemical_details_api$chemical_list_detail(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$chemical_details_api$chemical_list_detail(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `chemical_list_detail`:")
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

[**ChemicalDetailListResponse**](ChemicalDetailListResponse.md)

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

# **chemical_search_detail_by_cichem_id**
> ChemicalDetailLookupResponse chemical_search_detail_by_cichem_id(cichem_id)

Search chemical details by cichem id

### Example
```R
library(chemicalinsights)

# Search chemical details by cichem id
#
# prepare function argument(s)
var_cichem_id <- "CICHEM000201822" # character | Chemical cichem id

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$chemical_details_api$chemical_search_detail_by_cichem_id(var_cichem_id, data_file = "result.txt"),
             api_instance$chemical_details_api$chemical_search_detail_by_cichem_id(var_cichem_id),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `chemical_search_detail_by_cichem_id`:")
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
 **cichem_id** | **character**| Chemical cichem id | 

### Return type

[**ChemicalDetailLookupResponse**](ChemicalDetailLookupResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Lookup result wrapper with data, total and suggestions. |  -  |
| **400** | Validation error |  -  |
| **500** | Unexpected server error. |  -  |

