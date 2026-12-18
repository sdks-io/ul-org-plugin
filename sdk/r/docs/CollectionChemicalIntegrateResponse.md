# chemicalinsights::CollectionChemicalIntegrateResponse

Chemical summary row for integrating a collection's chemicals, drawn from the chemical details data

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**chemicalId** | **integer** | Database ID for chemical (internal) | [optional] 
**pubchemCid** | **integer** | PubChem compound identifier (CID) | [optional] 
**cichemId** | **character** | Formatted checksum string ID for chemical | 
**dtxsid** | **character** | DSSTox substance identifier (DTXSID) | 
**primaryName** | **character** | Primary name of the chemical | [optional] 
**casrn** | **character** | CAS Registry Number of the chemical | 
**systematicName** | **character** | Systematic name of the compound (nullable) | [optional] 
**inchikey** | **character** | InChIKey of the compound (nullable) | [optional] 
**smiles** | **character** | SMILES representation of the compound (nullable) | [optional] 
**qcLevelName** | **character** | QC level name for the chemical | [optional] 
**qcLevelDescription** | **character** | QC level description for the chemical | [optional] 
**exportDate** | **character** | Date of export | 
**dataVersion** | **character** | Version of the data | 


