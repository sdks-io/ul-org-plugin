# chemicalinsights::ChemicalPropertyDetailResponse

Detail projection of chemical properties using the current v1 schema

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **integer** | Internal record identifier | 
**cichemId** | **character** | Chemical identifier (cichem_id) | 
**exportDate** | **character** | Data export date (ISO-8601 timestamp) | 
**dataVersion** | **character** | Data version | 
**valueStd** | **numeric** | Standardized property value | [optional] 
**unitsStd** | **character** | Standard units for value_std | [optional] 
**originalValue** | **numeric** | Numeric property value before unit standardization | [optional] 
**originalUnits** | **character** | Units reported by the source | [optional] 
**details** | [**AnyType**](.md) | Record-level metadata as JSON; structure varies by source | [optional] 
**sourceName** | **character** | Source name for the record | [optional] 
**sourceText** | **character** | Full citation or reference text for the source | [optional] 
**url** | **character** | URL associated with the source | [optional] 
**empirical** | **character** | Whether the record is empirical/measured | [optional] 
**propertyName** | **character** | Name of the property | [optional] 
**description** | **character** | Description of the property | [optional] 
**qcLevel** | **character** | QC level for the record | [optional] 
**qcDescription** | **character** | QC level description | [optional] 
**projection** | **character** | Projection discriminator identifying this response variant | [Enum: [detail]] 


