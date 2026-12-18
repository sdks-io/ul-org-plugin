# chemicalinsights::AssessmentCancerPotency

Cancer potency assessment record with its derived in vivo summary records for the cancer potency projection

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **integer** | Autoincrement unique record identifier column | 
**dataVersion** | **character** | Database version | 
**cichemId** | **character** | Chemical Insights Unique Chemical ID | 
**dtxsid** | **character** | DSSTox generic substance ID | 
**source** | **character** | Originator of source data | [optional] 
**subSource** | **character** | Originator subgroup of source data | [optional] 
**assessmentValueNameFull** | **character** | Assessment value name full | [optional] 
**assessmentValueNameAbbreviated** | **character** | Effect level type | [optional] 
**assessmentValueDetails** | **character** | Effect level subtype | [optional] 
**assessmentValueNameAdjustment** | **character** | Adjustment applied to the assessment value name | [optional] 
**assessmentValueNameCategory** | **character** | Category of the assessment value name | [optional] 
**assessmentValueType** | **character** | Assessment value type | [optional] 
**assessmentValue** | **numeric** | Numeric value of the record, corresponding to the toxval_type | [optional] 
**assessmentUnits** | **character** | Units of the numeric value | [optional] 
**studyType** | **character** | Study category based on exposure duration | [optional] 
**durationValue** | **numeric** | Numeric length of exposure duration | [optional] 
**durationUnits** | **character** | Units of the numeric exposure duration | [optional] 
**durationDays** | **numeric** | Exposure duration expressed in days | [optional] 
**exposureRoute** | **character** | Exposure route to the test chemical | [optional] 
**media** | **character** | Test chemical vehicle | [optional] 
**studyGroup** | **character** | A group of records within a source that are from the same study | [optional] 
**citation** | **character** | Long form of the reference | [optional] 
**reportYear** | **character** | Report year | [optional] 
**tamdbId** | **integer** | Autoincremented database identifier for the cancer potency assessment record | [optional] 
**sourceUrl** | **character** | URL for the source | [optional] 
**subsourceUrl** | **character** | URL for the subsource | [optional] 
**storedSourceRecord** | **character** | Clowder document link | [optional] 
**population** | **character** | Population | [optional] 
**totalUncertaintyFactor** | **character** | Total uncertainty factor | [optional] 
**tamdbIdC** | **integer** | Related tamdb_id from cancer assessment used to derive in vivo records | [optional] 
**inVivo** | [**array[AssessmentCancerPotencyInVivo]**](AssessmentCancerPotencyInVivo.md) | Derived in vivo summary records. Empty when no related in vivo records exist (tamdb_id_c is null). | [optional] 


