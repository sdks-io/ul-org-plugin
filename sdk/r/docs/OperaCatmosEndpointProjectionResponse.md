# chemicalinsights::OperaCatmosEndpointProjectionResponse

OperaCatmosEndpoint row returned by the by-cichem-id endpoints; the projection property selects the variant.

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**projection** | **character** | Projection that shaped this response; discriminates the response variant | [optional] 
**id** | **integer** | Internal record identifier | 
**cichemId** | **character** | Chemical identifier (cichem_id) | 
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
**moleculeId** | **integer** | Molecule identifier | [optional] 
**inchikey** | **character** | InChI key | [optional] 
**originalSmiles** | **character** | Original SMILES | [optional] 
**numConnectedComponents** | **integer** | Number of connected components | [optional] 
**canonicalQsarr** | **character** | Canonical QSAR-ready structure | [optional] 
**inchiCodeQsarr** | **character** | InChI code QSAR-ready | [optional] 
**inchiKeyQsarr** | **character** | InChI key QSAR-ready | [optional] 
**saltSolvent** | **character** | Salt or solvent | [optional] 
**saltSolventId** | **integer** | Salt or solvent identifier | [optional] 
**isQsarReady** | **character** | QSAR-ready flag | [optional] 
**discardError** | **character** | Discard error message | [optional] 
**monoisotopicMass** | **numeric** | Monoisotopic mass | [optional] 
**averageMass** | **numeric** | Average mass | [optional] 
**exportDate** | **character** | Data export date (ISO-8601 timestamp) | 
**dataVersion** | **character** | Data version | 


