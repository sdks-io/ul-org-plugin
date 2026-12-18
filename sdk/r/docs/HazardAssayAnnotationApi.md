# HazardAssayAnnotationApi

All URIs are relative to *https://api.chemicalinsights.ul.org*

Method | HTTP request | Description
------------- | ------------- | -------------
[**hazard_list_assay_annotation**](HazardAssayAnnotationApi.md#hazard_list_assay_annotation) | **GET** /hazard/targeted-assays/assay-annotation | List Assay Annotation records
[**hazard_list_assay_list**](HazardAssayAnnotationApi.md#hazard_list_assay_list) | **GET** /hazard/targeted-assays/assay-lists | List Assay Lists records
[**hazard_search_assay_annotation_by_aeid**](HazardAssayAnnotationApi.md#hazard_search_assay_annotation_by_aeid) | **GET** /hazard/targeted-assays/assay-annotation/search/by-aeid/{aeid} | Search assay annotations by aeid
[**hazard_search_assay_annotation_by_assay_name**](HazardAssayAnnotationApi.md#hazard_search_assay_annotation_by_assay_name) | **GET** /hazard/targeted-assays/assay-annotation/search/by-assay-name/{assayName} | Search assay annotations by assay name
[**hazard_search_assay_annotation_by_ncbi_taxon_id**](HazardAssayAnnotationApi.md#hazard_search_assay_annotation_by_ncbi_taxon_id) | **GET** /hazard/targeted-assays/assay-annotation/search/by-ncbi-taxon-id/{ncbiTaxonId} | Search assay annotations by NCBI taxon id
[**hazard_search_assay_annotation_by_official_symbol**](HazardAssayAnnotationApi.md#hazard_search_assay_annotation_by_official_symbol) | **GET** /hazard/targeted-assays/assay-annotation/search/by-official-symbol/{symbol} | Search assay annotations by official gene symbol
[**hazard_search_assay_annotation_by_tissue**](HazardAssayAnnotationApi.md#hazard_search_assay_annotation_by_tissue) | **GET** /hazard/targeted-assays/assay-annotation/search/by-tissue/{tissue} | Search assay annotations by tissue
[**hazard_search_assay_list_by_aeid**](HazardAssayAnnotationApi.md#hazard_search_assay_list_by_aeid) | **GET** /hazard/targeted-assays/assay-lists/search/by-aeid/{aeid} | Search assay lists by aeid
[**hazard_search_assay_list_by_name**](HazardAssayAnnotationApi.md#hazard_search_assay_list_by_name) | **GET** /hazard/targeted-assays/assay-lists/search/by-name/{name} | Search assay lists by name


# **hazard_list_assay_annotation**
> AssayAnnotationListResponse hazard_list_assay_annotation(limit = 1000, next_cursor = var.next_cursor)

List Assay Annotation records

Returns full Assay Annotation records ordered by id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

### Example
```R
library(chemicalinsights)

# List Assay Annotation records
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
             # api_instance$hazard_assay_annotation_api$hazard_list_assay_annotation(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$hazard_assay_annotation_api$hazard_list_assay_annotation(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_list_assay_annotation`:")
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

[**AssayAnnotationListResponse**](AssayAnnotationListResponse.md)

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

# **hazard_list_assay_list**
> AssayListListResponse hazard_list_assay_list(limit = 1000, next_cursor = var.next_cursor)

List Assay Lists records

Returns full Assay Lists records ordered by id, using keyset pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

### Example
```R
library(chemicalinsights)

# List Assay Lists records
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
             # api_instance$hazard_assay_annotation_api$hazard_list_assay_list(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$hazard_assay_annotation_api$hazard_list_assay_list(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_list_assay_list`:")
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

[**AssayListListResponse**](AssayListListResponse.md)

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

# **hazard_search_assay_annotation_by_aeid**
> AssayAnnotationSearchResponse hazard_search_assay_annotation_by_aeid(aeid)

Search assay annotations by aeid

Returns assay annotation records for an invitrodb assay endpoint id (aeid).

### Example
```R
library(chemicalinsights)

# Search assay annotations by aeid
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
             # api_instance$hazard_assay_annotation_api$hazard_search_assay_annotation_by_aeid(var_aeid, data_file = "result.txt"),
             api_instance$hazard_assay_annotation_api$hazard_search_assay_annotation_by_aeid(var_aeid),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_search_assay_annotation_by_aeid`:")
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

[**AssayAnnotationSearchResponse**](AssayAnnotationSearchResponse.md)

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

# **hazard_search_assay_annotation_by_assay_name**
> AssayAnnotationSearchResponse hazard_search_assay_annotation_by_assay_name(assay_name)

Search assay annotations by assay name

Returns assay annotation records matching a human-readable assay name (case-insensitive).

### Example
```R
library(chemicalinsights)

# Search assay annotations by assay name
#
# prepare function argument(s)
var_assay_name <- "TOX21_AChE_Fluor_Antagonist" # character | Human-readable assay name (case-insensitive)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_assay_annotation_api$hazard_search_assay_annotation_by_assay_name(var_assay_name, data_file = "result.txt"),
             api_instance$hazard_assay_annotation_api$hazard_search_assay_annotation_by_assay_name(var_assay_name),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_search_assay_annotation_by_assay_name`:")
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
 **assay_name** | **character**| Human-readable assay name (case-insensitive) | 

### Return type

[**AssayAnnotationSearchResponse**](AssayAnnotationSearchResponse.md)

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

# **hazard_search_assay_annotation_by_ncbi_taxon_id**
> AssayAnnotationSearchResponse hazard_search_assay_annotation_by_ncbi_taxon_id(ncbi_taxon_id)

Search assay annotations by NCBI taxon id

Returns assay annotation records for a NCBI taxonomy id of the assay organism.

### Example
```R
library(chemicalinsights)

# Search assay annotations by NCBI taxon id
#
# prepare function argument(s)
var_ncbi_taxon_id <- 9606 # integer | NCBI taxonomy id of the assay organism

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_assay_annotation_api$hazard_search_assay_annotation_by_ncbi_taxon_id(var_ncbi_taxon_id, data_file = "result.txt"),
             api_instance$hazard_assay_annotation_api$hazard_search_assay_annotation_by_ncbi_taxon_id(var_ncbi_taxon_id),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_search_assay_annotation_by_ncbi_taxon_id`:")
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
 **ncbi_taxon_id** | **integer**| NCBI taxonomy id of the assay organism | 

### Return type

[**AssayAnnotationSearchResponse**](AssayAnnotationSearchResponse.md)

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

# **hazard_search_assay_annotation_by_official_symbol**
> AssayAnnotationSearchResponse hazard_search_assay_annotation_by_official_symbol(symbol)

Search assay annotations by official gene symbol

Returns assay annotation records whose semicolon-delimited official gene symbol list contains the given symbol (case-insensitive, partial match).

### Example
```R
library(chemicalinsights)

# Search assay annotations by official gene symbol
#
# prepare function argument(s)
var_symbol <- "ACHE" # character | Official gene symbol to search for within the semicolon-delimited gene symbol list (case-insensitive, partial match)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_assay_annotation_api$hazard_search_assay_annotation_by_official_symbol(var_symbol, data_file = "result.txt"),
             api_instance$hazard_assay_annotation_api$hazard_search_assay_annotation_by_official_symbol(var_symbol),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_search_assay_annotation_by_official_symbol`:")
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
 **symbol** | **character**| Official gene symbol to search for within the semicolon-delimited gene symbol list (case-insensitive, partial match) | 

### Return type

[**AssayAnnotationSearchResponse**](AssayAnnotationSearchResponse.md)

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

# **hazard_search_assay_annotation_by_tissue**
> AssayAnnotationSearchResponse hazard_search_assay_annotation_by_tissue(tissue)

Search assay annotations by tissue

Returns assay annotation records matching a tissue of origin (case-insensitive).

### Example
```R
library(chemicalinsights)

# Search assay annotations by tissue
#
# prepare function argument(s)
var_tissue <- "bone" # character | Tissue of origin for the assay system (case-insensitive)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_assay_annotation_api$hazard_search_assay_annotation_by_tissue(var_tissue, data_file = "result.txt"),
             api_instance$hazard_assay_annotation_api$hazard_search_assay_annotation_by_tissue(var_tissue),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_search_assay_annotation_by_tissue`:")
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
 **tissue** | **character**| Tissue of origin for the assay system (case-insensitive) | 

### Return type

[**AssayAnnotationSearchResponse**](AssayAnnotationSearchResponse.md)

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

# **hazard_search_assay_list_by_aeid**
> AssayListSearchResponse hazard_search_assay_list_by_aeid(aeid)

Search assay lists by aeid

Returns assay list records containing an invitrodb assay endpoint id (aeid).

### Example
```R
library(chemicalinsights)

# Search assay lists by aeid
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
             # api_instance$hazard_assay_annotation_api$hazard_search_assay_list_by_aeid(var_aeid, data_file = "result.txt"),
             api_instance$hazard_assay_annotation_api$hazard_search_assay_list_by_aeid(var_aeid),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_search_assay_list_by_aeid`:")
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

[**AssayListSearchResponse**](AssayListSearchResponse.md)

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

# **hazard_search_assay_list_by_name**
> AssayListSearchResponse hazard_search_assay_list_by_name(name)

Search assay lists by name

Returns assay list records matching an assay collection (list) name (case-insensitive).

### Example
```R
library(chemicalinsights)

# Search assay lists by name
#
# prepare function argument(s)
var_name <- "Developmental Toxicity" # character | Assay collection (list) name (case-insensitive)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$hazard_assay_annotation_api$hazard_search_assay_list_by_name(var_name, data_file = "result.txt"),
             api_instance$hazard_assay_annotation_api$hazard_search_assay_list_by_name(var_name),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `hazard_search_assay_list_by_name`:")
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
 **name** | **character**| Assay collection (list) name (case-insensitive) | 

### Return type

[**AssayListSearchResponse**](AssayListSearchResponse.md)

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

