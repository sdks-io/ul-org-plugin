# ExposureTKSummaryApi

All URIs are relative to *https://api.chemicalinsights.ul.org*

Method | HTTP request | Description
------------- | ------------- | -------------
[**exposure_list_tk_exec_summary**](ExposureTKSummaryApi.md#exposure_list_tk_exec_summary) | **GET** /exposure/ivive/tk/exec-summary | Get HTTK and IVIVE metrics
[**exposure_search_tk_exec_summary_by_cichem_id**](ExposureTKSummaryApi.md#exposure_search_tk_exec_summary_by_cichem_id) | **GET** /exposure/ivive/tk/exec-summary/search/by-cichem-id/{cichemId} | Search TK data availability by CiChem ID


# **exposure_list_tk_exec_summary**
> array[HttkMetricsResponse] exposure_list_tk_exec_summary()

Get HTTK and IVIVE metrics

Returns aggregated metrics across HTTK and IVIVE data including unique chemical counts, in-vivo data (human and animal), and HTTK measurements (measured and predicted).

### Example
```R
library(chemicalinsights)

# Get HTTK and IVIVE metrics
#

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_tk_summary_api$exposure_list_tk_exec_summary(data_file = "result.txt"),
             api_instance$exposure_tk_summary_api$exposure_list_tk_exec_summary(),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_list_tk_exec_summary`:")
  dput(result$ApiException$toString())
} else {
  # deserialized response object
  print("The response is ...")
  dput(result$toString())
}

```

### Parameters
This endpoint does not need any parameter.

### Return type

[**array[HttkMetricsResponse]**](HttkMetricsResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Metrics data retrieved successfully |  -  |
| **500** | Internal server error |  -  |

# **exposure_search_tk_exec_summary_by_cichem_id**
> array[TkExecSummaryResponse] exposure_search_tk_exec_summary_by_cichem_id(cichem_id)

Search TK data availability by CiChem ID

Returns a summary of TK data availability for a specific chemical identifier across multiple tables. Checks existence in mv_chemicals, mv_httk, mv_invivo (human), mv_invivo (non-human), and mv_ivive tables.

### Example
```R
library(chemicalinsights)

# Search TK data availability by CiChem ID
#
# prepare function argument(s)
var_cichem_id <- "CICHEM000255273" # character | Chemical identifier

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_tk_summary_api$exposure_search_tk_exec_summary_by_cichem_id(var_cichem_id, data_file = "result.txt"),
             api_instance$exposure_tk_summary_api$exposure_search_tk_exec_summary_by_cichem_id(var_cichem_id),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_search_tk_exec_summary_by_cichem_id`:")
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

### Return type

[**array[TkExecSummaryResponse]**](TkExecSummaryResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | TK data availability summary (always returns 5 rows) |  -  |
| **400** | Invalid request parameters |  -  |
| **500** | Internal server error |  -  |

