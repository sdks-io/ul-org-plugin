# chemicalinsights::IntakePredictionSeem3ConsensusPathTilesResponse


## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**cichemId** | **character** | Chemical Insights Chemical Identifier | 
**probabilityDietary** | **numeric** | Probability of dietary pathway from SEEM framework, rounded to two decimal places | [optional] 
**probabilityResidential** | **numeric** | Probability of residential/consumer pathway from SEEM framework, rounded to two decimal places | [optional] 
**probabilityFfpesticide** | **numeric** | Probability of far field pesticide pathway from SEEM framework, rounded to two decimal places | [optional] 
**probabilityIndustrial** | **numeric** | Probability of industrial pathway from SEEM framework, rounded to two decimal places | [optional] 
**inSeemAd** | **character** | Chemical within SEEM domain; null when no matching SEEM3-Consensus prediction exists | [optional] 
**projection** | **character** |  | [Enum: [seem3-consensus-path-tiles]] 


