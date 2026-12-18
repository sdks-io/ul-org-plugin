#' Create a new BioactivitySummaryResponse
#'
#' @description
#' Per mc endpoint bioactivity with sc representative overlay, AEDs, cytotox and assay annotations.
#'
#' @docType class
#' @title BioactivitySummaryResponse
#' @description BioactivitySummaryResponse Class
#' @format An \code{R6Class} generator object
#' @field id Surrogate bigint row key for this materialized view (ROW_NUMBER) integer
#' @field cichemId CIChem checksum chemical identifier used to join to CIRI chemical records character
#' @field dsstoxSubstanceId DSSTox substance identifier (DTXSID) for the tested chemical character [optional]
#' @field aeid invitrodb assay endpoint id (aeid) integer [optional]
#' @field assayComponentEndpointName Name of the assay component endpoint (aeid) character [optional]
#' @field modl Winning tcplfit2 curve-fit model name (e.g. hill, gnls, cnst) character [optional]
#' @field fitc tcpl fit category code describing the curve-fit outcome and shape integer [optional]
#' @field fitcOrdr Derived fit-category rank (0/1/2) from fitc codes, used to order curve quality integer [optional]
#' @field actp Activity probability from the mc5 hitcall model (mc5 actp) numeric [optional]
#' @field modelType tcplfit2 winning-model type/directionality indicator (mc5 model_type) integer [optional]
#' @field coff Efficacy cutoff in response units used to call activity (mc) numeric [optional]
#' @field hitc Continuous hitcall (0-1 probability the mc series is active) from tcpl mc5 numeric [optional]
#' @field actc Active call flag: true when continuous hitcall hitc >= 0.9 character [optional]
#' @field bmad Baseline median absolute deviation, the noise estimate for the endpoint (mc) numeric [optional]
#' @field maxMed Maximum median response observed across tested concentrations (mc) numeric [optional]
#' @field coffSc Single-conc efficacy cutoff in response units numeric [optional]
#' @field hitcSc Single-conc hitcall (active/inactive) for the sc representative point numeric [optional]
#' @field bmadSc Baseline median absolute deviation for the single-conc data numeric [optional]
#' @field maxMedSc Maximum median response in the single-conc data numeric [optional]
#' @field concSc Single-conc test concentration for the sc representative point (uM) numeric [optional]
#' @field a tcplfit2 scale parameter a; response-scale term whose meaning depends on the winning model numeric [optional]
#' @field ac10 Concentration at 10 percent of maximal response (uM) numeric [optional]
#' @field ac1sd Concentration at 1 baseline SD (bmad) above baseline (uM) numeric [optional]
#' @field ac20 Concentration at 20 percent of maximal response (uM) numeric [optional]
#' @field ac5 Concentration at 5 percent of maximal response (uM) numeric [optional]
#' @field ac50 Half-maximal activity concentration, AC50 (uM) numeric [optional]
#' @field ac50Loss Loss-side half-maximal concentration for the gain-loss model (uM) numeric [optional]
#' @field acc Activity concentration at cutoff, ACC: where the curve crosses the cutoff (uM) numeric [optional]
#' @field b tcplfit2 concentration-scale parameter b; meaning depends on the winning model numeric [optional]
#' @field bmd Benchmark dose concentration producing the benchmark response BMR (uM) numeric [optional]
#' @field bmdl Lower confidence bound on the benchmark dose (uM) numeric [optional]
#' @field bmdu Upper confidence bound on the benchmark dose (uM) numeric [optional]
#' @field bmr Benchmark response level used to derive the BMD (response units) numeric [optional]
#' @field caikwt Akaike weight of the constant model vs winning model (continuous hitcall component) numeric [optional]
#' @field er Fitted error term: scale of the Student-t error distribution (log scale) numeric [optional]
#' @field ga Gain AC50 parameter: concentration at half-maximal gain response (uM) numeric [optional]
#' @field hitcall Continuous hitcall (0-1 active probability) from mc5_param; >=0.9 treated as active numeric [optional]
#' @field la Loss AC50 parameter for the gain-loss (gnls) model (concentration, uM) numeric [optional]
#' @field loec Lowest observed effect concentration (uM) numeric [optional]
#' @field mll Maximum log-likelihood of the winning model fit numeric [optional]
#' @field p Gain power / slope (Hill coefficient) parameter of the winning model numeric [optional]
#' @field q Loss power / slope parameter for the gain-loss (gnls) model numeric [optional]
#' @field rmse Root mean square error of the winning model fit numeric [optional]
#' @field top Modeled top: maximal response of the winning curve in response units numeric [optional]
#' @field topOverCutoff Ratio of modeled top to the efficacy cutoff (dimensionless efficacy) numeric [optional]
#' @field tp Top parameter (tp): theoretical maximal modeled response of the winning curve numeric [optional]
#' @field scaledTop Efficacy scaled to cutoff, abs(max_med/coff) when active (dimensionless) numeric [optional]
#' @field flag invitrodb mc6 flag method ids raised on the fit (comma-separated list) character [optional]
#' @field nflg Count of mc6 fit flags raised for the mc series integer [optional]
#' @field highConfActive High-confidence active: hitc>=0.9 and few mc6 flags (nflg<4 or null) and fitc<>36 character [optional]
#' @field representativeSample True when this row is the representative mc sample for the aeid/substance character [optional]
#' @field cytotoxMedianUm Cytotoxicity burst median concentration (uM) numeric [optional]
#' @field cytotoxLowerBoundUm Lower bound of the cytotoxicity burst concentration (uM) numeric [optional]
#' @field aedAc50Sumcl50 AED from AC50 via sum-of-clearances HTTK at 50th-percentile Css (mg/kg/day) numeric [optional]
#' @field aedAc50Sumcl95 AED from AC50 via sum-of-clearances HTTK at 95th-percentile Css (mg/kg/day) numeric [optional]
#' @field aedAccSumcl50 AED from ACC via sum-of-clearances HTTK at 50th-percentile Css (mg/kg/day) numeric [optional]
#' @field aedAccSumcl95 AED from ACC via sum-of-clearances HTTK at 95th-percentile Css (mg/kg/day) numeric [optional]
#' @field aedBmdSumcl50 AED from BMD via sum-of-clearances HTTK at 50th-percentile Css (mg/kg/day) numeric [optional]
#' @field aedBmdSumcl95 AED from BMD via sum-of-clearances HTTK at 95th-percentile Css (mg/kg/day) numeric [optional]
#' @field aedValUnit Units of the AED values (mg/kg/day) character [optional]
#' @field httkModel HTTK toxicokinetic model used to derive Css and AEDs character [optional]
#' @field invitrodbVersion invitrodb release version of the source bioactivity data (e.g. 4.3) character [optional]
#' @field httkVersion R httk package version used for the AED calculations character [optional]
#' @field cytotoxLowerCss50 AED of the cytotox lower-bound burst using 50th-percentile Css (mg/kg/day) numeric [optional]
#' @field cytotoxMedianCss50 AED of the cytotox median burst using 50th-percentile Css (mg/kg/day) numeric [optional]
#' @field cytotoxLowerCss95 AED of the cytotox lower-bound burst using 95th-percentile Css (mg/kg/day) numeric [optional]
#' @field cytotoxMedianCss95 AED of the cytotox median burst using 95th-percentile Css (mg/kg/day) numeric [optional]
#' @field assayName Human-readable assay name character [optional]
#' @field assayDesc Assay description text character [optional]
#' @field timepointHr Assay readout timepoint in hours numeric [optional]
#' @field organism Source organism of the assay biological system character [optional]
#' @field tissue Tissue of origin for the assay system character [optional]
#' @field cellFormat Cell format of the assay (e.g. cell line, primary cells, cell-free) character [optional]
#' @field cellShortName Short name of the cell line or cell type used character [optional]
#' @field assaySourceName Assay source or vendor name (e.g. ATG, NVS, BSK) character [optional]
#' @field intendedTargetFamily Intended target family of the assay (e.g. nuclear receptor) character [optional]
#' @field assayListNames Assay collections (lists) containing this endpoint (semicolon list) character [optional]
#' @field officialSymbolCollapsed Official gene symbols for the assay targets (semicolon list) character [optional]
#' @field cytotoxMedianRaw Raw median cytotoxicity concentration before global-MAD adjustment (uM) numeric [optional]
#' @field cytotoxMad Median absolute deviation of the cytotoxicity concentrations (log10 scale) numeric [optional]
#' @field globalMad Global median absolute deviation floor applied to the cytotox estimate numeric [optional]
#' @field cytotoxMedianLog Log10 of the median cytotoxicity burst concentration numeric [optional]
#' @field cytotoxNtested Number of cytotoxicity/burst assays tested for the chemical numeric [optional]
#' @field cytotoxNhit Number of cytotoxicity/burst assays called active for the chemical numeric [optional]
#' @field cytotoxLowerBoundLog Log10 of the lower-bound cytotoxicity burst concentration numeric [optional]
#' @field chid invitrodb internal chemical id (chid) integer [optional]
#' @field spid invitrodb sample id (spid) for the tested chemical sample character [optional]
#' @field m5id invitrodb level-5 series id (m5id) for the multi-conc hitcall record integer [optional]
#' @field m4id invitrodb level-4 series id (m4id) for the multi-conc concentration-response series integer [optional]
#' @field s2id invitrodb single-conc level-2 (hitcall) series id (s2id) integer [optional]
#' @field s1id invitrodb single-conc level-1 (normalized) series id (s1id) integer [optional]
#' @field exportDate Date the source data were exported from invitrodb/HTTK character
#' @field dataVersion Version tag of the served data snapshot character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
BioactivitySummaryResponse <- R6::R6Class(
  "BioactivitySummaryResponse",
  public = list(
    `id` = NULL,
    `cichemId` = NULL,
    `dsstoxSubstanceId` = NULL,
    `aeid` = NULL,
    `assayComponentEndpointName` = NULL,
    `modl` = NULL,
    `fitc` = NULL,
    `fitcOrdr` = NULL,
    `actp` = NULL,
    `modelType` = NULL,
    `coff` = NULL,
    `hitc` = NULL,
    `actc` = NULL,
    `bmad` = NULL,
    `maxMed` = NULL,
    `coffSc` = NULL,
    `hitcSc` = NULL,
    `bmadSc` = NULL,
    `maxMedSc` = NULL,
    `concSc` = NULL,
    `a` = NULL,
    `ac10` = NULL,
    `ac1sd` = NULL,
    `ac20` = NULL,
    `ac5` = NULL,
    `ac50` = NULL,
    `ac50Loss` = NULL,
    `acc` = NULL,
    `b` = NULL,
    `bmd` = NULL,
    `bmdl` = NULL,
    `bmdu` = NULL,
    `bmr` = NULL,
    `caikwt` = NULL,
    `er` = NULL,
    `ga` = NULL,
    `hitcall` = NULL,
    `la` = NULL,
    `loec` = NULL,
    `mll` = NULL,
    `p` = NULL,
    `q` = NULL,
    `rmse` = NULL,
    `top` = NULL,
    `topOverCutoff` = NULL,
    `tp` = NULL,
    `scaledTop` = NULL,
    `flag` = NULL,
    `nflg` = NULL,
    `highConfActive` = NULL,
    `representativeSample` = NULL,
    `cytotoxMedianUm` = NULL,
    `cytotoxLowerBoundUm` = NULL,
    `aedAc50Sumcl50` = NULL,
    `aedAc50Sumcl95` = NULL,
    `aedAccSumcl50` = NULL,
    `aedAccSumcl95` = NULL,
    `aedBmdSumcl50` = NULL,
    `aedBmdSumcl95` = NULL,
    `aedValUnit` = NULL,
    `httkModel` = NULL,
    `invitrodbVersion` = NULL,
    `httkVersion` = NULL,
    `cytotoxLowerCss50` = NULL,
    `cytotoxMedianCss50` = NULL,
    `cytotoxLowerCss95` = NULL,
    `cytotoxMedianCss95` = NULL,
    `assayName` = NULL,
    `assayDesc` = NULL,
    `timepointHr` = NULL,
    `organism` = NULL,
    `tissue` = NULL,
    `cellFormat` = NULL,
    `cellShortName` = NULL,
    `assaySourceName` = NULL,
    `intendedTargetFamily` = NULL,
    `assayListNames` = NULL,
    `officialSymbolCollapsed` = NULL,
    `cytotoxMedianRaw` = NULL,
    `cytotoxMad` = NULL,
    `globalMad` = NULL,
    `cytotoxMedianLog` = NULL,
    `cytotoxNtested` = NULL,
    `cytotoxNhit` = NULL,
    `cytotoxLowerBoundLog` = NULL,
    `chid` = NULL,
    `spid` = NULL,
    `m5id` = NULL,
    `m4id` = NULL,
    `s2id` = NULL,
    `s1id` = NULL,
    `exportDate` = NULL,
    `dataVersion` = NULL,

    #' @description
    #' Initialize a new BioactivitySummaryResponse class.
    #'
    #' @param id Surrogate bigint row key for this materialized view (ROW_NUMBER)
    #' @param cichemId CIChem checksum chemical identifier used to join to CIRI chemical records
    #' @param exportDate Date the source data were exported from invitrodb/HTTK
    #' @param dataVersion Version tag of the served data snapshot
    #' @param dsstoxSubstanceId DSSTox substance identifier (DTXSID) for the tested chemical
    #' @param aeid invitrodb assay endpoint id (aeid)
    #' @param assayComponentEndpointName Name of the assay component endpoint (aeid)
    #' @param modl Winning tcplfit2 curve-fit model name (e.g. hill, gnls, cnst)
    #' @param fitc tcpl fit category code describing the curve-fit outcome and shape
    #' @param fitcOrdr Derived fit-category rank (0/1/2) from fitc codes, used to order curve quality
    #' @param actp Activity probability from the mc5 hitcall model (mc5 actp)
    #' @param modelType tcplfit2 winning-model type/directionality indicator (mc5 model_type)
    #' @param coff Efficacy cutoff in response units used to call activity (mc)
    #' @param hitc Continuous hitcall (0-1 probability the mc series is active) from tcpl mc5
    #' @param actc Active call flag: true when continuous hitcall hitc >= 0.9
    #' @param bmad Baseline median absolute deviation, the noise estimate for the endpoint (mc)
    #' @param maxMed Maximum median response observed across tested concentrations (mc)
    #' @param coffSc Single-conc efficacy cutoff in response units
    #' @param hitcSc Single-conc hitcall (active/inactive) for the sc representative point
    #' @param bmadSc Baseline median absolute deviation for the single-conc data
    #' @param maxMedSc Maximum median response in the single-conc data
    #' @param concSc Single-conc test concentration for the sc representative point (uM)
    #' @param a tcplfit2 scale parameter a; response-scale term whose meaning depends on the winning model
    #' @param ac10 Concentration at 10 percent of maximal response (uM)
    #' @param ac1sd Concentration at 1 baseline SD (bmad) above baseline (uM)
    #' @param ac20 Concentration at 20 percent of maximal response (uM)
    #' @param ac5 Concentration at 5 percent of maximal response (uM)
    #' @param ac50 Half-maximal activity concentration, AC50 (uM)
    #' @param ac50Loss Loss-side half-maximal concentration for the gain-loss model (uM)
    #' @param acc Activity concentration at cutoff, ACC: where the curve crosses the cutoff (uM)
    #' @param b tcplfit2 concentration-scale parameter b; meaning depends on the winning model
    #' @param bmd Benchmark dose concentration producing the benchmark response BMR (uM)
    #' @param bmdl Lower confidence bound on the benchmark dose (uM)
    #' @param bmdu Upper confidence bound on the benchmark dose (uM)
    #' @param bmr Benchmark response level used to derive the BMD (response units)
    #' @param caikwt Akaike weight of the constant model vs winning model (continuous hitcall component)
    #' @param er Fitted error term: scale of the Student-t error distribution (log scale)
    #' @param ga Gain AC50 parameter: concentration at half-maximal gain response (uM)
    #' @param hitcall Continuous hitcall (0-1 active probability) from mc5_param; >=0.9 treated as active
    #' @param la Loss AC50 parameter for the gain-loss (gnls) model (concentration, uM)
    #' @param loec Lowest observed effect concentration (uM)
    #' @param mll Maximum log-likelihood of the winning model fit
    #' @param p Gain power / slope (Hill coefficient) parameter of the winning model
    #' @param q Loss power / slope parameter for the gain-loss (gnls) model
    #' @param rmse Root mean square error of the winning model fit
    #' @param top Modeled top: maximal response of the winning curve in response units
    #' @param topOverCutoff Ratio of modeled top to the efficacy cutoff (dimensionless efficacy)
    #' @param tp Top parameter (tp): theoretical maximal modeled response of the winning curve
    #' @param scaledTop Efficacy scaled to cutoff, abs(max_med/coff) when active (dimensionless)
    #' @param flag invitrodb mc6 flag method ids raised on the fit (comma-separated list)
    #' @param nflg Count of mc6 fit flags raised for the mc series
    #' @param highConfActive High-confidence active: hitc>=0.9 and few mc6 flags (nflg<4 or null) and fitc<>36
    #' @param representativeSample True when this row is the representative mc sample for the aeid/substance
    #' @param cytotoxMedianUm Cytotoxicity burst median concentration (uM)
    #' @param cytotoxLowerBoundUm Lower bound of the cytotoxicity burst concentration (uM)
    #' @param aedAc50Sumcl50 AED from AC50 via sum-of-clearances HTTK at 50th-percentile Css (mg/kg/day)
    #' @param aedAc50Sumcl95 AED from AC50 via sum-of-clearances HTTK at 95th-percentile Css (mg/kg/day)
    #' @param aedAccSumcl50 AED from ACC via sum-of-clearances HTTK at 50th-percentile Css (mg/kg/day)
    #' @param aedAccSumcl95 AED from ACC via sum-of-clearances HTTK at 95th-percentile Css (mg/kg/day)
    #' @param aedBmdSumcl50 AED from BMD via sum-of-clearances HTTK at 50th-percentile Css (mg/kg/day)
    #' @param aedBmdSumcl95 AED from BMD via sum-of-clearances HTTK at 95th-percentile Css (mg/kg/day)
    #' @param aedValUnit Units of the AED values (mg/kg/day)
    #' @param httkModel HTTK toxicokinetic model used to derive Css and AEDs
    #' @param invitrodbVersion invitrodb release version of the source bioactivity data (e.g. 4.3)
    #' @param httkVersion R httk package version used for the AED calculations
    #' @param cytotoxLowerCss50 AED of the cytotox lower-bound burst using 50th-percentile Css (mg/kg/day)
    #' @param cytotoxMedianCss50 AED of the cytotox median burst using 50th-percentile Css (mg/kg/day)
    #' @param cytotoxLowerCss95 AED of the cytotox lower-bound burst using 95th-percentile Css (mg/kg/day)
    #' @param cytotoxMedianCss95 AED of the cytotox median burst using 95th-percentile Css (mg/kg/day)
    #' @param assayName Human-readable assay name
    #' @param assayDesc Assay description text
    #' @param timepointHr Assay readout timepoint in hours
    #' @param organism Source organism of the assay biological system
    #' @param tissue Tissue of origin for the assay system
    #' @param cellFormat Cell format of the assay (e.g. cell line, primary cells, cell-free)
    #' @param cellShortName Short name of the cell line or cell type used
    #' @param assaySourceName Assay source or vendor name (e.g. ATG, NVS, BSK)
    #' @param intendedTargetFamily Intended target family of the assay (e.g. nuclear receptor)
    #' @param assayListNames Assay collections (lists) containing this endpoint (semicolon list)
    #' @param officialSymbolCollapsed Official gene symbols for the assay targets (semicolon list)
    #' @param cytotoxMedianRaw Raw median cytotoxicity concentration before global-MAD adjustment (uM)
    #' @param cytotoxMad Median absolute deviation of the cytotoxicity concentrations (log10 scale)
    #' @param globalMad Global median absolute deviation floor applied to the cytotox estimate
    #' @param cytotoxMedianLog Log10 of the median cytotoxicity burst concentration
    #' @param cytotoxNtested Number of cytotoxicity/burst assays tested for the chemical
    #' @param cytotoxNhit Number of cytotoxicity/burst assays called active for the chemical
    #' @param cytotoxLowerBoundLog Log10 of the lower-bound cytotoxicity burst concentration
    #' @param chid invitrodb internal chemical id (chid)
    #' @param spid invitrodb sample id (spid) for the tested chemical sample
    #' @param m5id invitrodb level-5 series id (m5id) for the multi-conc hitcall record
    #' @param m4id invitrodb level-4 series id (m4id) for the multi-conc concentration-response series
    #' @param s2id invitrodb single-conc level-2 (hitcall) series id (s2id)
    #' @param s1id invitrodb single-conc level-1 (normalized) series id (s1id)
    #' @param ... Other optional arguments.
    initialize = function(`id`, `cichemId`, `exportDate`, `dataVersion`, `dsstoxSubstanceId` = NULL, `aeid` = NULL, `assayComponentEndpointName` = NULL, `modl` = NULL, `fitc` = NULL, `fitcOrdr` = NULL, `actp` = NULL, `modelType` = NULL, `coff` = NULL, `hitc` = NULL, `actc` = NULL, `bmad` = NULL, `maxMed` = NULL, `coffSc` = NULL, `hitcSc` = NULL, `bmadSc` = NULL, `maxMedSc` = NULL, `concSc` = NULL, `a` = NULL, `ac10` = NULL, `ac1sd` = NULL, `ac20` = NULL, `ac5` = NULL, `ac50` = NULL, `ac50Loss` = NULL, `acc` = NULL, `b` = NULL, `bmd` = NULL, `bmdl` = NULL, `bmdu` = NULL, `bmr` = NULL, `caikwt` = NULL, `er` = NULL, `ga` = NULL, `hitcall` = NULL, `la` = NULL, `loec` = NULL, `mll` = NULL, `p` = NULL, `q` = NULL, `rmse` = NULL, `top` = NULL, `topOverCutoff` = NULL, `tp` = NULL, `scaledTop` = NULL, `flag` = NULL, `nflg` = NULL, `highConfActive` = NULL, `representativeSample` = NULL, `cytotoxMedianUm` = NULL, `cytotoxLowerBoundUm` = NULL, `aedAc50Sumcl50` = NULL, `aedAc50Sumcl95` = NULL, `aedAccSumcl50` = NULL, `aedAccSumcl95` = NULL, `aedBmdSumcl50` = NULL, `aedBmdSumcl95` = NULL, `aedValUnit` = NULL, `httkModel` = NULL, `invitrodbVersion` = NULL, `httkVersion` = NULL, `cytotoxLowerCss50` = NULL, `cytotoxMedianCss50` = NULL, `cytotoxLowerCss95` = NULL, `cytotoxMedianCss95` = NULL, `assayName` = NULL, `assayDesc` = NULL, `timepointHr` = NULL, `organism` = NULL, `tissue` = NULL, `cellFormat` = NULL, `cellShortName` = NULL, `assaySourceName` = NULL, `intendedTargetFamily` = NULL, `assayListNames` = NULL, `officialSymbolCollapsed` = NULL, `cytotoxMedianRaw` = NULL, `cytotoxMad` = NULL, `globalMad` = NULL, `cytotoxMedianLog` = NULL, `cytotoxNtested` = NULL, `cytotoxNhit` = NULL, `cytotoxLowerBoundLog` = NULL, `chid` = NULL, `spid` = NULL, `m5id` = NULL, `m4id` = NULL, `s2id` = NULL, `s1id` = NULL, ...) {
      if (!missing(`id`)) {
        if (!(is.numeric(`id`) && length(`id`) == 1)) {
          stop(paste("Error! Invalid data for `id`. Must be an integer:", `id`))
        }
        self$`id` <- `id`
      }
      if (!missing(`cichemId`)) {
        if (!(is.character(`cichemId`) && length(`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", `cichemId`))
        }
        self$`cichemId` <- `cichemId`
      }
      if (!missing(`exportDate`)) {
        if (!(is.character(`exportDate`) && length(`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", `exportDate`))
        }
        self$`exportDate` <- `exportDate`
      }
      if (!missing(`dataVersion`)) {
        if (!(is.character(`dataVersion`) && length(`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", `dataVersion`))
        }
        self$`dataVersion` <- `dataVersion`
      }
      if (!is.null(`dsstoxSubstanceId`)) {
        if (!(is.character(`dsstoxSubstanceId`) && length(`dsstoxSubstanceId`) == 1)) {
          stop(paste("Error! Invalid data for `dsstoxSubstanceId`. Must be a string:", `dsstoxSubstanceId`))
        }
        self$`dsstoxSubstanceId` <- `dsstoxSubstanceId`
      }
      if (!is.null(`aeid`)) {
        if (!(is.numeric(`aeid`) && length(`aeid`) == 1)) {
          stop(paste("Error! Invalid data for `aeid`. Must be an integer:", `aeid`))
        }
        self$`aeid` <- `aeid`
      }
      if (!is.null(`assayComponentEndpointName`)) {
        if (!(is.character(`assayComponentEndpointName`) && length(`assayComponentEndpointName`) == 1)) {
          stop(paste("Error! Invalid data for `assayComponentEndpointName`. Must be a string:", `assayComponentEndpointName`))
        }
        self$`assayComponentEndpointName` <- `assayComponentEndpointName`
      }
      if (!is.null(`modl`)) {
        if (!(is.character(`modl`) && length(`modl`) == 1)) {
          stop(paste("Error! Invalid data for `modl`. Must be a string:", `modl`))
        }
        self$`modl` <- `modl`
      }
      if (!is.null(`fitc`)) {
        if (!(is.numeric(`fitc`) && length(`fitc`) == 1)) {
          stop(paste("Error! Invalid data for `fitc`. Must be an integer:", `fitc`))
        }
        self$`fitc` <- `fitc`
      }
      if (!is.null(`fitcOrdr`)) {
        if (!(is.numeric(`fitcOrdr`) && length(`fitcOrdr`) == 1)) {
          stop(paste("Error! Invalid data for `fitcOrdr`. Must be an integer:", `fitcOrdr`))
        }
        self$`fitcOrdr` <- `fitcOrdr`
      }
      if (!is.null(`actp`)) {
        self$`actp` <- `actp`
      }
      if (!is.null(`modelType`)) {
        if (!(is.numeric(`modelType`) && length(`modelType`) == 1)) {
          stop(paste("Error! Invalid data for `modelType`. Must be an integer:", `modelType`))
        }
        self$`modelType` <- `modelType`
      }
      if (!is.null(`coff`)) {
        self$`coff` <- `coff`
      }
      if (!is.null(`hitc`)) {
        self$`hitc` <- `hitc`
      }
      if (!is.null(`actc`)) {
        if (!(is.logical(`actc`) && length(`actc`) == 1)) {
          stop(paste("Error! Invalid data for `actc`. Must be a boolean:", `actc`))
        }
        self$`actc` <- `actc`
      }
      if (!is.null(`bmad`)) {
        self$`bmad` <- `bmad`
      }
      if (!is.null(`maxMed`)) {
        self$`maxMed` <- `maxMed`
      }
      if (!is.null(`coffSc`)) {
        self$`coffSc` <- `coffSc`
      }
      if (!is.null(`hitcSc`)) {
        self$`hitcSc` <- `hitcSc`
      }
      if (!is.null(`bmadSc`)) {
        self$`bmadSc` <- `bmadSc`
      }
      if (!is.null(`maxMedSc`)) {
        self$`maxMedSc` <- `maxMedSc`
      }
      if (!is.null(`concSc`)) {
        self$`concSc` <- `concSc`
      }
      if (!is.null(`a`)) {
        self$`a` <- `a`
      }
      if (!is.null(`ac10`)) {
        self$`ac10` <- `ac10`
      }
      if (!is.null(`ac1sd`)) {
        self$`ac1sd` <- `ac1sd`
      }
      if (!is.null(`ac20`)) {
        self$`ac20` <- `ac20`
      }
      if (!is.null(`ac5`)) {
        self$`ac5` <- `ac5`
      }
      if (!is.null(`ac50`)) {
        self$`ac50` <- `ac50`
      }
      if (!is.null(`ac50Loss`)) {
        self$`ac50Loss` <- `ac50Loss`
      }
      if (!is.null(`acc`)) {
        self$`acc` <- `acc`
      }
      if (!is.null(`b`)) {
        self$`b` <- `b`
      }
      if (!is.null(`bmd`)) {
        self$`bmd` <- `bmd`
      }
      if (!is.null(`bmdl`)) {
        self$`bmdl` <- `bmdl`
      }
      if (!is.null(`bmdu`)) {
        self$`bmdu` <- `bmdu`
      }
      if (!is.null(`bmr`)) {
        self$`bmr` <- `bmr`
      }
      if (!is.null(`caikwt`)) {
        self$`caikwt` <- `caikwt`
      }
      if (!is.null(`er`)) {
        self$`er` <- `er`
      }
      if (!is.null(`ga`)) {
        self$`ga` <- `ga`
      }
      if (!is.null(`hitcall`)) {
        self$`hitcall` <- `hitcall`
      }
      if (!is.null(`la`)) {
        self$`la` <- `la`
      }
      if (!is.null(`loec`)) {
        self$`loec` <- `loec`
      }
      if (!is.null(`mll`)) {
        self$`mll` <- `mll`
      }
      if (!is.null(`p`)) {
        self$`p` <- `p`
      }
      if (!is.null(`q`)) {
        self$`q` <- `q`
      }
      if (!is.null(`rmse`)) {
        self$`rmse` <- `rmse`
      }
      if (!is.null(`top`)) {
        self$`top` <- `top`
      }
      if (!is.null(`topOverCutoff`)) {
        self$`topOverCutoff` <- `topOverCutoff`
      }
      if (!is.null(`tp`)) {
        self$`tp` <- `tp`
      }
      if (!is.null(`scaledTop`)) {
        self$`scaledTop` <- `scaledTop`
      }
      if (!is.null(`flag`)) {
        if (!(is.character(`flag`) && length(`flag`) == 1)) {
          stop(paste("Error! Invalid data for `flag`. Must be a string:", `flag`))
        }
        self$`flag` <- `flag`
      }
      if (!is.null(`nflg`)) {
        if (!(is.numeric(`nflg`) && length(`nflg`) == 1)) {
          stop(paste("Error! Invalid data for `nflg`. Must be an integer:", `nflg`))
        }
        self$`nflg` <- `nflg`
      }
      if (!is.null(`highConfActive`)) {
        if (!(is.logical(`highConfActive`) && length(`highConfActive`) == 1)) {
          stop(paste("Error! Invalid data for `highConfActive`. Must be a boolean:", `highConfActive`))
        }
        self$`highConfActive` <- `highConfActive`
      }
      if (!is.null(`representativeSample`)) {
        if (!(is.logical(`representativeSample`) && length(`representativeSample`) == 1)) {
          stop(paste("Error! Invalid data for `representativeSample`. Must be a boolean:", `representativeSample`))
        }
        self$`representativeSample` <- `representativeSample`
      }
      if (!is.null(`cytotoxMedianUm`)) {
        self$`cytotoxMedianUm` <- `cytotoxMedianUm`
      }
      if (!is.null(`cytotoxLowerBoundUm`)) {
        self$`cytotoxLowerBoundUm` <- `cytotoxLowerBoundUm`
      }
      if (!is.null(`aedAc50Sumcl50`)) {
        self$`aedAc50Sumcl50` <- `aedAc50Sumcl50`
      }
      if (!is.null(`aedAc50Sumcl95`)) {
        self$`aedAc50Sumcl95` <- `aedAc50Sumcl95`
      }
      if (!is.null(`aedAccSumcl50`)) {
        self$`aedAccSumcl50` <- `aedAccSumcl50`
      }
      if (!is.null(`aedAccSumcl95`)) {
        self$`aedAccSumcl95` <- `aedAccSumcl95`
      }
      if (!is.null(`aedBmdSumcl50`)) {
        self$`aedBmdSumcl50` <- `aedBmdSumcl50`
      }
      if (!is.null(`aedBmdSumcl95`)) {
        self$`aedBmdSumcl95` <- `aedBmdSumcl95`
      }
      if (!is.null(`aedValUnit`)) {
        if (!(is.character(`aedValUnit`) && length(`aedValUnit`) == 1)) {
          stop(paste("Error! Invalid data for `aedValUnit`. Must be a string:", `aedValUnit`))
        }
        self$`aedValUnit` <- `aedValUnit`
      }
      if (!is.null(`httkModel`)) {
        if (!(is.character(`httkModel`) && length(`httkModel`) == 1)) {
          stop(paste("Error! Invalid data for `httkModel`. Must be a string:", `httkModel`))
        }
        self$`httkModel` <- `httkModel`
      }
      if (!is.null(`invitrodbVersion`)) {
        if (!(is.character(`invitrodbVersion`) && length(`invitrodbVersion`) == 1)) {
          stop(paste("Error! Invalid data for `invitrodbVersion`. Must be a string:", `invitrodbVersion`))
        }
        self$`invitrodbVersion` <- `invitrodbVersion`
      }
      if (!is.null(`httkVersion`)) {
        if (!(is.character(`httkVersion`) && length(`httkVersion`) == 1)) {
          stop(paste("Error! Invalid data for `httkVersion`. Must be a string:", `httkVersion`))
        }
        self$`httkVersion` <- `httkVersion`
      }
      if (!is.null(`cytotoxLowerCss50`)) {
        self$`cytotoxLowerCss50` <- `cytotoxLowerCss50`
      }
      if (!is.null(`cytotoxMedianCss50`)) {
        self$`cytotoxMedianCss50` <- `cytotoxMedianCss50`
      }
      if (!is.null(`cytotoxLowerCss95`)) {
        self$`cytotoxLowerCss95` <- `cytotoxLowerCss95`
      }
      if (!is.null(`cytotoxMedianCss95`)) {
        self$`cytotoxMedianCss95` <- `cytotoxMedianCss95`
      }
      if (!is.null(`assayName`)) {
        if (!(is.character(`assayName`) && length(`assayName`) == 1)) {
          stop(paste("Error! Invalid data for `assayName`. Must be a string:", `assayName`))
        }
        self$`assayName` <- `assayName`
      }
      if (!is.null(`assayDesc`)) {
        if (!(is.character(`assayDesc`) && length(`assayDesc`) == 1)) {
          stop(paste("Error! Invalid data for `assayDesc`. Must be a string:", `assayDesc`))
        }
        self$`assayDesc` <- `assayDesc`
      }
      if (!is.null(`timepointHr`)) {
        self$`timepointHr` <- `timepointHr`
      }
      if (!is.null(`organism`)) {
        if (!(is.character(`organism`) && length(`organism`) == 1)) {
          stop(paste("Error! Invalid data for `organism`. Must be a string:", `organism`))
        }
        self$`organism` <- `organism`
      }
      if (!is.null(`tissue`)) {
        if (!(is.character(`tissue`) && length(`tissue`) == 1)) {
          stop(paste("Error! Invalid data for `tissue`. Must be a string:", `tissue`))
        }
        self$`tissue` <- `tissue`
      }
      if (!is.null(`cellFormat`)) {
        if (!(is.character(`cellFormat`) && length(`cellFormat`) == 1)) {
          stop(paste("Error! Invalid data for `cellFormat`. Must be a string:", `cellFormat`))
        }
        self$`cellFormat` <- `cellFormat`
      }
      if (!is.null(`cellShortName`)) {
        if (!(is.character(`cellShortName`) && length(`cellShortName`) == 1)) {
          stop(paste("Error! Invalid data for `cellShortName`. Must be a string:", `cellShortName`))
        }
        self$`cellShortName` <- `cellShortName`
      }
      if (!is.null(`assaySourceName`)) {
        if (!(is.character(`assaySourceName`) && length(`assaySourceName`) == 1)) {
          stop(paste("Error! Invalid data for `assaySourceName`. Must be a string:", `assaySourceName`))
        }
        self$`assaySourceName` <- `assaySourceName`
      }
      if (!is.null(`intendedTargetFamily`)) {
        if (!(is.character(`intendedTargetFamily`) && length(`intendedTargetFamily`) == 1)) {
          stop(paste("Error! Invalid data for `intendedTargetFamily`. Must be a string:", `intendedTargetFamily`))
        }
        self$`intendedTargetFamily` <- `intendedTargetFamily`
      }
      if (!is.null(`assayListNames`)) {
        if (!(is.character(`assayListNames`) && length(`assayListNames`) == 1)) {
          stop(paste("Error! Invalid data for `assayListNames`. Must be a string:", `assayListNames`))
        }
        self$`assayListNames` <- `assayListNames`
      }
      if (!is.null(`officialSymbolCollapsed`)) {
        if (!(is.character(`officialSymbolCollapsed`) && length(`officialSymbolCollapsed`) == 1)) {
          stop(paste("Error! Invalid data for `officialSymbolCollapsed`. Must be a string:", `officialSymbolCollapsed`))
        }
        self$`officialSymbolCollapsed` <- `officialSymbolCollapsed`
      }
      if (!is.null(`cytotoxMedianRaw`)) {
        self$`cytotoxMedianRaw` <- `cytotoxMedianRaw`
      }
      if (!is.null(`cytotoxMad`)) {
        self$`cytotoxMad` <- `cytotoxMad`
      }
      if (!is.null(`globalMad`)) {
        self$`globalMad` <- `globalMad`
      }
      if (!is.null(`cytotoxMedianLog`)) {
        self$`cytotoxMedianLog` <- `cytotoxMedianLog`
      }
      if (!is.null(`cytotoxNtested`)) {
        self$`cytotoxNtested` <- `cytotoxNtested`
      }
      if (!is.null(`cytotoxNhit`)) {
        self$`cytotoxNhit` <- `cytotoxNhit`
      }
      if (!is.null(`cytotoxLowerBoundLog`)) {
        self$`cytotoxLowerBoundLog` <- `cytotoxLowerBoundLog`
      }
      if (!is.null(`chid`)) {
        if (!(is.numeric(`chid`) && length(`chid`) == 1)) {
          stop(paste("Error! Invalid data for `chid`. Must be an integer:", `chid`))
        }
        self$`chid` <- `chid`
      }
      if (!is.null(`spid`)) {
        if (!(is.character(`spid`) && length(`spid`) == 1)) {
          stop(paste("Error! Invalid data for `spid`. Must be a string:", `spid`))
        }
        self$`spid` <- `spid`
      }
      if (!is.null(`m5id`)) {
        if (!(is.numeric(`m5id`) && length(`m5id`) == 1)) {
          stop(paste("Error! Invalid data for `m5id`. Must be an integer:", `m5id`))
        }
        self$`m5id` <- `m5id`
      }
      if (!is.null(`m4id`)) {
        if (!(is.numeric(`m4id`) && length(`m4id`) == 1)) {
          stop(paste("Error! Invalid data for `m4id`. Must be an integer:", `m4id`))
        }
        self$`m4id` <- `m4id`
      }
      if (!is.null(`s2id`)) {
        if (!(is.numeric(`s2id`) && length(`s2id`) == 1)) {
          stop(paste("Error! Invalid data for `s2id`. Must be an integer:", `s2id`))
        }
        self$`s2id` <- `s2id`
      }
      if (!is.null(`s1id`)) {
        if (!(is.numeric(`s1id`) && length(`s1id`) == 1)) {
          stop(paste("Error! Invalid data for `s1id`. Must be an integer:", `s1id`))
        }
        self$`s1id` <- `s1id`
      }
    },

    #' @description
    #' Convert to an R object. This method is deprecated. Use `toSimpleType()` instead.
    toJSON = function() {
      .Deprecated(new = "toSimpleType", msg = "Use the '$toSimpleType()' method instead since that is more clearly named. Use '$toJSONString()' to get a JSON string")
      return(self$toSimpleType())
    },

    #' @description
    #' Convert to a List
    #'
    #' Convert the R6 object to a list to work more easily with other tooling.
    #'
    #' @return BioactivitySummaryResponse as a base R list.
    #' @examples
    #' # convert array of BioactivitySummaryResponse (x) to a data frame
    #' \dontrun{
    #' library(purrr)
    #' library(tibble)
    #' df <- x |> map(\(y)y$toList()) |> map(as_tibble) |> list_rbind()
    #' df
    #' }
    toList = function() {
      return(self$toSimpleType())
    },

    #' @description
    #' Convert BioactivitySummaryResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      BioactivitySummaryResponseObject <- list()
      if (!is.null(self$`id`)) {
        BioactivitySummaryResponseObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`cichemId`)) {
        BioactivitySummaryResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`dsstoxSubstanceId`)) {
        BioactivitySummaryResponseObject[["dsstoxSubstanceId"]] <-
          self$`dsstoxSubstanceId`
      }
      if (!is.null(self$`aeid`)) {
        BioactivitySummaryResponseObject[["aeid"]] <-
          self$`aeid`
      }
      if (!is.null(self$`assayComponentEndpointName`)) {
        BioactivitySummaryResponseObject[["assayComponentEndpointName"]] <-
          self$`assayComponentEndpointName`
      }
      if (!is.null(self$`modl`)) {
        BioactivitySummaryResponseObject[["modl"]] <-
          self$`modl`
      }
      if (!is.null(self$`fitc`)) {
        BioactivitySummaryResponseObject[["fitc"]] <-
          self$`fitc`
      }
      if (!is.null(self$`fitcOrdr`)) {
        BioactivitySummaryResponseObject[["fitcOrdr"]] <-
          self$`fitcOrdr`
      }
      if (!is.null(self$`actp`)) {
        BioactivitySummaryResponseObject[["actp"]] <-
          self$`actp`
      }
      if (!is.null(self$`modelType`)) {
        BioactivitySummaryResponseObject[["modelType"]] <-
          self$`modelType`
      }
      if (!is.null(self$`coff`)) {
        BioactivitySummaryResponseObject[["coff"]] <-
          self$`coff`
      }
      if (!is.null(self$`hitc`)) {
        BioactivitySummaryResponseObject[["hitc"]] <-
          self$`hitc`
      }
      if (!is.null(self$`actc`)) {
        BioactivitySummaryResponseObject[["actc"]] <-
          self$`actc`
      }
      if (!is.null(self$`bmad`)) {
        BioactivitySummaryResponseObject[["bmad"]] <-
          self$`bmad`
      }
      if (!is.null(self$`maxMed`)) {
        BioactivitySummaryResponseObject[["maxMed"]] <-
          self$`maxMed`
      }
      if (!is.null(self$`coffSc`)) {
        BioactivitySummaryResponseObject[["coffSc"]] <-
          self$`coffSc`
      }
      if (!is.null(self$`hitcSc`)) {
        BioactivitySummaryResponseObject[["hitcSc"]] <-
          self$`hitcSc`
      }
      if (!is.null(self$`bmadSc`)) {
        BioactivitySummaryResponseObject[["bmadSc"]] <-
          self$`bmadSc`
      }
      if (!is.null(self$`maxMedSc`)) {
        BioactivitySummaryResponseObject[["maxMedSc"]] <-
          self$`maxMedSc`
      }
      if (!is.null(self$`concSc`)) {
        BioactivitySummaryResponseObject[["concSc"]] <-
          self$`concSc`
      }
      if (!is.null(self$`a`)) {
        BioactivitySummaryResponseObject[["a"]] <-
          self$`a`
      }
      if (!is.null(self$`ac10`)) {
        BioactivitySummaryResponseObject[["ac10"]] <-
          self$`ac10`
      }
      if (!is.null(self$`ac1sd`)) {
        BioactivitySummaryResponseObject[["ac1sd"]] <-
          self$`ac1sd`
      }
      if (!is.null(self$`ac20`)) {
        BioactivitySummaryResponseObject[["ac20"]] <-
          self$`ac20`
      }
      if (!is.null(self$`ac5`)) {
        BioactivitySummaryResponseObject[["ac5"]] <-
          self$`ac5`
      }
      if (!is.null(self$`ac50`)) {
        BioactivitySummaryResponseObject[["ac50"]] <-
          self$`ac50`
      }
      if (!is.null(self$`ac50Loss`)) {
        BioactivitySummaryResponseObject[["ac50Loss"]] <-
          self$`ac50Loss`
      }
      if (!is.null(self$`acc`)) {
        BioactivitySummaryResponseObject[["acc"]] <-
          self$`acc`
      }
      if (!is.null(self$`b`)) {
        BioactivitySummaryResponseObject[["b"]] <-
          self$`b`
      }
      if (!is.null(self$`bmd`)) {
        BioactivitySummaryResponseObject[["bmd"]] <-
          self$`bmd`
      }
      if (!is.null(self$`bmdl`)) {
        BioactivitySummaryResponseObject[["bmdl"]] <-
          self$`bmdl`
      }
      if (!is.null(self$`bmdu`)) {
        BioactivitySummaryResponseObject[["bmdu"]] <-
          self$`bmdu`
      }
      if (!is.null(self$`bmr`)) {
        BioactivitySummaryResponseObject[["bmr"]] <-
          self$`bmr`
      }
      if (!is.null(self$`caikwt`)) {
        BioactivitySummaryResponseObject[["caikwt"]] <-
          self$`caikwt`
      }
      if (!is.null(self$`er`)) {
        BioactivitySummaryResponseObject[["er"]] <-
          self$`er`
      }
      if (!is.null(self$`ga`)) {
        BioactivitySummaryResponseObject[["ga"]] <-
          self$`ga`
      }
      if (!is.null(self$`hitcall`)) {
        BioactivitySummaryResponseObject[["hitcall"]] <-
          self$`hitcall`
      }
      if (!is.null(self$`la`)) {
        BioactivitySummaryResponseObject[["la"]] <-
          self$`la`
      }
      if (!is.null(self$`loec`)) {
        BioactivitySummaryResponseObject[["loec"]] <-
          self$`loec`
      }
      if (!is.null(self$`mll`)) {
        BioactivitySummaryResponseObject[["mll"]] <-
          self$`mll`
      }
      if (!is.null(self$`p`)) {
        BioactivitySummaryResponseObject[["p"]] <-
          self$`p`
      }
      if (!is.null(self$`q`)) {
        BioactivitySummaryResponseObject[["q"]] <-
          self$`q`
      }
      if (!is.null(self$`rmse`)) {
        BioactivitySummaryResponseObject[["rmse"]] <-
          self$`rmse`
      }
      if (!is.null(self$`top`)) {
        BioactivitySummaryResponseObject[["top"]] <-
          self$`top`
      }
      if (!is.null(self$`topOverCutoff`)) {
        BioactivitySummaryResponseObject[["topOverCutoff"]] <-
          self$`topOverCutoff`
      }
      if (!is.null(self$`tp`)) {
        BioactivitySummaryResponseObject[["tp"]] <-
          self$`tp`
      }
      if (!is.null(self$`scaledTop`)) {
        BioactivitySummaryResponseObject[["scaledTop"]] <-
          self$`scaledTop`
      }
      if (!is.null(self$`flag`)) {
        BioactivitySummaryResponseObject[["flag"]] <-
          self$`flag`
      }
      if (!is.null(self$`nflg`)) {
        BioactivitySummaryResponseObject[["nflg"]] <-
          self$`nflg`
      }
      if (!is.null(self$`highConfActive`)) {
        BioactivitySummaryResponseObject[["highConfActive"]] <-
          self$`highConfActive`
      }
      if (!is.null(self$`representativeSample`)) {
        BioactivitySummaryResponseObject[["representativeSample"]] <-
          self$`representativeSample`
      }
      if (!is.null(self$`cytotoxMedianUm`)) {
        BioactivitySummaryResponseObject[["cytotoxMedianUm"]] <-
          self$`cytotoxMedianUm`
      }
      if (!is.null(self$`cytotoxLowerBoundUm`)) {
        BioactivitySummaryResponseObject[["cytotoxLowerBoundUm"]] <-
          self$`cytotoxLowerBoundUm`
      }
      if (!is.null(self$`aedAc50Sumcl50`)) {
        BioactivitySummaryResponseObject[["aedAc50Sumcl50"]] <-
          self$`aedAc50Sumcl50`
      }
      if (!is.null(self$`aedAc50Sumcl95`)) {
        BioactivitySummaryResponseObject[["aedAc50Sumcl95"]] <-
          self$`aedAc50Sumcl95`
      }
      if (!is.null(self$`aedAccSumcl50`)) {
        BioactivitySummaryResponseObject[["aedAccSumcl50"]] <-
          self$`aedAccSumcl50`
      }
      if (!is.null(self$`aedAccSumcl95`)) {
        BioactivitySummaryResponseObject[["aedAccSumcl95"]] <-
          self$`aedAccSumcl95`
      }
      if (!is.null(self$`aedBmdSumcl50`)) {
        BioactivitySummaryResponseObject[["aedBmdSumcl50"]] <-
          self$`aedBmdSumcl50`
      }
      if (!is.null(self$`aedBmdSumcl95`)) {
        BioactivitySummaryResponseObject[["aedBmdSumcl95"]] <-
          self$`aedBmdSumcl95`
      }
      if (!is.null(self$`aedValUnit`)) {
        BioactivitySummaryResponseObject[["aedValUnit"]] <-
          self$`aedValUnit`
      }
      if (!is.null(self$`httkModel`)) {
        BioactivitySummaryResponseObject[["httkModel"]] <-
          self$`httkModel`
      }
      if (!is.null(self$`invitrodbVersion`)) {
        BioactivitySummaryResponseObject[["invitrodbVersion"]] <-
          self$`invitrodbVersion`
      }
      if (!is.null(self$`httkVersion`)) {
        BioactivitySummaryResponseObject[["httkVersion"]] <-
          self$`httkVersion`
      }
      if (!is.null(self$`cytotoxLowerCss50`)) {
        BioactivitySummaryResponseObject[["cytotoxLowerCss50"]] <-
          self$`cytotoxLowerCss50`
      }
      if (!is.null(self$`cytotoxMedianCss50`)) {
        BioactivitySummaryResponseObject[["cytotoxMedianCss50"]] <-
          self$`cytotoxMedianCss50`
      }
      if (!is.null(self$`cytotoxLowerCss95`)) {
        BioactivitySummaryResponseObject[["cytotoxLowerCss95"]] <-
          self$`cytotoxLowerCss95`
      }
      if (!is.null(self$`cytotoxMedianCss95`)) {
        BioactivitySummaryResponseObject[["cytotoxMedianCss95"]] <-
          self$`cytotoxMedianCss95`
      }
      if (!is.null(self$`assayName`)) {
        BioactivitySummaryResponseObject[["assayName"]] <-
          self$`assayName`
      }
      if (!is.null(self$`assayDesc`)) {
        BioactivitySummaryResponseObject[["assayDesc"]] <-
          self$`assayDesc`
      }
      if (!is.null(self$`timepointHr`)) {
        BioactivitySummaryResponseObject[["timepointHr"]] <-
          self$`timepointHr`
      }
      if (!is.null(self$`organism`)) {
        BioactivitySummaryResponseObject[["organism"]] <-
          self$`organism`
      }
      if (!is.null(self$`tissue`)) {
        BioactivitySummaryResponseObject[["tissue"]] <-
          self$`tissue`
      }
      if (!is.null(self$`cellFormat`)) {
        BioactivitySummaryResponseObject[["cellFormat"]] <-
          self$`cellFormat`
      }
      if (!is.null(self$`cellShortName`)) {
        BioactivitySummaryResponseObject[["cellShortName"]] <-
          self$`cellShortName`
      }
      if (!is.null(self$`assaySourceName`)) {
        BioactivitySummaryResponseObject[["assaySourceName"]] <-
          self$`assaySourceName`
      }
      if (!is.null(self$`intendedTargetFamily`)) {
        BioactivitySummaryResponseObject[["intendedTargetFamily"]] <-
          self$`intendedTargetFamily`
      }
      if (!is.null(self$`assayListNames`)) {
        BioactivitySummaryResponseObject[["assayListNames"]] <-
          self$`assayListNames`
      }
      if (!is.null(self$`officialSymbolCollapsed`)) {
        BioactivitySummaryResponseObject[["officialSymbolCollapsed"]] <-
          self$`officialSymbolCollapsed`
      }
      if (!is.null(self$`cytotoxMedianRaw`)) {
        BioactivitySummaryResponseObject[["cytotoxMedianRaw"]] <-
          self$`cytotoxMedianRaw`
      }
      if (!is.null(self$`cytotoxMad`)) {
        BioactivitySummaryResponseObject[["cytotoxMad"]] <-
          self$`cytotoxMad`
      }
      if (!is.null(self$`globalMad`)) {
        BioactivitySummaryResponseObject[["globalMad"]] <-
          self$`globalMad`
      }
      if (!is.null(self$`cytotoxMedianLog`)) {
        BioactivitySummaryResponseObject[["cytotoxMedianLog"]] <-
          self$`cytotoxMedianLog`
      }
      if (!is.null(self$`cytotoxNtested`)) {
        BioactivitySummaryResponseObject[["cytotoxNtested"]] <-
          self$`cytotoxNtested`
      }
      if (!is.null(self$`cytotoxNhit`)) {
        BioactivitySummaryResponseObject[["cytotoxNhit"]] <-
          self$`cytotoxNhit`
      }
      if (!is.null(self$`cytotoxLowerBoundLog`)) {
        BioactivitySummaryResponseObject[["cytotoxLowerBoundLog"]] <-
          self$`cytotoxLowerBoundLog`
      }
      if (!is.null(self$`chid`)) {
        BioactivitySummaryResponseObject[["chid"]] <-
          self$`chid`
      }
      if (!is.null(self$`spid`)) {
        BioactivitySummaryResponseObject[["spid"]] <-
          self$`spid`
      }
      if (!is.null(self$`m5id`)) {
        BioactivitySummaryResponseObject[["m5id"]] <-
          self$`m5id`
      }
      if (!is.null(self$`m4id`)) {
        BioactivitySummaryResponseObject[["m4id"]] <-
          self$`m4id`
      }
      if (!is.null(self$`s2id`)) {
        BioactivitySummaryResponseObject[["s2id"]] <-
          self$`s2id`
      }
      if (!is.null(self$`s1id`)) {
        BioactivitySummaryResponseObject[["s1id"]] <-
          self$`s1id`
      }
      if (!is.null(self$`exportDate`)) {
        BioactivitySummaryResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        BioactivitySummaryResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      return(BioactivitySummaryResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of BioactivitySummaryResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of BioactivitySummaryResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`cichemId`)) {
        self$`cichemId` <- this_object$`cichemId`
      }
      if (!is.null(this_object$`dsstoxSubstanceId`)) {
        self$`dsstoxSubstanceId` <- this_object$`dsstoxSubstanceId`
      }
      if (!is.null(this_object$`aeid`)) {
        self$`aeid` <- this_object$`aeid`
      }
      if (!is.null(this_object$`assayComponentEndpointName`)) {
        self$`assayComponentEndpointName` <- this_object$`assayComponentEndpointName`
      }
      if (!is.null(this_object$`modl`)) {
        self$`modl` <- this_object$`modl`
      }
      if (!is.null(this_object$`fitc`)) {
        self$`fitc` <- this_object$`fitc`
      }
      if (!is.null(this_object$`fitcOrdr`)) {
        self$`fitcOrdr` <- this_object$`fitcOrdr`
      }
      if (!is.null(this_object$`actp`)) {
        self$`actp` <- this_object$`actp`
      }
      if (!is.null(this_object$`modelType`)) {
        self$`modelType` <- this_object$`modelType`
      }
      if (!is.null(this_object$`coff`)) {
        self$`coff` <- this_object$`coff`
      }
      if (!is.null(this_object$`hitc`)) {
        self$`hitc` <- this_object$`hitc`
      }
      if (!is.null(this_object$`actc`)) {
        self$`actc` <- this_object$`actc`
      }
      if (!is.null(this_object$`bmad`)) {
        self$`bmad` <- this_object$`bmad`
      }
      if (!is.null(this_object$`maxMed`)) {
        self$`maxMed` <- this_object$`maxMed`
      }
      if (!is.null(this_object$`coffSc`)) {
        self$`coffSc` <- this_object$`coffSc`
      }
      if (!is.null(this_object$`hitcSc`)) {
        self$`hitcSc` <- this_object$`hitcSc`
      }
      if (!is.null(this_object$`bmadSc`)) {
        self$`bmadSc` <- this_object$`bmadSc`
      }
      if (!is.null(this_object$`maxMedSc`)) {
        self$`maxMedSc` <- this_object$`maxMedSc`
      }
      if (!is.null(this_object$`concSc`)) {
        self$`concSc` <- this_object$`concSc`
      }
      if (!is.null(this_object$`a`)) {
        self$`a` <- this_object$`a`
      }
      if (!is.null(this_object$`ac10`)) {
        self$`ac10` <- this_object$`ac10`
      }
      if (!is.null(this_object$`ac1sd`)) {
        self$`ac1sd` <- this_object$`ac1sd`
      }
      if (!is.null(this_object$`ac20`)) {
        self$`ac20` <- this_object$`ac20`
      }
      if (!is.null(this_object$`ac5`)) {
        self$`ac5` <- this_object$`ac5`
      }
      if (!is.null(this_object$`ac50`)) {
        self$`ac50` <- this_object$`ac50`
      }
      if (!is.null(this_object$`ac50Loss`)) {
        self$`ac50Loss` <- this_object$`ac50Loss`
      }
      if (!is.null(this_object$`acc`)) {
        self$`acc` <- this_object$`acc`
      }
      if (!is.null(this_object$`b`)) {
        self$`b` <- this_object$`b`
      }
      if (!is.null(this_object$`bmd`)) {
        self$`bmd` <- this_object$`bmd`
      }
      if (!is.null(this_object$`bmdl`)) {
        self$`bmdl` <- this_object$`bmdl`
      }
      if (!is.null(this_object$`bmdu`)) {
        self$`bmdu` <- this_object$`bmdu`
      }
      if (!is.null(this_object$`bmr`)) {
        self$`bmr` <- this_object$`bmr`
      }
      if (!is.null(this_object$`caikwt`)) {
        self$`caikwt` <- this_object$`caikwt`
      }
      if (!is.null(this_object$`er`)) {
        self$`er` <- this_object$`er`
      }
      if (!is.null(this_object$`ga`)) {
        self$`ga` <- this_object$`ga`
      }
      if (!is.null(this_object$`hitcall`)) {
        self$`hitcall` <- this_object$`hitcall`
      }
      if (!is.null(this_object$`la`)) {
        self$`la` <- this_object$`la`
      }
      if (!is.null(this_object$`loec`)) {
        self$`loec` <- this_object$`loec`
      }
      if (!is.null(this_object$`mll`)) {
        self$`mll` <- this_object$`mll`
      }
      if (!is.null(this_object$`p`)) {
        self$`p` <- this_object$`p`
      }
      if (!is.null(this_object$`q`)) {
        self$`q` <- this_object$`q`
      }
      if (!is.null(this_object$`rmse`)) {
        self$`rmse` <- this_object$`rmse`
      }
      if (!is.null(this_object$`top`)) {
        self$`top` <- this_object$`top`
      }
      if (!is.null(this_object$`topOverCutoff`)) {
        self$`topOverCutoff` <- this_object$`topOverCutoff`
      }
      if (!is.null(this_object$`tp`)) {
        self$`tp` <- this_object$`tp`
      }
      if (!is.null(this_object$`scaledTop`)) {
        self$`scaledTop` <- this_object$`scaledTop`
      }
      if (!is.null(this_object$`flag`)) {
        self$`flag` <- this_object$`flag`
      }
      if (!is.null(this_object$`nflg`)) {
        self$`nflg` <- this_object$`nflg`
      }
      if (!is.null(this_object$`highConfActive`)) {
        self$`highConfActive` <- this_object$`highConfActive`
      }
      if (!is.null(this_object$`representativeSample`)) {
        self$`representativeSample` <- this_object$`representativeSample`
      }
      if (!is.null(this_object$`cytotoxMedianUm`)) {
        self$`cytotoxMedianUm` <- this_object$`cytotoxMedianUm`
      }
      if (!is.null(this_object$`cytotoxLowerBoundUm`)) {
        self$`cytotoxLowerBoundUm` <- this_object$`cytotoxLowerBoundUm`
      }
      if (!is.null(this_object$`aedAc50Sumcl50`)) {
        self$`aedAc50Sumcl50` <- this_object$`aedAc50Sumcl50`
      }
      if (!is.null(this_object$`aedAc50Sumcl95`)) {
        self$`aedAc50Sumcl95` <- this_object$`aedAc50Sumcl95`
      }
      if (!is.null(this_object$`aedAccSumcl50`)) {
        self$`aedAccSumcl50` <- this_object$`aedAccSumcl50`
      }
      if (!is.null(this_object$`aedAccSumcl95`)) {
        self$`aedAccSumcl95` <- this_object$`aedAccSumcl95`
      }
      if (!is.null(this_object$`aedBmdSumcl50`)) {
        self$`aedBmdSumcl50` <- this_object$`aedBmdSumcl50`
      }
      if (!is.null(this_object$`aedBmdSumcl95`)) {
        self$`aedBmdSumcl95` <- this_object$`aedBmdSumcl95`
      }
      if (!is.null(this_object$`aedValUnit`)) {
        self$`aedValUnit` <- this_object$`aedValUnit`
      }
      if (!is.null(this_object$`httkModel`)) {
        self$`httkModel` <- this_object$`httkModel`
      }
      if (!is.null(this_object$`invitrodbVersion`)) {
        self$`invitrodbVersion` <- this_object$`invitrodbVersion`
      }
      if (!is.null(this_object$`httkVersion`)) {
        self$`httkVersion` <- this_object$`httkVersion`
      }
      if (!is.null(this_object$`cytotoxLowerCss50`)) {
        self$`cytotoxLowerCss50` <- this_object$`cytotoxLowerCss50`
      }
      if (!is.null(this_object$`cytotoxMedianCss50`)) {
        self$`cytotoxMedianCss50` <- this_object$`cytotoxMedianCss50`
      }
      if (!is.null(this_object$`cytotoxLowerCss95`)) {
        self$`cytotoxLowerCss95` <- this_object$`cytotoxLowerCss95`
      }
      if (!is.null(this_object$`cytotoxMedianCss95`)) {
        self$`cytotoxMedianCss95` <- this_object$`cytotoxMedianCss95`
      }
      if (!is.null(this_object$`assayName`)) {
        self$`assayName` <- this_object$`assayName`
      }
      if (!is.null(this_object$`assayDesc`)) {
        self$`assayDesc` <- this_object$`assayDesc`
      }
      if (!is.null(this_object$`timepointHr`)) {
        self$`timepointHr` <- this_object$`timepointHr`
      }
      if (!is.null(this_object$`organism`)) {
        self$`organism` <- this_object$`organism`
      }
      if (!is.null(this_object$`tissue`)) {
        self$`tissue` <- this_object$`tissue`
      }
      if (!is.null(this_object$`cellFormat`)) {
        self$`cellFormat` <- this_object$`cellFormat`
      }
      if (!is.null(this_object$`cellShortName`)) {
        self$`cellShortName` <- this_object$`cellShortName`
      }
      if (!is.null(this_object$`assaySourceName`)) {
        self$`assaySourceName` <- this_object$`assaySourceName`
      }
      if (!is.null(this_object$`intendedTargetFamily`)) {
        self$`intendedTargetFamily` <- this_object$`intendedTargetFamily`
      }
      if (!is.null(this_object$`assayListNames`)) {
        self$`assayListNames` <- this_object$`assayListNames`
      }
      if (!is.null(this_object$`officialSymbolCollapsed`)) {
        self$`officialSymbolCollapsed` <- this_object$`officialSymbolCollapsed`
      }
      if (!is.null(this_object$`cytotoxMedianRaw`)) {
        self$`cytotoxMedianRaw` <- this_object$`cytotoxMedianRaw`
      }
      if (!is.null(this_object$`cytotoxMad`)) {
        self$`cytotoxMad` <- this_object$`cytotoxMad`
      }
      if (!is.null(this_object$`globalMad`)) {
        self$`globalMad` <- this_object$`globalMad`
      }
      if (!is.null(this_object$`cytotoxMedianLog`)) {
        self$`cytotoxMedianLog` <- this_object$`cytotoxMedianLog`
      }
      if (!is.null(this_object$`cytotoxNtested`)) {
        self$`cytotoxNtested` <- this_object$`cytotoxNtested`
      }
      if (!is.null(this_object$`cytotoxNhit`)) {
        self$`cytotoxNhit` <- this_object$`cytotoxNhit`
      }
      if (!is.null(this_object$`cytotoxLowerBoundLog`)) {
        self$`cytotoxLowerBoundLog` <- this_object$`cytotoxLowerBoundLog`
      }
      if (!is.null(this_object$`chid`)) {
        self$`chid` <- this_object$`chid`
      }
      if (!is.null(this_object$`spid`)) {
        self$`spid` <- this_object$`spid`
      }
      if (!is.null(this_object$`m5id`)) {
        self$`m5id` <- this_object$`m5id`
      }
      if (!is.null(this_object$`m4id`)) {
        self$`m4id` <- this_object$`m4id`
      }
      if (!is.null(this_object$`s2id`)) {
        self$`s2id` <- this_object$`s2id`
      }
      if (!is.null(this_object$`s1id`)) {
        self$`s1id` <- this_object$`s1id`
      }
      if (!is.null(this_object$`exportDate`)) {
        self$`exportDate` <- this_object$`exportDate`
      }
      if (!is.null(this_object$`dataVersion`)) {
        self$`dataVersion` <- this_object$`dataVersion`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return BioactivitySummaryResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of BioactivitySummaryResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of BioactivitySummaryResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`cichemId` <- this_object$`cichemId`
      self$`dsstoxSubstanceId` <- this_object$`dsstoxSubstanceId`
      self$`aeid` <- this_object$`aeid`
      self$`assayComponentEndpointName` <- this_object$`assayComponentEndpointName`
      self$`modl` <- this_object$`modl`
      self$`fitc` <- this_object$`fitc`
      self$`fitcOrdr` <- this_object$`fitcOrdr`
      self$`actp` <- this_object$`actp`
      self$`modelType` <- this_object$`modelType`
      self$`coff` <- this_object$`coff`
      self$`hitc` <- this_object$`hitc`
      self$`actc` <- this_object$`actc`
      self$`bmad` <- this_object$`bmad`
      self$`maxMed` <- this_object$`maxMed`
      self$`coffSc` <- this_object$`coffSc`
      self$`hitcSc` <- this_object$`hitcSc`
      self$`bmadSc` <- this_object$`bmadSc`
      self$`maxMedSc` <- this_object$`maxMedSc`
      self$`concSc` <- this_object$`concSc`
      self$`a` <- this_object$`a`
      self$`ac10` <- this_object$`ac10`
      self$`ac1sd` <- this_object$`ac1sd`
      self$`ac20` <- this_object$`ac20`
      self$`ac5` <- this_object$`ac5`
      self$`ac50` <- this_object$`ac50`
      self$`ac50Loss` <- this_object$`ac50Loss`
      self$`acc` <- this_object$`acc`
      self$`b` <- this_object$`b`
      self$`bmd` <- this_object$`bmd`
      self$`bmdl` <- this_object$`bmdl`
      self$`bmdu` <- this_object$`bmdu`
      self$`bmr` <- this_object$`bmr`
      self$`caikwt` <- this_object$`caikwt`
      self$`er` <- this_object$`er`
      self$`ga` <- this_object$`ga`
      self$`hitcall` <- this_object$`hitcall`
      self$`la` <- this_object$`la`
      self$`loec` <- this_object$`loec`
      self$`mll` <- this_object$`mll`
      self$`p` <- this_object$`p`
      self$`q` <- this_object$`q`
      self$`rmse` <- this_object$`rmse`
      self$`top` <- this_object$`top`
      self$`topOverCutoff` <- this_object$`topOverCutoff`
      self$`tp` <- this_object$`tp`
      self$`scaledTop` <- this_object$`scaledTop`
      self$`flag` <- this_object$`flag`
      self$`nflg` <- this_object$`nflg`
      self$`highConfActive` <- this_object$`highConfActive`
      self$`representativeSample` <- this_object$`representativeSample`
      self$`cytotoxMedianUm` <- this_object$`cytotoxMedianUm`
      self$`cytotoxLowerBoundUm` <- this_object$`cytotoxLowerBoundUm`
      self$`aedAc50Sumcl50` <- this_object$`aedAc50Sumcl50`
      self$`aedAc50Sumcl95` <- this_object$`aedAc50Sumcl95`
      self$`aedAccSumcl50` <- this_object$`aedAccSumcl50`
      self$`aedAccSumcl95` <- this_object$`aedAccSumcl95`
      self$`aedBmdSumcl50` <- this_object$`aedBmdSumcl50`
      self$`aedBmdSumcl95` <- this_object$`aedBmdSumcl95`
      self$`aedValUnit` <- this_object$`aedValUnit`
      self$`httkModel` <- this_object$`httkModel`
      self$`invitrodbVersion` <- this_object$`invitrodbVersion`
      self$`httkVersion` <- this_object$`httkVersion`
      self$`cytotoxLowerCss50` <- this_object$`cytotoxLowerCss50`
      self$`cytotoxMedianCss50` <- this_object$`cytotoxMedianCss50`
      self$`cytotoxLowerCss95` <- this_object$`cytotoxLowerCss95`
      self$`cytotoxMedianCss95` <- this_object$`cytotoxMedianCss95`
      self$`assayName` <- this_object$`assayName`
      self$`assayDesc` <- this_object$`assayDesc`
      self$`timepointHr` <- this_object$`timepointHr`
      self$`organism` <- this_object$`organism`
      self$`tissue` <- this_object$`tissue`
      self$`cellFormat` <- this_object$`cellFormat`
      self$`cellShortName` <- this_object$`cellShortName`
      self$`assaySourceName` <- this_object$`assaySourceName`
      self$`intendedTargetFamily` <- this_object$`intendedTargetFamily`
      self$`assayListNames` <- this_object$`assayListNames`
      self$`officialSymbolCollapsed` <- this_object$`officialSymbolCollapsed`
      self$`cytotoxMedianRaw` <- this_object$`cytotoxMedianRaw`
      self$`cytotoxMad` <- this_object$`cytotoxMad`
      self$`globalMad` <- this_object$`globalMad`
      self$`cytotoxMedianLog` <- this_object$`cytotoxMedianLog`
      self$`cytotoxNtested` <- this_object$`cytotoxNtested`
      self$`cytotoxNhit` <- this_object$`cytotoxNhit`
      self$`cytotoxLowerBoundLog` <- this_object$`cytotoxLowerBoundLog`
      self$`chid` <- this_object$`chid`
      self$`spid` <- this_object$`spid`
      self$`m5id` <- this_object$`m5id`
      self$`m4id` <- this_object$`m4id`
      self$`s2id` <- this_object$`s2id`
      self$`s1id` <- this_object$`s1id`
      self$`exportDate` <- this_object$`exportDate`
      self$`dataVersion` <- this_object$`dataVersion`
      self
    },

    #' @description
    #' Validate JSON input with respect to BioactivitySummaryResponse and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
      # check the required field `id`
      if (!is.null(input_json$`id`)) {
        if (!(is.numeric(input_json$`id`) && length(input_json$`id`) == 1)) {
          stop(paste("Error! Invalid data for `id`. Must be an integer:", input_json$`id`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for BioactivitySummaryResponse: the required field `id` is missing."))
      }
      # check the required field `cichemId`
      if (!is.null(input_json$`cichemId`)) {
        if (!(is.character(input_json$`cichemId`) && length(input_json$`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", input_json$`cichemId`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for BioactivitySummaryResponse: the required field `cichemId` is missing."))
      }
      # check the required field `exportDate`
      if (!is.null(input_json$`exportDate`)) {
        if (!(is.character(input_json$`exportDate`) && length(input_json$`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", input_json$`exportDate`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for BioactivitySummaryResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for BioactivitySummaryResponse: the required field `dataVersion` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of BioactivitySummaryResponse
    toString = function() {
      self$toJSONString()
    },

    #' @description
    #' Return true if the values in all fields are valid.
    #'
    #' @return true if the values in all fields are valid.
    isValid = function() {
      # check if the required `id` is null
      if (is.null(self$`id`)) {
        return(FALSE)
      }

      # check if the required `cichemId` is null
      if (is.null(self$`cichemId`)) {
        return(FALSE)
      }

      # check if the required `exportDate` is null
      if (is.null(self$`exportDate`)) {
        return(FALSE)
      }

      # check if the required `dataVersion` is null
      if (is.null(self$`dataVersion`)) {
        return(FALSE)
      }

      TRUE
    },

    #' @description
    #' Return a list of invalid fields (if any).
    #'
    #' @return A list of invalid fields (if any).
    getInvalidFields = function() {
      invalid_fields <- list()
      # check if the required `id` is null
      if (is.null(self$`id`)) {
        invalid_fields["id"] <- "Non-nullable required field `id` cannot be null."
      }

      # check if the required `cichemId` is null
      if (is.null(self$`cichemId`)) {
        invalid_fields["cichemId"] <- "Non-nullable required field `cichemId` cannot be null."
      }

      # check if the required `exportDate` is null
      if (is.null(self$`exportDate`)) {
        invalid_fields["exportDate"] <- "Non-nullable required field `exportDate` cannot be null."
      }

      # check if the required `dataVersion` is null
      if (is.null(self$`dataVersion`)) {
        invalid_fields["dataVersion"] <- "Non-nullable required field `dataVersion` cannot be null."
      }

      invalid_fields
    },

    #' @description
    #' Print the object
    print = function() {
      print(jsonlite::prettify(self$toJSONString()))
      invisible(self)
    }
  ),
  # Lock the class to prevent modifications to the method or field
  lock_class = TRUE
)
## Uncomment below to unlock the class to allow modifications of the method or field
# BioactivitySummaryResponse$unlock()
#
## Below is an example to define the print function
# BioactivitySummaryResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# BioactivitySummaryResponse$lock()

