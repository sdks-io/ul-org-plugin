# chemicalinsights::IntakePredictionLookupProjectionResponse

Exposure prediction row for search by CiChem ID; the projection property selects the variant.

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**projection** | **character** | Projection that shaped this response; discriminates the response variant | [optional] 
**id** | **integer** | Table primary key | 
**dtxsid** | **character** | EPA DSSTox Substance Identifier | 
**cichemId** | **character** | Chemical Insights Chemical Identifier | 
**inSeemAd** | **character** | Chemical within SEEM domain; null when no matching SEEM3-Consensus prediction exists | [optional] 
**p2_5** | **numeric** | Lower (2.5 percentile) credible interval on median exposure prediction | [optional] 
**p50** | **numeric** | Median exposure prediction | [optional] 
**p97_5** | **numeric** | Upper (97.5 percentile) credible interval on median exposure prediction | [optional] 
**demographic** | **character** | Cohort associated with prediction | [optional] 
**method** | **character** | Exposure prediction method | [optional] 
**fullName** | **character** | Full name of exposure prediction method | [optional] 
**year** | **character** | Year of publication | [optional] 
**reference** | **character** | Publication associated with prediction | [optional] 
**doi** | **character** | DOI of publication | [optional] 
**units** | **character** | Metric units | [optional] 
**type** | **character** | Type of exposure prediction | [optional] 
**methodDemographicPercentile** | **numeric** | Percentile of prediction for chemical within method and demographic | [optional] 
**methodDemographicRank** | **integer** | Rank of the exposure for the chemical within method and demographic | [optional] 
**highSeem** | **character** | Flag for a chemical with SEEM p97_5 &gt; 0.1 | [optional] 
**exportDate** | **character** | Date exported from database | 
**dataVersion** | **character** | Database version | 
**probabilityDietary** | **numeric** | Probability of dietary pathway from SEEM framework, rounded to two decimal places | [optional] 
**probabilityResidential** | **numeric** | Probability of residential/consumer pathway from SEEM framework, rounded to two decimal places | [optional] 
**probabilityFfpesticide** | **numeric** | Probability of far field pesticide pathway from SEEM framework, rounded to two decimal places | [optional] 
**probabilityIndustrial** | **numeric** | Probability of industrial pathway from SEEM framework, rounded to two decimal places | [optional] 


