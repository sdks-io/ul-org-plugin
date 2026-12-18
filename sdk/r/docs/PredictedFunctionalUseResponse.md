# chemicalinsights::PredictedFunctionalUseResponse

Predicted functional use for chemicals in CiExpo-Use based on Quantitative Structure Use Relationship models of Phillips et al., doi: 10.1039/C6GC02744J

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **integer** | Table primary key | 
**cichemId** | **character** | Chemical Insights Registry of Chemicals Identifier | 
**harmonizedFunctionalUse** | **character** | Harmonized functional use as defined in Phillips et al., doi: 10.1039/C6GC02744J | [optional] 
**probability** | **numeric** | Probability of the chemical having the harmonized functional use, as predicted by the QSUR model in Phillips et al., doi: 10.1039/C6GC02744J | [optional] 
**exportDate** | **character** | Date exported from database | 
**dataVersion** | **character** | Database version | 


