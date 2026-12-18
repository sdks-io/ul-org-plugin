# chemicalinsights::ProductCompositionResponse

Composition of consumer products in CiExpo-Use

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **integer** | Table primary key | 
**cichemId** | **character** | Chemical Insights Registry of Chemicals Identifier | 
**productName** | **character** | Product name as reported in source document | [optional] 
**cleanMinWf** | **numeric** | Cleaned minimum weight fraction of chemical in product, where available | [optional] 
**cleanCentralWf** | **numeric** | Cleaned central weight fraction of chemical in product, where available | [optional] 
**cleanMaxWf** | **numeric** | Cleaned maximum weight fraction of chemical in product, where available | [optional] 
**pucKind** | **character** | Product use category kind (e.g., formulation, article, occupation) | [optional] 
**generalCategory** | **character** | Product use category general category | [optional] 
**productFamily** | **character** | Product Use category product family | [optional] 
**productType** | **character** | Product use category product type | [optional] 
**upc** | **character** | Universal Product Code associated with product, where available | [optional] 
**component** | **character** | Product component | [optional] 
**functionCategory** | **character** | Chemical function category, either OECD harmonized category or custom harmonized category | [optional] 
**exportDate** | **character** | Date exported from database | 
**dataVersion** | **character** | Database version | 
**pucClassificationMethod** | **character** | Product use category classification method | [optional] 
**pucShort** | **character** | Short name for product use category | [optional] 
**pucCombined** | **character** | Combined name for product use category | [optional] 


