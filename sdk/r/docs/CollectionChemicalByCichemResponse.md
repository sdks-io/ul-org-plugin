# chemicalinsights::CollectionChemicalByCichemResponse

Collection-chemical row looked up by cichem id; the projection property selects the variant

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**projection** | **character** | Projection that shaped this response; discriminates the response variant | [optional] 
**id** | **integer** | Data Platform surrogate key | 
**collectionId** | **integer** | Database ID for collection | [optional] 
**chemicalId** | **integer** | Database ID for chemical (FK to mv_chemical_compounds.id) | [optional] 
**exportDate** | **character** | Date of export | 
**dataVersion** | **character** | Version of the data | 
**chemicalIdentifierId** | **integer** | Database ID for chemical (internal), from the chemical details | [optional] 
**chemicalPrimaryName** | **character** | Primary name of the chemical | [optional] 
**chemicalCasrn** | **character** | CAS Registry Number of the chemical | [optional] 
**cichemId** | **character** | Formatted checksum string ID for chemical | 
**name** | **character** | Short name for collection | [optional] 
**description** | **character** | Collection description | [optional] 
**chemicalCount** | **integer** | Number of chemicals in collection | [optional] 
**collectionTypes** | **character** | Semicolon-separated names of the collection&#39;s domain tags (types), ordered by tag weight descending then name; null if the collection has none | [optional] 
**updatedAt** | **character** | Date of last metadata update | [optional] 
**referenceUrl** | **character** | Collection reference URL | [optional] 
**lastSyncedAt** | **character** | Date of last sync to source (either manual or programmatic) | [optional] 
**weight** | **numeric** | Weight of the collection tag (higher weight &#x3D; higher importance); -1 for the Unspecified bucket | [optional] 
**collectionType** | **character** | Name of tag (collection type); Unspecified groups collections with no domain tag | [optional] 
**collectionTypeDescription** | **character** | Description of tag | [optional] 
**collectionCount** | **integer** | Number of collections with this tag | [optional] 


