# ExposureUseSummaryApi

All URIs are relative to *https://api.chemicalinsights.ul.org*

Method | HTTP request | Description
------------- | ------------- | -------------
[**exposure_search_use_summary_by_cichem_id**](ExposureUseSummaryApi.md#exposure_search_use_summary_by_cichem_id) | **GET** /exposure/use/search/by-cichem-id/{cichemId} | Get exposure-use executive summary by CIChem ID


# **exposure_search_use_summary_by_cichem_id**
> array[UseSummaryResponse] exposure_search_use_summary_by_cichem_id(cichem_id)

Get exposure-use executive summary by CIChem ID

Returns an executive summary of exposure-use data for a given Chemical Insights Registry of Chemicals Identifier. The summary includes aggregated counts across multiple data sources: - Product Use Categories - CDR Consumer Categories - CDR NAICS Codes - Products - Reported Functions - Predicted Functions (probability > 0.9) - List Presence Keywords  Results are ordered by display_order for consistent UI presentation. 

### Example
```R
library(chemicalinsights)

# Get exposure-use executive summary by CIChem ID
#
# prepare function argument(s)
var_cichem_id <- "CICHEM000225292" # character | Chemical Insights Registry of Chemicals Identifier

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_use_summary_api$exposure_search_use_summary_by_cichem_id(var_cichem_id, data_file = "result.txt"),
             api_instance$exposure_use_summary_api$exposure_search_use_summary_by_cichem_id(var_cichem_id),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_search_use_summary_by_cichem_id`:")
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

[**array[UseSummaryResponse]**](UseSummaryResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Executive summary statistics. Returns 200 with an array of category counts (may include zero counts). |  -  |
| **400** | Validation error |  -  |
| **500** | Internal server error |  -  |

