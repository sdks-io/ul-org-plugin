# chemicalinsights::ProblemDetail

RFC 9457 problem details returned for every error response, with media type application/problem+json. Additional members may be added in the future.

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**type** | **character** | URI reference identifying the problem type. | [optional] 
**title** | **character** | Short, human-readable summary of the problem type. | [optional] 
**status** | **integer** | HTTP status code of the response. | [optional] 
**detail** | **character** | Human-readable explanation specific to this occurrence of the problem. | [optional] 
**instance** | **character** | URI reference identifying the request that caused the problem. | [optional] 
**errorCode** | **character** | Stable machine-readable error code. | [optional] [Enum: [CONFLICT, INTERNAL_ERROR, INVALID_PROJECTION, NOT_FOUND, PAYLOAD_TOO_LARGE, SMILES_UNAVAILABLE, SUBSTRUCTURE_NOT_FOUND, UNSUPPORTED_MEDIA_TYPE, VALIDATION_ERROR]] 
**invalidValue** | **character** | Rejected input value; present on projection errors. | [optional] 
**allowedValues** | **array[character]** | Accepted values for the rejected input; present on projection errors. | [optional] 


