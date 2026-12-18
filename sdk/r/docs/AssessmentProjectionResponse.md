# chemicalinsights::AssessmentProjectionResponse

Assessment search wrapper for GET and POST by CiChem ID; the projection property selects the variant.

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**projection** | **character** | Projection that shaped this response; discriminates the response variant | [optional] 
**data** | [**array[AssessmentCancerPotency]**](AssessmentCancerPotency.md) | Combined assessment and in vivo summary records | [optional] 
**total** | **integer** | Total number of records returned | [optional] 
**suggestions** | **array[character]** | Suggestions for alternative queries (empty for valid results) | [optional] 


