# chemicalinsights::ListPresenceListResponse

Keyset page of list presence records

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**data** | [**array[ListPresenceResponse]**](ListPresenceResponse.md) |  | [optional] 
**total** | **integer** | Number of records in this page | [optional] 
**suggestions** | **array[character]** |  | [optional] 
**limit** | **integer** | Effective page limit | [optional] [Max: 10000] [Min: 1] 
**nextCursor** | **character** | Next cursor, or null on the last page | [optional] 


