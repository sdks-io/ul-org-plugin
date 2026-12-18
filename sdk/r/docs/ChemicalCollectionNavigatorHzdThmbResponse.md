# chemicalinsights::ChemicalCollectionNavigatorHzdThmbResponse

Hazard thumbnail data-domain summary collection (cipher-hzd-thmb projection). Chemical collections summarizing the chemical coverage in each data domain (i.e. exposure, toxicokinetics, hazard, risk).

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **integer** | Database primary key for the data-domain summary collection | 
**collectionId** | **integer** | Collection identifier stored in the collection_id column | [optional] 
**weight** | **numeric** | Collection weight (higher weight &#x3D; higher priority) | [optional] 
**description** | **character** | Collection description | [optional] 
**chemicalCount** | **integer** | Number of chemicals in collection | [optional] 
**name** | **character** | Short name for collection | [optional] 
**subgroup** | **character** | Subdomain within the larger data domain; same value as subdomain, retained for backward compatibility | [optional] 
**subdomain** | **character** | Indicates a subdomain within the larger data domain (e.g. in vivo vs. in vitro hazard information) | [optional] 
**subdomainCount** | **integer** | Number of chemicals in the subdomain | [optional] 
**totalCount** | **integer** | Number of chemicals in the full data domain | [optional] 
**projection** | **character** | Projection discriminator identifying this response variant | [Enum: [cipher-hzd-thmb]] 


