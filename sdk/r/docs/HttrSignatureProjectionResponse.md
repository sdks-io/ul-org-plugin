# chemicalinsights::HttrSignatureProjectionResponse

HttrSignature item returned by the by-cichem-id endpoints; the projection property selects the variant.

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**projection** | **character** | Projection that shaped this response; discriminates the response variant | [optional] 
**id** | **integer** |  | 
**httrSignatureId** | **integer** |  | [optional] 
**profileSeriesId** | **integer** |  | [optional] 
**profileStudyId** | **integer** |  | [optional] 
**profileChemSampleId** | **integer** |  | [optional] 
**cichemId** | **character** |  | 
**spid** | **character** |  | [optional] 
**species** | **character** |  | [optional] 
**cellType** | **character** |  | [optional] 
**isDisplayed** | **character** |  | [optional] 
**sigName** | **character** |  | [optional] 
**target** | **character** |  | [optional] 
**hitcall** | **numeric** |  | [optional] 
**fitMethod** | **character** |  | [optional] 
**topOverCutoff** | **numeric** |  | [optional] 
**bmd** | **numeric** |  | [optional] 
**bmdl** | **numeric** |  | [optional] 
**bmdu** | **numeric** |  | [optional] 
**bmr** | **numeric** |  | [optional] 
**ac50** | **numeric** |  | [optional] 
**seriesName** | **character** |  | [optional] 
**profileSeriesName** | **character** |  | [optional] 
**trtCond** | **character** |  | [optional] 
**expLower** | **numeric** |  | [optional] 
**expUpper** | **numeric** |  | [optional] 
**expUnit** | **character** |  | [optional] 
**expN** | **integer** |  | [optional] 
**expAll** | [**AnyType**](.md) | Exposure values as JSON; structure varies by source | [optional] 
**ctrlType** | **character** |  | [optional] 
**sigDesc** | **character** |  | [optional] 
**sigSource** | **character** |  | [optional] 
**subSource** | **character** |  | [optional] 
**isDirected** | **character** |  | [optional] 
**isRef** | **character** |  | [optional] 
**pgId** | **character** |  | [optional] 
**blockId** | **character** |  | [optional] 
**isEnvSample** | **character** |  | [optional] 
**isMixture** | **character** |  | [optional] 
**solvent** | **character** |  | [optional] 
**studyName** | **character** |  | [optional] 
**studyTitle** | **character** |  | [optional] 
**studySource** | **character** |  | [optional] 
**isInVitro** | **character** |  | [optional] 
**exportDate** | **character** |  | 
**dataVersion** | **character** |  | 
**signatures** | [**array[HttrSignatureNavigatorResponse]**](HttrSignatureNavigatorResponse.md) | List of signature records | [optional] 
**celltype** | [**array[HttrSignatureCelltypeResponse]**](HttrSignatureCelltypeResponse.md) | List of cell type and treatment condition combinations | [optional] 


