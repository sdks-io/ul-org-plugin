# chemicalinsights::OperaCerappComparaEndpointNavigatorResponse

Cipher projection of OPERA CERAPP/CoMPARA endpoint predictions (optimized for Navigator UI)

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**modelType** | **character** | Model type | [optional] 
**model** | **character** | Model name | [optional] 
**endpoint** | **character** | Endpoint name | [optional] 
**mode** | **character** | Mode | [optional] 
**prediction** | **integer** | Prediction value | [optional] 
**predictionType** | **character** | Prediction type | [optional] 
**adReliability** | **character** | Applicability domain reliability | [optional] 
**adFlag** | **character** | Applicability domain flag | [optional] 
**adIndex** | **numeric** | Applicability domain index | [optional] 
**confIndex** | **numeric** | Confidence index | [optional] 
**operaVersion** | **character** | OPERA version | [optional] 
**casNeighbors** | **array[character]** | Array of CAS neighbor identifiers | [optional] 
**inchiKeyNeighbors** | **array[character]** | Array of InChI key neighbor identifiers | [optional] 
**dtxsidNeighbors** | **array[character]** | Array of DTXSID neighbor identifiers | [optional] 
**expNeighbors** | **array[character]** | Array of experimental neighbor values | [optional] 
**predNeighbors** | **array[character]** | Array of prediction neighbor values | [optional] 
**exportDate** | **character** | Data export date (ISO-8601 timestamp) | 
**dataVersion** | **character** | Data version | 
**projection** | **character** |  | [Enum: [cipher-compara]] 


