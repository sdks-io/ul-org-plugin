# chemicalinsights::ChemicalPropertyProjectionResponse

Chemical properties row; the projection property selects the variant. 'detail' is the default raw-row variant returned when no projection is requested.

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**projection** | **character** | Projection that shaped this response; discriminates the response variant | [optional] 
**id** | **integer** | Internal record identifier | 
**cichemId** | **character** | Chemical identifier (cichem_id) | 
**exportDate** | **character** | Data export date (ISO-8601 timestamp) | 
**dataVersion** | **character** | Data version | 
**valueStd** | **numeric** | Standardized property value | [optional] 
**unitsStd** | **character** | Units for the aggregated property value | [optional] 
**originalValue** | **numeric** | Numeric property value before unit standardization | [optional] 
**originalUnits** | **character** | Units reported by the source | [optional] 
**details** | [**AnyType**](.md) | Record-level metadata as JSON; structure varies by source | [optional] 
**sourceName** | **character** | Source name for the record | [optional] 
**sourceText** | **character** | Full citation or reference text for the source | [optional] 
**url** | **character** | URL associated with the source | [optional] 
**empirical** | **character** | Whether the record is empirical/measured | [optional] 
**propertyName** | **character** | Property name | [optional] 
**description** | **character** | Property description | [optional] 
**qcLevel** | **character** | QC level for the record | [optional] 
**qcDescription** | **character** | QC level description | [optional] 
**propertyValue** | **numeric** | Median property value for the property set | [optional] 
**numRecords** | **integer** | Total number of matching records in the grouped set | [optional] 
**propertyType** | **character** | Whether the source values are empirical or predicted | [optional] 
**originalRecords** | [**AnyType**](.md) | Original source records aggregated into one property bucket as a JSON array | [optional] 


