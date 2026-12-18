# chemicalinsights::MinimumBioactivityResponse

Minimum bioactive concentrations (MBC) and MBC-derived AEDs per substance.

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **integer** | Surrogate bigint row key for this materialized view (ROW_NUMBER) | 
**cichemId** | **character** | CIChem checksum chemical identifier used to join to CIRI chemical records | 
**dsstoxSubstanceId** | **character** | DSSTox substance identifier (DTXSID) for the tested chemical | [optional] 
**mbcTargetedBattery** | **numeric** | Minimum bioactive concentration across the targeted assay battery (uM) | [optional] 
**mbcAccP05** | **numeric** | 5th-percentile ACC minimum bioactive concentration (uM) | [optional] 
**mbcAc50P05** | **numeric** | 5th-percentile AC50 minimum bioactive concentration (uM) | [optional] 
**mbcTargetedBatteryAedSumcl50** | **numeric** | AED of the targeted-battery MBC, sum-of-clearances 50th-pct Css (mg/kg/day) | [optional] 
**mbcAccP05AedSumcl50** | **numeric** | AED of the 5th-pct ACC MBC, sum-of-clearances 50th-pct Css (mg/kg/day) | [optional] 
**mbcAc50P05AedSumcl50** | **numeric** | AED of the 5th-pct AC50 MBC, sum-of-clearances 50th-pct Css (mg/kg/day) | [optional] 
**mbcTargetedBatteryAedSumcl95** | **numeric** | AED of the targeted-battery MBC, sum-of-clearances 95th-pct Css (mg/kg/day) | [optional] 
**mbcAccP05AedSumcl95** | **numeric** | AED of the 5th-pct ACC MBC, sum-of-clearances 95th-pct Css (mg/kg/day) | [optional] 
**mbcAc50P05AedSumcl95** | **numeric** | AED of the 5th-pct AC50 MBC, sum-of-clearances 95th-pct Css (mg/kg/day) | [optional] 
**exportDate** | **character** | Date the source data were exported from invitrodb/HTTK | 
**dataVersion** | **character** | Version tag of the served data snapshot | 


