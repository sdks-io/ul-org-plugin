# HazardAssayMCApi

All URIs are relative to *https://api.chemicalinsights.ul.org*

Method | HTTP request | Description
------------- | ------------- | -------------
[**hazard_list_mc_all_data**](HazardAssayMCApi.md#hazard_list_mc_all_data) | **GET** /hazard/targeted-assays/bioactivity/mc | List Mc All Data records
[**hazard_list_mc_representative_sample**](HazardAssayMCApi.md#hazard_list_mc_representative_sample) | **GET** /hazard/targeted-assays/bioactivity/mc/representative | List Mc Representative Sample records
[**hazard_list_mc_summary**](HazardAssayMCApi.md#hazard_list_mc_summary) | **GET** /hazard/targeted-assays/bioactivity/mc/summary | List mc bioactivity summary records
[**hazard_list_mc_summary_assay_list**](HazardAssayMCApi.md#hazard_list_mc_summary_assay_list) | **GET** /hazard/targeted-assays/bioactivity/mc/summary/assay-list | List Mc Bioactivity Summary By Assay List records
[**hazard_search_mc_all_data_by_aeid**](HazardAssayMCApi.md#hazard_search_mc_all_data_by_aeid) | **GET** /hazard/targeted-assays/bioactivity/mc/search/by-aeid/{aeid} | Search mc all data by aeid
[**hazard_search_mc_all_data_by_cichem_id**](HazardAssayMCApi.md#hazard_search_mc_all_data_by_cichem_id) | **GET** /hazard/targeted-assays/bioactivity/mc/search/by-cichem-id/{cichemId} | Search mc all data by CIChem id
[**hazard_search_mc_representative_sample_by_aeid**](HazardAssayMCApi.md#hazard_search_mc_representative_sample_by_aeid) | **GET** /hazard/targeted-assays/bioactivity/mc/representative/search/by-aeid/{aeid} | Search mc representative sample by aeid
[**hazard_search_mc_representative_sample_by_cichem_id**](HazardAssayMCApi.md#hazard_search_mc_representative_sample_by_cichem_id) | **GET** /hazard/targeted-assays/bioactivity/mc/representative/search/by-cichem-id/{cichemId} | Search mc representative sample by CIChem id
[**hazard_search_mc_summary_assay_list_by_cichem_id**](HazardAssayMCApi.md#hazard_search_mc_summary_assay_list_by_cichem_id) | **GET** /hazard/targeted-assays/bioactivity/mc/summary/assay-list/search/by-cichem-id/{cichemId} | Search mc bioactivity summary by assay list by CIChem id
[**hazard_search_mc_summary_assay_list_by_id**](HazardAssayMCApi.md#hazard_search_mc_summary_assay_list_by_id) | **GET** /hazard/targeted-assays/bioactivity/mc/summary/assay-list/search/by-assay-list-id/{assayListId} | Search mc bioactivity summary by assay list by assay list id
[**hazard_search_mc_summary_assay_list_by_name**](HazardAssayMCApi.md#hazard_search_mc_summary_assay_list_by_name) | **GET** /hazard/targeted-assays/bioactivity/mc/summary/assay-list/search/by-assay-list-name/{assayListName} | Search mc bioactivity summary by assay list by assay list name
[**hazard_search_mc_summary_by_cichem_id**](HazardAssayMCApi.md#hazard_search_mc_summary_by_cichem_id) | **GET** /hazard/targeted-assays/bioactivity/mc/summary/search/by-cichem-id/{cichemId} | Search mc bioactivity summary by CIChem id


# **hazard_list_mc_all_data**
> McAllDataListResponse hazard_list_mc_all_data(limit = 1000, next_cursor = var.next_cursor)

List Mc All Data records

Returns full Mc All Data records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

### Example
```R
library(chemicalinsights)

# List Mc All Data records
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
             # api_instance$hazard_assay_mc_api$hazard_list_mc_all_data(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$hazard_assay_mc_api$hazard_list_mc_all_data(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_list_mc_all_data`:")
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

[**McAllDataListResponse**](McAllDataListResponse.md)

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

# **hazard_list_mc_representative_sample**
> McRepresentativeSampleListResponse hazard_list_mc_representative_sample(limit = 1000, next_cursor = var.next_cursor)

List Mc Representative Sample records

Returns full Mc Representative Sample records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

### Example
```R
library(chemicalinsights)

# List Mc Representative Sample records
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
             # api_instance$hazard_assay_mc_api$hazard_list_mc_representative_sample(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$hazard_assay_mc_api$hazard_list_mc_representative_sample(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_list_mc_representative_sample`:")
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

[**McRepresentativeSampleListResponse**](McRepresentativeSampleListResponse.md)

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

# **hazard_list_mc_summary**
> McSummaryProjectionResponse hazard_list_mc_summary(projection = var.projection, limit = 1000, next_cursor = var.next_cursor)

List mc bioactivity summary records

Without a projection parameter, returns full mc bioactivity summary records ordered by cichem_id and id, using keyset pagination (limit, nextCursor); total is the page size and traversal is not a snapshot. When a projection parameter is supplied, returns all records without pagination using `cipher-mc-sum-med-ac50` (cichem/DTXSID, median AC50, log10 median AC50). page, size and sort are not supported.

### Example
```R
library(chemicalinsights)

# List mc bioactivity summary records
#
# prepare function argument(s)
var_projection <- McSummaryProjection$new() # McSummaryProjection | Response projection. When omitted, the paginated full list is returned. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. A whitespace-only projection is treated as omitted. (Optional)
var_limit <- 1000 # integer | Maximum records per page (1–10000; default 1000). Only applies when projection is not supplied. (Optional)
var_next_cursor <- "next_cursor_example" # character | Opaque cursor returned by the preceding page. Only applies when projection is not supplied. (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_assay_mc_api$hazard_list_mc_summary(projection = var_projection, limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$hazard_assay_mc_api$hazard_list_mc_summary(projection = var_projection, limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_list_mc_summary`:")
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
 **projection** | [**McSummaryProjection**](.md)| Response projection. When omitted, the paginated full list is returned. The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. A whitespace-only projection is treated as omitted. | [optional] 
 **limit** | **integer**| Maximum records per page (1–10000; default 1000). Only applies when projection is not supplied. | [optional] [default to 1000]
 **next_cursor** | **character**| Opaque cursor returned by the preceding page. Only applies when projection is not supplied. | [optional] 

### Return type

[**McSummaryProjectionResponse**](McSummaryProjectionResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Keyset page (no projection) or cipher-mc-sum-med-ac50 search result wrapper (with projection) |  -  |
| **400** | Validation error |  -  |
| **500** | Internal server error |  -  |

# **hazard_list_mc_summary_assay_list**
> McSummaryAssayListListResponse hazard_list_mc_summary_assay_list(limit = 1000, next_cursor = var.next_cursor)

List Mc Bioactivity Summary By Assay List records

Returns full Mc Bioactivity Summary By Assay List records ordered by cichem_id and id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

### Example
```R
library(chemicalinsights)

# List Mc Bioactivity Summary By Assay List records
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
             # api_instance$hazard_assay_mc_api$hazard_list_mc_summary_assay_list(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$hazard_assay_mc_api$hazard_list_mc_summary_assay_list(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_list_mc_summary_assay_list`:")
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

[**McSummaryAssayListListResponse**](McSummaryAssayListListResponse.md)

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

# **hazard_search_mc_all_data_by_aeid**
> McAllDataSearchResponse hazard_search_mc_all_data_by_aeid(aeid)

Search mc all data by aeid

Returns mc all data records for the given invitrodb assay endpoint id (aeid).

### Example
```R
library(chemicalinsights)

# Search mc all data by aeid
#
# prepare function argument(s)
var_aeid <- 1378 # integer | invitrodb assay endpoint id (aeid)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_assay_mc_api$hazard_search_mc_all_data_by_aeid(var_aeid, data_file = "result.txt"),
             api_instance$hazard_assay_mc_api$hazard_search_mc_all_data_by_aeid(var_aeid),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_search_mc_all_data_by_aeid`:")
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

[**McAllDataSearchResponse**](McAllDataSearchResponse.md)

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

# **hazard_search_mc_all_data_by_cichem_id**
> McAllDataSearchResponse hazard_search_mc_all_data_by_cichem_id(cichem_id)

Search mc all data by CIChem id

Returns mc all data records for the given CIChem checksum chemical identifier.

### Example
```R
library(chemicalinsights)

# Search mc all data by CIChem id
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
             # api_instance$hazard_assay_mc_api$hazard_search_mc_all_data_by_cichem_id(var_cichem_id, data_file = "result.txt"),
             api_instance$hazard_assay_mc_api$hazard_search_mc_all_data_by_cichem_id(var_cichem_id),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_search_mc_all_data_by_cichem_id`:")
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

[**McAllDataSearchResponse**](McAllDataSearchResponse.md)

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

# **hazard_search_mc_representative_sample_by_aeid**
> McRepresentativeSampleSearchResponse hazard_search_mc_representative_sample_by_aeid(aeid)

Search mc representative sample by aeid

Returns mc representative sample records for the given invitrodb assay endpoint id (aeid).

### Example
```R
library(chemicalinsights)

# Search mc representative sample by aeid
#
# prepare function argument(s)
var_aeid <- 1378 # integer | invitrodb assay endpoint id (aeid)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_assay_mc_api$hazard_search_mc_representative_sample_by_aeid(var_aeid, data_file = "result.txt"),
             api_instance$hazard_assay_mc_api$hazard_search_mc_representative_sample_by_aeid(var_aeid),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_search_mc_representative_sample_by_aeid`:")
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

[**McRepresentativeSampleSearchResponse**](McRepresentativeSampleSearchResponse.md)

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

# **hazard_search_mc_representative_sample_by_cichem_id**
> McRepresentativeSampleProjectionResponse hazard_search_mc_representative_sample_by_cichem_id(cichem_id, projection = var.projection)

Search mc representative sample by CIChem id

Returns mc representative sample records for the given CIChem checksum chemical identifier. Supports 'detail' (default, all columns) and 'cipher-mbc-dist-histo' (active-hit AC50 potency, compact) projections.

### Example
```R
library(chemicalinsights)

# Search mc representative sample by CIChem id
#
# prepare function argument(s)
var_cichem_id <- "CICHEM000201822" # character | CIChem checksum chemical identifier
var_projection <- McRepresentativeSampleProjection$new() # McRepresentativeSampleProjection | Response projection. Allowed values: detail (default, all columns), cipher-mbc-dist-histo (active-hit AC50 potency, compact). The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_assay_mc_api$hazard_search_mc_representative_sample_by_cichem_id(var_cichem_id, projection = var_projection, data_file = "result.txt"),
             api_instance$hazard_assay_mc_api$hazard_search_mc_representative_sample_by_cichem_id(var_cichem_id, projection = var_projection),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_search_mc_representative_sample_by_cichem_id`:")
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
 **projection** | [**McRepresentativeSampleProjection**](.md)| Response projection. Allowed values: detail (default, all columns), cipher-mbc-dist-histo (active-hit AC50 potency, compact). The uppercase enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. | [optional] 

### Return type

[**McRepresentativeSampleProjectionResponse**](McRepresentativeSampleProjectionResponse.md)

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

# **hazard_search_mc_summary_assay_list_by_cichem_id**
> McSummaryAssayListSearchResponse hazard_search_mc_summary_assay_list_by_cichem_id(cichem_id)

Search mc bioactivity summary by assay list by CIChem id

Returns mc bioactivity summary by assay list records for the given CIChem checksum chemical identifier (exact match).

### Example
```R
library(chemicalinsights)

# Search mc bioactivity summary by assay list by CIChem id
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
             # api_instance$hazard_assay_mc_api$hazard_search_mc_summary_assay_list_by_cichem_id(var_cichem_id, data_file = "result.txt"),
             api_instance$hazard_assay_mc_api$hazard_search_mc_summary_assay_list_by_cichem_id(var_cichem_id),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_search_mc_summary_assay_list_by_cichem_id`:")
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

[**McSummaryAssayListSearchResponse**](McSummaryAssayListSearchResponse.md)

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

# **hazard_search_mc_summary_assay_list_by_id**
> McSummaryAssayListSearchResponse hazard_search_mc_summary_assay_list_by_id(assay_list_id)

Search mc bioactivity summary by assay list by assay list id

Returns mc bioactivity summary by assay list records for the given invitrodb assay list (collection) id (exact match).

### Example
```R
library(chemicalinsights)

# Search mc bioactivity summary by assay list by assay list id
#
# prepare function argument(s)
var_assay_list_id <- 158 # integer | invitrodb assay list (collection) id

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_assay_mc_api$hazard_search_mc_summary_assay_list_by_id(var_assay_list_id, data_file = "result.txt"),
             api_instance$hazard_assay_mc_api$hazard_search_mc_summary_assay_list_by_id(var_assay_list_id),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_search_mc_summary_assay_list_by_id`:")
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

[**McSummaryAssayListSearchResponse**](McSummaryAssayListSearchResponse.md)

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

# **hazard_search_mc_summary_assay_list_by_name**
> McSummaryAssayListSearchResponse hazard_search_mc_summary_assay_list_by_name(assay_list_name)

Search mc bioactivity summary by assay list by assay list name

Returns mc bioactivity summary by assay list records whose assay collection (list) name contains the given value, using a case-insensitive partial match (ILIKE).

### Example
```R
library(chemicalinsights)

# Search mc bioactivity summary by assay list by assay list name
#
# prepare function argument(s)
var_assay_list_name <- "Cardiotoxicity" # character | Assay collection (list) name search term (case-insensitive partial match)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_assay_mc_api$hazard_search_mc_summary_assay_list_by_name(var_assay_list_name, data_file = "result.txt"),
             api_instance$hazard_assay_mc_api$hazard_search_mc_summary_assay_list_by_name(var_assay_list_name),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_search_mc_summary_assay_list_by_name`:")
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

[**McSummaryAssayListSearchResponse**](McSummaryAssayListSearchResponse.md)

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

# **hazard_search_mc_summary_by_cichem_id**
> McSummarySearchResponse hazard_search_mc_summary_by_cichem_id(cichem_id)

Search mc bioactivity summary by CIChem id

Returns mc bioactivity summary records for the given CIChem checksum chemical identifier.

### Example
```R
library(chemicalinsights)

# Search mc bioactivity summary by CIChem id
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
             # api_instance$hazard_assay_mc_api$hazard_search_mc_summary_by_cichem_id(var_cichem_id, data_file = "result.txt"),
             api_instance$hazard_assay_mc_api$hazard_search_mc_summary_by_cichem_id(var_cichem_id),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_search_mc_summary_by_cichem_id`:")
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

[**McSummarySearchResponse**](McSummarySearchResponse.md)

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

