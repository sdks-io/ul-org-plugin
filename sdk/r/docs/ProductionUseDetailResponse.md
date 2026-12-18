# chemicalinsights::ProductionUseDetailResponse

Detailed response for production and use volume data with all available fields

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **integer** | Production/use record ID | 
**cichemId** | **character** | Chemical identifier | 
**dtxsid** | **character** | DSSTox substance identifier | 
**reportedChemicalName** | **character** | Reported chemical name | [optional] 
**reportedChemicalId** | **character** | Reported chemical identifier from source | [optional] 
**volumeType** | **character** | Volume type (e.g., production, use) | [optional] 
**reportedMinAmount** | **numeric** | Reported minimum amount | [optional] 
**reportedCentralAmount** | **numeric** | Reported central (typical) amount | [optional] 
**reportedMaxAmount** | **numeric** | Reported maximum amount | [optional] 
**units** | **character** | Units of measurement | [optional] 
**countryRegion** | **character** | Country or region | [optional] 
**year** | **character** | Reporting year | [optional] 
**centralIsBinGm** | **integer** | Indicates if central value represents bin geometric mean (1&#x3D;yes, 0&#x3D;no) | [optional] 
**kgMax** | **numeric** | Maximum amount normalized to kilograms | [optional] 
**kgMin** | **numeric** | Minimum amount normalized to kilograms | [optional] 
**kgCentral** | **numeric** | Central amount normalized to kilograms | [optional] 
**countryRegionType** | **character** | Country/region type classification | [optional] 
**sourceName** | **character** | Data source name | [optional] 
**shortName** | **character** | Short source name | [optional] 
**sourceType** | **character** | Source type classification | [optional] 
**description** | **character** | Source description | [optional] 
**link** | **character** | Source reference link | [optional] 
**exportDate** | **character** | Export date of the data | 
**dataVersion** | **character** | Data version | 
**projection** | **character** |  | [Enum: [detail]] 


