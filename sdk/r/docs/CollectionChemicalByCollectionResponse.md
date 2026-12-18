# chemicalinsights::CollectionChemicalByCollectionResponse

Collection-chemical row looked up by collection id; the projection property selects the variant

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**projection** | **character** | Projection that shaped this response; discriminates the response variant | [optional] 
**id** | **integer** | Data Platform surrogate key | 
**collectionId** | **integer** | Database ID for collection (FK to mv_collections.id) | [optional] 
**chemicalId** | **integer** | Database ID for chemical (FK to mv_chemical_compounds.id) | [optional] 
**exportDate** | **character** | Date of export | 
**dataVersion** | **character** | Version of the data | 
**chemicalIdentifierId** | **integer** | Database ID for chemical (internal), from the chemical details | [optional] 
**chemicalPrimaryName** | **character** | Primary name of the chemical | [optional] 
**chemicalCasrn** | **character** | CAS Registry Number of the chemical | [optional] 
**cichemId** | **character** | Formatted checksum string ID for chemical | 


