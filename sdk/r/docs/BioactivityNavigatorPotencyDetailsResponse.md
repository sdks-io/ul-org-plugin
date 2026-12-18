# chemicalinsights::BioactivityNavigatorPotencyDetailsResponse

Compact potency-details navigator view of mv_bioactivity for a single CIChem: curve-fit potency, cytotoxicity, and assay annotation columns.

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**cichemId** | **character** | CIChem checksum chemical identifier used to join to CIRI chemical records | 
**dsstoxSubstanceId** | **character** | DSSTox substance identifier (DTXSID) for the tested chemical | [optional] 
**aeid** | **integer** | invitrodb assay endpoint id (aeid) | [optional] 
**assayComponentEndpointName** | **character** | Name of the assay component endpoint (aeid) | [optional] 
**assayListNames** | **character** | Assay collections (lists) containing this endpoint (semicolon list) | [optional] 
**m4id** | **integer** | invitrodb level-4 series id (m4id) for the multi-conc concentration-response series | [optional] 
**hitc** | **numeric** | Continuous hitcall (0-1 probability the mc series is active) from tcpl mc5 | [optional] 
**coff** | **numeric** | Efficacy cutoff in response units used to call activity (mc) | [optional] 
**maxMed** | **numeric** | Maximum median response observed across tested concentrations (mc) | [optional] 
**scaledTop** | **numeric** | Efficacy scaled to cutoff, abs(max_med/coff) when active (dimensionless) | [optional] 
**ac50** | **numeric** | Half-maximal activity concentration, AC50 (uM) | [optional] 
**acc** | **numeric** | Activity concentration at cutoff, ACC: where the curve crosses the cutoff (uM) | [optional] 
**bmd** | **numeric** | Benchmark dose concentration producing the benchmark response BMR (uM) | [optional] 
**bmr** | **numeric** | Benchmark response level used to derive the BMD (response units) | [optional] 
**s2id** | **integer** | invitrodb single-conc level-2 (hitcall) series id (s2id) | [optional] 
**hitcSc** | **numeric** | Single-conc hitcall (active/inactive) for the sc representative point | [optional] 
**coffSc** | **numeric** | Single-conc efficacy cutoff in response units | [optional] 
**maxMedSc** | **numeric** | Maximum median response in the single-conc data | [optional] 
**concSc** | **numeric** | Single-conc test concentration for the sc representative point (uM) | [optional] 
**flag** | **character** | invitrodb mc6 flag method ids raised on the fit (comma-separated list) | [optional] 
**nflg** | **integer** | Count of mc6 fit flags raised for the mc series | [optional] 
**fitc** | **integer** | tcpl fit category code describing the curve-fit outcome and shape | [optional] 
**representativeSample** | **character** | True when this row is the representative mc sample for the aeid/substance | [optional] 
**highConfActive** | **character** | High-confidence active: hitc&gt;&#x3D;0.9 and few mc6 flags (nflg&lt;4 or null) and fitc&lt;&gt;36 | [optional] 
**cytotoxMedianUm** | **numeric** | Cytotoxicity burst median concentration (uM) | [optional] 
**cytotoxLowerBoundUm** | **numeric** | Lower bound of the cytotoxicity burst concentration (uM) | [optional] 
**organism** | **character** | Source organism of the assay biological system | [optional] 
**tissue** | **character** | Tissue of origin for the assay system | [optional] 
**cellFormat** | **character** | Cell format of the assay (e.g. cell line, primary cells, cell-free) | [optional] 
**cellShortName** | **character** | Short name of the cell line or cell type used | [optional] 
**intendedTargetFamily** | **character** | Intended target family of the assay (e.g. nuclear receptor) | [optional] 
**officialSymbolCollapsed** | **character** | Official gene symbols for the assay targets (semicolon list) | [optional] 
**exportDate** | **character** | Date the source data were exported from invitrodb/HTTK | 
**dataVersion** | **character** | Version tag of the served data snapshot | 


