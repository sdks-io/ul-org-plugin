# chemicalinsights::ChemicalDetailFullResponse

Core chemical and compound data from CIIW chemistry (dp.dp_chemical_details)

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **integer** | Data Platform surrogate key | 
**chemicalId** | **integer** | Database ID for chemical (internal) | [optional] 
**pubchemCid** | **integer** | PubChem compound identifier (CID) | [optional] 
**cichemId** | **character** | Formatted checksum string ID for chemical | 
**cicompId** | **character** | Formatted checksum string ID for compound (nullable) | [optional] 
**casrn** | **character** | CAS Registry Number of the chemical | 
**dtxcid** | **character** | DSSTox compound identifier (DTXCID) | [optional] 
**dtxsid** | **character** | DSSTox substance identifier (DTXSID) | 
**chemblId** | **character** | ChEMBL identifier | [optional] 
**primaryName** | **character** | Primary name of the chemical | [optional] 
**systematicName** | **character** | Systematic name of the compound (nullable) | [optional] 
**molFormula** | **character** | Molecular formula of the compound (nullable) | [optional] 
**monoisotopicMass** | **numeric** | Monoisotopic mass of the compound (nullable) | [optional] 
**averageMass** | **numeric** | Average mass of the compound (nullable) | [optional] 
**smiles** | **character** | SMILES representation of the compound (nullable) | [optional] 
**inchikey** | **character** | InChIKey of the compound (nullable) | [optional] 
**inchi** | **character** | InChI string of the compound (nullable) | [optional] 
**molfile** | **character** | Molfile (V3000) of the compound (nullable) | [optional] 
**qcLevelName** | **character** | QC level name for the chemical | [optional] 
**qcLevelDescription** | **character** | QC level description for the chemical | [optional] 
**qcLevelWeight** | **numeric** | QC level weight for the chemical | [optional] 
**exportDate** | **character** | Date of export | 
**dataVersion** | **character** | Version of the data | 


