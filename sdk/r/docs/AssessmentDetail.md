# chemicalinsights::AssessmentDetail

Full hazard assessment projection

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **integer** | Autoincrement unique record identifier column | 
**exportDate** | **character** | Date when data was exported from database version | 
**dataVersion** | **character** | Database version | 
**dtxsid** | **character** | DSSTox generic substance ID | 
**cichemId** | **character** | Chemical Insights Unique Chemical ID | 
**source** | **character** | Originator of source data | [optional] 
**subSource** | **character** | Originator subgroup of source data | [optional] 
**assessmentValueNameFull** | **character** | TBD | [optional] 
**assessmentValueNameAbbreviated** | **character** | Effect level type | [optional] 
**assessmentValueDetails** | **character** | Effect level subtype | [optional] 
**assessmentValueNameAdjustment** | **character** | Adjustment applied to the assessment value name | [optional] 
**assessmentValueNameCategory** | **character** | Category of the assessment value name | [optional] 
**assessmentValueType** | **character** | TBD | [optional] 
**assessmentValue** | **numeric** | Numeric value of the record, corresponding to the toxval_type | [optional] 
**assessmentUnits** | **character** | Units of the numeric value | [optional] 
**durationValue** | **numeric** | Numeric length of exposure duration | [optional] 
**durationUnits** | **character** | Units of the numeric exposure duration | [optional] 
**durationDays** | **numeric** | Exposure duration expressed in days | [optional] 
**exposureRoute** | **character** | Exposure route to the test chemical | [optional] 
**media** | **character** | Test chemical vehicle | [optional] 
**studyGroup** | **character** | A group of records within a source that are from the same study, based on study parameters like chemical identifiers, study type, exposure, study duration, and reference information | [optional] 
**citation** | **character** | Long form of the reference | [optional] 
**doi** | **character** | The reference Digital Object Identifier | [optional] 
**reportYear** | **character** | Report year | [optional] 
**sourceHash** | **character** | Unique identifier for a record based on select record field values | [optional] 
**sourceUrl** | **character** | URL for the source | [optional] 
**subsourceUrl** | **character** | URL for the subsource | [optional] 
**storedSourceRecord** | **character** | Clowder document link | [optional] 
**recordSourceLevel** | **character** | Tag for if the document is where the record was extracted (various) or an additional reference document (\&quot;origin\&quot;) | [optional] 
**studyYear** | **character** | The year in which the observation was made | [optional] 
**population** | **character** | TBD | [optional] 
**totalUncertaintyFactor** | **character** | TBD | [optional] 
**pmid** | **character** | PubMed identifier | [optional] 
**studyType** | **character** | Study category based on exposure duration | [optional] 
**tamdbId** | **integer** | Autoincremented database identifier for the assessment record in TAMDB | [optional] 


