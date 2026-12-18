# chemicalinsights::IviveInVivoFullResponse

In vivo experimental measurements of toxicokinetic properties (including metadata).

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**cichemId** | **character** | Internal chemical identifier used by Chemical Insights. | 
**invivoParameter** | **character** | Description of the toxicokinetic parameter (e.g. half-life, total clearance). | [optional] 
**invivoValue** | **numeric** | Value of the parameter. | [optional] 
**invivoSpecies** | **character** | Species from which the data were derived (e.g. human, rat, mouse). | [optional] 
**invivoUnits** | **character** | Units of the parameter value. | [optional] 
**doi** | **character** | Digital Object Identifier (DOI) of the reference, if available. | [optional] 
**pmid** | **character** | PubMed ID (PMID) of the reference, if available. | [optional] 
**reference** | **character** | Citation text for the reference. | [optional] 
**exportDate** | **character** | Date this materialized view was refreshed/exported. | 
**dataVersion** | **character** | Semantic version of the data contract for this materialized view. | 


