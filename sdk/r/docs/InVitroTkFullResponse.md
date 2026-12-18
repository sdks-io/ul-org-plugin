# chemicalinsights::InVitroTkFullResponse

In vitro measurements of toxicokinetic properties (including metadata).

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**cichemId** | **character** | Internal chemical identifier used by Chemical Insights. | 
**reference** | **character** | Citation text for the reference for the in vitro data. | [optional] 
**pmid** | **character** | PubMed ID (PMID) of the reference for the in vitro data, if available. | [optional] 
**doi** | **character** | Digital Object Identifier (DOI) of the reference for the in vitro data, if available. | [optional] 
**invitrotkParameter** | **character** | Description of the parameter (e.g. Clint, fup, Caco-2 permeability). | [optional] 
**invitrotkType** | **character** | Whether the value is a measurement or a prediction. | [optional] 
**invitrotkValue** | **numeric** | Value of the parameter. | [optional] 
**units** | **character** | Units of the parameter value. | [optional] 
**species** | **character** | Species for which the measurement was made. | [optional] 
**exportDate** | **character** | Date this materialized view was refreshed/exported. | 
**dataVersion** | **character** | Semantic version of the data contract for this materialized view. | 


