# chemicalinsights::ChemicalSearchStandardResponse

Chemical search row from dp.dp_chemical_search (standard projection)

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **integer** | Data Platform surrogate key | 
**cichemId** | **character** | Formatted checksum string ID for chemical | 
**casrn** | **character** | CAS Registry Number of the chemical | 
**smiles** | **character** | SMILES representation of the compound (nullable) | [optional] 
**preferredName** | **character** | Preferred name of the chemical | 
**searchName** | **character** | Category of the searchable name or identifier the value belongs to (search_name) | [optional] 
**searchValue** | **character** | Searchable name or identifier value (search_value) that matched the input | [optional] 
**rank** | **integer** | Match ranking of the search value (lower ranks first) | [optional] 
**hasStructureImage** | **character** | Whether a structure image is available for the chemical | [optional] 


