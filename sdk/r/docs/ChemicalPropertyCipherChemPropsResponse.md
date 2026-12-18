# chemicalinsights::ChemicalPropertyCipherChemPropsResponse

Aggregated chemical property values by property name for a cichem_id

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**cichemId** | **character** | Chemical identifier (cichem_id) | 
**propertyName** | **character** | Property name | [optional] 
**propertyValue** | **numeric** | Median property value for the property set | [optional] 
**unitsStd** | **character** | Units for the aggregated property value | [optional] 
**numRecords** | **integer** | Total number of matching records in the grouped set | [optional] 
**description** | **character** | Property description | [optional] 
**propertyType** | **character** | Whether the source values are empirical or predicted | [optional] 
**originalRecords** | [**AnyType**](.md) | Original source records aggregated into one property bucket as a JSON array | [optional] 
**projection** | **character** | Projection discriminator identifying this response variant | [Enum: [cipher-chem-props]] 


