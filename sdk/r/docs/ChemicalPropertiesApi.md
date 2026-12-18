# ChemicalPropertiesApi

All URIs are relative to *https://api.chemicalinsights.ul.org*

Method | HTTP request | Description
------------- | ------------- | -------------
[**chemical_list_property**](ChemicalPropertiesApi.md#chemical_list_property) | **GET** /chemical/properties | List raw chemical properties
[**chemical_search_property_by_cichem_id**](ChemicalPropertiesApi.md#chemical_search_property_by_cichem_id) | **GET** /chemical/properties/search/by-cichem-id/{cichemId} | Get chemical properties by cichem_id


# **chemical_list_property**
> ChemicalPropertyListResponse chemical_list_property(limit = 1000, next_cursor = var.next_cursor)

List raw chemical properties

Returns raw records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

### Example
```R
library(chemicalinsights)

# List raw chemical properties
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
             # api_instance$chemical_properties_api$chemical_list_property(limit = var_limit, next_cursor = var_next_cursor, data_file = "result.txt"),
             api_instance$chemical_properties_api$chemical_list_property(limit = var_limit, next_cursor = var_next_cursor),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `chemical_list_property`:")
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

[**ChemicalPropertyListResponse**](ChemicalPropertyListResponse.md)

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

# **chemical_search_property_by_cichem_id**
> array[ChemicalPropertyProjectionResponse] chemical_search_property_by_cichem_id(cichem_id, projection = var.projection)

Get chemical properties by cichem_id

Returns the raw property records for the cichem_id when no projection is supplied. If projection=cipher-chem-props, returns grouped aggregate rows for each property name. Empty list when no records are found.

### Example
```R
library(chemicalinsights)

# Get chemical properties by cichem_id
#
# prepare function argument(s)
var_cichem_id <- "CICHEM000201822" # character | Chemical identifier (cichem_id)
var_projection <- ChemicalPropertiesProjection$new() # ChemicalPropertiesProjection | Case-insensitive optional projection. Allowed value: cipher-chem-props. If omitted, the raw rows are returned. (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$chemical_properties_api$chemical_search_property_by_cichem_id(var_cichem_id, projection = var_projection, data_file = "result.txt"),
             api_instance$chemical_properties_api$chemical_search_property_by_cichem_id(var_cichem_id, projection = var_projection),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `chemical_search_property_by_cichem_id`:")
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
 **cichem_id** | **character**| Chemical identifier (cichem_id) | 
 **projection** | [**ChemicalPropertiesProjection**](.md)| Case-insensitive optional projection. Allowed value: cipher-chem-props. If omitted, the raw rows are returned. | [optional] 

### Return type

[**array[ChemicalPropertyProjectionResponse]**](ChemicalPropertyProjectionResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Raw records or grouped aggregate response for the given cichem_id. |  -  |
| **400** | Validation error — cichem_id is blank or invalid, or projection is unsupported. |  -  |
| **500** | Unexpected server error. |  -  |

