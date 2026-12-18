# chemicalinsights::ChemicalCollectionCatalogFullResponse

Chemical collections data from CIIW Chemistry (cichem_views.mv_collections)

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **integer** | Database primary key for the collection | 
**name** | **character** | Short name for collection | [optional] 
**description** | **character** | Collection description | [optional] 
**chemicalCount** | **integer** | Number of chemicals in collection | [optional] 
**exportDate** | **character** | Date of export | 
**dataVersion** | **character** | Version of the data | 
**referenceUrl** | **character** | Collection reference URL | [optional] 
**updatedAt** | **character** | Date of last metadata update | [optional] 
**createdAt** | **character** | Date of creation | [optional] 
**weight** | **numeric** | Collection display weight (higher weight &#x3D; higher importance) | [optional] 
**collectionId** | **integer** | Collection identifier stored in the collection_id column | [optional] 
**isGenerated** | **character** | Were chemicals assigned to this collection programmatically? | [optional] 
**lastSyncedAt** | **character** | Date of last sync to source (either manual or programmatic) | [optional] 
**displayCipherChemistry** | **character** | Display collection in the chemistry module of the CIPHER app | [optional] 
**displayCipherExposure** | **character** | Display collection in the exposure module of the CIPHER app | [optional] 
**displayCipherHazard** | **character** | Display collection in the hazard module of the CIPHER app | [optional] 
**displayCipherTk** | **character** | Display collection in the toxicokinetics module of the CIPHER app | [optional] 
**projection** | **character** | Projection discriminator identifying this response variant | [Enum: [full]] 


