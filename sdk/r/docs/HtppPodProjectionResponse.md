# chemicalinsights::HtppPodProjectionResponse

HtppPod item returned by the by-cichem-id endpoints; the projection property selects the variant.

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**projection** | **character** | Projection that shaped this response; discriminates the response variant | [optional] 
**id** | **integer** |  | 
**profileSeriesId** | **integer** |  | [optional] 
**profileMetricId** | **integer** |  | [optional] 
**profileStudyId** | **integer** |  | [optional] 
**profileChemSampleId** | **integer** |  | [optional] 
**cichemId** | **character** |  | 
**studyType** | **character** |  | [optional] 
**species** | **character** |  | [optional] 
**cellType** | **character** |  | [optional] 
**isDisplayed** | **character** |  | [optional] 
**pod** | **numeric** |  | [optional] 
**isActive** | **character** |  | [optional] 
**metricName** | **character** |  | [optional] 
**metricTitle** | **character** |  | [optional] 
**seriesName** | **character** |  | [optional] 
**profileSeriesName** | **character** |  | [optional] 
**trtCond** | **character** |  | [optional] 
**expLower** | **numeric** |  | [optional] 
**expUpper** | **numeric** |  | [optional] 
**expUnit** | **character** |  | [optional] 
**expN** | **integer** |  | [optional] 
**expAll** | [**AnyType**](.md) | Exposure values as JSON; structure varies by source | [optional] 
**ctrlType** | **character** |  | [optional] 
**isRef** | **character** |  | [optional] 
**pgId** | **character** |  | [optional] 
**blockId** | **character** |  | [optional] 
**isEnvSample** | **character** |  | [optional] 
**isMixture** | **character** |  | [optional] 
**spid** | **character** |  | [optional] 
**solvent** | **character** |  | [optional] 
**studyName** | **character** |  | [optional] 
**studyTitle** | **character** |  | [optional] 
**studySource** | **character** |  | [optional] 
**minCategoryName** | **character** |  | [optional] 
**podExt** | [**AnyType**](.md) | Extended point-of-departure data as JSON; structure varies by source | [optional] 
**metricDict** | [**AnyType**](.md) | Data dictionary for the extra fields in podExt | [optional] 
**exportDate** | **character** |  | 
**dataVersion** | **character** |  | 
**httrPODs** | [**array[HttrPodNavigatorResponse]**](HttrPodNavigatorResponse.md) | List of HTTR POD records | [optional] 
**htppPODs** | [**array[HtppPodNavigatorResponse]**](HtppPodNavigatorResponse.md) | List of HTPP POD records | [optional] 


