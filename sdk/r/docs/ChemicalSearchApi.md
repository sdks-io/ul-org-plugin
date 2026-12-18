# ChemicalSearchApi

All URIs are relative to *https://api.chemicalinsights.ul.org*

Method | HTTP request | Description
------------- | ------------- | -------------
[**chemical_batch_search_chemical_by_equal**](ChemicalSearchApi.md#chemical_batch_search_chemical_by_equal) | **POST** /chemical/search/equal | Batch search chemicals by modified value equality
[**chemical_search_chemical_by_contain**](ChemicalSearchApi.md#chemical_search_chemical_by_contain) | **GET** /chemical/search/contain/{word} | Search chemicals by modified value contains
[**chemical_search_chemical_by_equal**](ChemicalSearchApi.md#chemical_search_chemical_by_equal) | **GET** /chemical/search/equal/{word} | Search chemicals by modified value equality
[**chemical_search_chemical_by_start_with**](ChemicalSearchApi.md#chemical_search_chemical_by_start_with) | **GET** /chemical/search/start-with/{word} | Search chemicals by identifier, name or value prefix


# **chemical_batch_search_chemical_by_equal**
> array[ChemicalBatchSearchResponse] chemical_batch_search_chemical_by_equal(body)

Batch search chemicals by modified value equality

Accepts UTF-8 newline-separated terms (LF, CRLF or CR). Trims each line and ignores blank lines. Uses the same normalization and equality lookup as GET equal, with no prefix/contains fallback. The number of nonblank terms is limited to the shared batch maximum (see API limits), with 255 characters per trimmed term (configurable) and 1,048,576 request-body bytes (configurable). Validates the whole batch before lookup. Returns all exact matches, grouped by input order and ordered by rank, search value and id within each term. Repeated inputs and duplicate chemicals are retained. isDuplicate is true if a nonblank cichemId was already returned in this request, otherwise false. Each unmatched term returns one row with null chemical fields, the submitted searchValue, existing no-match messages in searchMsg and CASRN/InChIKey suggestions when available. Matched rows have empty searchMsg and suggestions. No projection, sorting or result truncation. 

### Example
```R
library(chemicalinsights)

# Batch search chemicals by modified value equality
#
# prepare function argument(s)
var_body <- water\noxidane\n50000\nno-such-chemical # character | One complete search term per line; UTF-8 plain text

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$chemical_search_api$chemical_batch_search_chemical_by_equal(var_body, data_file = "result.txt"),
             api_instance$chemical_search_api$chemical_batch_search_chemical_by_equal(var_body),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `chemical_batch_search_chemical_by_equal`:")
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
 **body** | **character**| One complete search term per line; UTF-8 plain text | 

### Return type

[**array[ChemicalBatchSearchResponse]**](ChemicalBatchSearchResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: text/plain
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Flat array of matches, duplicates and no-match rows |  -  |
| **400** | Missing/blank body, invalid UTF-8, too many terms or term too long |  -  |
| **413** | Request body exceeds configured byte limit |  -  |
| **415** | Content-Type must be text/plain |  -  |
| **500** | Unexpected server error. |  -  |

# **chemical_search_chemical_by_contain**
> ChemicalSearchStandardSearchResponse chemical_search_chemical_by_contain(word)

Search chemicals by modified value contains

Preprocesses the path word (trim + uppercase; EC, CASRN (leading zeros stripped), InChIKey and numeric values keep their dashes; unicode dashes normalized; otherwise hyphen replaced with space; LIKE wildcards escaped) and returns rows whose modified value contains the normalized word.

### Example
```R
library(chemicalinsights)

# Search chemicals by modified value contains
#
# prepare function argument(s)
var_word <- "chloride" # character | Search word

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$chemical_search_api$chemical_search_chemical_by_contain(var_word, data_file = "result.txt"),
             api_instance$chemical_search_api$chemical_search_chemical_by_contain(var_word),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `chemical_search_chemical_by_contain`:")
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
 **word** | **character**| Search word | 

### Return type

[**ChemicalSearchStandardSearchResponse**](ChemicalSearchStandardSearchResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Search result wrapper with data, total and suggestions. |  -  |
| **400** | Validation error |  -  |
| **500** | Unexpected server error. |  -  |

# **chemical_search_chemical_by_equal**
> ChemicalSearchStandardSearchResponse chemical_search_chemical_by_equal(word)

Search chemicals by modified value equality

Preprocesses the path word (trim + uppercase; EC, CASRN (leading zeros stripped), InChIKey and numeric values keep their dashes; unicode dashes normalized; otherwise hyphen replaced with space; LIKE wildcards escaped) and returns rows whose modified value exactly matches the normalized word.

### Example
```R
library(chemicalinsights)

# Search chemicals by modified value equality
#
# prepare function argument(s)
var_word <- "50-00-0" # character | Search word

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$chemical_search_api$chemical_search_chemical_by_equal(var_word, data_file = "result.txt"),
             api_instance$chemical_search_api$chemical_search_chemical_by_equal(var_word),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `chemical_search_chemical_by_equal`:")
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
 **word** | **character**| Search word | 

### Return type

[**ChemicalSearchStandardSearchResponse**](ChemicalSearchStandardSearchResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Search result wrapper with data, total and suggestions. |  -  |
| **400** | Validation error |  -  |
| **500** | Unexpected server error. |  -  |

# **chemical_search_chemical_by_start_with**
> ChemicalSearchStandardSearchResponse chemical_search_chemical_by_start_with(word, top = var.top)

Search chemicals by identifier, name or value prefix

Multi-step chemical search.  1. Pre-processing: trim + uppercase; EC numbers (NNN-NNN-N), CASRN (leading zeros stripped), InChIKeys and numeric values (e.g. partial CASRN `1912-24`) keep their dashes; unicode dashes are normalized; otherwise `-` is replaced by a space. 2. Exact step: rows whose modified value equals the word (or the word without spaces) for the configured identifier/name types. 3. Prefix step (skipped for CASRN, CI chemical/compound ids, DTXSID/DTXCID, or when the first exact hit is a CASRN): rows whose modified value starts with the word, limited to `top`. InChIKey values are included only when the word is at least 14 characters long. 4. Post-processing: exact rows first, de-duplicated by chemical (first row wins), limited to `top`.  No match returns `200` with empty `data`, explanatory `messages` and optional `suggestions` (e.g. a formatted CASRN for digits-only input, or related InChIKeys).

### Example
```R
library(chemicalinsights)

# Search chemicals by identifier, name or value prefix
#
# prepare function argument(s)
var_word <- "water" # character | Search word: name, synonym, CASRN, EC number, InChIKey, CI chemical/compound id, DTXSID/DTXCID or a prefix of these. Max 255 characters.
var_top <- 100 # integer | Maximum number of records to return. Allowed range: 1..500 (configurable). Default: 100. (Optional)

api_instance <- chemicalinsights_api$new()
# Configure API key authorization: apiKeyQuery
api_instance$api_client$api_keys["api_key"] <- Sys.getenv("API_KEY")
# Configure API key authorization: apiKeyHeader
# api_instance$api_client$api_keys["x-api-key"] <- Sys.getenv("API_KEY")
result <- tryCatch(
             # to save the result into a file, simply add the optional `data_file` parameter, e.g.
             # api_instance$chemical_search_api$chemical_search_chemical_by_start_with(var_word, top = var_top, data_file = "result.txt"),
             api_instance$chemical_search_api$chemical_search_chemical_by_start_with(var_word, top = var_top),
             ApiException = function(ex) ex
          )
# In case of error, print the error object
if (!is.null(result$ApiException)) {
  print("Exception occurs when calling `chemical_search_chemical_by_start_with`:")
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
 **word** | **character**| Search word: name, synonym, CASRN, EC number, InChIKey, CI chemical/compound id, DTXSID/DTXCID or a prefix of these. Max 255 characters. | 
 **top** | **integer**| Maximum number of records to return. Allowed range: 1..500 (configurable). Default: 100. | [optional] 

### Return type

[**ChemicalSearchStandardSearchResponse**](ChemicalSearchStandardSearchResponse.md)

### Authorization

[apiKeyQuery](../README.md#apiKeyQuery), [apiKeyHeader](../README.md#apiKeyHeader)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, application/problem+json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Search result wrapper with data, total, suggestions and messages. |  -  |
| **400** | Validation error (blank or too long word, top out of range) |  -  |
| **500** | Unexpected server error. |  -  |

