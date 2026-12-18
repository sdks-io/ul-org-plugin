# chemicalinsights::ChemicalCollectionCatalogArrayResponseInner


## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **integer** | Database primary key for the data-domain summary collection | 
**name** | **character** | Short name for collection | [optional] 
**description** | **character** | Collection description | [optional] 
**chemicalCount** | **integer** | Number of chemicals in collection | [optional] 
**referenceUrl** | **character** | Collection reference URL | [optional] 
**updatedAt** | **character** | Date of last metadata update | [optional] 
**createdAt** | **character** | Date of creation | [optional] 
**weight** | **numeric** | Collection weight (higher weight &#x3D; higher priority) | [optional] 
**collectionId** | **integer** | Collection identifier stored in the collection_id column | [optional] 
**projection** | **character** | Projection discriminator identifying this response variant | [Enum: [cipher-tk-thmb]] 
**exportDate** | **character** | Date of export | 
**dataVersion** | **character** | Version of the data | 
**isGenerated** | **character** | Were chemicals assigned to this collection programmatically? | [optional] 
**lastSyncedAt** | **character** | Date of last sync to source (either manual or programmatic) | [optional] 
**displayCipherChemistry** | **character** | Display collection in the chemistry module of the CIPHER app | [optional] 
**displayCipherExposure** | **character** | Display collection in the exposure module of the CIPHER app | [optional] 
**displayCipherHazard** | **character** | Display collection in the hazard module of the CIPHER app | [optional] 
**displayCipherTk** | **character** | Display collection in the toxicokinetics module of the CIPHER app | [optional] 
**collectionType** | **character** | Name of tag (collection type); Unspecified groups collections with no domain tag | [optional] 
**collectionTypeDescription** | **character** | Description of tag | [optional] 
**collectionCount** | **integer** | Number of collections with this tag | [optional] 
**collectionTypes** | **character** | Semicolon-separated names of the collection&#39;s domain tags (types), ordered by tag weight descending then name; null if the collection has none | [optional] 
**subdomain** | **character** | Indicates a subdomain within the larger data domain (e.g. in vivo vs. in vitro hazard information) | [optional] 
**subdomainCount** | **integer** | Number of chemicals in the subdomain | [optional] 
**totalCount** | **integer** | Number of chemicals in the full data domain | [optional] 
**subgroup** | **character** | Subdomain within the larger data domain; same value as subdomain, retained for backward compatibility | [optional] 


