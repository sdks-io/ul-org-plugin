# ChemicalIdentifiersApi

All URIs are relative to *https://api.chemicalinsights.ul.org*

Method | HTTP request | Description
------------- | ------------- | -------------
[**chemical_search_identifier_by_cichem_id**](ChemicalIdentifiersApi.md#chemical_search_identifier_by_cichem_id) | **GET** /chemical/identifiers/search/by-cichem-id/{cichemId} | Search chemical identifiers by cichem id


# **chemical_search_identifier_by_cichem_id**
> array[ChemicalIdentifierResponse] chemical_search_identifier_by_cichem_id(cichem_id, projection = var.projection)

Search chemical identifiers by cichem id

Returns identifier rows for a cichem id. Projection values are case-insensitive: full (all columns), header (typeName, typeDescription, value, url; displayInHeaderLinks=true; sorted by typeSortOrder), synonyms (typeName, typeDescription, value, url; displayInSynonymsList=true; sorted by value).

### Example
```R
library(chemicalinsights)

# Search chemical identifiers by cichem id
#
# prepare function argument(s)
var_cichem_id <- "CICHEM-001" # character | Chemical cichem id
var_projection <- ChemicalIdentifierProjection$new() # ChemicalIdentifierProjection | Case-insensitive response projection. Allowed values: full, header, synonyms. (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$chemical_identifiers_api$chemical_search_identifier_by_cichem_id(var_cichem_id, projection = var_projection, data_file = "result.txt"),
             api_instance$chemical_identifiers_api$chemical_search_identifier_by_cichem_id(var_cichem_id, projection = var_projection),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `chemical_search_identifier_by_cichem_id`:")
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
 **projection** | [**ChemicalIdentifierProjection**](.md)| Case-insensitive response projection. Allowed values: full, header, synonyms. | [optional] 

### Return type

[**array[ChemicalIdentifierResponse]**](ChemicalIdentifierResponse.md)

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

