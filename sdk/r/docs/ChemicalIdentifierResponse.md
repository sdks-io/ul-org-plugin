# chemicalinsights::ChemicalIdentifierResponse

Chemical identifier row; the projection property selects the variant

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**projection** | **character** | Projection that shaped this response; discriminates the response variant | [optional] 
**id** | **integer** | Data Platform surrogate key | 
**chemicalId** | **integer** | Database ID for chemical (internal, FK to mv_chemical_compounds.id) | [optional] 
**typeName** | **character** | Name of identifier type (e.g., DTXSID, DTXCID, PubChem CID) | [optional] 
**typeDescription** | **character** | Description of identifier type | [optional] 
**typeSortOrder** | **integer** | Sort order of identifier type (ascending, lower first) | [optional] 
**displayInHeaderLinks** | **character** | Display value in header links | [optional] 
**displayInSynonymsList** | **character** | Display value in synonyms list | [optional] 
**displayAsIndividual** | **character** | Display value as an individual entry in the identifiers widget | [optional] 
**value** | **character** | Chemical identifier value | [optional] 
**url** | **character** | The substituted URL for this identifier | [optional] 
**exportDate** | **character** | Date of export | 
**dataVersion** | **character** | Version of the data | 


