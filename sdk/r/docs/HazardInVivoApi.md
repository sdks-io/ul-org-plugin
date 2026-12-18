# HazardInVivoApi

All URIs are relative to *https://api.chemicalinsights.ul.org*

Method | HTTP request | Description
------------- | ------------- | -------------
[**hazard_batch_search_in_vivo_summary_by_cichem_id**](HazardInVivoApi.md#hazard_batch_search_in_vivo_summary_by_cichem_id) | **POST** /hazard/in-vivo/summaries/search/by-cichem-id | Batch search in vivo summary by cichem_id
[**hazard_list_in_vivo_summary**](HazardInVivoApi.md#hazard_list_in_vivo_summary) | **GET** /hazard/in-vivo/summaries | List in vivo summary records
[**hazard_search_in_vivo_summary_by_cichem_id**](HazardInVivoApi.md#hazard_search_in_vivo_summary_by_cichem_id) | **GET** /hazard/in-vivo/summaries/search/by-cichem-id/{cichemId} | Search in vivo summary by cichem_id


# **hazard_batch_search_in_vivo_summary_by_cichem_id**
> InVivoSummaryLookupProjectionResponse hazard_batch_search_in_vivo_summary_by_cichem_id(in_vivo_summary_batch_by_cichem_id_request, projection = var.projection)

Batch search in vivo summary by cichem_id

Returns all matching in vivo records for a batch of Chemical Insights Unique Chemical IDs using the selected projection, without pagination or sorting.

### Example
```R
library(chemicalinsights)

# Batch search in vivo summary by cichem_id
#
# prepare function argument(s)
var_in_vivo_summary_batch_by_cichem_id_request <- InVivoSummaryBatchByCichemIdRequest$new(c("cichemIds_example")) # InVivoSummaryBatchByCichemIdRequest | Batch lookup request by cichem_id values
var_projection <- InVivoSummaryProjection$new() # InVivoSummaryProjection | Response projection. Allowed values: detail (default), cipher-exec-summary, in-vivo-human, in-vivo-dose-response, in-vivo-endocrine-screening, in-vivo-mortality-response. The uppercase enum names CIPHER_EXEC_SUMMARY, IN_VIVO_HUMAN, IN_VIVO_DOSE_RESPONSE, IN_VIVO_ENDOCRINE_SCREENING, and IN_VIVO_MORTALITY_RESPONSE are also accepted for this query parameter, including surrounding whitespace. (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_in_vivo_api$hazard_batch_search_in_vivo_summary_by_cichem_id(var_in_vivo_summary_batch_by_cichem_id_request, projection = var_projection, data_file = "result.txt"),
             api_instance$hazard_in_vivo_api$hazard_batch_search_in_vivo_summary_by_cichem_id(var_in_vivo_summary_batch_by_cichem_id_request, projection = var_projection),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_batch_search_in_vivo_summary_by_cichem_id`:")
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
 **in_vivo_summary_batch_by_cichem_id_request** | [**InVivoSummaryBatchByCichemIdRequest**](InVivoSummaryBatchByCichemIdRequest.md)| Batch lookup request by cichem_id values | 
 **projection** | [**InVivoSummaryProjection**](.md)| Response projection. Allowed values: detail (default), cipher-exec-summary, in-vivo-human, in-vivo-dose-response, in-vivo-endocrine-screening, in-vivo-mortality-response. The uppercase enum names CIPHER_EXEC_SUMMARY, IN_VIVO_HUMAN, IN_VIVO_DOSE_RESPONSE, IN_VIVO_ENDOCRINE_SCREENING, and IN_VIVO_MORTALITY_RESPONSE are also accepted for this query parameter, including surrounding whitespace. | [optional] 

### Return type

[**InVivoSummaryLookupProjectionResponse**](InVivoSummaryLookupProjectionResponse.md)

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

# **hazard_list_in_vivo_summary**
> InVivoSummaryListResponse hazard_list_in_vivo_summary(limit = 1000, next_cursor = var.next_cursor)

List in vivo summary records

Returns full in vivo summary records ordered by cichem_id and id using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

### Example
```R
library(chemicalinsights)

# List in vivo summary records
#
# prepare function argument(s)
var_limit <- 1000 # integer | Maximum records per page (1-10000; default 1000) (Optional)
var_next_cursor <- "next_cursor_example" # character | Opaque cursor returned by the preceding page (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_in_vivo_api$hazard_list_in_vivo_summary(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$hazard_in_vivo_api$hazard_list_in_vivo_summary(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_list_in_vivo_summary`:")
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
 **limit** | **integer**| Maximum records per page (1-10000; default 1000) | [optional] [default to 1000]
 **next_cursor** | **character**| Opaque cursor returned by the preceding page | [optional] 

### Return type

[**InVivoSummaryListResponse**](InVivoSummaryListResponse.md)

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

# **hazard_search_in_vivo_summary_by_cichem_id**
> InVivoSummaryLookupProjectionResponse hazard_search_in_vivo_summary_by_cichem_id(cichem_id, projection = var.projection)

Search in vivo summary by cichem_id

Returns all matching records for one Chemical Insights Unique Chemical ID using the selected projection, without pagination or sorting. The cipher-exec-summary projection returns its existing aggregated hierarchy.

### Example
```R
library(chemicalinsights)

# Search in vivo summary by cichem_id
#
# prepare function argument(s)
var_cichem_id <- "CICHEM000238485" # character | Chemical Insights Unique Chemical ID
var_projection <- InVivoSummaryProjection$new() # InVivoSummaryProjection | Case-insensitive response projection. Allowed values: detail (default), cipher-exec-summary, in-vivo-human, in-vivo-dose-response, in-vivo-endocrine-screening, in-vivo-mortality-response. The uppercase enum names CIPHER_EXEC_SUMMARY, IN_VIVO_HUMAN, IN_VIVO_DOSE_RESPONSE, IN_VIVO_ENDOCRINE_SCREENING, and IN_VIVO_MORTALITY_RESPONSE are also accepted for this query parameter, including surrounding whitespace. (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_in_vivo_api$hazard_search_in_vivo_summary_by_cichem_id(var_cichem_id, projection = var_projection, data_file = "result.txt"),
             api_instance$hazard_in_vivo_api$hazard_search_in_vivo_summary_by_cichem_id(var_cichem_id, projection = var_projection),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_search_in_vivo_summary_by_cichem_id`:")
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
 **projection** | [**InVivoSummaryProjection**](.md)| Case-insensitive response projection. Allowed values: detail (default), cipher-exec-summary, in-vivo-human, in-vivo-dose-response, in-vivo-endocrine-screening, in-vivo-mortality-response. The uppercase enum names CIPHER_EXEC_SUMMARY, IN_VIVO_HUMAN, IN_VIVO_DOSE_RESPONSE, IN_VIVO_ENDOCRINE_SCREENING, and IN_VIVO_MORTALITY_RESPONSE are also accepted for this query parameter, including surrounding whitespace. | [optional] 

### Return type

[**InVivoSummaryLookupProjectionResponse**](InVivoSummaryLookupProjectionResponse.md)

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

