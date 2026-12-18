# HazardAssayBioactivityApi

All URIs are relative to *https://api.chemicalinsights.ul.org*

Method | HTTP request | Description
------------- | ------------- | -------------
[**hazard_list_bioactivity**](HazardAssayBioactivityApi.md#hazard_list_bioactivity) | **GET** /hazard/targeted-assays/bioactivity | List Bioactivity records
[**hazard_list_bioactivity_assay_list**](HazardAssayBioactivityApi.md#hazard_list_bioactivity_assay_list) | **GET** /hazard/targeted-assays/bioactivity/assay-list | List Bioactivity By Assay List records
[**hazard_list_bioactivity_summary**](HazardAssayBioactivityApi.md#hazard_list_bioactivity_summary) | **GET** /hazard/targeted-assays/bioactivity/summary | List Bioactivity Summary records
[**hazard_list_bioactivity_summary_assay_list**](HazardAssayBioactivityApi.md#hazard_list_bioactivity_summary_assay_list) | **GET** /hazard/targeted-assays/bioactivity/summary/assay-list | List Bioactivity Summary By Assay List records
[**hazard_list_minimum_bioactivity**](HazardAssayBioactivityApi.md#hazard_list_minimum_bioactivity) | **GET** /hazard/targeted-assays/bioactivity/minimum | List Minimum Bioactivity records
[**hazard_search_bioactivity_assay_list_by_cichem_id**](HazardAssayBioactivityApi.md#hazard_search_bioactivity_assay_list_by_cichem_id) | **GET** /hazard/targeted-assays/bioactivity/assay-list/search/by-cichem-id/{cichemId} | Search bioactivity-by-assay-list by CIChem id
[**hazard_search_bioactivity_by_aeid**](HazardAssayBioactivityApi.md#hazard_search_bioactivity_by_aeid) | **GET** /hazard/targeted-assays/bioactivity/search/by-aeid/{aeid} | Search bioactivity by aeid
[**hazard_search_bioactivity_by_cichem_id**](HazardAssayBioactivityApi.md#hazard_search_bioactivity_by_cichem_id) | **GET** /hazard/targeted-assays/bioactivity/search/by-cichem-id/{cichemId} | Search bioactivity by CIChem id
[**hazard_search_bioactivity_summary_assay_list_by_cichem_id**](HazardAssayBioactivityApi.md#hazard_search_bioactivity_summary_assay_list_by_cichem_id) | **GET** /hazard/targeted-assays/bioactivity/summary/assay-list/search/by-cichem-id/{cichemId} | Search bioactivity-summary-by-assay-list by CIChem id
[**hazard_search_bioactivity_summary_by_cichem_id**](HazardAssayBioactivityApi.md#hazard_search_bioactivity_summary_by_cichem_id) | **GET** /hazard/targeted-assays/bioactivity/summary/search/by-cichem-id/{cichemId} | Search bioactivity summary by CIChem id
[**hazard_search_minimum_bioactivity_by_cichem_id**](HazardAssayBioactivityApi.md#hazard_search_minimum_bioactivity_by_cichem_id) | **GET** /hazard/targeted-assays/bioactivity/minimum/search/by-cichem-id/{cichemId} | Search minimum bioactivity by CIChem id


# **hazard_list_bioactivity**
> BioactivityListResponse hazard_list_bioactivity(limit = 1000, next_cursor = var.next_cursor)

List Bioactivity records

Returns full Bioactivity records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

### Example
```R
library(chemicalinsights)

# List Bioactivity records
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
             # api_instance$hazard_assay_bioactivity_api$hazard_list_bioactivity(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$hazard_assay_bioactivity_api$hazard_list_bioactivity(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_list_bioactivity`:")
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

[**BioactivityListResponse**](BioactivityListResponse.md)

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

# **hazard_list_bioactivity_assay_list**
> BioactivityAssayListListResponse hazard_list_bioactivity_assay_list(limit = 1000, next_cursor = var.next_cursor)

List Bioactivity By Assay List records

Returns full Bioactivity By Assay List records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

### Example
```R
library(chemicalinsights)

# List Bioactivity By Assay List records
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
             # api_instance$hazard_assay_bioactivity_api$hazard_list_bioactivity_assay_list(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$hazard_assay_bioactivity_api$hazard_list_bioactivity_assay_list(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_list_bioactivity_assay_list`:")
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

[**BioactivityAssayListListResponse**](BioactivityAssayListListResponse.md)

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

# **hazard_list_bioactivity_summary**
> BioactivitySummaryListResponse hazard_list_bioactivity_summary(limit = 1000, next_cursor = var.next_cursor)

List Bioactivity Summary records

Returns full Bioactivity Summary records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

### Example
```R
library(chemicalinsights)

# List Bioactivity Summary records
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
             # api_instance$hazard_assay_bioactivity_api$hazard_list_bioactivity_summary(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$hazard_assay_bioactivity_api$hazard_list_bioactivity_summary(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_list_bioactivity_summary`:")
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

[**BioactivitySummaryListResponse**](BioactivitySummaryListResponse.md)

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

# **hazard_list_bioactivity_summary_assay_list**
> BioactivitySummaryAssayListListResponse hazard_list_bioactivity_summary_assay_list(limit = 1000, next_cursor = var.next_cursor)

List Bioactivity Summary By Assay List records

Returns full Bioactivity Summary By Assay List records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

### Example
```R
library(chemicalinsights)

# List Bioactivity Summary By Assay List records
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
             # api_instance$hazard_assay_bioactivity_api$hazard_list_bioactivity_summary_assay_list(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$hazard_assay_bioactivity_api$hazard_list_bioactivity_summary_assay_list(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_list_bioactivity_summary_assay_list`:")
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

[**BioactivitySummaryAssayListListResponse**](BioactivitySummaryAssayListListResponse.md)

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

# **hazard_list_minimum_bioactivity**
> MinimumBioactivityListResponse hazard_list_minimum_bioactivity(limit = 1000, next_cursor = var.next_cursor)

List Minimum Bioactivity records

Returns full Minimum Bioactivity records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

### Example
```R
library(chemicalinsights)

# List Minimum Bioactivity records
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
             # api_instance$hazard_assay_bioactivity_api$hazard_list_minimum_bioactivity(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$hazard_assay_bioactivity_api$hazard_list_minimum_bioactivity(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_list_minimum_bioactivity`:")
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

[**MinimumBioactivityListResponse**](MinimumBioactivityListResponse.md)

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

# **hazard_search_bioactivity_assay_list_by_cichem_id**
> BioactivityAssayListProjectionResponse hazard_search_bioactivity_assay_list_by_cichem_id(cichem_id, projection = var.projection)

Search bioactivity-by-assay-list by CIChem id

Returns bioactivity-by-assay-list records for the given CIChem checksum chemical identifier. Use the 'projection' parameter to select 'detail' (default, all columns), 'cipher-potency-assay-list' (compact AC50/cytotoxicity potency by assay list, representative high-confidence active hits only), or 'cipher-potency-tissue' (same, grouped by tissue).

### Example
```R
library(chemicalinsights)

# Search bioactivity-by-assay-list by CIChem id
#
# prepare function argument(s)
var_cichem_id <- "CICHEM000201822" # character | CIChem checksum chemical identifier
var_projection <- BioactivityAssayListProjection$new() # BioactivityAssayListProjection | Response projection. The uppercase enum names POTENCY_ASSAY_LIST and POTENCY_TISSUE are also accepted for this query parameter, including surrounding whitespace. A whitespace-only projection defaults to detail. (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_assay_bioactivity_api$hazard_search_bioactivity_assay_list_by_cichem_id(var_cichem_id, projection = var_projection, data_file = "result.txt"),
             api_instance$hazard_assay_bioactivity_api$hazard_search_bioactivity_assay_list_by_cichem_id(var_cichem_id, projection = var_projection),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_search_bioactivity_assay_list_by_cichem_id`:")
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
 **cichem_id** | **character**| CIChem checksum chemical identifier | 
 **projection** | [**BioactivityAssayListProjection**](.md)| Response projection. The uppercase enum names POTENCY_ASSAY_LIST and POTENCY_TISSUE are also accepted for this query parameter, including surrounding whitespace. A whitespace-only projection defaults to detail. | [optional] 

### Return type

[**BioactivityAssayListProjectionResponse**](BioactivityAssayListProjectionResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Search result wrapper |  -  |
| **400** | Validation error |  -  |
| **500** | Internal server error |  -  |

# **hazard_search_bioactivity_by_aeid**
> BioactivitySearchResponse hazard_search_bioactivity_by_aeid(aeid)

Search bioactivity by aeid

Returns bioactivity records for the given invitrodb assay endpoint id (aeid).

### Example
```R
library(chemicalinsights)

# Search bioactivity by aeid
#
# prepare function argument(s)
var_aeid <- 2112 # integer | invitrodb assay endpoint id (aeid)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_assay_bioactivity_api$hazard_search_bioactivity_by_aeid(var_aeid, data_file = "result.txt"),
             api_instance$hazard_assay_bioactivity_api$hazard_search_bioactivity_by_aeid(var_aeid),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_search_bioactivity_by_aeid`:")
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
 **aeid** | **integer**| invitrodb assay endpoint id (aeid) | 

### Return type

[**BioactivitySearchResponse**](BioactivitySearchResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Search result wrapper |  -  |
| **400** | Validation error |  -  |
| **500** | Internal server error |  -  |

# **hazard_search_bioactivity_by_cichem_id**
> BioactivityProjectionResponse hazard_search_bioactivity_by_cichem_id(cichem_id, projection = var.projection)

Search bioactivity by CIChem id

Returns bioactivity records for the given CIChem checksum chemical identifier. Use the 'projection' parameter to select 'detail' (default, all columns) or 'cipher-potency-details' (compact potency/cytotoxicity/assay-annotation view).

### Example
```R
library(chemicalinsights)

# Search bioactivity by CIChem id
#
# prepare function argument(s)
var_cichem_id <- "CICHEM000201822" # character | CIChem checksum chemical identifier
var_projection <- BioactivityProjection$new() # BioactivityProjection | Projection to return: detail (default), cipher-potency-details. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_assay_bioactivity_api$hazard_search_bioactivity_by_cichem_id(var_cichem_id, projection = var_projection, data_file = "result.txt"),
             api_instance$hazard_assay_bioactivity_api$hazard_search_bioactivity_by_cichem_id(var_cichem_id, projection = var_projection),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_search_bioactivity_by_cichem_id`:")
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
 **cichem_id** | **character**| CIChem checksum chemical identifier | 
 **projection** | [**BioactivityProjection**](.md)| Projection to return: detail (default), cipher-potency-details. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. | [optional] 

### Return type

[**BioactivityProjectionResponse**](BioactivityProjectionResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Search result wrapper |  -  |
| **400** | Validation error |  -  |
| **500** | Internal server error |  -  |

# **hazard_search_bioactivity_summary_assay_list_by_cichem_id**
> BioactivitySummaryAssayListProjectionResponse hazard_search_bioactivity_summary_assay_list_by_cichem_id(cichem_id, projection = var.projection)

Search bioactivity-summary-by-assay-list by CIChem id

Returns bioactivity-summary-by-assay-list records for the given CIChem checksum chemical identifier. Supports the `cipher-lst-cov-histo` (assay-list screening coverage) and `cipher-lst-active-histo` (assay-list active endpoint counts) projections.

### Example
```R
library(chemicalinsights)

# Search bioactivity-summary-by-assay-list by CIChem id
#
# prepare function argument(s)
var_cichem_id <- "CICHEM000201822" # character | CIChem checksum chemical identifier
var_projection <- BioactivitySummaryAssayListProjection$new() # BioactivitySummaryAssayListProjection | Response projection. The uppercase enum names COVERAGE and ACTIVE are also accepted for this query parameter, including surrounding whitespace. A whitespace-only projection defaults to detail. (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_assay_bioactivity_api$hazard_search_bioactivity_summary_assay_list_by_cichem_id(var_cichem_id, projection = var_projection, data_file = "result.txt"),
             api_instance$hazard_assay_bioactivity_api$hazard_search_bioactivity_summary_assay_list_by_cichem_id(var_cichem_id, projection = var_projection),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_search_bioactivity_summary_assay_list_by_cichem_id`:")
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
 **cichem_id** | **character**| CIChem checksum chemical identifier | 
 **projection** | [**BioactivitySummaryAssayListProjection**](.md)| Response projection. The uppercase enum names COVERAGE and ACTIVE are also accepted for this query parameter, including surrounding whitespace. A whitespace-only projection defaults to detail. | [optional] 

### Return type

[**BioactivitySummaryAssayListProjectionResponse**](BioactivitySummaryAssayListProjectionResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Search result wrapper |  -  |
| **400** | Validation error |  -  |
| **500** | Internal server error |  -  |

# **hazard_search_bioactivity_summary_by_cichem_id**
> BioactivitySummaryProjectionResponse hazard_search_bioactivity_summary_by_cichem_id(cichem_id, projection = var.projection)

Search bioactivity summary by CIChem id

Returns bioactivity summary records for the given CIChem checksum chemical identifier. Supports 'detail' (default, all columns), 'cipher-ta-exec-sum' (compact executive summary), and 'cipher-assay-summary' (chemistry-enriched summary for the Cipher UI) projections.

### Example
```R
library(chemicalinsights)

# Search bioactivity summary by CIChem id
#
# prepare function argument(s)
var_cichem_id <- "CICHEM000201822" # character | CIChem checksum chemical identifier
var_projection <- BioactivitySummaryProjection$new() # BioactivitySummaryProjection | Response projection. Allowed values: detail (default, all columns), cipher-ta-exec-sum (compact executive summary), cipher-assay-summary (chemistry-enriched summary). The uppercase enum names CIPHER_PROJECTION and CIPHER are also accepted for this query parameter, including surrounding whitespace. (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_assay_bioactivity_api$hazard_search_bioactivity_summary_by_cichem_id(var_cichem_id, projection = var_projection, data_file = "result.txt"),
             api_instance$hazard_assay_bioactivity_api$hazard_search_bioactivity_summary_by_cichem_id(var_cichem_id, projection = var_projection),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_search_bioactivity_summary_by_cichem_id`:")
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
 **cichem_id** | **character**| CIChem checksum chemical identifier | 
 **projection** | [**BioactivitySummaryProjection**](.md)| Response projection. Allowed values: detail (default, all columns), cipher-ta-exec-sum (compact executive summary), cipher-assay-summary (chemistry-enriched summary). The uppercase enum names CIPHER_PROJECTION and CIPHER are also accepted for this query parameter, including surrounding whitespace. | [optional] 

### Return type

[**BioactivitySummaryProjectionResponse**](BioactivitySummaryProjectionResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Search result wrapper |  -  |
| **400** | Validation error |  -  |
| **500** | Internal server error |  -  |

# **hazard_search_minimum_bioactivity_by_cichem_id**
> MinimumBioactivitySearchResponse hazard_search_minimum_bioactivity_by_cichem_id(cichem_id)

Search minimum bioactivity by CIChem id

Returns minimum bioactivity records for the given CIChem checksum chemical identifier.

### Example
```R
library(chemicalinsights)

# Search minimum bioactivity by CIChem id
#
# prepare function argument(s)
var_cichem_id <- "CICHEM000201822" # character | CIChem checksum chemical identifier

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_assay_bioactivity_api$hazard_search_minimum_bioactivity_by_cichem_id(var_cichem_id, data_file = "result.txt"),
             api_instance$hazard_assay_bioactivity_api$hazard_search_minimum_bioactivity_by_cichem_id(var_cichem_id),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_search_minimum_bioactivity_by_cichem_id`:")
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
 **cichem_id** | **character**| CIChem checksum chemical identifier | 

### Return type

[**MinimumBioactivitySearchResponse**](MinimumBioactivitySearchResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Search result wrapper |  -  |
| **400** | Validation error |  -  |
| **500** | Internal server error |  -  |

