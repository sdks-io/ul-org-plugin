# HazardAssessmentsApi

All URIs are relative to *https://api.chemicalinsights.ul.org*

Method | HTTP request | Description
------------- | ------------- | -------------
[**hazard_batch_search_assessment_by_cichem_id**](HazardAssessmentsApi.md#hazard_batch_search_assessment_by_cichem_id) | **POST** /hazard/assessments/search/by-cichem-id | Batch search assessments by cichem_id
[**hazard_batch_search_carcinogenic_classification_by_cichem_id**](HazardAssessmentsApi.md#hazard_batch_search_carcinogenic_classification_by_cichem_id) | **POST** /hazard/carcinogenic-classifications/search/by-cichem-id | Batch search carcinogenic classification by cichem_id
[**hazard_list_assessment**](HazardAssessmentsApi.md#hazard_list_assessment) | **GET** /hazard/assessments | List assessments
[**hazard_list_carcinogenic_classification**](HazardAssessmentsApi.md#hazard_list_carcinogenic_classification) | **GET** /hazard/carcinogenic-classifications | List carcinogenic classifications
[**hazard_search_assessment_by_cichem_id**](HazardAssessmentsApi.md#hazard_search_assessment_by_cichem_id) | **GET** /hazard/assessments/search/by-cichem-id/{cichemId} | Search assessments by cichem_id
[**hazard_search_carcinogenic_classification_by_cichem_id**](HazardAssessmentsApi.md#hazard_search_carcinogenic_classification_by_cichem_id) | **GET** /hazard/carcinogenic-classifications/search/by-cichem-id/{cichemId} | Search carcinogenic classification by cichem_id


# **hazard_batch_search_assessment_by_cichem_id**
> AssessmentProjectionResponse hazard_batch_search_assessment_by_cichem_id(assessment_batch_by_cichem_id_request, projection = var.projection)

Batch search assessments by cichem_id

Returns assessments for a batch of Chemical Insights Unique Chemical IDs.

### Example
```R
library(chemicalinsights)

# Batch search assessments by cichem_id
#
# prepare function argument(s)
var_assessment_batch_by_cichem_id_request <- AssessmentBatchByCichemIdRequest$new(c("cichemIds_example")) # AssessmentBatchByCichemIdRequest | Batch lookup request by cichem_id values
var_projection <- AssessmentProjection$new() # AssessmentProjection | Case-insensitive response projection. Allowed values: detail (default), cipher-exec-summary, noncancer-assessments, assessments-cancer-potency. The uppercase enum names are also accepted, including surrounding whitespace. (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_assessments_api$hazard_batch_search_assessment_by_cichem_id(var_assessment_batch_by_cichem_id_request, projection = var_projection, data_file = "result.txt"),
             api_instance$hazard_assessments_api$hazard_batch_search_assessment_by_cichem_id(var_assessment_batch_by_cichem_id_request, projection = var_projection),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_batch_search_assessment_by_cichem_id`:")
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
 **assessment_batch_by_cichem_id_request** | [**AssessmentBatchByCichemIdRequest**](AssessmentBatchByCichemIdRequest.md)| Batch lookup request by cichem_id values | 
 **projection** | [**AssessmentProjection**](.md)| Case-insensitive response projection. Allowed values: detail (default), cipher-exec-summary, noncancer-assessments, assessments-cancer-potency. The uppercase enum names are also accepted, including surrounding whitespace. | [optional] 

### Return type

[**AssessmentProjectionResponse**](AssessmentProjectionResponse.md)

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

# **hazard_batch_search_carcinogenic_classification_by_cichem_id**
> CarcinogenicClassificationSearchResponse hazard_batch_search_carcinogenic_classification_by_cichem_id(carcinogenic_classification_batch_by_cichem_id_request)

Batch search carcinogenic classification by cichem_id

Returns carcinogenic classification records for a batch of Chemical Insights Unique Chemical IDs.

### Example
```R
library(chemicalinsights)

# Batch search carcinogenic classification by cichem_id
#
# prepare function argument(s)
var_carcinogenic_classification_batch_by_cichem_id_request <- CarcinogenicClassificationBatchByCichemIdRequest$new(c("cichemIds_example")) # CarcinogenicClassificationBatchByCichemIdRequest | Batch lookup request by cichem_id values

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_assessments_api$hazard_batch_search_carcinogenic_classification_by_cichem_id(var_carcinogenic_classification_batch_by_cichem_id_request, data_file = "result.txt"),
             api_instance$hazard_assessments_api$hazard_batch_search_carcinogenic_classification_by_cichem_id(var_carcinogenic_classification_batch_by_cichem_id_request),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_batch_search_carcinogenic_classification_by_cichem_id`:")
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
 **carcinogenic_classification_batch_by_cichem_id_request** | [**CarcinogenicClassificationBatchByCichemIdRequest**](CarcinogenicClassificationBatchByCichemIdRequest.md)| Batch lookup request by cichem_id values | 

### Return type

[**CarcinogenicClassificationSearchResponse**](CarcinogenicClassificationSearchResponse.md)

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

# **hazard_list_assessment**
> AssessmentListResponse hazard_list_assessment(limit = 1000, next_cursor = var.next_cursor)

List assessments

Returns full assessment records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

### Example
```R
library(chemicalinsights)

# List assessments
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
             # api_instance$hazard_assessments_api$hazard_list_assessment(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$hazard_assessments_api$hazard_list_assessment(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_list_assessment`:")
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

[**AssessmentListResponse**](AssessmentListResponse.md)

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

# **hazard_list_carcinogenic_classification**
> CarcinogenicClassificationListResponse hazard_list_carcinogenic_classification(limit = 1000, next_cursor = var.next_cursor)

List carcinogenic classifications

Returns carcinogenic classification records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

### Example
```R
library(chemicalinsights)

# List carcinogenic classifications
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
             # api_instance$hazard_assessments_api$hazard_list_carcinogenic_classification(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$hazard_assessments_api$hazard_list_carcinogenic_classification(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_list_carcinogenic_classification`:")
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

[**CarcinogenicClassificationListResponse**](CarcinogenicClassificationListResponse.md)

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

# **hazard_search_assessment_by_cichem_id**
> AssessmentProjectionResponse hazard_search_assessment_by_cichem_id(cichem_id, projection = var.projection)

Search assessments by cichem_id

Returns hazard assessment records for a single Chemical Insights Unique Chemical ID. Empty matches return data=[].

### Example
```R
library(chemicalinsights)

# Search assessments by cichem_id
#
# prepare function argument(s)
var_cichem_id <- "CICHEM000242008" # character | Chemical Insights Unique Chemical ID
var_projection <- AssessmentProjection$new() # AssessmentProjection | Case-insensitive response projection. Allowed values: detail (default), cipher-exec-summary, noncancer-assessments, assessments-cancer-potency. The uppercase enum names CIPHER_EXEC_SUMMARY, NONCANCER_ASSESSMENTS, and ASSESSMENTS_CANCER_POTENCY are also accepted for this query parameter, including surrounding whitespace. (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_assessments_api$hazard_search_assessment_by_cichem_id(var_cichem_id, projection = var_projection, data_file = "result.txt"),
             api_instance$hazard_assessments_api$hazard_search_assessment_by_cichem_id(var_cichem_id, projection = var_projection),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_search_assessment_by_cichem_id`:")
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
 **projection** | [**AssessmentProjection**](.md)| Case-insensitive response projection. Allowed values: detail (default), cipher-exec-summary, noncancer-assessments, assessments-cancer-potency. The uppercase enum names CIPHER_EXEC_SUMMARY, NONCANCER_ASSESSMENTS, and ASSESSMENTS_CANCER_POTENCY are also accepted for this query parameter, including surrounding whitespace. | [optional] 

### Return type

[**AssessmentProjectionResponse**](AssessmentProjectionResponse.md)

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

# **hazard_search_carcinogenic_classification_by_cichem_id**
> CarcinogenicClassificationSearchResponse hazard_search_carcinogenic_classification_by_cichem_id(cichem_id)

Search carcinogenic classification by cichem_id

Returns carcinogenic classification records for one Chemical Insights Unique Chemical ID. Empty matches return data=[].

### Example
```R
library(chemicalinsights)

# Search carcinogenic classification by cichem_id
#
# prepare function argument(s)
var_cichem_id <- "CICHEM000215970" # character | Chemical Insights Unique Chemical ID

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_assessments_api$hazard_search_carcinogenic_classification_by_cichem_id(var_cichem_id, data_file = "result.txt"),
             api_instance$hazard_assessments_api$hazard_search_carcinogenic_classification_by_cichem_id(var_cichem_id),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_search_carcinogenic_classification_by_cichem_id`:")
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

[**CarcinogenicClassificationSearchResponse**](CarcinogenicClassificationSearchResponse.md)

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

