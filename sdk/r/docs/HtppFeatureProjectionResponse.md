# chemicalinsights::HtppFeatureProjectionResponse

HtppFeature item returned by the by-cichem-id endpoints; the projection property selects the variant.

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**projection** | **character** | Projection that shaped this response; discriminates the response variant | [optional] 
**id** | **integer** |  | 
**htppFeatureId** | **integer** |  | [optional] 
**profileSeriesId** | **integer** |  | [optional] 
**profileStudyId** | **integer** |  | [optional] 
**profileChemSampleId** | **integer** |  | [optional] 
**cichemId** | **character** |  | 
**spid** | **character** |  | [optional] 
**species** | **character** |  | [optional] 
**cellType** | **character** |  | [optional] 
**isDisplayed** | **character** |  | [optional] 
**featureTitle** | **character** |  | [optional] 
**catName** | **character** |  | [optional] 
**htppChannel** | **character** |  | [optional] 
**htppModule** | **character** |  | [optional] 
**htppCompartment** | **character** |  | [optional] 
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
**featureName** | **character** |  | [optional] 
**featureIdnum** | **integer** |  | [optional] 
**catDesc** | **character** |  | [optional] 
**channelTitle** | **character** |  | [optional] 
**channelColor** | **character** |  | [optional] 
**moduleTitle** | **character** |  | [optional] 
**compartmentDesc** | **character** |  | [optional] 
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
**features** | [**array[HtppFeatureNavigatorResponse]**](HtppFeatureNavigatorResponse.md) | List of HTPP feature records | [optional] 
**categories** | [**array[HtppCategoryNavigatorResponse]**](HtppCategoryNavigatorResponse.md) | List of category and treatment condition combinations | [optional] 


