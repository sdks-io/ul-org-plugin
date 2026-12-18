# chemicalinsights::BioactivityAssayListNavigatorPotencyAssayListResponse

Compact potency-by-assay-list navigator view: representative-sample, high-confidence active hits (hitc >= 0.9) with AC50/cytotoxicity potency and their log10 values.

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**cichemId** | **character** | CIChem checksum chemical identifier used to join to CIRI chemical records | 
**assayListName** | **character** | Assay collection (list) name | [optional] 
**assayComponentEndpointName** | **character** | Name of the assay component endpoint (aeid) | [optional] 
**ac50** | **numeric** | Half-maximal activity concentration, AC50 (uM) | [optional] 
**log10Ac50** | **numeric** | Log10 of the AC50 concentration | [optional] 
**cytotoxMedianUm** | **numeric** | Cytotoxicity burst median concentration (uM) | [optional] 
**log10CytotoxMedianUm** | **numeric** | Log10 of the median cytotoxicity burst concentration | [optional] 


