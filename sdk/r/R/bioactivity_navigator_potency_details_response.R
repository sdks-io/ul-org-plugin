#' Create a new BioactivityNavigatorPotencyDetailsResponse
#'
#' @description
#' Compact potency-details navigator view of mv_bioactivity for a single CIChem: curve-fit potency, cytotoxicity, and assay annotation columns.
#'
#' @docType class
#' @title BioactivityNavigatorPotencyDetailsResponse
#' @description BioactivityNavigatorPotencyDetailsResponse Class
#' @format An \code{R6Class} generator object
#' @field cichemId CIChem checksum chemical identifier used to join to CIRI chemical records character
#' @field dsstoxSubstanceId DSSTox substance identifier (DTXSID) for the tested chemical character [optional]
#' @field aeid invitrodb assay endpoint id (aeid) integer [optional]
#' @field assayComponentEndpointName Name of the assay component endpoint (aeid) character [optional]
#' @field assayListNames Assay collections (lists) containing this endpoint (semicolon list) character [optional]
#' @field m4id invitrodb level-4 series id (m4id) for the multi-conc concentration-response series integer [optional]
#' @field hitc Continuous hitcall (0-1 probability the mc series is active) from tcpl mc5 numeric [optional]
#' @field coff Efficacy cutoff in response units used to call activity (mc) numeric [optional]
#' @field maxMed Maximum median response observed across tested concentrations (mc) numeric [optional]
#' @field scaledTop Efficacy scaled to cutoff, abs(max_med/coff) when active (dimensionless) numeric [optional]
#' @field ac50 Half-maximal activity concentration, AC50 (uM) numeric [optional]
#' @field acc Activity concentration at cutoff, ACC: where the curve crosses the cutoff (uM) numeric [optional]
#' @field bmd Benchmark dose concentration producing the benchmark response BMR (uM) numeric [optional]
#' @field bmr Benchmark response level used to derive the BMD (response units) numeric [optional]
#' @field s2id invitrodb single-conc level-2 (hitcall) series id (s2id) integer [optional]
#' @field hitcSc Single-conc hitcall (active/inactive) for the sc representative point numeric [optional]
#' @field coffSc Single-conc efficacy cutoff in response units numeric [optional]
#' @field maxMedSc Maximum median response in the single-conc data numeric [optional]
#' @field concSc Single-conc test concentration for the sc representative point (uM) numeric [optional]
#' @field flag invitrodb mc6 flag method ids raised on the fit (comma-separated list) character [optional]
#' @field nflg Count of mc6 fit flags raised for the mc series integer [optional]
#' @field fitc tcpl fit category code describing the curve-fit outcome and shape integer [optional]
#' @field representativeSample True when this row is the representative mc sample for the aeid/substance character [optional]
#' @field highConfActive High-confidence active: hitc>=0.9 and few mc6 flags (nflg<4 or null) and fitc<>36 character [optional]
#' @field cytotoxMedianUm Cytotoxicity burst median concentration (uM) numeric [optional]
#' @field cytotoxLowerBoundUm Lower bound of the cytotoxicity burst concentration (uM) numeric [optional]
#' @field organism Source organism of the assay biological system character [optional]
#' @field tissue Tissue of origin for the assay system character [optional]
#' @field cellFormat Cell format of the assay (e.g. cell line, primary cells, cell-free) character [optional]
#' @field cellShortName Short name of the cell line or cell type used character [optional]
#' @field intendedTargetFamily Intended target family of the assay (e.g. nuclear receptor) character [optional]
#' @field officialSymbolCollapsed Official gene symbols for the assay targets (semicolon list) character [optional]
#' @field exportDate Date the source data were exported from invitrodb/HTTK character
#' @field dataVersion Version tag of the served data snapshot character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
BioactivityNavigatorPotencyDetailsResponse <- R6::R6Class(
  "BioactivityNavigatorPotencyDetailsResponse",
  public = list(
    `cichemId` = NULL,
    `dsstoxSubstanceId` = NULL,
    `aeid` = NULL,
    `assayComponentEndpointName` = NULL,
    `assayListNames` = NULL,
    `m4id` = NULL,
    `hitc` = NULL,
    `coff` = NULL,
    `maxMed` = NULL,
    `scaledTop` = NULL,
    `ac50` = NULL,
    `acc` = NULL,
    `bmd` = NULL,
    `bmr` = NULL,
    `s2id` = NULL,
    `hitcSc` = NULL,
    `coffSc` = NULL,
    `maxMedSc` = NULL,
    `concSc` = NULL,
    `flag` = NULL,
    `nflg` = NULL,
    `fitc` = NULL,
    `representativeSample` = NULL,
    `highConfActive` = NULL,
    `cytotoxMedianUm` = NULL,
    `cytotoxLowerBoundUm` = NULL,
    `organism` = NULL,
    `tissue` = NULL,
    `cellFormat` = NULL,
    `cellShortName` = NULL,
    `intendedTargetFamily` = NULL,
    `officialSymbolCollapsed` = NULL,
    `exportDate` = NULL,
    `dataVersion` = NULL,

    #' @description
    #' Initialize a new BioactivityNavigatorPotencyDetailsResponse class.
    #'
    #' @param cichemId CIChem checksum chemical identifier used to join to CIRI chemical records
    #' @param exportDate Date the source data were exported from invitrodb/HTTK
    #' @param dataVersion Version tag of the served data snapshot
    #' @param dsstoxSubstanceId DSSTox substance identifier (DTXSID) for the tested chemical
    #' @param aeid invitrodb assay endpoint id (aeid)
    #' @param assayComponentEndpointName Name of the assay component endpoint (aeid)
    #' @param assayListNames Assay collections (lists) containing this endpoint (semicolon list)
    #' @param m4id invitrodb level-4 series id (m4id) for the multi-conc concentration-response series
    #' @param hitc Continuous hitcall (0-1 probability the mc series is active) from tcpl mc5
    #' @param coff Efficacy cutoff in response units used to call activity (mc)
    #' @param maxMed Maximum median response observed across tested concentrations (mc)
    #' @param scaledTop Efficacy scaled to cutoff, abs(max_med/coff) when active (dimensionless)
    #' @param ac50 Half-maximal activity concentration, AC50 (uM)
    #' @param acc Activity concentration at cutoff, ACC: where the curve crosses the cutoff (uM)
    #' @param bmd Benchmark dose concentration producing the benchmark response BMR (uM)
    #' @param bmr Benchmark response level used to derive the BMD (response units)
    #' @param s2id invitrodb single-conc level-2 (hitcall) series id (s2id)
    #' @param hitcSc Single-conc hitcall (active/inactive) for the sc representative point
    #' @param coffSc Single-conc efficacy cutoff in response units
    #' @param maxMedSc Maximum median response in the single-conc data
    #' @param concSc Single-conc test concentration for the sc representative point (uM)
    #' @param flag invitrodb mc6 flag method ids raised on the fit (comma-separated list)
    #' @param nflg Count of mc6 fit flags raised for the mc series
    #' @param fitc tcpl fit category code describing the curve-fit outcome and shape
    #' @param representativeSample True when this row is the representative mc sample for the aeid/substance
    #' @param highConfActive High-confidence active: hitc>=0.9 and few mc6 flags (nflg<4 or null) and fitc<>36
    #' @param cytotoxMedianUm Cytotoxicity burst median concentration (uM)
    #' @param cytotoxLowerBoundUm Lower bound of the cytotoxicity burst concentration (uM)
    #' @param organism Source organism of the assay biological system
    #' @param tissue Tissue of origin for the assay system
    #' @param cellFormat Cell format of the assay (e.g. cell line, primary cells, cell-free)
    #' @param cellShortName Short name of the cell line or cell type used
    #' @param intendedTargetFamily Intended target family of the assay (e.g. nuclear receptor)
    #' @param officialSymbolCollapsed Official gene symbols for the assay targets (semicolon list)
    #' @param ... Other optional arguments.
    initialize = function(`cichemId`, `exportDate`, `dataVersion`, `dsstoxSubstanceId` = NULL, `aeid` = NULL, `assayComponentEndpointName` = NULL, `assayListNames` = NULL, `m4id` = NULL, `hitc` = NULL, `coff` = NULL, `maxMed` = NULL, `scaledTop` = NULL, `ac50` = NULL, `acc` = NULL, `bmd` = NULL, `bmr` = NULL, `s2id` = NULL, `hitcSc` = NULL, `coffSc` = NULL, `maxMedSc` = NULL, `concSc` = NULL, `flag` = NULL, `nflg` = NULL, `fitc` = NULL, `representativeSample` = NULL, `highConfActive` = NULL, `cytotoxMedianUm` = NULL, `cytotoxLowerBoundUm` = NULL, `organism` = NULL, `tissue` = NULL, `cellFormat` = NULL, `cellShortName` = NULL, `intendedTargetFamily` = NULL, `officialSymbolCollapsed` = NULL, ...) {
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
      if (!is.null(`assayListNames`)) {
        if (!(is.character(`assayListNames`) && length(`assayListNames`) == 1)) {
          stop(paste("Error! Invalid data for `assayListNames`. Must be a string:", `assayListNames`))
        }
        self$`assayListNames` <- `assayListNames`
      }
      if (!is.null(`m4id`)) {
        if (!(is.numeric(`m4id`) && length(`m4id`) == 1)) {
          stop(paste("Error! Invalid data for `m4id`. Must be an integer:", `m4id`))
        }
        self$`m4id` <- `m4id`
      }
      if (!is.null(`hitc`)) {
        self$`hitc` <- `hitc`
      }
      if (!is.null(`coff`)) {
        self$`coff` <- `coff`
      }
      if (!is.null(`maxMed`)) {
        self$`maxMed` <- `maxMed`
      }
      if (!is.null(`scaledTop`)) {
        self$`scaledTop` <- `scaledTop`
      }
      if (!is.null(`ac50`)) {
        self$`ac50` <- `ac50`
      }
      if (!is.null(`acc`)) {
        self$`acc` <- `acc`
      }
      if (!is.null(`bmd`)) {
        self$`bmd` <- `bmd`
      }
      if (!is.null(`bmr`)) {
        self$`bmr` <- `bmr`
      }
      if (!is.null(`s2id`)) {
        if (!(is.numeric(`s2id`) && length(`s2id`) == 1)) {
          stop(paste("Error! Invalid data for `s2id`. Must be an integer:", `s2id`))
        }
        self$`s2id` <- `s2id`
      }
      if (!is.null(`hitcSc`)) {
        self$`hitcSc` <- `hitcSc`
      }
      if (!is.null(`coffSc`)) {
        self$`coffSc` <- `coffSc`
      }
      if (!is.null(`maxMedSc`)) {
        self$`maxMedSc` <- `maxMedSc`
      }
      if (!is.null(`concSc`)) {
        self$`concSc` <- `concSc`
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
      if (!is.null(`fitc`)) {
        if (!(is.numeric(`fitc`) && length(`fitc`) == 1)) {
          stop(paste("Error! Invalid data for `fitc`. Must be an integer:", `fitc`))
        }
        self$`fitc` <- `fitc`
      }
      if (!is.null(`representativeSample`)) {
        if (!(is.logical(`representativeSample`) && length(`representativeSample`) == 1)) {
          stop(paste("Error! Invalid data for `representativeSample`. Must be a boolean:", `representativeSample`))
        }
        self$`representativeSample` <- `representativeSample`
      }
      if (!is.null(`highConfActive`)) {
        if (!(is.logical(`highConfActive`) && length(`highConfActive`) == 1)) {
          stop(paste("Error! Invalid data for `highConfActive`. Must be a boolean:", `highConfActive`))
        }
        self$`highConfActive` <- `highConfActive`
      }
      if (!is.null(`cytotoxMedianUm`)) {
        self$`cytotoxMedianUm` <- `cytotoxMedianUm`
      }
      if (!is.null(`cytotoxLowerBoundUm`)) {
        self$`cytotoxLowerBoundUm` <- `cytotoxLowerBoundUm`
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
      if (!is.null(`intendedTargetFamily`)) {
        if (!(is.character(`intendedTargetFamily`) && length(`intendedTargetFamily`) == 1)) {
          stop(paste("Error! Invalid data for `intendedTargetFamily`. Must be a string:", `intendedTargetFamily`))
        }
        self$`intendedTargetFamily` <- `intendedTargetFamily`
      }
      if (!is.null(`officialSymbolCollapsed`)) {
        if (!(is.character(`officialSymbolCollapsed`) && length(`officialSymbolCollapsed`) == 1)) {
          stop(paste("Error! Invalid data for `officialSymbolCollapsed`. Must be a string:", `officialSymbolCollapsed`))
        }
        self$`officialSymbolCollapsed` <- `officialSymbolCollapsed`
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
    #' @return BioactivityNavigatorPotencyDetailsResponse as a base R list.
    #' @examples
    #' # convert array of BioactivityNavigatorPotencyDetailsResponse (x) to a data frame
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
    #' Convert BioactivityNavigatorPotencyDetailsResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      BioactivityNavigatorPotencyDetailsResponseObject <- list()
      if (!is.null(self$`cichemId`)) {
        BioactivityNavigatorPotencyDetailsResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`dsstoxSubstanceId`)) {
        BioactivityNavigatorPotencyDetailsResponseObject[["dsstoxSubstanceId"]] <-
          self$`dsstoxSubstanceId`
      }
      if (!is.null(self$`aeid`)) {
        BioactivityNavigatorPotencyDetailsResponseObject[["aeid"]] <-
          self$`aeid`
      }
      if (!is.null(self$`assayComponentEndpointName`)) {
        BioactivityNavigatorPotencyDetailsResponseObject[["assayComponentEndpointName"]] <-
          self$`assayComponentEndpointName`
      }
      if (!is.null(self$`assayListNames`)) {
        BioactivityNavigatorPotencyDetailsResponseObject[["assayListNames"]] <-
          self$`assayListNames`
      }
      if (!is.null(self$`m4id`)) {
        BioactivityNavigatorPotencyDetailsResponseObject[["m4id"]] <-
          self$`m4id`
      }
      if (!is.null(self$`hitc`)) {
        BioactivityNavigatorPotencyDetailsResponseObject[["hitc"]] <-
          self$`hitc`
      }
      if (!is.null(self$`coff`)) {
        BioactivityNavigatorPotencyDetailsResponseObject[["coff"]] <-
          self$`coff`
      }
      if (!is.null(self$`maxMed`)) {
        BioactivityNavigatorPotencyDetailsResponseObject[["maxMed"]] <-
          self$`maxMed`
      }
      if (!is.null(self$`scaledTop`)) {
        BioactivityNavigatorPotencyDetailsResponseObject[["scaledTop"]] <-
          self$`scaledTop`
      }
      if (!is.null(self$`ac50`)) {
        BioactivityNavigatorPotencyDetailsResponseObject[["ac50"]] <-
          self$`ac50`
      }
      if (!is.null(self$`acc`)) {
        BioactivityNavigatorPotencyDetailsResponseObject[["acc"]] <-
          self$`acc`
      }
      if (!is.null(self$`bmd`)) {
        BioactivityNavigatorPotencyDetailsResponseObject[["bmd"]] <-
          self$`bmd`
      }
      if (!is.null(self$`bmr`)) {
        BioactivityNavigatorPotencyDetailsResponseObject[["bmr"]] <-
          self$`bmr`
      }
      if (!is.null(self$`s2id`)) {
        BioactivityNavigatorPotencyDetailsResponseObject[["s2id"]] <-
          self$`s2id`
      }
      if (!is.null(self$`hitcSc`)) {
        BioactivityNavigatorPotencyDetailsResponseObject[["hitcSc"]] <-
          self$`hitcSc`
      }
      if (!is.null(self$`coffSc`)) {
        BioactivityNavigatorPotencyDetailsResponseObject[["coffSc"]] <-
          self$`coffSc`
      }
      if (!is.null(self$`maxMedSc`)) {
        BioactivityNavigatorPotencyDetailsResponseObject[["maxMedSc"]] <-
          self$`maxMedSc`
      }
      if (!is.null(self$`concSc`)) {
        BioactivityNavigatorPotencyDetailsResponseObject[["concSc"]] <-
          self$`concSc`
      }
      if (!is.null(self$`flag`)) {
        BioactivityNavigatorPotencyDetailsResponseObject[["flag"]] <-
          self$`flag`
      }
      if (!is.null(self$`nflg`)) {
        BioactivityNavigatorPotencyDetailsResponseObject[["nflg"]] <-
          self$`nflg`
      }
      if (!is.null(self$`fitc`)) {
        BioactivityNavigatorPotencyDetailsResponseObject[["fitc"]] <-
          self$`fitc`
      }
      if (!is.null(self$`representativeSample`)) {
        BioactivityNavigatorPotencyDetailsResponseObject[["representativeSample"]] <-
          self$`representativeSample`
      }
      if (!is.null(self$`highConfActive`)) {
        BioactivityNavigatorPotencyDetailsResponseObject[["highConfActive"]] <-
          self$`highConfActive`
      }
      if (!is.null(self$`cytotoxMedianUm`)) {
        BioactivityNavigatorPotencyDetailsResponseObject[["cytotoxMedianUm"]] <-
          self$`cytotoxMedianUm`
      }
      if (!is.null(self$`cytotoxLowerBoundUm`)) {
        BioactivityNavigatorPotencyDetailsResponseObject[["cytotoxLowerBoundUm"]] <-
          self$`cytotoxLowerBoundUm`
      }
      if (!is.null(self$`organism`)) {
        BioactivityNavigatorPotencyDetailsResponseObject[["organism"]] <-
          self$`organism`
      }
      if (!is.null(self$`tissue`)) {
        BioactivityNavigatorPotencyDetailsResponseObject[["tissue"]] <-
          self$`tissue`
      }
      if (!is.null(self$`cellFormat`)) {
        BioactivityNavigatorPotencyDetailsResponseObject[["cellFormat"]] <-
          self$`cellFormat`
      }
      if (!is.null(self$`cellShortName`)) {
        BioactivityNavigatorPotencyDetailsResponseObject[["cellShortName"]] <-
          self$`cellShortName`
      }
      if (!is.null(self$`intendedTargetFamily`)) {
        BioactivityNavigatorPotencyDetailsResponseObject[["intendedTargetFamily"]] <-
          self$`intendedTargetFamily`
      }
      if (!is.null(self$`officialSymbolCollapsed`)) {
        BioactivityNavigatorPotencyDetailsResponseObject[["officialSymbolCollapsed"]] <-
          self$`officialSymbolCollapsed`
      }
      if (!is.null(self$`exportDate`)) {
        BioactivityNavigatorPotencyDetailsResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        BioactivityNavigatorPotencyDetailsResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      return(BioactivityNavigatorPotencyDetailsResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of BioactivityNavigatorPotencyDetailsResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of BioactivityNavigatorPotencyDetailsResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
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
      if (!is.null(this_object$`assayListNames`)) {
        self$`assayListNames` <- this_object$`assayListNames`
      }
      if (!is.null(this_object$`m4id`)) {
        self$`m4id` <- this_object$`m4id`
      }
      if (!is.null(this_object$`hitc`)) {
        self$`hitc` <- this_object$`hitc`
      }
      if (!is.null(this_object$`coff`)) {
        self$`coff` <- this_object$`coff`
      }
      if (!is.null(this_object$`maxMed`)) {
        self$`maxMed` <- this_object$`maxMed`
      }
      if (!is.null(this_object$`scaledTop`)) {
        self$`scaledTop` <- this_object$`scaledTop`
      }
      if (!is.null(this_object$`ac50`)) {
        self$`ac50` <- this_object$`ac50`
      }
      if (!is.null(this_object$`acc`)) {
        self$`acc` <- this_object$`acc`
      }
      if (!is.null(this_object$`bmd`)) {
        self$`bmd` <- this_object$`bmd`
      }
      if (!is.null(this_object$`bmr`)) {
        self$`bmr` <- this_object$`bmr`
      }
      if (!is.null(this_object$`s2id`)) {
        self$`s2id` <- this_object$`s2id`
      }
      if (!is.null(this_object$`hitcSc`)) {
        self$`hitcSc` <- this_object$`hitcSc`
      }
      if (!is.null(this_object$`coffSc`)) {
        self$`coffSc` <- this_object$`coffSc`
      }
      if (!is.null(this_object$`maxMedSc`)) {
        self$`maxMedSc` <- this_object$`maxMedSc`
      }
      if (!is.null(this_object$`concSc`)) {
        self$`concSc` <- this_object$`concSc`
      }
      if (!is.null(this_object$`flag`)) {
        self$`flag` <- this_object$`flag`
      }
      if (!is.null(this_object$`nflg`)) {
        self$`nflg` <- this_object$`nflg`
      }
      if (!is.null(this_object$`fitc`)) {
        self$`fitc` <- this_object$`fitc`
      }
      if (!is.null(this_object$`representativeSample`)) {
        self$`representativeSample` <- this_object$`representativeSample`
      }
      if (!is.null(this_object$`highConfActive`)) {
        self$`highConfActive` <- this_object$`highConfActive`
      }
      if (!is.null(this_object$`cytotoxMedianUm`)) {
        self$`cytotoxMedianUm` <- this_object$`cytotoxMedianUm`
      }
      if (!is.null(this_object$`cytotoxLowerBoundUm`)) {
        self$`cytotoxLowerBoundUm` <- this_object$`cytotoxLowerBoundUm`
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
      if (!is.null(this_object$`intendedTargetFamily`)) {
        self$`intendedTargetFamily` <- this_object$`intendedTargetFamily`
      }
      if (!is.null(this_object$`officialSymbolCollapsed`)) {
        self$`officialSymbolCollapsed` <- this_object$`officialSymbolCollapsed`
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
    #' @return BioactivityNavigatorPotencyDetailsResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of BioactivityNavigatorPotencyDetailsResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of BioactivityNavigatorPotencyDetailsResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`cichemId` <- this_object$`cichemId`
      self$`dsstoxSubstanceId` <- this_object$`dsstoxSubstanceId`
      self$`aeid` <- this_object$`aeid`
      self$`assayComponentEndpointName` <- this_object$`assayComponentEndpointName`
      self$`assayListNames` <- this_object$`assayListNames`
      self$`m4id` <- this_object$`m4id`
      self$`hitc` <- this_object$`hitc`
      self$`coff` <- this_object$`coff`
      self$`maxMed` <- this_object$`maxMed`
      self$`scaledTop` <- this_object$`scaledTop`
      self$`ac50` <- this_object$`ac50`
      self$`acc` <- this_object$`acc`
      self$`bmd` <- this_object$`bmd`
      self$`bmr` <- this_object$`bmr`
      self$`s2id` <- this_object$`s2id`
      self$`hitcSc` <- this_object$`hitcSc`
      self$`coffSc` <- this_object$`coffSc`
      self$`maxMedSc` <- this_object$`maxMedSc`
      self$`concSc` <- this_object$`concSc`
      self$`flag` <- this_object$`flag`
      self$`nflg` <- this_object$`nflg`
      self$`fitc` <- this_object$`fitc`
      self$`representativeSample` <- this_object$`representativeSample`
      self$`highConfActive` <- this_object$`highConfActive`
      self$`cytotoxMedianUm` <- this_object$`cytotoxMedianUm`
      self$`cytotoxLowerBoundUm` <- this_object$`cytotoxLowerBoundUm`
      self$`organism` <- this_object$`organism`
      self$`tissue` <- this_object$`tissue`
      self$`cellFormat` <- this_object$`cellFormat`
      self$`cellShortName` <- this_object$`cellShortName`
      self$`intendedTargetFamily` <- this_object$`intendedTargetFamily`
      self$`officialSymbolCollapsed` <- this_object$`officialSymbolCollapsed`
      self$`exportDate` <- this_object$`exportDate`
      self$`dataVersion` <- this_object$`dataVersion`
      self
    },

    #' @description
    #' Validate JSON input with respect to BioactivityNavigatorPotencyDetailsResponse and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
      # check the required field `cichemId`
      if (!is.null(input_json$`cichemId`)) {
        if (!(is.character(input_json$`cichemId`) && length(input_json$`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", input_json$`cichemId`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for BioactivityNavigatorPotencyDetailsResponse: the required field `cichemId` is missing."))
      }
      # check the required field `exportDate`
      if (!is.null(input_json$`exportDate`)) {
        if (!(is.character(input_json$`exportDate`) && length(input_json$`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", input_json$`exportDate`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for BioactivityNavigatorPotencyDetailsResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for BioactivityNavigatorPotencyDetailsResponse: the required field `dataVersion` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of BioactivityNavigatorPotencyDetailsResponse
    toString = function() {
      self$toJSONString()
    },

    #' @description
    #' Return true if the values in all fields are valid.
    #'
    #' @return true if the values in all fields are valid.
    isValid = function() {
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
# BioactivityNavigatorPotencyDetailsResponse$unlock()
#
## Below is an example to define the print function
# BioactivityNavigatorPotencyDetailsResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# BioactivityNavigatorPotencyDetailsResponse$lock()

