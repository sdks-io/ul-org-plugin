# chemicalinsights::CollectionChemicalNavigatorTkColsHistoResponse

Collection-type histogram bucket for the toxicokinetics navigator (cipher-tk-cols-histo projection): number of the chemical's collections per collection tag (type)

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**collectionType** | **character** | Name of tag (collection type); Unspecified groups collections with no domain tag | [optional] 
**collectionTypeDescription** | **character** | Description of tag | [optional] 
**weight** | **numeric** | Weight of the collection tag (higher weight &#x3D; higher importance); -1 for the Unspecified bucket | [optional] 
**collectionCount** | **integer** | Number of collections with this tag | [optional] 
**projection** | **character** | Projection discriminator identifying this response variant | [Enum: [cipher-tk-cols-histo]] 


