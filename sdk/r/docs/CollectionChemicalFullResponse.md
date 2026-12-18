# chemicalinsights::CollectionChemicalFullResponse

Collection-chemical link from cichem_views.mv_collection_chemicals (full projection). Junction table for collection-chemical relationships from CIIW Chemistry

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **integer** | Data Platform surrogate key | 
**collectionId** | **integer** | Database ID for collection (FK to mv_collections.id) | [optional] 
**chemicalId** | **integer** | Database ID for chemical (FK to mv_chemical_compounds.id) | [optional] 
**exportDate** | **character** | Date of export | 
**dataVersion** | **character** | Version of the data | 
**projection** | **character** | Projection discriminator identifying this response variant | [Enum: [full]] 


