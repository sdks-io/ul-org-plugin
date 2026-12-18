# ChemicalReferenceDataApi

All URIs are relative to *https://api.chemicalinsights.ul.org*

Method | HTTP request | Description
------------- | ------------- | -------------
[**chemical_list_identifier_type**](ChemicalReferenceDataApi.md#chemical_list_identifier_type) | **GET** /chemical/identifier-types | Get all identifier types
[**chemical_list_qc_level**](ChemicalReferenceDataApi.md#chemical_list_qc_level) | **GET** /chemical/qc-level | Get all QC levels


# **chemical_list_identifier_type**
> array[IdentifierTypeResponse] chemical_list_identifier_type()

Get all identifier types

Returns all records from mv_identifier_types ordered by id ascending.

### Example
```R
library(chemicalinsights)

# Get all identifier types
#

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$chemical_reference_data_api$chemical_list_identifier_type(data_file = "result.txt"),
             api_instance$chemical_reference_data_api$chemical_list_identifier_type(),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `chemical_list_identifier_type`:")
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

[**array[IdentifierTypeResponse]**](IdentifierTypeResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Lookup result. Returns 200 with an empty array when no rows exist. |  -  |
| **500** | Unexpected server error. |  -  |

# **chemical_list_qc_level**
> array[QcLevelResponse] chemical_list_qc_level()

Get all QC levels

Returns all records from mv_qc_levels ordered by weight ascending, then id ascending.

### Example
```R
library(chemicalinsights)

# Get all QC levels
#

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$chemical_reference_data_api$chemical_list_qc_level(data_file = "result.txt"),
             api_instance$chemical_reference_data_api$chemical_list_qc_level(),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `chemical_list_qc_level`:")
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

[**array[QcLevelResponse]**](QcLevelResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Successful response. Returns 200 with empty array when no rows exist. |  -  |
| **500** | Unexpected server error. |  -  |

