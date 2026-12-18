# chemicalinsights::OperaCerappComparaEndpointProjectionResponse

OperaCerappComparaEndpoint row returned by the by-cichem-id endpoints; the projection property selects the variant.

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
**moleculeId** | **integer** | Molecule identifier | [optional] 
**inchikey** | **character** | InChI key | [optional] 
**originalSmiles** | **character** | Original SMILES string | [optional] 
**numConnectedComponents** | **integer** | Number of connected components | [optional] 
**canonicalQsarr** | **character** | Canonical QSAR-ready structure | [optional] 
**inchiCodeQsarr** | **character** | InChI code QSAR-ready | [optional] 
**inchiKeyQsarr** | **character** | InChI key QSAR-ready | [optional] 
**saltSolvent** | **character** | Salt or solvent information | [optional] 
**saltSolventId** | **integer** | Salt or solvent identifier | [optional] 
**isQsarReady** | **character** | QSAR-ready flag | [optional] 
**discardError** | **character** | Discard error message | [optional] 
**monoisotopicMass** | **numeric** | Monoisotopic mass | [optional] 
**averageMass** | **numeric** | Average mass | [optional] 
**exportDate** | **character** | Data export date (ISO-8601 timestamp) | 
**dataVersion** | **character** | Data version | 


