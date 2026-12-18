# chemicalinsights::ProductionUseProjectionResponse

Production use row for search by chemical ID; the projection property selects the variant.

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**projection** | **character** | Projection that shaped this response; discriminates the response variant | [optional] 
**id** | **integer** | Production/use record ID | 
**cichemId** | **character** | Chemical identifier | 
**dtxsid** | **character** | DSSTox substance identifier | 
**reportedChemicalName** | **character** | Reported chemical name | [optional] 
**reportedChemicalId** | **character** | Reported chemical identifier | [optional] 
**volumeType** | **character** | Volume type (e.g., production, use) | [optional] 
**reportedMinAmount** | **numeric** | Reported minimum amount | [optional] 
**reportedCentralAmount** | **numeric** | Reported central (typical) amount | [optional] 
**reportedMaxAmount** | **numeric** | Reported maximum amount | [optional] 
**units** | **character** | Units of measurement | [optional] 
**countryRegion** | **character** | Country or region | [optional] 
**year** | **integer** | Year as integer | [optional] 
**centralIsBinGm** | **integer** | Indicates if central value represents bin geometric mean (1&#x3D;yes, 0&#x3D;no) | [optional] 
**kgMax** | **numeric** | Maximum amount normalized to kilograms | [optional] 
**kgMin** | **numeric** | Minimum amount normalized to kilograms | [optional] 
**kgCentral** | **numeric** | Central amount normalized to kilograms | [optional] 
**countryRegionType** | **character** | Country/region type with formatted line breaks | [optional] 
**sourceName** | **character** | Data source name | [optional] 
**shortName** | **character** | Short source name | [optional] 
**sourceType** | **character** | Source type classification | [optional] 
**description** | **character** | Source description | [optional] 
**link** | **character** | Source reference link | [optional] 
**exportDate** | **character** | Export date of the data | 
**dataVersion** | **character** | Data version | 
**source** | **character** | Source identifier | [optional] 
**totalRecords** | **integer** | Total number of records | [optional] 
**hoverText** | **character** | Formatted hover text with region, year, and volume details | [optional] 


