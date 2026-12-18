# PlatformAPIKeysApi

All URIs are relative to *https://api.chemicalinsights.ul.org*

Method | HTTP request | Description
------------- | ------------- | -------------
[**request_api_key**](PlatformAPIKeysApi.md#request_api_key) | **POST** /apikey/request | Request an API key


# **request_api_key**
> ApiKeyRequestResponse request_api_key(api_key_request)

Request an API key

Records a request in ci_api.api_keys with status submitted. An administrator reviews the request and approves it. The key is never returned by this endpoint. Only one request is accepted per email address. This endpoint does not require an API key.

### Example
```R
library(chemicalinsights)

# Request an API key
#
# prepare function argument(s)
var_api_key_request <- ApiKeyRequest$new("email_example", "name_example", "organization_example") # ApiKeyRequest | Requester details.

api_instance <- chemicalinsights_api$new()
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$platform_api_keys_api$request_api_key(var_api_key_request, data_file = "result.txt"),
             api_instance$platform_api_keys_api$request_api_key(var_api_key_request),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `request_api_key`:")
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
 **api_key_request** | [**ApiKeyRequest**](ApiKeyRequest.md)| Requester details. | 

### Return type

[**ApiKeyRequestResponse**](ApiKeyRequestResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | Request recorded. |  -  |
| **400** | Validation error — email, name or organization is blank, longer than 100 characters, or the email is invalid. |  -  |
| **409** | Conflict — a request already exists for this email address. |  -  |
| **413** | Request body exceeds the maximum allowed size. |  -  |
| **415** | Request content type is not supported. |  -  |
| **500** | Internal server error |  -  |

