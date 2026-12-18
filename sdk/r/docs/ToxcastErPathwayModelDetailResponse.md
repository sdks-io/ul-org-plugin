# chemicalinsights::ToxcastErPathwayModelDetailResponse

Detail projection of ToxCast ER pathway model (all fields including threshold values and references)

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **integer** | Unique identifier for the model record | 
**cichemId** | **character** | CIChem chemical identifier | 
**modelType** | **character** | Type of model used | [optional] 
**model** | **character** | Model name or identifier | [optional] 
**endpoint** | **character** | Biological endpoint measured | [optional] 
**mode** | **character** | Mode of action | [optional] 
**aucAgonist** | **numeric** | Area under the curve for agonist activity | [optional] 
**minbar** | **numeric** | Minimum bar threshold | [optional] 
**maxbar** | **numeric** | Maximum bar threshold | [optional] 
**doi** | **character** | Digital Object Identifier for reference | [optional] 
**pmid** | **integer** | PubMed ID for reference | [optional] 
**refName** | **character** | Reference name or citation | [optional] 
**exportDate** | **character** | Date when data was exported | 
**dataVersion** | **character** | Version of the data | 
**projection** | **character** |  | [Enum: [detail]] 


