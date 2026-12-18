# chemicalinsights::AssayListSummaryResponse

Curated assay lists with member endpoints (aeid) and endpoint counts.

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **integer** | Surrogate bigint row key for this materialized view (ROW_NUMBER) | 
**assayListId** | **integer** | invitrodb assay list (collection) id | [optional] 
**name** | **character** | Assay collection (list) name | [optional] 
**description** | **character** | Assay collection (list) description | [optional] 
**aeid** | **integer** | invitrodb assay endpoint id (aeid) | [optional] 
**nAssayEndpointsInList** | **integer** | Number of assay endpoints defined in the collection | [optional] 


