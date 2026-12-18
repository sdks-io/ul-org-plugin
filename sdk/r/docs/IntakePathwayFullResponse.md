# chemicalinsights::IntakePathwayFullResponse

Predicted exposure pathway probabilities from the SEEM framework for chemicals

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **integer** | Table primary key | 
**dtxsid** | **character** | EPA DSSTox Substance Identifier | 
**cichemId** | **character** | Chemical Insights Chemical Identifier | 
**probabilityDietary** | **character** | Probability of dietary pathway from SEEM framework | [optional] 
**probabilityResidential** | **character** | Probability of residential/consumer pathway from SEEM framework | [optional] 
**probabilityFfpesticide** | **character** | Probability of far field pesticide pathway from SEEM framework | [optional] 
**probabilityIndustrial** | **character** | Probability of industrial pathway from SEEM framework | [optional] 
**reference** | **character** | Publication associated with prediction | [optional] 
**doi** | **character** | DOI of publication | [optional] 
**exportDate** | **character** | Date exported from database | 
**dataVersion** | **character** | Database version | 


