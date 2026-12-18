# chemicalinsights::ChemicalBatchSearchResponse

One row of a batch chemical search, one per submitted input value; unmatched inputs carry suggestions and a no-match message

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **integer** | Data Platform surrogate key of the matched search row | [optional] 
**cichemId** | **character** | Formatted checksum string ID for chemical | [optional] 
**casrn** | **character** | CAS Registry Number of the chemical | [optional] 
**smiles** | **character** | SMILES representation of the compound | [optional] 
**preferredName** | **character** | Preferred name of the chemical | [optional] 
**searchName** | **character** | Category of the searchable name or identifier the value belongs to; null for unmatched rows | [optional] 
**searchValue** | **character** | Searchable name or identifier value that matched the input; null for unmatched rows | [optional] 
**isDuplicate** | **character** | Whether this nonblank cichemId was already returned earlier in this batch | [optional] 
**searchMsg** | **character** | Existing no-match messages joined by a space; empty for matched rows | [optional] 
**suggestions** | **array[character]** | Suggestions for unmatched input; empty for matched rows | [optional] 


