# chemicalinsights::EmissionProjectionResponse

Emission row for search by chemical ID (GET and batch POST); the projection property selects the variant.

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**projection** | **character** | Projection that shaped this response; discriminates the response variant | [optional] 
**id** | **integer** | Emission record ID | 
**cichemId** | **character** | Chemical identifier | 
**dtxsid** | **character** | DSSTox substance identifier | 
**reportedChemicalName** | **character** | Reported chemical name | [optional] 
**reportedChemicalId** | **character** | Reported chemical identifier from source | [optional] 
**compartmentActivity** | **character** | Compartment and activity type | [optional] 
**reportedAmount** | **numeric** | Reported emission amount | [optional] 
**units** | **character** | Units of measurement | [optional] 
**kgAmount** | **numeric** | Emission amount normalized to kilograms | [optional] 
**countryRegion** | **character** | Country or region | [optional] 
**year** | **character** | Reporting year | [optional] 
**sourceName** | **character** | Data source name | [optional] 
**stateProvince** | **character** | State or province associated with the emission record | [optional] 
**shortName** | **character** | Short source name | [optional] 
**sourceType** | **character** | Source type classification | [optional] 
**description** | **character** | Source description | [optional] 
**link** | **character** | Source reference link | [optional] 
**exportDate** | **character** | Export date of the data | 
**dataVersion** | **character** | Data version | 
**source** | **character** | Source identifier | [optional] 
**totalRecords** | **integer** | Total number of records | [optional] 


