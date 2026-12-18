# chemicalinsights::IntakePredictionListResponse

Keyset page of exposure predictions

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**data** | [**array[IntakePredictionDetailResponse]**](IntakePredictionDetailResponse.md) |  | [optional] 
**total** | **integer** | Number of records in this page | [optional] 
**suggestions** | **array[character]** |  | [optional] 
**limit** | **integer** | Effective page limit | [optional] [Max: 10000] [Min: 1] 
**nextCursor** | **character** | Next cursor, or null on the last page | [optional] 
**projection** | **character** |  | [Enum: [full]] 


