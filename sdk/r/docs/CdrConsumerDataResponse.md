# chemicalinsights::CdrConsumerDataResponse

EPA CDR Consumer and Commercial use data

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **integer** | Table primary key | 
**cichemId** | **character** | Chemical Insights Registry of Chemicals Identifier | 
**dtxsid** | **character** | EPA DSSTox Substance Identifier | 
**reportedChemicalName** | **character** | Chemical name as reported in source | [optional] 
**reportedChemicalId** | **character** | Chemical identifier as reported in source | [optional] 
**consumerCommercialProductCategory** | **character** | Consumer or commercial product category in which chemical is used, as reported in EPA CDR | [optional] 
**otherCategoryDescription** | **character** | Text description of other category from CDR | [optional] 
**epaFacilityRegistryId** | **character** | EPA Facility Registry Service Identifier | [optional] 
**siteAddressLine1** | **character** | Facility address part 1 | [optional] 
**siteAddressLine2** | **character** | Facility address part 2 | [optional] 
**siteCity** | **character** | Facility city | [optional] 
**siteCountyParish** | **character** | Facility county or parish | [optional] 
**siteState** | **character** | Facility state | [optional] 
**sitePostalCode** | **character** | Facility postal code | [optional] 
**exportDate** | **character** | Date exported from database | 
**dataVersion** | **character** | Database version | 
**shortCategory** | **character** | Short category name | [optional] 


