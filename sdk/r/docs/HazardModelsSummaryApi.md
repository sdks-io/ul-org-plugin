# HazardModelsSummaryApi

All URIs are relative to *https://api.chemicalinsights.ul.org*

Method | HTTP request | Description
------------- | ------------- | -------------
[**hazard_search_models_exec_summary_by_cichem_id**](HazardModelsSummaryApi.md#hazard_search_models_exec_summary_by_cichem_id) | **GET** /hazard/models/exec-summary/search/by-cichem-id/{cichemId} | Search hazard models executive summary by CIChem ID


# **hazard_search_models_exec_summary_by_cichem_id**
> array[ModelsExecSummaryResponse] hazard_search_models_exec_summary_by_cichem_id(cichem_id)

Search hazard models executive summary by CIChem ID

Returns a fixed-shape executive summary (always 5 rows) indicating data presence and result classification for the following hazard models: ToxCast AR pathway model 2017, ToxCast ER pathway model 2017, OPERA COMPARA, OPERA CERAPP, and OPERA CATMoS. Each row's 'present' is 1 when a positive (bioactivity models) or reliable (structure-based models) result is found, otherwise 0.

### Example
```R
library(chemicalinsights)

# Search hazard models executive summary by CIChem ID
#
# prepare function argument(s)
var_cichem_id <- "CICHEM000249409" # character | Chemical identifier

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_models_summary_api$hazard_search_models_exec_summary_by_cichem_id(var_cichem_id, data_file = "result.txt"),
             api_instance$hazard_models_summary_api$hazard_search_models_exec_summary_by_cichem_id(var_cichem_id),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_search_models_exec_summary_by_cichem_id`:")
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

[**array[ModelsExecSummaryResponse]**](ModelsExecSummaryResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Hazard models executive summary (always returns 5 rows) |  -  |
| **400** | Invalid request parameters |  -  |
| **500** | Internal server error |  -  |

