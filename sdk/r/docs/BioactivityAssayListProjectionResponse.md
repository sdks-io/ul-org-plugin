# chemicalinsights::BioactivityAssayListProjectionResponse

Response for the bioactivity by assay list endpoint; the projection property selects the variant.

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**projection** | **character** | Projection that shaped this response; discriminates the response variant | [optional] 
**data** | [**array[BioactivityAssayListNavigatorPotencyTissueResponse]**](BioactivityAssayListNavigatorPotencyTissueResponse.md) | Matching records | [optional] 
**total** | **integer** | Total number of matching records | [optional] 
**suggestions** | **array[character]** | Suggested alternative search terms, empty when not applicable | [optional] 


