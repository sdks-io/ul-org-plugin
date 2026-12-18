# chemicalinsights::BioactivitySummaryCipherAssaySummaryResponse

Cipher assay summary projection with chemical-property enrichment for the requested bioactivity summary row.

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**cichemId** | **character** | CIChem checksum chemical identifier used to join to CIRI chemical records | 
**dsstoxSubstanceId** | **character** | DSSTox substance identifier (DTXSID) for the tested chemical | [optional] 
**nAssayEndpointsActive** | **integer** | Count of mc endpoints active for the chemical (in the collection) | [optional] 
**nAssayEndpointsTested** | **integer** | Count of mc endpoints tested for the chemical (in the collection) | [optional] 
**pctAssayEndpointsActive** | **numeric** | Percent of tested mc endpoints active: active/tested x 100 | [optional] 
**rangeAc50** | **character** | AC50 range as text min - max at 2 significant figures (uM) | [optional] 
**ac50RangeNum** | **numeric** | Numeric AC50 range: max_ac50_active - min_ac50_active (uM) | [optional] 
**medianAc50** | **numeric** | Median AC50 among active mc endpoints, 2 significant figures (uM) | [optional] 
**nAssayEndpointsActiveSc** | **integer** | Count of sc endpoints active for the chemical (in the collection) | [optional] 
**nAssayEndpointsTestedSc** | **integer** | Count of sc endpoints tested for the chemical (in the collection) | [optional] 
**pctAssayEndpointsActiveSc** | **numeric** | Percent of tested sc endpoints active: active/tested x 100 | [optional] 
**logkow** | **numeric** | Predicted octanol-water partition coefficient (log Kow) from OPERA | [optional] 
**logkowUnits** | **character** | Units for the log Kow measurement | [optional] 
**averageMass** | **numeric** | Average molecular mass of the chemical | [optional] 
**vaporPressure** | **numeric** | Predicted vapor pressure value for the chemical | [optional] 
**vaporPressureUnits** | **character** | Units for the vapor pressure measurement | [optional] 
**representativeQuality** | **character** | Analytical QC call for the substance sample (pass or caution) | [optional] 
**t0** | **character** | Analytical QC sample purity/stability grade at time 0 | [optional] 
**t4** | **character** | Analytical QC sample purity/stability grade at time 4 | [optional] 
**stabilityOverTime** | **character** | Analytical QC stability call comparing the t0 and t4 timepoints | [optional] 
**annotation** | **character** | Free-text analytical QC annotation for the substance | [optional] 
**flags** | **character** | Analytical QC flags for the substance sample | [optional] 
**exportDate** | **character** | Date the source data were exported from invitrodb/HTTK | 
**dataVersion** | **character** | Version tag of the served data snapshot | 


