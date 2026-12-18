# chemicalinsights::IviveListResponse

Keyset page of IVIVE records

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**data** | [**array[IviveFullResponse]**](IviveFullResponse.md) |  | [optional] 
**total** | **integer** | Number of records in this page | [optional] 
**suggestions** | **array[character]** |  | [optional] 
**limit** | **integer** | Effective page limit | [optional] [Max: 10000] [Min: 1] 
**nextCursor** | **character** | Next cursor, or null on the last page | [optional] 


