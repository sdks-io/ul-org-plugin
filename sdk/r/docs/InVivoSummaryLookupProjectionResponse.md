# chemicalinsights::InVivoSummaryLookupProjectionResponse

In vivo summary search wrapper for GET and POST by CiChem ID; the projection property selects the variant.

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**projection** | **character** | Projection that shaped this response; discriminates the response variant | [optional] 
**data** | [**array[InVivoSummaryProjectionResponse]**](InVivoSummaryProjectionResponse.md) | In vivo summary projection records | [optional] 
**total** | **integer** | Total number of matching records | [optional] 
**suggestions** | **array[character]** | Optional suggestions for related search values | [optional] 


