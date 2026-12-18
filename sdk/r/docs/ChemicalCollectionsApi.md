# ChemicalCollectionsApi

All URIs are relative to *https://api.chemicalinsights.ul.org*

Method | HTTP request | Description
------------- | ------------- | -------------
[**chemical_batch_search_collection_by_id**](ChemicalCollectionsApi.md#chemical_batch_search_collection_by_id) | **POST** /chemical/collections/search/by-id | Search collection by collection id using request body
[**chemical_batch_search_collection_by_name**](ChemicalCollectionsApi.md#chemical_batch_search_collection_by_name) | **POST** /chemical/collections/search/by-name | Search collection by name using request body
[**chemical_batch_search_collection_chemical_by_collection_groups**](ChemicalCollectionsApi.md#chemical_batch_search_collection_chemical_by_collection_groups) | **POST** /chemical/collection/chemicals/integrate | Integrate chemicals across collection groups
[**chemical_get_collection_by_id**](ChemicalCollectionsApi.md#chemical_get_collection_by_id) | **GET** /chemical/collections/search/by-id/{id} | Search collection by collection id
[**chemical_list_collection**](ChemicalCollectionsApi.md#chemical_list_collection) | **GET** /chemical/collections | Get collection catalog
[**chemical_list_collection_chemical**](ChemicalCollectionsApi.md#chemical_list_collection_chemical) | **GET** /chemical/collection/chemicals | List collection-chemical links
[**chemical_search_collection_by_name**](ChemicalCollectionsApi.md#chemical_search_collection_by_name) | **GET** /chemical/collections/search/by-name/{name} | Search collection by name
[**chemical_search_collection_chemical_by_cichem_id**](ChemicalCollectionsApi.md#chemical_search_collection_chemical_by_cichem_id) | **GET** /chemical/collection/chemicals/search/by-cichem-id/{cichemId} | Search collection chemicals by cichem id
[**chemical_search_collection_chemical_by_collection_id**](ChemicalCollectionsApi.md#chemical_search_collection_chemical_by_collection_id) | **GET** /chemical/collection/chemicals/search/by-collection-id/{collectionId} | Search collection chemicals by collection id


# **chemical_batch_search_collection_by_id**
> ChemicalCollectionFullResponse chemical_batch_search_collection_by_id(chemical_collection_by_id_request)

Search collection by collection id using request body

Returns one collection by the public collection identifier stored in collection_id from the request body. Individual collection responses expose the table primary key as id and collection_id as collectionId. Returns all columns.

### Example
```R
library(chemicalinsights)

# Search collection by collection id using request body
#
# prepare function argument(s)
var_chemical_collection_by_id_request <- ChemicalCollectionByIdRequest$new(123) # ChemicalCollectionByIdRequest | By-id search request using the public collection_id value.

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$chemical_collections_api$chemical_batch_search_collection_by_id(var_chemical_collection_by_id_request, data_file = "result.txt"),
             api_instance$chemical_collections_api$chemical_batch_search_collection_by_id(var_chemical_collection_by_id_request),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `chemical_batch_search_collection_by_id`:")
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
 **chemical_collection_by_id_request** | [**ChemicalCollectionByIdRequest**](ChemicalCollectionByIdRequest.md)| By-id search request using the public collection_id value. | 

### Return type

[**ChemicalCollectionFullResponse**](ChemicalCollectionFullResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Lookup result. Returns 200 with an empty body if no record exists for the id. |  -  |
| **400** | Validation error |  -  |
| **413** | Request body exceeds the maximum allowed size. |  -  |
| **415** | Request content type is not supported. |  -  |
| **500** | Unexpected server error. |  -  |

# **chemical_batch_search_collection_by_name**
> ChemicalCollectionFullResponse chemical_batch_search_collection_by_name(chemical_collection_by_name_request)

Search collection by name using request body

Returns one collection by name from request body. Individual collection responses expose the table primary key as id and collection_id as collectionId. Returns all columns.

### Example
```R
library(chemicalinsights)

# Search collection by name using request body
#
# prepare function argument(s)
var_chemical_collection_by_name_request <- ChemicalCollectionByNameRequest$new("name_example") # ChemicalCollectionByNameRequest | By-name search request.

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$chemical_collections_api$chemical_batch_search_collection_by_name(var_chemical_collection_by_name_request, data_file = "result.txt"),
             api_instance$chemical_collections_api$chemical_batch_search_collection_by_name(var_chemical_collection_by_name_request),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `chemical_batch_search_collection_by_name`:")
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
 **chemical_collection_by_name_request** | [**ChemicalCollectionByNameRequest**](ChemicalCollectionByNameRequest.md)| By-name search request. | 

### Return type

[**ChemicalCollectionFullResponse**](ChemicalCollectionFullResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Lookup result. Returns 200 with an empty body if no record exists for the name. |  -  |
| **400** | Validation error |  -  |
| **413** | Request body exceeds the maximum allowed size. |  -  |
| **415** | Request content type is not supported. |  -  |
| **500** | Unexpected server error. |  -  |

# **chemical_batch_search_collection_chemical_by_collection_groups**
> array[CollectionChemicalIntegrateResponse] chemical_batch_search_collection_chemical_by_collection_groups(collection_chemical_integrate_request)

Integrate chemicals across collection groups

Returns chemicals from the union of collection ids within each group and the intersection across groups. Supports up to three groups and five collection ids per group. Empty groups are ignored; zero effective groups and no matches return an empty array.

### Example
```R
library(chemicalinsights)

# Integrate chemicals across collection groups
#
# prepare function argument(s)
var_collection_chemical_integrate_request <- CollectionChemicalIntegrateRequest$new(c(c(123))) # CollectionChemicalIntegrateRequest | Collection groups. Collection ids are unioned within each group and the resulting groups are intersected.

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$chemical_collections_api$chemical_batch_search_collection_chemical_by_collection_groups(var_collection_chemical_integrate_request, data_file = "result.txt"),
             api_instance$chemical_collections_api$chemical_batch_search_collection_chemical_by_collection_groups(var_collection_chemical_integrate_request),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `chemical_batch_search_collection_chemical_by_collection_groups`:")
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
 **collection_chemical_integrate_request** | [**CollectionChemicalIntegrateRequest**](CollectionChemicalIntegrateRequest.md)| Collection groups. Collection ids are unioned within each group and the resulting groups are intersected. | 

### Return type

[**array[CollectionChemicalIntegrateResponse]**](CollectionChemicalIntegrateResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Matching chemical identity rows. Returns an empty array when no effective groups or no rows match. |  -  |
| **400** | Validation error: null collections, more than three groups, more than five ids in a group, or null group/id values. |  -  |
| **413** | Request body exceeds the maximum allowed size. |  -  |
| **415** | Request content type is not supported. |  -  |
| **500** | Unexpected server error. |  -  |

# **chemical_get_collection_by_id**
> ChemicalCollectionFullResponse chemical_get_collection_by_id(id)

Search collection by collection id

Returns one collection by the public collection identifier stored in collection_id. Individual collection responses expose the table primary key as id and collection_id as collectionId. Returns all columns.

### Example
```R
library(chemicalinsights)

# Search collection by collection id
#
# prepare function argument(s)
var_id <- 101 # integer | Public collection identifier backed by the collection_id column

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$chemical_collections_api$chemical_get_collection_by_id(var_id, data_file = "result.txt"),
             api_instance$chemical_collections_api$chemical_get_collection_by_id(var_id),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `chemical_get_collection_by_id`:")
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
 **id** | **integer**| Public collection identifier backed by the collection_id column | 

### Return type

[**ChemicalCollectionFullResponse**](ChemicalCollectionFullResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Lookup result. Returns 200 with an empty body if no record exists for the id. |  -  |
| **400** | Validation error |  -  |
| **500** | Unexpected server error. |  -  |

# **chemical_list_collection**
> ChemicalListCollection200Response chemical_list_collection(projection = var.projection, limit = 1000, next_cursor = var.next_cursor)

Get collection catalog

Individual collection responses expose the table primary key as id and collection_id as collectionId. Without projection, returns a keyset page ordered by internal id, with total equal to the page size. This replaces the former default unpaginated array; use projection=full for the previous behavior. Traversal is not a snapshot. page, size and sort are not supported on the paginated branch. With an explicit projection, returns the existing unpaginated projection array; pagination parameters are ignored. Aggregate histogram projections are summaries and do not expose collection identifiers.

### Example
```R
library(chemicalinsights)

# Get collection catalog
#
# prepare function argument(s)
var_projection <- CollectionCatalogProjection$new() # CollectionCatalogProjection | Case-insensitive response projection. Allowed values: standard, full, cipher-chm-cols-histo, cipher-chm-cols, cipher-exp-cols, cipher-exp-cols-histo, cipher-exp-thmb, cipher-hzd-cols-histo, cipher-hzd-cols, cipher-hzd-thmb, cipher-tk-cols-histo, cipher-tk-cols, cipher-tk-thmb. (Optional)
var_limit <- 1000 # integer | List branch only: maximum records per page (1–10000; default 1000) (Optional)
var_next_cursor <- "next_cursor_example" # character | List branch only: opaque cursor returned by the preceding page (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$chemical_collections_api$chemical_list_collection(projection = var_projection, limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$chemical_collections_api$chemical_list_collection(projection = var_projection, limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `chemical_list_collection`:")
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
 **projection** | [**CollectionCatalogProjection**](.md)| Case-insensitive response projection. Allowed values: standard, full, cipher-chm-cols-histo, cipher-chm-cols, cipher-exp-cols, cipher-exp-cols-histo, cipher-exp-thmb, cipher-hzd-cols-histo, cipher-hzd-cols, cipher-hzd-thmb, cipher-tk-cols-histo, cipher-tk-cols, cipher-tk-thmb. | [optional] 
 **limit** | **integer**| List branch only: maximum records per page (1–10000; default 1000) | [optional] [default to 1000]
 **next_cursor** | **character**| List branch only: opaque cursor returned by the preceding page | [optional] 

### Return type

[**ChemicalListCollection200Response**](chemicalListCollection_200_response.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Paginated object without projection, or unpaginated array with projection. |  -  |
| **400** | Validation error |  -  |
| **500** | Unexpected server error |  -  |

# **chemical_list_collection_chemical**
> CollectionChemicalListResponse chemical_list_collection_chemical(limit = 1000, next_cursor = var.next_cursor)

List collection-chemical links

Returns link records ordered by internal id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

### Example
```R
library(chemicalinsights)

# List collection-chemical links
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
             # api_instance$chemical_collections_api$chemical_list_collection_chemical(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$chemical_collections_api$chemical_list_collection_chemical(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `chemical_list_collection_chemical`:")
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

[**CollectionChemicalListResponse**](CollectionChemicalListResponse.md)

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

# **chemical_search_collection_by_name**
> ChemicalCollectionFullResponse chemical_search_collection_by_name(name)

Search collection by name

Returns one collection by name. Individual collection responses expose the table primary key as id and collection_id as collectionId. Returns all columns.

### Example
```R
library(chemicalinsights)

# Search collection by name
#
# prepare function argument(s)
var_name <- "Priority Pollutants" # character | Collection name

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$chemical_collections_api$chemical_search_collection_by_name(var_name, data_file = "result.txt"),
             api_instance$chemical_collections_api$chemical_search_collection_by_name(var_name),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `chemical_search_collection_by_name`:")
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
 **name** | **character**| Collection name | 

### Return type

[**ChemicalCollectionFullResponse**](ChemicalCollectionFullResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Lookup result. Returns 200 with an empty body if no record exists for the name. |  -  |
| **400** | Validation error |  -  |
| **500** | Unexpected server error. |  -  |

# **chemical_search_collection_chemical_by_cichem_id**
> array[CollectionChemicalByCichemResponse] chemical_search_collection_chemical_by_cichem_id(cichem_id, projection = var.projection)

Search collection chemicals by cichem id

Returns all link rows for a cichem id. Projection controls response shape: full (link row columns), chemicaldetails (link row columns plus chemical details fields), cipher-chm-cols/cipher-exp-cols/cipher-hzd-cols/cipher-tk-cols (Chemistry/Exposure/Hazard/TK-cipher collections containing the chemical with domain-type tag names aggregated into collectionTypes), or cipher-chm-cols-histo/cipher-exp-cols-histo/cipher-hzd-cols-histo/cipher-tk-cols-histo (histogram of domain tag names across the corresponding cipher collections containing the chemical, plus an Unspecified bucket for collections with no domain tag).

### Example
```R
library(chemicalinsights)

# Search collection chemicals by cichem id
#
# prepare function argument(s)
var_cichem_id <- "DTXCID7021" # character | Chemical cichem id
var_projection <- CollectionChemicalByCichemProjection$new() # CollectionChemicalByCichemProjection | Case-insensitive response projection. Allowed values: full, chemicaldetails, cipher-chm-cols, cipher-chm-cols-histo, cipher-exp-cols, cipher-exp-cols-histo, cipher-hzd-cols, cipher-hzd-cols-histo, cipher-tk-cols, cipher-tk-cols-histo. (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$chemical_collections_api$chemical_search_collection_chemical_by_cichem_id(var_cichem_id, projection = var_projection, data_file = "result.txt"),
             api_instance$chemical_collections_api$chemical_search_collection_chemical_by_cichem_id(var_cichem_id, projection = var_projection),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `chemical_search_collection_chemical_by_cichem_id`:")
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
 **cichem_id** | **character**| Chemical cichem id | 
 **projection** | [**CollectionChemicalByCichemProjection**](.md)| Case-insensitive response projection. Allowed values: full, chemicaldetails, cipher-chm-cols, cipher-chm-cols-histo, cipher-exp-cols, cipher-exp-cols-histo, cipher-hzd-cols, cipher-hzd-cols-histo, cipher-tk-cols, cipher-tk-cols-histo. | [optional] 

### Return type

[**array[CollectionChemicalByCichemResponse]**](CollectionChemicalByCichemResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Lookup result. Returns 200 with an empty array when no rows match. |  -  |
| **400** | Validation error |  -  |
| **500** | Unexpected server error. |  -  |

# **chemical_search_collection_chemical_by_collection_id**
> array[CollectionChemicalByCollectionResponse] chemical_search_collection_chemical_by_collection_id(collection_id, projection = var.projection)

Search collection chemicals by collection id

Returns all link rows for a collection id. Projection controls response shape: full (link row columns) or chemicaldetails (link row columns plus chemical identifier fields).

### Example
```R
library(chemicalinsights)

# Search collection chemicals by collection id
#
# prepare function argument(s)
var_collection_id <- 1 # integer | Collection id
var_projection <- CollectionChemicalByCollectionProjection$new() # CollectionChemicalByCollectionProjection | Case-insensitive response projection. Allowed values: full, chemicaldetails. (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$chemical_collections_api$chemical_search_collection_chemical_by_collection_id(var_collection_id, projection = var_projection, data_file = "result.txt"),
             api_instance$chemical_collections_api$chemical_search_collection_chemical_by_collection_id(var_collection_id, projection = var_projection),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `chemical_search_collection_chemical_by_collection_id`:")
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
 **collection_id** | **integer**| Collection id | 
 **projection** | [**CollectionChemicalByCollectionProjection**](.md)| Case-insensitive response projection. Allowed values: full, chemicaldetails. | [optional] 

### Return type

[**array[CollectionChemicalByCollectionResponse]**](CollectionChemicalByCollectionResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Lookup result. Returns 200 with an empty array when no rows match. |  -  |
| **400** | Validation error |  -  |
| **500** | Unexpected server error. |  -  |

