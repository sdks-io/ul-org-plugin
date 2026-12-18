# chemicalinsights::IviveChemicalDetailResponse

IVIVE chemicals detail projection with all columns

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **integer** | Surrogate row identifier for the materialized view. | 
**cichemId** | **character** | Internal chemical identifier used by Chemical Insights. | 
**chempropProperty** | **character** | Name of the physico-chemical property (e.g. molecular weight, logP, pKa). | [optional] 
**chempropValue** | **character** | Value of the physico-chemical property. | [optional] 
**exportDate** | **character** | Date this materialized view was refreshed/exported. | 
**dataVersion** | **character** | Semantic version of the data contract for this materialized view. | 
**projection** | **character** |  | [Enum: [detail]] 


