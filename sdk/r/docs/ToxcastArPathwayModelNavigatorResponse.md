# chemicalinsights::ToxcastArPathwayModelNavigatorResponse

Cipher projection of ToxCast AR pathway model, combining agonist and antagonist rows (via UNION) into a unified mode/auc shape for UI presentation

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**modelType** | **character** | Type of model used | [optional] 
**model** | **character** | Model name or identifier | [optional] 
**endpoint** | **character** | Biological endpoint measured | [optional] 
**mode** | **character** | Mode of activity: agonist_mode or antagonist_mode depending on the source row | [optional] 
**auc** | **numeric** | Area under the curve for the given mode (agonist or antagonist) | [optional] 
**aucMin95ci** | **numeric** | Minimum bound of the 95% confidence interval for AUC | [optional] 
**aucMax95ci** | **numeric** | Maximum bound of the 95% confidence interval for AUC | [optional] 
**antConfirmationDataFlag** | **character** | Antagonist confirmation data flag | [optional] 
**confScore** | **integer** | Confidence score | [optional] 
**doi** | **character** | Digital Object Identifier for reference | [optional] 
**pmid** | **integer** | PubMed ID for reference | [optional] 
**refName** | **character** | Reference name or citation | [optional] 
**avgZcore** | **numeric** | Average Z-score | [optional] 
**cytotoxMedianUm** | **numeric** | Median cytotoxicity in micromolar | [optional] 
**cytotoxLowerBoundUm** | **numeric** | Lower bound cytotoxicity in micromolar | [optional] 
**cytotoxAssaysHit** | **integer** | Number of cytotoxicity assays hit | [optional] 
**pseudoAc50Median** | **numeric** | Median pseudo AC50 value | [optional] 
**pseudoAc50Min** | **numeric** | Minimum pseudo AC50 value | [optional] 
**pseudoAc10Median** | **numeric** | Median pseudo AC10 value | [optional] 
**pseudoAc10Min** | **numeric** | Minimum pseudo AC10 value | [optional] 
**pseudoAccMedian** | **numeric** | Median pseudo ACC value | [optional] 
**pseudoAccMin** | **numeric** | Minimum pseudo ACC value | [optional] 
**pseudoAcbMedian** | **numeric** | Median pseudo ACB value | [optional] 
**pseudoAcbMin** | **numeric** | Minimum pseudo ACB value | [optional] 
**maximumReceptor** | **character** | Maximum receptor type | [optional] 
**nAssaysTested** | **integer** | Number of assays tested | [optional] 
**nAssaysHit** | **integer** | Number of assays hit | [optional] 
**nAssaysHitHiZ** | **integer** | Number of assays hit with high Z-score | [optional] 
**nAssaysHitLoZ** | **integer** | Number of assays hit with low Z-score | [optional] 
**exportDate** | **character** | Date when data was exported | 
**dataVersion** | **character** | Version of the data | 
**projection** | **character** |  | [Enum: [cipher-toxcast-ar]] 


