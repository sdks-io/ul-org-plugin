# chemicalinsights::AssayListListResponse

Keyset page of AssayLists records

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**data** | [**array[AssayListSummaryResponse]**](AssayListSummaryResponse.md) |  | [optional] 
**total** | **integer** | Number of records in this page | [optional] 
**suggestions** | **array[character]** |  | [optional] 
**limit** | **integer** | Effective page limit | [optional] [Max: 10000] [Min: 1] 
**nextCursor** | **character** | Next cursor, or null on the last page | [optional] 


