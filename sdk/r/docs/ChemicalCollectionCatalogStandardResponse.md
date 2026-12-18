# chemicalinsights::ChemicalCollectionCatalogStandardResponse

Chemical collections data from CIIW Chemistry (cichem_views.mv_collections)

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **integer** | Database primary key for the collection | 
**name** | **character** | Short name for collection | [optional] 
**description** | **character** | Collection description | [optional] 
**chemicalCount** | **integer** | Number of chemicals in collection | [optional] 
**referenceUrl** | **character** | Collection reference URL | [optional] 
**updatedAt** | **character** | Date of last metadata update | [optional] 
**createdAt** | **character** | Date of creation | [optional] 
**weight** | **numeric** | Collection display weight (higher weight &#x3D; higher importance) | [optional] 
**collectionId** | **integer** | Collection identifier stored in the collection_id column | [optional] 
**projection** | **character** | Projection discriminator identifying this response variant | [Enum: [standard]] 


