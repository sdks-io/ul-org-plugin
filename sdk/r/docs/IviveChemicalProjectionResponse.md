# chemicalinsights::IviveChemicalProjectionResponse

IVIVE chemicals row for search by CiChem ID; the projection property selects the variant.

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**projection** | **character** | Projection that shaped this response; discriminates the response variant | [optional] 
**id** | **integer** | Surrogate row identifier for the materialized view. | 
**cichemId** | **character** | Internal chemical identifier used by Chemical Insights. | 
**chempropProperty** | **character** | Name of the physico-chemical property (e.g. molecular weight, logP, pKa). | [optional] 
**chempropValue** | **character** | Value of the physico-chemical property. | [optional] 
**exportDate** | **character** | Date this materialized view was refreshed/exported. | 
**dataVersion** | **character** | Semantic version of the data contract for this materialized view. | 
**displayValue** | **character** | Display-formatted value with business logic applied for UI rendering. Format varies by property: logP shows &#39;logP: {value}&#39;, logHenry includes volatility classification, plasmaIonization shows capitalized value with pH suffix, pKa fields show equilibria or absence message, logD74 and logMA have descriptive prefixes. Returns null for unrecognized properties. | [optional] 


