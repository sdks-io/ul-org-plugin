# chemicalinsights::CollectionChemicalNavigatorTkColsResponse

Collection containing the chemical, for the toxicokinetics navigator (cipher-tk-cols projection)

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**collectionId** | **integer** | Database ID for collection | [optional] 
**name** | **character** | Short name for collection | [optional] 
**description** | **character** | Collection description | [optional] 
**chemicalCount** | **integer** | Number of chemicals in collection | [optional] 
**collectionTypes** | **character** | Semicolon-separated names of the collection&#39;s domain tags (types), ordered by tag weight descending then name; null if the collection has none | [optional] 
**updatedAt** | **character** | Date of last metadata update | [optional] 
**referenceUrl** | **character** | Collection reference URL | [optional] 
**lastSyncedAt** | **character** | Date of last sync to source (either manual or programmatic) | [optional] 
**weight** | **numeric** | Collection display weight (higher weight &#x3D; higher importance) | [optional] 
**exportDate** | **character** | Date of export | 
**dataVersion** | **character** | Version of the data | 
**projection** | **character** | Projection discriminator identifying this response variant | [Enum: [cipher-tk-cols]] 


