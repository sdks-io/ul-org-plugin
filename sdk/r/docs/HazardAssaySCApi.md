# HazardAssaySCApi

All URIs are relative to *https://api.chemicalinsights.ul.org*

Method | HTTP request | Description
------------- | ------------- | -------------
[**hazard_list_sc_all_data**](HazardAssaySCApi.md#hazard_list_sc_all_data) | **GET** /hazard/targeted-assays/bioactivity/sc | List Sc All Data records
[**hazard_list_sc_representative_sample**](HazardAssaySCApi.md#hazard_list_sc_representative_sample) | **GET** /hazard/targeted-assays/bioactivity/sc/representative | List Sc Representative Sample records
[**hazard_list_sc_summary**](HazardAssaySCApi.md#hazard_list_sc_summary) | **GET** /hazard/targeted-assays/bioactivity/sc/summary | List Sc Bioactivity Summary records
[**hazard_list_sc_summary_assay_list**](HazardAssaySCApi.md#hazard_list_sc_summary_assay_list) | **GET** /hazard/targeted-assays/bioactivity/sc/summary/assay-list | List Sc Bioactivity Summary By Assay List records
[**hazard_search_sc_all_data_by_aeid**](HazardAssaySCApi.md#hazard_search_sc_all_data_by_aeid) | **GET** /hazard/targeted-assays/bioactivity/sc/search/by-aeid/{aeid} | Search sc all data by aeid
[**hazard_search_sc_all_data_by_cichem_id**](HazardAssaySCApi.md#hazard_search_sc_all_data_by_cichem_id) | **GET** /hazard/targeted-assays/bioactivity/sc/search/by-cichem-id/{cichemId} | Search sc all data by CIChem id
[**hazard_search_sc_representative_sample_by_aeid**](HazardAssaySCApi.md#hazard_search_sc_representative_sample_by_aeid) | **GET** /hazard/targeted-assays/bioactivity/sc/representative/search/by-aeid/{aeid} | Search sc representative sample by aeid
[**hazard_search_sc_representative_sample_by_cichem_id**](HazardAssaySCApi.md#hazard_search_sc_representative_sample_by_cichem_id) | **GET** /hazard/targeted-assays/bioactivity/sc/representative/search/by-cichem-id/{cichemId} | Search sc representative sample by CIChem id
[**hazard_search_sc_summary_assay_list_by_cichem_id**](HazardAssaySCApi.md#hazard_search_sc_summary_assay_list_by_cichem_id) | **GET** /hazard/targeted-assays/bioactivity/sc/summary/assay-list/search/by-cichem-id/{cichemId} | Search sc bioactivity summary by assay list by CIChem id
[**hazard_search_sc_summary_assay_list_by_id**](HazardAssaySCApi.md#hazard_search_sc_summary_assay_list_by_id) | **GET** /hazard/targeted-assays/bioactivity/sc/summary/assay-list/search/by-assay-list-id/{assayListId} | Search sc bioactivity summary by assay list by assay list id
[**hazard_search_sc_summary_assay_list_by_name**](HazardAssaySCApi.md#hazard_search_sc_summary_assay_list_by_name) | **GET** /hazard/targeted-assays/bioactivity/sc/summary/assay-list/search/by-assay-list-name/{assayListName} | Search sc bioactivity summary by assay list by assay list name
[**hazard_search_sc_summary_by_cichem_id**](HazardAssaySCApi.md#hazard_search_sc_summary_by_cichem_id) | **GET** /hazard/targeted-assays/bioactivity/sc/summary/search/by-cichem-id/{cichemId} | Search sc bioactivity summary by CIChem id


# **hazard_list_sc_all_data**
> ScAllDataListResponse hazard_list_sc_all_data(limit = 1000, next_cursor = var.next_cursor)

List Sc All Data records

Returns full Sc All Data records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

### Example
```R
library(chemicalinsights)

# List Sc All Data records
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
             # api_instance$hazard_assay_sc_api$hazard_list_sc_all_data(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$hazard_assay_sc_api$hazard_list_sc_all_data(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_list_sc_all_data`:")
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

[**ScAllDataListResponse**](ScAllDataListResponse.md)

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

# **hazard_list_sc_representative_sample**
> ScRepresentativeSampleListResponse hazard_list_sc_representative_sample(limit = 1000, next_cursor = var.next_cursor)

List Sc Representative Sample records

Returns full Sc Representative Sample records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

### Example
```R
library(chemicalinsights)

# List Sc Representative Sample records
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
             # api_instance$hazard_assay_sc_api$hazard_list_sc_representative_sample(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$hazard_assay_sc_api$hazard_list_sc_representative_sample(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_list_sc_representative_sample`:")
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

[**ScRepresentativeSampleListResponse**](ScRepresentativeSampleListResponse.md)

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

# **hazard_list_sc_summary**
> ScSummaryListResponse hazard_list_sc_summary(limit = 1000, next_cursor = var.next_cursor)

List Sc Bioactivity Summary records

Returns full Sc Bioactivity Summary records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

### Example
```R
library(chemicalinsights)

# List Sc Bioactivity Summary records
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
             # api_instance$hazard_assay_sc_api$hazard_list_sc_summary(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$hazard_assay_sc_api$hazard_list_sc_summary(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_list_sc_summary`:")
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

[**ScSummaryListResponse**](ScSummaryListResponse.md)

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

# **hazard_list_sc_summary_assay_list**
> ScSummaryAssayListListResponse hazard_list_sc_summary_assay_list(limit = 1000, next_cursor = var.next_cursor)

List Sc Bioactivity Summary By Assay List records

Returns full Sc Bioactivity Summary By Assay List records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

### Example
```R
library(chemicalinsights)

# List Sc Bioactivity Summary By Assay List records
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
             # api_instance$hazard_assay_sc_api$hazard_list_sc_summary_assay_list(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$hazard_assay_sc_api$hazard_list_sc_summary_assay_list(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_list_sc_summary_assay_list`:")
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

[**ScSummaryAssayListListResponse**](ScSummaryAssayListListResponse.md)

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

# **hazard_search_sc_all_data_by_aeid**
> ScAllDataSearchResponse hazard_search_sc_all_data_by_aeid(aeid)

Search sc all data by aeid

Returns sc all data records for the given invitrodb assay endpoint id (aeid).

### Example
```R
library(chemicalinsights)

# Search sc all data by aeid
#
# prepare function argument(s)
var_aeid <- 69 # integer | invitrodb assay endpoint id (aeid)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_assay_sc_api$hazard_search_sc_all_data_by_aeid(var_aeid, data_file = "result.txt"),
             api_instance$hazard_assay_sc_api$hazard_search_sc_all_data_by_aeid(var_aeid),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_search_sc_all_data_by_aeid`:")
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

[**ScAllDataSearchResponse**](ScAllDataSearchResponse.md)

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

# **hazard_search_sc_all_data_by_cichem_id**
> ScAllDataSearchResponse hazard_search_sc_all_data_by_cichem_id(cichem_id)

Search sc all data by CIChem id

Returns sc all data records for the given CIChem checksum chemical identifier.

### Example
```R
library(chemicalinsights)

# Search sc all data by CIChem id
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
             # api_instance$hazard_assay_sc_api$hazard_search_sc_all_data_by_cichem_id(var_cichem_id, data_file = "result.txt"),
             api_instance$hazard_assay_sc_api$hazard_search_sc_all_data_by_cichem_id(var_cichem_id),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_search_sc_all_data_by_cichem_id`:")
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

[**ScAllDataSearchResponse**](ScAllDataSearchResponse.md)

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

# **hazard_search_sc_representative_sample_by_aeid**
> ScRepresentativeSampleSearchResponse hazard_search_sc_representative_sample_by_aeid(aeid)

Search sc representative sample by aeid

Returns sc representative sample records for the given invitrodb assay endpoint id (aeid).

### Example
```R
library(chemicalinsights)

# Search sc representative sample by aeid
#
# prepare function argument(s)
var_aeid <- 63 # integer | invitrodb assay endpoint id (aeid)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_assay_sc_api$hazard_search_sc_representative_sample_by_aeid(var_aeid, data_file = "result.txt"),
             api_instance$hazard_assay_sc_api$hazard_search_sc_representative_sample_by_aeid(var_aeid),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_search_sc_representative_sample_by_aeid`:")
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

[**ScRepresentativeSampleSearchResponse**](ScRepresentativeSampleSearchResponse.md)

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

# **hazard_search_sc_representative_sample_by_cichem_id**
> ScRepresentativeSampleSearchResponse hazard_search_sc_representative_sample_by_cichem_id(cichem_id)

Search sc representative sample by CIChem id

Returns sc representative sample records for the given CIChem checksum chemical identifier.

### Example
```R
library(chemicalinsights)

# Search sc representative sample by CIChem id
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
             # api_instance$hazard_assay_sc_api$hazard_search_sc_representative_sample_by_cichem_id(var_cichem_id, data_file = "result.txt"),
             api_instance$hazard_assay_sc_api$hazard_search_sc_representative_sample_by_cichem_id(var_cichem_id),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_search_sc_representative_sample_by_cichem_id`:")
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

[**ScRepresentativeSampleSearchResponse**](ScRepresentativeSampleSearchResponse.md)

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

# **hazard_search_sc_summary_assay_list_by_cichem_id**
> ScSummaryAssayListSearchResponse hazard_search_sc_summary_assay_list_by_cichem_id(cichem_id)

Search sc bioactivity summary by assay list by CIChem id

Returns sc bioactivity summary by assay list records for the given CIChem checksum chemical identifier (exact match).

### Example
```R
library(chemicalinsights)

# Search sc bioactivity summary by assay list by CIChem id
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
             # api_instance$hazard_assay_sc_api$hazard_search_sc_summary_assay_list_by_cichem_id(var_cichem_id, data_file = "result.txt"),
             api_instance$hazard_assay_sc_api$hazard_search_sc_summary_assay_list_by_cichem_id(var_cichem_id),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_search_sc_summary_assay_list_by_cichem_id`:")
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

[**ScSummaryAssayListSearchResponse**](ScSummaryAssayListSearchResponse.md)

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

# **hazard_search_sc_summary_assay_list_by_id**
> ScSummaryAssayListSearchResponse hazard_search_sc_summary_assay_list_by_id(assay_list_id)

Search sc bioactivity summary by assay list by assay list id

Returns sc bioactivity summary by assay list records for the given invitrodb assay list (collection) id (exact match).

### Example
```R
library(chemicalinsights)

# Search sc bioactivity summary by assay list by assay list id
#
# prepare function argument(s)
var_assay_list_id <- 151 # integer | invitrodb assay list (collection) id

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_assay_sc_api$hazard_search_sc_summary_assay_list_by_id(var_assay_list_id, data_file = "result.txt"),
             api_instance$hazard_assay_sc_api$hazard_search_sc_summary_assay_list_by_id(var_assay_list_id),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_search_sc_summary_assay_list_by_id`:")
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
 **assay_list_id** | **integer**| invitrodb assay list (collection) id | 

### Return type

[**ScSummaryAssayListSearchResponse**](ScSummaryAssayListSearchResponse.md)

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

# **hazard_search_sc_summary_assay_list_by_name**
> ScSummaryAssayListSearchResponse hazard_search_sc_summary_assay_list_by_name(assay_list_name)

Search sc bioactivity summary by assay list by assay list name

Returns sc bioactivity summary by assay list records whose assay collection (list) name contains the given value, using a case-insensitive partial match (ILIKE).

### Example
```R
library(chemicalinsights)

# Search sc bioactivity summary by assay list by assay list name
#
# prepare function argument(s)
var_assay_list_name <- "ToxCast ER" # character | Assay collection (list) name search term (case-insensitive partial match)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_assay_sc_api$hazard_search_sc_summary_assay_list_by_name(var_assay_list_name, data_file = "result.txt"),
             api_instance$hazard_assay_sc_api$hazard_search_sc_summary_assay_list_by_name(var_assay_list_name),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_search_sc_summary_assay_list_by_name`:")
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
 **assay_list_name** | **character**| Assay collection (list) name search term (case-insensitive partial match) | 

### Return type

[**ScSummaryAssayListSearchResponse**](ScSummaryAssayListSearchResponse.md)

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

# **hazard_search_sc_summary_by_cichem_id**
> ScSummarySearchResponse hazard_search_sc_summary_by_cichem_id(cichem_id)

Search sc bioactivity summary by CIChem id

Returns sc bioactivity summary records for the given CIChem checksum chemical identifier.

### Example
```R
library(chemicalinsights)

# Search sc bioactivity summary by CIChem id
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
             # api_instance$hazard_assay_sc_api$hazard_search_sc_summary_by_cichem_id(var_cichem_id, data_file = "result.txt"),
             api_instance$hazard_assay_sc_api$hazard_search_sc_summary_by_cichem_id(var_cichem_id),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_search_sc_summary_by_cichem_id`:")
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

[**ScSummarySearchResponse**](ScSummarySearchResponse.md)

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

