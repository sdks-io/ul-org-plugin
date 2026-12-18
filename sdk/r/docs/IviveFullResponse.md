# chemicalinsights::IviveFullResponse

IVIVE factors predicted with HTTK (including metadata).

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**cichemId** | **character** | Internal chemical identifier used by Chemical Insights. | 
**reference** | **character** | Citation text for the reference for the IVIVE data. | [optional] 
**pmid** | **character** | PubMed ID (PMID) of the reference for the IVIVE data, if available. | [optional] 
**doi** | **character** | Digital Object Identifier (DOI) of the reference for the IVIVE data, if available. | [optional] 
**model** | **character** | Name of the toxicokinetic model (e.g. sumclearancespfas, 3compartmentss). | [optional] 
**modelRefDoi** | **character** | Digital Object Identifier (DOI) of the reference describing the model, if available. | [optional] 
**modelRefPmid** | **character** | PubMed ID (PMID) of the reference describing the model, if available. | [optional] 
**modelRef** | **character** | Citation text for the reference describing the model. | [optional] 
**cohortPercentile** | **character** | Percentile of the population represented by this cohort/simulation. | [optional] 
**cohortSpecies** | **character** | Species represented by the cohort (e.g. human, rat). | [optional] 
**cohortSource** | **character** | Source of the population data used to build the cohort. | [optional] 
**cohortDescription** | **character** | Free-text description of the cohort. | [optional] 
**routeDescription** | **character** | Description of the route of exposure (e.g. oral, dermal, inhalation). | [optional] 
**routeUnits** | **character** | Units of the unit exposure magnitude (e.g. mg/kg/day, ppm). | [optional] 
**routeMagnitude** | **numeric** | Magnitude of the unit exposure used for the Css calculation. | [optional] 
**iviveParameter** | **character** | Description of the predicted parameter (e.g. Css). | [optional] 
**iviveType** | **character** | Whether the value is a measurement or a prediction. | [optional] 
**iviveValue** | **numeric** | Value of the parameter. | [optional] 
**invivoforal** | **character** | Whether an in vivo measured oral bioavailability (Foral) was used for this calculation. | [optional] 
**httkbasis** | **character** | Whether the underlying HTTK parameters were measured, QSPR-predicted, or a mix. | [optional] 
**iviveUnits** | **character** | Units of the parameter value. | [optional] 
**iviveSpecies** | **character** | Species for which the prediction was made. | [optional] 
**datasourcespecies** | **character** | Species from which the underlying HTTK parameters were derived (e.g. human, rat, mouse). | [optional] 
**exportDate** | **character** | Date this materialized view was refreshed/exported. | 
**dataVersion** | **character** | Semantic version of the data contract for this materialized view. | 
**cohortUncertainty** | **character** | Whether the Monte Carlo simulation includes measurement uncertainty. | [optional] 
**cohortVariability** | **character** | Whether the Monte Carlo simulation includes biological variability. | [optional] 
**route** | **character** | Route of exposure (e.g. oral, dermal, inhalation). | [optional] 


