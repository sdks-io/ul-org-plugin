# ChemicalImageApi

All URIs are relative to *https://api.chemicalinsights.ul.org*

Method | HTTP request | Description
------------- | ------------- | -------------
[**chemical_get_image_by_cichem_id**](ChemicalImageApi.md#chemical_get_image_by_cichem_id) | **GET** /chemical/image/by-cichem-id/{cichemId} | Render chemical structure image


# **chemical_get_image_by_cichem_id**
> data.frame chemical_get_image_by_cichem_id(cichem_id, type = var.type)

Render chemical structure image

Returns a PNG or SVG image of the chemical structure rendered from the SMILES string for the given cichem_id.

### Example
```R
library(chemicalinsights)

# Render chemical structure image
#
# prepare function argument(s)
var_cichem_id <- "CICHEM000201822" # character | Chemical Insights Chemical id
var_type <- ImageType$new() # ImageType | Case-insensitive image type. Allowed values: png, svg. (Optional)

api_instance <- chemicalinsights_api$new()
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$chemical_image_api$chemical_get_image_by_cichem_id(var_cichem_id, type = var_type, data_file = "result.txt"),
             api_instance$chemical_image_api$chemical_get_image_by_cichem_id(var_cichem_id, type = var_type),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `chemical_get_image_by_cichem_id`:")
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
 **cichem_id** | **character**| Chemical Insights Chemical id | 
 **type** | [**ImageType**](.md)| Case-insensitive image type. Allowed values: png, svg. | [optional] 

### Return type

**data.frame**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: image/png, image/svg+xml, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Chemical structure image |  -  |
| **400** | Invalid request parameter |  -  |
| **404** | Chemical not found |  -  |
| **422** | SMILES not available for this chemical |  -  |
| **500** | Image rendering failure |  -  |

