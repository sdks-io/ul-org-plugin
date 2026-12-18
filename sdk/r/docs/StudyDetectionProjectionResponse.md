# chemicalinsights::StudyDetectionProjectionResponse

Study detections row search by CiChem ID; the projection property selects the variant.

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**projection** | **character** | Projection that shaped this response; discriminates the response variant | [optional] 
**id** | **integer** | Unique identifier | 
**cichemId** | **character** | Chemical identifier | 
**dtxsid** | **character** | DSSTox substance identifier | 
**reportedChemicalName** | **character** | Reported chemical name | [optional] 
**reportedCasrn** | **character** | Reported CASRN | [optional] 
**reportedMedium** | **character** | Reported medium | [optional] 
**reportedSpecies** | **character** | Reported species | [optional] 
**reportedPopulation** | **character** | Reported population | [optional] 
**reportedSubpopulation** | **character** | Reported subpopulation | [optional] 
**harmonizedMedium** | **character** | Harmonized medium classification | [optional] 
**chemicalStudygroupId** | **character** | Chemical study group identifier | [optional] 
**reportedStatistic** | **character** | Reported statistic type | [optional] 
**reportedResult** | **character** | Reported result value | [optional] 
**reportedUnits** | **character** | Reported units | [optional] 
**reportedDates** | **character** | Reported dates | [optional] 
**years** | **character** | Study years | [optional] 
**cleanedUnits** | **character** | Cleaned/standardized units | [optional] 
**loq** | **character** | Limit of quantification | [optional] 
**lod** | **character** | Limit of detection | [optional] 
**reportedN** | **integer** | Sample size | [optional] 
**reportedNumDetects** | **integer** | Number of detections | [optional] 
**reportedDetectRate** | **character** | Detection rate | [optional] 
**detectNote** | **character** | Detection note | [optional] 
**detected** | **integer** | Detection flag (0&#x3D;not detected, 1&#x3D;detected) | [optional] 
**reportedLocation** | **character** | Reported location | [optional] 
**country** | **character** | Country name for grouping | [optional] 
**stateOrProvince** | **character** | State or province | [optional] 
**reportedReference** | **character** | Reported reference | [optional] 
**reportedLink** | **character** | Reported link/URL | [optional] 
**fullSourceName** | **character** | Full source name | [optional] 
**shortSourceName** | **character** | Short source name for grouping | [optional] 
**sourceDescription** | **character** | Source description | [optional] 
**exportDate** | **character** | Export timestamp | 
**dataVersion** | **character** | Data version | 
**nStudies** | **integer** | Count of distinct studies | [optional] 


