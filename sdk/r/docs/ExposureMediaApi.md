# ExposureMediaApi

All URIs are relative to *https://api.chemicalinsights.ul.org*

Method | HTTP request | Description
------------- | ------------- | -------------
[**exposure_batch_search_sample_summary_by_cichem_id**](ExposureMediaApi.md#exposure_batch_search_sample_summary_by_cichem_id) | **POST** /exposure/media/sample-summary/search/by-cichem-id | Batch search sample summaries by chemical IDs
[**exposure_batch_search_study_detection_by_cichem_id**](ExposureMediaApi.md#exposure_batch_search_study_detection_by_cichem_id) | **POST** /exposure/media/study-detections/search/by-cichem-id | Batch search study detections by chemical IDs
[**exposure_get_media_by_cichem_id**](ExposureMediaApi.md#exposure_get_media_by_cichem_id) | **GET** /exposure/media/search/by-cichem-id/{cichemId} | Get distinct harmonized media by CICHEM ID
[**exposure_get_sample_summary_by_cichem_id**](ExposureMediaApi.md#exposure_get_sample_summary_by_cichem_id) | **GET** /exposure/media/sample-summary/search/by-cichem-id/{cichemId} | Search sample summaries by chemical ID
[**exposure_get_study_detection_by_cichem_id**](ExposureMediaApi.md#exposure_get_study_detection_by_cichem_id) | **GET** /exposure/media/study-detections/search/by-cichem-id/{cichemId} | Search study detections by chemical ID
[**exposure_list_media**](ExposureMediaApi.md#exposure_list_media) | **GET** /exposure/media | Get all distinct harmonized media
[**exposure_list_sample_summary**](ExposureMediaApi.md#exposure_list_sample_summary) | **GET** /exposure/media/sample-summary | List sample summaries
[**exposure_list_study_detection**](ExposureMediaApi.md#exposure_list_study_detection) | **GET** /exposure/media/study-detections | List study detections


# **exposure_batch_search_sample_summary_by_cichem_id**
> array[SampleSummaryProjectionResponse] exposure_batch_search_sample_summary_by_cichem_id(sample_summary_batch_request, projection = var.projection)

Batch search sample summaries by chemical IDs

Returns sample summaries for multiple chemical IDs. Supports projection selection via the projection query parameter.

### Example
```R
library(chemicalinsights)

# Batch search sample summaries by chemical IDs
#
# prepare function argument(s)
var_sample_summary_batch_request <- SampleSummaryBatchRequest$new(c("cichemIds_example")) # SampleSummaryBatchRequest | Batch request with chemical IDs
var_projection <- SampleSummaryProjection$new() # SampleSummaryProjection | Case-insensitive response projection. Allowed values: - detail (default): full dataset with all available fields - cipher-smpl-smry-plot: aggregated plot data with samples and detections counts by source and medium  (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_media_api$exposure_batch_search_sample_summary_by_cichem_id(var_sample_summary_batch_request, projection = var_projection, data_file = "result.txt"),
             api_instance$exposure_media_api$exposure_batch_search_sample_summary_by_cichem_id(var_sample_summary_batch_request, projection = var_projection),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_batch_search_sample_summary_by_cichem_id`:")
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
 **sample_summary_batch_request** | [**SampleSummaryBatchRequest**](SampleSummaryBatchRequest.md)| Batch request with chemical IDs | 
 **projection** | [**SampleSummaryProjection**](.md)| Case-insensitive response projection. Allowed values: - detail (default): full dataset with all available fields - cipher-smpl-smry-plot: aggregated plot data with samples and detections counts by source and medium  | [optional] 

### Return type

[**array[SampleSummaryProjectionResponse]**](SampleSummaryProjectionResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Successful response. Returns empty array when no results found. |  -  |
| **400** | Validation error (empty list, batch size exceeded, invalid projection) |  -  |
| **413** | Request body exceeds the maximum allowed size. |  -  |
| **415** | Request content type is not supported. |  -  |
| **500** | Unexpected server error. |  -  |

# **exposure_batch_search_study_detection_by_cichem_id**
> array[StudyDetectionProjectionResponse] exposure_batch_search_study_detection_by_cichem_id(study_detection_batch_request, projection = var.projection)

Batch search study detections by chemical IDs

Returns study detection records for multiple chemical IDs. Supports projection selection via the projection query parameter.

### Example
```R
library(chemicalinsights)

# Batch search study detections by chemical IDs
#
# prepare function argument(s)
var_study_detection_batch_request <- StudyDetectionBatchRequest$new(c("cichemIds_example")) # StudyDetectionBatchRequest | Batch request with chemical IDs
var_projection <- StudyDetectionProjection$new() # StudyDetectionProjection | Case-insensitive response projection. Allowed values: - detail (default): full projection with all available fields - cipher-grp-pop-by-source: aggregated study counts by source and medium - cipher-grp-pop-by-country: aggregated study counts by country and medium  (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_media_api$exposure_batch_search_study_detection_by_cichem_id(var_study_detection_batch_request, projection = var_projection, data_file = "result.txt"),
             api_instance$exposure_media_api$exposure_batch_search_study_detection_by_cichem_id(var_study_detection_batch_request, projection = var_projection),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_batch_search_study_detection_by_cichem_id`:")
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
 **study_detection_batch_request** | [**StudyDetectionBatchRequest**](StudyDetectionBatchRequest.md)| Batch request with chemical IDs | 
 **projection** | [**StudyDetectionProjection**](.md)| Case-insensitive response projection. Allowed values: - detail (default): full projection with all available fields - cipher-grp-pop-by-source: aggregated study counts by source and medium - cipher-grp-pop-by-country: aggregated study counts by country and medium  | [optional] 

### Return type

[**array[StudyDetectionProjectionResponse]**](StudyDetectionProjectionResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Successful response. Returns empty array when no results found. |  -  |
| **400** | Validation error (empty list, batch size exceeded, invalid projection) |  -  |
| **413** | Request body exceeds the maximum allowed size. |  -  |
| **415** | Request content type is not supported. |  -  |
| **500** | Unexpected server error. |  -  |

# **exposure_get_media_by_cichem_id**
> array[MediaResponse] exposure_get_media_by_cichem_id(cichem_id)

Get distinct harmonized media by CICHEM ID

Returns distinct harmonized medium values for a specific CICHEM ID from sample summaries (with detection_count > 0) and study detections.

### Example
```R
library(chemicalinsights)

# Get distinct harmonized media by CICHEM ID
#
# prepare function argument(s)
var_cichem_id <- "CICHEM000200063" # character | CICHEM identifier

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_media_api$exposure_get_media_by_cichem_id(var_cichem_id, data_file = "result.txt"),
             api_instance$exposure_media_api$exposure_get_media_by_cichem_id(var_cichem_id),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_get_media_by_cichem_id`:")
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
 **cichem_id** | **character**| CICHEM identifier | 

### Return type

[**array[MediaResponse]**](MediaResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | List of distinct harmonized media for the specified CICHEM ID. Returns an empty array if no data is found. |  -  |
| **400** | Invalid request: validation failed for a parameter or the request body. |  -  |
| **500** | Internal server error |  -  |

# **exposure_get_sample_summary_by_cichem_id**
> array[SampleSummaryProjectionResponse] exposure_get_sample_summary_by_cichem_id(cichem_id, projection = var.projection)

Search sample summaries by chemical ID

Returns sample summaries for the given chemical ID. Supports optional projection parameter to control response detail level.

### Example
```R
library(chemicalinsights)

# Search sample summaries by chemical ID
#
# prepare function argument(s)
var_cichem_id <- "DTXCID..." # character | Chemical identifier
var_projection <- SampleSummaryProjection$new() # SampleSummaryProjection | Case-insensitive response projection. Allowed values: - detail (default): full dataset with all available fields - cipher-smpl-smry-plot: aggregated plot data with samples and detections counts by source and medium  (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_media_api$exposure_get_sample_summary_by_cichem_id(var_cichem_id, projection = var_projection, data_file = "result.txt"),
             api_instance$exposure_media_api$exposure_get_sample_summary_by_cichem_id(var_cichem_id, projection = var_projection),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_get_sample_summary_by_cichem_id`:")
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
 **projection** | [**SampleSummaryProjection**](.md)| Case-insensitive response projection. Allowed values: - detail (default): full dataset with all available fields - cipher-smpl-smry-plot: aggregated plot data with samples and detections counts by source and medium  | [optional] 

### Return type

[**array[SampleSummaryProjectionResponse]**](SampleSummaryProjectionResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Successful response. Returns empty array when no results found. |  -  |
| **400** | Invalid projection value |  -  |
| **500** | Unexpected server error. |  -  |

# **exposure_get_study_detection_by_cichem_id**
> array[StudyDetectionProjectionResponse] exposure_get_study_detection_by_cichem_id(cichem_id, projection = var.projection)

Search study detections by chemical ID

Returns study detection records for the given chemical ID. Supports optional projection parameter to control response detail level.

### Example
```R
library(chemicalinsights)

# Search study detections by chemical ID
#
# prepare function argument(s)
var_cichem_id <- "DTXCID..." # character | Chemical identifier
var_projection <- StudyDetectionProjection$new() # StudyDetectionProjection | Case-insensitive response projection. Allowed values: - detail (default): full projection with all available fields - cipher-grp-pop-by-source: aggregated study counts by source and medium - cipher-grp-pop-by-country: aggregated study counts by country and medium  (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_media_api$exposure_get_study_detection_by_cichem_id(var_cichem_id, projection = var_projection, data_file = "result.txt"),
             api_instance$exposure_media_api$exposure_get_study_detection_by_cichem_id(var_cichem_id, projection = var_projection),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_get_study_detection_by_cichem_id`:")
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
 **projection** | [**StudyDetectionProjection**](.md)| Case-insensitive response projection. Allowed values: - detail (default): full projection with all available fields - cipher-grp-pop-by-source: aggregated study counts by source and medium - cipher-grp-pop-by-country: aggregated study counts by country and medium  | [optional] 

### Return type

[**array[StudyDetectionProjectionResponse]**](StudyDetectionProjectionResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Successful response. Returns empty array when no results found. |  -  |
| **400** | Invalid projection value |  -  |
| **500** | Unexpected server error. |  -  |

# **exposure_list_media**
> array[MediaResponse] exposure_list_media()

Get all distinct harmonized media

Returns all distinct harmonized medium values from sample summaries (with detection_count > 0) and study detections.

### Example
```R
library(chemicalinsights)

# Get all distinct harmonized media
#

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$exposure_media_api$exposure_list_media(data_file = "result.txt"),
             api_instance$exposure_media_api$exposure_list_media(),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_list_media`:")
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

[**array[MediaResponse]**](MediaResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | List of distinct harmonized media. Returns an empty array if no data is found. |  -  |
| **500** | Internal server error |  -  |

# **exposure_list_sample_summary**
> SampleSummaryListResponse exposure_list_sample_summary(limit = 1000, next_cursor = var.next_cursor)

List sample summaries

Returns full sample summaries records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

### Example
```R
library(chemicalinsights)

# List sample summaries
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
             # api_instance$exposure_media_api$exposure_list_sample_summary(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$exposure_media_api$exposure_list_sample_summary(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_list_sample_summary`:")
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

[**SampleSummaryListResponse**](SampleSummaryListResponse.md)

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

# **exposure_list_study_detection**
> StudyDetectionListResponse exposure_list_study_detection(limit = 1000, next_cursor = var.next_cursor)

List study detections

Returns full study detections records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

### Example
```R
library(chemicalinsights)

# List study detections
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
             # api_instance$exposure_media_api$exposure_list_study_detection(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$exposure_media_api$exposure_list_study_detection(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `exposure_list_study_detection`:")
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

[**StudyDetectionListResponse**](StudyDetectionListResponse.md)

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

