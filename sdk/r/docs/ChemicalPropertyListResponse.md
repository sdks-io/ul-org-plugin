# chemicalinsights::ChemicalPropertyListResponse

Keyset page of raw chemical properties

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**data** | [**array[ChemicalPropertyDetailResponse]**](ChemicalPropertyDetailResponse.md) | Records in this page | [optional] 
**total** | **integer** | Number of records in this page | [optional] 
**suggestions** | **array[character]** | Optional suggestions for related search values | [optional] 
**limit** | **integer** | Effective page limit | [optional] [Max: 10000] [Min: 1] 
**nextCursor** | **character** | Next cursor, or null on the last page | [optional] 


