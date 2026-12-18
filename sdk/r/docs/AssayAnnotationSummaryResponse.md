# chemicalinsights::AssayAnnotationSummaryResponse

Per-endpoint (aeid) assay-design annotations: assay/source/target/gene metadata.

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **integer** | Surrogate bigint row key for this materialized view (ROW_NUMBER) | 
**aeid** | **integer** | invitrodb assay endpoint id (aeid) | [optional] 
**assayComponentEndpointName** | **character** | Name of the assay component endpoint (aeid) | [optional] 
**intendedTargetFamily** | **character** | Intended target family of the assay (e.g. nuclear receptor) | [optional] 
**assayName** | **character** | Human-readable assay name | [optional] 
**assayDesc** | **character** | Assay description text | [optional] 
**timepointHr** | **numeric** | Assay readout timepoint in hours | [optional] 
**ncbiTaxonId** | **integer** | NCBI taxonomy id of the assay organism | [optional] 
**organism** | **character** | Source organism of the assay biological system | [optional] 
**tissue** | **character** | Tissue of origin for the assay system | [optional] 
**cellFormat** | **character** | Cell format of the assay (e.g. cell line, primary cells, cell-free) | [optional] 
**cellShortName** | **character** | Short name of the cell line or cell type used | [optional] 
**assaySourceName** | **character** | Assay source or vendor name (e.g. ATG, NVS, BSK) | [optional] 
**assayListNames** | **character** | Assay collections (lists) containing this endpoint (semicolon list) | [optional] 
**officialSymbolCollapsed** | **character** | Official gene symbols for the assay targets (semicolon list) | [optional] 


