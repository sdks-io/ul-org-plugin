# chemicalinsights::ToxcastArPathwayModelProjectionResponse

ToxcastArPathwayModel row returned by the by-cichem-id endpoints; the projection property selects the variant.

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**projection** | **character** | Projection that shaped this response; discriminates the response variant | [optional] 
**id** | **integer** | Unique identifier for the model record | 
**cichemId** | **character** | CIChem chemical identifier | 
**modelType** | **character** | Type of model used | [optional] 
**model** | **character** | Model name or identifier | [optional] 
**endpoint** | **character** | Biological endpoint measured | [optional] 
**agonistMode** | **character** | Mode of agonist activity | [optional] 
**aucAgonist** | **numeric** | Area under the curve for agonist activity | [optional] 
**aucAgonistMin95ci** | **numeric** | Minimum 95% confidence interval for agonist AUC | [optional] 
**aucAgonistMax95ci** | **numeric** | Maximum 95% confidence interval for agonist AUC | [optional] 
**antagonistMode** | **character** | Mode of antagonist activity | [optional] 
**aucAntagonist** | **numeric** | Area under the curve for antagonist activity | [optional] 
**aucAntagonistMin95ci** | **numeric** | Minimum 95% confidence interval for antagonist AUC | [optional] 
**aucAntagonistMax95ci** | **numeric** | Maximum 95% confidence interval for antagonist AUC | [optional] 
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
**mode** | **character** | Mode of activity: agonist_mode or antagonist_mode depending on the source row | [optional] 
**auc** | **numeric** | Area under the curve for the given mode (agonist or antagonist) | [optional] 
**aucMin95ci** | **numeric** | Minimum bound of the 95% confidence interval for AUC | [optional] 
**aucMax95ci** | **numeric** | Maximum bound of the 95% confidence interval for AUC | [optional] 


