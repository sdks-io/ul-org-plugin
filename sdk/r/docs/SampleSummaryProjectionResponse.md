# chemicalinsights::SampleSummaryProjectionResponse

Sample summary row search by CiChem ID; the projection property selects the variant.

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
**harmonizedMedium** | **character** | Harmonized medium classification | [optional] 
**detectionCount** | **integer** | Number of detections | [optional] 
**measurementCount** | **integer** | Number of measurements | [optional] 
**fullSourceName** | **character** | Full source name | [optional] 
**shortSourceName** | **character** | Short source name for grouping | [optional] 
**sourceDescription** | **character** | Source description | [optional] 
**exportDate** | **character** | Export timestamp | 
**dataVersion** | **character** | Data version | 
**countType** | **character** | Type of count: n_samples or n_detections | [optional] 
**countTypeLabel** | **character** | Human-readable count type label: Samples or Detections | [optional] 
**countPlot** | **numeric** | Count value for plotting (minimum 0.0001 for log scale) | [optional] 


