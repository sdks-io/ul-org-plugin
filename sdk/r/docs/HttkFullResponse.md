# chemicalinsights::HttkFullResponse

Toxicokinetic parameters predicted using HTTK models (including metadata).

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **integer** | Surrogate row identifier for the materialized view. | 
**cichemId** | **character** | Internal chemical identifier used by Chemical Insights. | 
**httkParameter** | **character** | Description of the toxicokinetic parameter (e.g. half-life, total clearance). | [optional] 
**httkValue** | **character** | Value of the parameter. | [optional] 
**units** | **character** | Units of the parameter value. | [optional] 
**httkSpecies** | **character** | Species for which the prediction was made. | [optional] 
**datasourcespecies** | **character** | Species from which the underlying HTTK parameters were derived (e.g. human, rat, mouse). | [optional] 
**httkRefDoi** | **character** | Digital Object Identifier (DOI) of the reference for the HTTK data, if available. | [optional] 
**httkRefPid** | **character** | PubMed ID (PMID) of the reference for the HTTK data, if available. | [optional] 
**httkReference** | **character** | Citation text for the reference for the HTTK data. | [optional] 
**model** | **character** | Name of the toxicokinetic model (e.g. sumclearancespfas, 3compartmentss). | [optional] 
**modelRefDoi** | **character** | Digital Object Identifier (DOI) of the reference describing the model, if available. | [optional] 
**modelRefPmid** | **character** | PubMed ID (PMID) of the reference describing the model, if available. | [optional] 
**modelRef** | **character** | Citation text for the reference describing the model. | [optional] 
**percentile** | **character** | Percentile of the population represented by this cohort/simulation. | [optional] 
**cohortSpecies** | **character** | Species represented by the cohort (e.g. human, rat). | [optional] 
**cohortSource** | **character** | Source of the population data used to build the cohort. | [optional] 
**description** | **character** | Free-text description of the cohort. | [optional] 
**uncertainty** | **character** | Whether the Monte Carlo simulation includes measurement uncertainty. | [optional] 
**variability** | **character** | Whether the Monte Carlo simulation includes biological variability. | [optional] 
**exportDate** | **character** | Date this materialized view was refreshed/exported. | 
**dataVersion** | **character** | Semantic version of the data contract for this materialized view. | 


