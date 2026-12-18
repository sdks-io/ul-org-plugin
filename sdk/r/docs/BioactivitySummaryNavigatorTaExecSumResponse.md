# chemicalinsights::BioactivitySummaryNavigatorTaExecSumResponse

Cipher targeted-assay executive summary projection: compact per-substance mc/sc endpoint counts and percentages.

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**cichemId** | **character** | CIChem checksum chemical identifier used to join to CIRI chemical records | 
**dsstoxSubstanceId** | **character** | DSSTox substance identifier (DTXSID) for the tested chemical | [optional] 
**nAssayEndpointsActive** | **integer** | Count of mc endpoints active for the chemical (in the collection) | [optional] 
**nAssayEndpointsTested** | **integer** | Count of mc endpoints tested for the chemical (in the collection) | [optional] 
**pctAssayEndpointsActive** | **numeric** | Percent of tested mc endpoints active: active/tested x 100 | [optional] 
**nAssayEndpointsActiveSc** | **integer** | Count of sc endpoints active for the chemical (in the collection) | [optional] 
**nAssayEndpointsTestedSc** | **integer** | Count of sc endpoints tested for the chemical (in the collection) | [optional] 
**pctAssayEndpointsActiveSc** | **numeric** | Percent of tested sc endpoints active: active/tested x 100 | [optional] 
**exportDate** | **character** | Date the source data were exported from invitrodb/HTTK | 
**dataVersion** | **character** | Version tag of the served data snapshot | 


