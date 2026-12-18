# chemicalinsights::IntakePredictionDetailResponse

Predicted exposures from the SEEM framework for chemicals (detail projection)

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **integer** | Table primary key | 
**dtxsid** | **character** | EPA DSSTox Substance Identifier | 
**cichemId** | **character** | Chemical Insights Chemical Identifier | 
**inSeemAd** | **character** | Chemical within SEEM domain | [optional] 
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
**projection** | **character** |  | [Enum: [detail]] 


