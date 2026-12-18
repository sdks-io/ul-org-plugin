# chemicalinsights::BioactivitySummaryEntryResponse

Per-substance combined mc + sc bioactivity summary (full outer join) with QC/stability.

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **integer** | Surrogate bigint row key for this materialized view (ROW_NUMBER) | 
**cichemId** | **character** | CIChem checksum chemical identifier used to join to CIRI chemical records | 
**dsstoxSubstanceId** | **character** | DSSTox substance identifier (DTXSID) for the tested chemical | [optional] 
**nAssayEndpointsActive** | **integer** | Count of mc endpoints active for the chemical (in the collection) | [optional] 
**nAssayEndpointsTested** | **integer** | Count of mc endpoints tested for the chemical (in the collection) | [optional] 
**pctAssayEndpointsActive** | **numeric** | Percent of tested mc endpoints active: active/tested x 100 | [optional] 
**minAc50Active** | **numeric** | Minimum AC50 among active mc endpoints (uM) | [optional] 
**maxAc50Active** | **numeric** | Maximum AC50 among active mc endpoints (uM) | [optional] 
**rangeAc50** | **character** | AC50 range as text min - max at 2 significant figures (uM) | [optional] 
**medianAc50** | **numeric** | Median AC50 among active mc endpoints, 2 significant figures (uM) | [optional] 
**nAssayEndpointsActiveSc** | **integer** | Count of sc endpoints active for the chemical (in the collection) | [optional] 
**nAssayEndpointsTestedSc** | **integer** | Count of sc endpoints tested for the chemical (in the collection) | [optional] 
**pctAssayEndpointsActiveSc** | **numeric** | Percent of tested sc endpoints active: active/tested x 100 | [optional] 
**representativeQuality** | **character** | Analytical QC call for the substance sample (pass or caution) | [optional] 
**t0** | **character** | Analytical QC sample purity/stability grade at time 0 | [optional] 
**t4** | **character** | Analytical QC sample purity/stability grade at time 4 | [optional] 
**stabilityOverTime** | **character** | Analytical QC stability call comparing the t0 and t4 timepoints | [optional] 
**annotation** | **character** | Free-text analytical QC annotation for the substance | [optional] 
**flags** | **character** | Analytical QC flags for the substance sample | [optional] 
**exportDate** | **character** | Date the source data were exported from invitrodb/HTTK | 
**dataVersion** | **character** | Version tag of the served data snapshot | 


