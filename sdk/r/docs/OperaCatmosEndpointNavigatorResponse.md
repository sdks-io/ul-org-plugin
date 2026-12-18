# chemicalinsights::OperaCatmosEndpointNavigatorResponse

Cipher projection of OPERA CatMOS endpoint predictions (optimized for Navigator UI)

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**modelType** | **character** | Model type | [optional] 
**model** | **character** | Model name | [optional] 
**endpoint** | **character** | Endpoint name | [optional] 
**mode** | **character** | Mode | [optional] 
**prediction** | **numeric** | Prediction value | [optional] 
**predictionType** | **character** | Prediction type | [optional] 
**adReliability** | **character** | Applicability domain reliability | [optional] 
**ld50Range** | **character** | LD50 range | [optional] 
**ld50Lower** | **numeric** | LD50 lower bound | [optional] 
**ld50Upper** | **numeric** | LD50 upper bound | [optional] 
**adFlag** | **character** | Applicability domain flag | [optional] 
**adIndex** | **numeric** | Applicability domain index | [optional] 
**confIndex** | **numeric** | Confidence index | [optional] 
**operaVersion** | **character** | OPERA version | [optional] 
**vtPred** | **integer** | VT prediction | [optional] 
**ntPred** | **integer** | NT prediction | [optional] 
**epaPred** | **integer** | EPA prediction | [optional] 
**ghsPred** | **integer** | GHS prediction | [optional] 
**casNeighbors** | **array[character]** | CAS neighbors array | [optional] 
**inchiKeyNeighbors** | **array[character]** | InChI key neighbors array | [optional] 
**dtxsidNeighbors** | **array[character]** | DTXSID neighbors array | [optional] 
**expNeighbors** | **array[character]** | Experimental neighbors array | [optional] 
**predNeighbors** | **array[numeric]** | Prediction neighbors array | [optional] 
**exportDate** | **character** | Data export date (ISO-8601 timestamp) | 
**dataVersion** | **character** | Data version | 
**projection** | **character** |  | [Enum: [cipher-catmos]] 


