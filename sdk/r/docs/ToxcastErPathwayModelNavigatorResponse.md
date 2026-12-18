# chemicalinsights::ToxcastErPathwayModelNavigatorResponse

Cipher projection of ToxCast ER pathway model, flattened for UI presentation

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**modelType** | **character** | Type of model used | [optional] 
**model** | **character** | Model name or identifier | [optional] 
**endpoint** | **character** | Biological endpoint measured | [optional] 
**mode** | **character** | Mode of action | [optional] 
**auc** | **numeric** | Area under the curve for agonist activity | [optional] 
**aucMin95ci** | **numeric** | Minimum bound of the 95% confidence interval for AUC | [optional] 
**aucMax95ci** | **numeric** | Maximum bound of the 95% confidence interval for AUC | [optional] 
**doi** | **character** | Digital Object Identifier for reference | [optional] 
**pmid** | **integer** | PubMed ID for reference | [optional] 
**refName** | **character** | Reference name or citation | [optional] 
**exportDate** | **character** | Date when data was exported | 
**dataVersion** | **character** | Version of the data | 
**projection** | **character** |  | [Enum: [cipher-toxcast-er]] 


