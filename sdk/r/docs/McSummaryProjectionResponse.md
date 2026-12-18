# chemicalinsights::McSummaryProjectionResponse

Response for the mc bioactivity summary endpoint; the projection property selects the variant.

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**projection** | **character** | Projection that shaped this response; discriminates the response variant | [optional] 
**data** | [**array[McSummaryNavigatorMcSumMedAc50Response]**](McSummaryNavigatorMcSumMedAc50Response.md) |  | [optional] 
**total** | **integer** |  | [optional] 
**suggestions** | **array[character]** |  | [optional] 
**limit** | **integer** | Effective page limit | [optional] [Max: 10000] [Min: 1] 
**nextCursor** | **character** | Next cursor, or null on the last page | [optional] 


