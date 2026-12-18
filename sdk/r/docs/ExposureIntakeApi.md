# ExposureIntakeApi

All URIs are relative to *https://api.chemicalinsights.ul.org*

Method | HTTP request | Description
------------- | ------------- | -------------
[**exposure_batch_search_intake_inference_by_cichem_id**](ExposureIntakeApi.md#exposure_batch_search_intake_inference_by_cichem_id) | **POST** /exposure/intake/inferences/search/by-cichem-id | Find exposure inferences by list of CiChem IDs
[**exposure_batch_search_intake_pathway_by_cichem_id**](ExposureIntakeApi.md#exposure_batch_search_intake_pathway_by_cichem_id) | **POST** /exposure/intake/pathways/search/by-cichem-id | Batch search exposure pathways by cichem_id
[**exposure_batch_search_intake_prediction_by_cichem_id**](ExposureIntakeApi.md#exposure_batch_search_intake_prediction_by_cichem_id) | **POST** /exposure/intake/predictions/search/by-cichem-id | Find exposure predictions by list of CiChem IDs
[**exposure_list_intake_inference**](ExposureIntakeApi.md#exposure_list_intake_inference) | **GET** /exposure/intake/inferences | List exposure inferences
[**exposure_list_intake_pathway**](ExposureIntakeApi.md#exposure_list_intake_pathway) | **GET** /exposure/intake/pathways | List exposure pathways
[**exposure_list_intake_prediction**](ExposureIntakeApi.md#exposure_list_intake_prediction) | **GET** /exposure/intake/predictions | List exposure predictions
[**exposure_list_intake_summary**](ExposureIntakeApi.md#exposure_list_intake_summary) | **GET** /exposure/intake/summary | List exposure-intake summaries
[**exposure_search_intake_inference_by_cichem_id**](ExposureIntakeApi.md#exposure_search_intake_inference_by_cichem_id) | **GET** /exposure/intake/inferences/search/by-cichem-id/{cichemId} | Find exposure inferences by CiChem ID
[**exposure_search_intake_pathway_by_cichem_id**](ExposureIntakeApi.md#exposure_search_intake_pathway_by_cichem_id) | **GET** /exposure/intake/pathways/search/by-cichem-id/{cichemId} | Search exposure pathways by CiChem ID
[**exposure_search_intake_prediction_by_cichem_id**](ExposureIntakeApi.md#exposure_search_intake_prediction_by_cichem_id) | **GET** /exposure/intake/predictions/search/by-cichem-id/{cichemId} | Find exposure predictions by CiChem ID
[**exposure_search_intake_summary_by_cichem_id**](ExposureIntakeApi.md#exposure_search_intake_summary_by_cichem_id) | **GET** /exposure/intake/search/by-cichem-id/{cichemId} | Get exposure-intake summary by CIChem ID


# **exposure_batch_search_intake_inference_by_cichem_id**
> array[IntakeInferenceFullResponse] exposure_batch_search_intake_inference_by_cichem_id(intake_inference_batch_request)

Find exposure inferences by list of CiChem IDs

Returns exposure inference records for a batch of Chemical Insights Chemical Identifiers.

### Example
```R
library(chemicalinsights)

# Find exposure inferences by list of CiChem IDs
#
# prepare function argument(s)
var_intake_inference_batch_request <- IntakeInferenceBatchRequest$new(c("cichemIds_example")) # IntakeInferenceBatchRequest | Batch lookup request body containing one or more CiChem IDs

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_intake_api$exposure_batch_search_intake_inference_by_cichem_id(var_intake_inference_batch_request, data_file = "result.txt"),
             api_instance$exposure_intake_api$exposure_batch_search_intake_inference_by_cichem_id(var_intake_inference_batch_request),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_batch_search_intake_inference_by_cichem_id`:")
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
 **intake_inference_batch_request** | [**IntakeInferenceBatchRequest**](IntakeInferenceBatchRequest.md)| Batch lookup request body containing one or more CiChem IDs | 

### Return type

[**array[IntakeInferenceFullResponse]**](IntakeInferenceFullResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Search results. Returns 200 with an empty array if no records exist for the requested CiChem IDs. |  -  |
| **400** | Validation error |  -  |
| **413** | Request body exceeds the maximum allowed size. |  -  |
| **415** | Request content type is not supported. |  -  |
| **500** | Internal server error |  -  |

# **exposure_batch_search_intake_pathway_by_cichem_id**
> IntakePathwayFullSearchResponse exposure_batch_search_intake_pathway_by_cichem_id(intake_pathway_batch_request)

Batch search exposure pathways by cichem_id

Returns exposure pathway records for a batch of Chemical Insights Chemical Identifiers.

### Example
```R
library(chemicalinsights)

# Batch search exposure pathways by cichem_id
#
# prepare function argument(s)
var_intake_pathway_batch_request <- IntakePathwayBatchRequest$new(c("cichemIds_example")) # IntakePathwayBatchRequest | Batch lookup request by cichem_id values

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_intake_api$exposure_batch_search_intake_pathway_by_cichem_id(var_intake_pathway_batch_request, data_file = "result.txt"),
             api_instance$exposure_intake_api$exposure_batch_search_intake_pathway_by_cichem_id(var_intake_pathway_batch_request),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_batch_search_intake_pathway_by_cichem_id`:")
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
 **intake_pathway_batch_request** | [**IntakePathwayBatchRequest**](IntakePathwayBatchRequest.md)| Batch lookup request by cichem_id values | 

### Return type

[**IntakePathwayFullSearchResponse**](IntakePathwayFullSearchResponse.md)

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

# **exposure_batch_search_intake_prediction_by_cichem_id**
> array[IntakePredictionLookupProjectionResponse] exposure_batch_search_intake_prediction_by_cichem_id(intake_prediction_batch_request, projection = var.projection)

Find exposure predictions by list of CiChem IDs

Returns exposure prediction records for a batch of Chemical Insights Chemical Identifiers. Supports the detail (default) and seem3-consensus-path-tiles projections.

### Example
```R
library(chemicalinsights)

# Find exposure predictions by list of CiChem IDs
#
# prepare function argument(s)
var_intake_prediction_batch_request <- IntakePredictionBatchRequest$new(c("cichemIds_example")) # IntakePredictionBatchRequest | Batch lookup request body containing one or more CiChem IDs
var_projection <- IntakePredictionLookupProjection$new() # IntakePredictionLookupProjection | Response projection. seem3-consensus-path-tiles returns cichemId, probabilityDietary, probabilityResidential, probabilityFfpesticide, probabilityIndustrial, and inSeemAd for every requested CiChem ID. Uppercase enum names DETAIL and SEEM3_CONSENSUS_PATH_TILES are also accepted. A whitespace-only projection defaults to detail. (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_intake_api$exposure_batch_search_intake_prediction_by_cichem_id(var_intake_prediction_batch_request, projection = var_projection, data_file = "result.txt"),
             api_instance$exposure_intake_api$exposure_batch_search_intake_prediction_by_cichem_id(var_intake_prediction_batch_request, projection = var_projection),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_batch_search_intake_prediction_by_cichem_id`:")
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
 **intake_prediction_batch_request** | [**IntakePredictionBatchRequest**](IntakePredictionBatchRequest.md)| Batch lookup request body containing one or more CiChem IDs | 
 **projection** | [**IntakePredictionLookupProjection**](.md)| Response projection. seem3-consensus-path-tiles returns cichemId, probabilityDietary, probabilityResidential, probabilityFfpesticide, probabilityIndustrial, and inSeemAd for every requested CiChem ID. Uppercase enum names DETAIL and SEEM3_CONSENSUS_PATH_TILES are also accepted. A whitespace-only projection defaults to detail. | [optional] 

### Return type

[**array[IntakePredictionLookupProjectionResponse]**](IntakePredictionLookupProjectionResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Search results. Returns 200 with an empty array if no records exist for the requested CiChem IDs. |  -  |
| **400** | Validation error |  -  |
| **413** | Request body exceeds the maximum allowed size. |  -  |
| **415** | Request content type is not supported. |  -  |
| **500** | Internal server error |  -  |

# **exposure_list_intake_inference**
> IntakeInferenceListResponse exposure_list_intake_inference(limit = 1000, next_cursor = var.next_cursor)

List exposure inferences

Returns full records using keyset pagination ordered by cichem_id and id ascending. total is the number of records in this page, not the dataset count. Pass the nextCursor from the preceding response; null means there are no more results. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

### Example
```R
library(chemicalinsights)

# List exposure inferences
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
             # api_instance$exposure_intake_api$exposure_list_intake_inference(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$exposure_intake_api$exposure_list_intake_inference(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_list_intake_inference`:")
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

[**IntakeInferenceListResponse**](IntakeInferenceListResponse.md)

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
| **500** | Internal server error |  -  |

# **exposure_list_intake_pathway**
> IntakePathwayListResponse exposure_list_intake_pathway(limit = 1000, next_cursor = var.next_cursor)

List exposure pathways

Returns full records using keyset pagination ordered by cichem_id and id ascending. total is the number of records in this page, not the dataset count. Pass the nextCursor from the preceding response; null means there are no more results. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

### Example
```R
library(chemicalinsights)

# List exposure pathways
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
             # api_instance$exposure_intake_api$exposure_list_intake_pathway(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$exposure_intake_api$exposure_list_intake_pathway(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_list_intake_pathway`:")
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

[**IntakePathwayListResponse**](IntakePathwayListResponse.md)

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
| **500** | Internal server error |  -  |

# **exposure_list_intake_prediction**
> ExposureListIntakePrediction200Response exposure_list_intake_prediction(projection = var.projection, limit = 1000, next_cursor = var.next_cursor)

List exposure predictions

Without a projection, returns full exposure prediction records using keyset pagination ordered by cichem_id and id ascending. total is the number of records in this page, not the dataset count. Pass the nextCursor from the preceding response; null means there are no more results. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported. The seem3-consensus-histo projection returns all SEEM3-Consensus rows as a plain array, preserving duplicates and nulls without guaranteed ordering; limit and nextCursor are ignored.

### Example
```R
library(chemicalinsights)

# List exposure predictions
#
# prepare function argument(s)
var_projection <- IntakePredictionListProjection$new() # IntakePredictionListProjection | Optional response projection. Allowed value: seem3-consensus-histo; Uppercase enum names such as SEEM3_CONSENSUS_HISTO are also accepted. Omit for the paginated full list. (Optional)
var_limit <- 1000 # integer | Maximum records per page (1-10000; default 1000). Ignored for seem3-consensus-histo. (Optional)
var_next_cursor <- "next_cursor_example" # character | Opaque cursor returned by the preceding page. Ignored for seem3-consensus-histo. (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_intake_api$exposure_list_intake_prediction(projection = var_projection, limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$exposure_intake_api$exposure_list_intake_prediction(projection = var_projection, limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_list_intake_prediction`:")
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
 **projection** | [**IntakePredictionListProjection**](.md)| Optional response projection. Allowed value: seem3-consensus-histo; Uppercase enum names such as SEEM3_CONSENSUS_HISTO are also accepted. Omit for the paginated full list. | [optional] 
 **limit** | **integer**| Maximum records per page (1-10000; default 1000). Ignored for seem3-consensus-histo. | [optional] [default to 1000]
 **next_cursor** | **character**| Opaque cursor returned by the preceding page. Ignored for seem3-consensus-histo. | [optional] 

### Return type

[**ExposureListIntakePrediction200Response**](exposureListIntakePrediction_200_response.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Without projection: wrapper with data, page-local total, suggestions, limit, and nullable nextCursor. seem3-consensus-histo: plain array of cichemId and p50 pairs. |  -  |
| **400** | Validation error |  -  |
| **500** | Internal server error |  -  |

# **exposure_list_intake_summary**
> IntakeSummaryListResponse exposure_list_intake_summary(limit = 1000, next_cursor = var.next_cursor)

List exposure-intake summaries

Returns exposure-intake summary rows (SEEM3-Consensus predictions for the Total demographic joined with Total inferences) using keyset pagination ordered by cichem_id and prediction id ascending. total is the number of records in this page, not the dataset count. Pass the nextCursor from the preceding response; null means there are no more results. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

### Example
```R
library(chemicalinsights)

# List exposure-intake summaries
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
             # api_instance$exposure_intake_api$exposure_list_intake_summary(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$exposure_intake_api$exposure_list_intake_summary(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_list_intake_summary`:")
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

[**IntakeSummaryListResponse**](IntakeSummaryListResponse.md)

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
| **500** | Internal server error |  -  |

# **exposure_search_intake_inference_by_cichem_id**
> array[IntakeInferenceFullResponse] exposure_search_intake_inference_by_cichem_id(cichem_id)

Find exposure inferences by CiChem ID

Returns exposure inference records for a given Chemical Insights Chemical Identifier.

### Example
```R
library(chemicalinsights)

# Find exposure inferences by CiChem ID
#
# prepare function argument(s)
var_cichem_id <- "CICHEM000204420" # character | Chemical Insights Chemical Identifier

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_intake_api$exposure_search_intake_inference_by_cichem_id(var_cichem_id, data_file = "result.txt"),
             api_instance$exposure_intake_api$exposure_search_intake_inference_by_cichem_id(var_cichem_id),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_search_intake_inference_by_cichem_id`:")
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
 **cichem_id** | **character**| Chemical Insights Chemical Identifier | 

### Return type

[**array[IntakeInferenceFullResponse]**](IntakeInferenceFullResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Search results. Returns 200 with an empty array if no records exist for the CiChem ID. |  -  |
| **400** | Validation error |  -  |
| **500** | Internal server error |  -  |

# **exposure_search_intake_pathway_by_cichem_id**
> IntakePathwayFullSearchResponse exposure_search_intake_pathway_by_cichem_id(cichem_id)

Search exposure pathways by CiChem ID

Returns predicted exposure pathway probabilities for a given Chemical Insights Chemical Identifier.

### Example
```R
library(chemicalinsights)

# Search exposure pathways by CiChem ID
#
# prepare function argument(s)
var_cichem_id <- "CICHEM-001" # character | Chemical Insights Chemical Identifier

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_intake_api$exposure_search_intake_pathway_by_cichem_id(var_cichem_id, data_file = "result.txt"),
             api_instance$exposure_intake_api$exposure_search_intake_pathway_by_cichem_id(var_cichem_id),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_search_intake_pathway_by_cichem_id`:")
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
 **cichem_id** | **character**| Chemical Insights Chemical Identifier | 

### Return type

[**IntakePathwayFullSearchResponse**](IntakePathwayFullSearchResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Search results. Returns an object with data, total, and suggestions. Empty matches return data&#x3D;[]. |  -  |
| **400** | Validation error |  -  |
| **500** | Internal server error |  -  |

# **exposure_search_intake_prediction_by_cichem_id**
> array[IntakePredictionLookupProjectionResponse] exposure_search_intake_prediction_by_cichem_id(cichem_id, projection = var.projection)

Find exposure predictions by CiChem ID

Returns exposure prediction records for a given Chemical Insights Chemical Identifier. The seem3-consensus-path-tiles projection returns predicted exposure pathway probabilities from the SEEM framework, rounded to two decimal places, left-joined with SEEM3-Consensus predictions for inSeemAd. Pathways without a consensus prediction retain a null inSeemAd. Multiple consensus matches produce multiple rows; ordering is unspecified.

### Example
```R
library(chemicalinsights)

# Find exposure predictions by CiChem ID
#
# prepare function argument(s)
var_cichem_id <- "CICHEM003268935" # character | Chemical Insights Chemical Identifier
var_projection <- IntakePredictionLookupProjection$new() # IntakePredictionLookupProjection | Response projection. seem3-consensus-path-tiles returns cichemId, probabilityDietary, probabilityResidential, probabilityFfpesticide, probabilityIndustrial, and inSeemAd as a plain array; returns [] if no pathways exist. Uppercase enum names DETAIL and SEEM3_CONSENSUS_PATH_TILES are also accepted. A whitespace-only projection defaults to detail. (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_intake_api$exposure_search_intake_prediction_by_cichem_id(var_cichem_id, projection = var_projection, data_file = "result.txt"),
             api_instance$exposure_intake_api$exposure_search_intake_prediction_by_cichem_id(var_cichem_id, projection = var_projection),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_search_intake_prediction_by_cichem_id`:")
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
 **cichem_id** | **character**| Chemical Insights Chemical Identifier | 
 **projection** | [**IntakePredictionLookupProjection**](.md)| Response projection. seem3-consensus-path-tiles returns cichemId, probabilityDietary, probabilityResidential, probabilityFfpesticide, probabilityIndustrial, and inSeemAd as a plain array; returns [] if no pathways exist. Uppercase enum names DETAIL and SEEM3_CONSENSUS_PATH_TILES are also accepted. A whitespace-only projection defaults to detail. | [optional] 

### Return type

[**array[IntakePredictionLookupProjectionResponse]**](IntakePredictionLookupProjectionResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Search results. Returns 200 with an empty array if no records exist for the CiChem ID. |  -  |
| **400** | Validation error |  -  |
| **500** | Internal server error |  -  |

# **exposure_search_intake_summary_by_cichem_id**
> array[IntakeSummaryResponse] exposure_search_intake_summary_by_cichem_id(cichem_id)

Get exposure-intake summary by CIChem ID

Returns exposure-intake data for a given Chemical Insights Registry of Chemicals Identifier. The data combines exposure predictions with exposure inferences for the Total demographic using the SEEM3-Consensus method.  The response includes: - Percentile and rank values from both inference and prediction data - 50th percentile (p50) exposure values from both sources - Chemical identifier, method, and demographic information  Returns an empty list if no data is found for the given CIChem ID. 

### Example
```R
library(chemicalinsights)

# Get exposure-intake summary by CIChem ID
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
             # api_instance$exposure_intake_api$exposure_search_intake_summary_by_cichem_id(var_cichem_id, data_file = "result.txt"),
             api_instance$exposure_intake_api$exposure_search_intake_summary_by_cichem_id(var_cichem_id),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_search_intake_summary_by_cichem_id`:")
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

[**array[IntakeSummaryResponse]**](IntakeSummaryResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Exposure intake data. Returns 200 with an array of results (may be empty if no data found). |  -  |
| **400** | Validation error |  -  |
| **500** | Internal server error |  -  |

