#' Create a new BioactivitySummaryCipherAssaySummaryResponse
#'
#' @description
#' Cipher assay summary projection with chemical-property enrichment for the requested bioactivity summary row.
#'
#' @docType class
#' @title BioactivitySummaryCipherAssaySummaryResponse
#' @description BioactivitySummaryCipherAssaySummaryResponse Class
#' @format An \code{R6Class} generator object
#' @field cichemId CIChem checksum chemical identifier used to join to CIRI chemical records character
#' @field dsstoxSubstanceId DSSTox substance identifier (DTXSID) for the tested chemical character [optional]
#' @field nAssayEndpointsActive Count of mc endpoints active for the chemical (in the collection) integer [optional]
#' @field nAssayEndpointsTested Count of mc endpoints tested for the chemical (in the collection) integer [optional]
#' @field pctAssayEndpointsActive Percent of tested mc endpoints active: active/tested x 100 numeric [optional]
#' @field rangeAc50 AC50 range as text min - max at 2 significant figures (uM) character [optional]
#' @field ac50RangeNum Numeric AC50 range: max_ac50_active - min_ac50_active (uM) numeric [optional]
#' @field medianAc50 Median AC50 among active mc endpoints, 2 significant figures (uM) numeric [optional]
#' @field nAssayEndpointsActiveSc Count of sc endpoints active for the chemical (in the collection) integer [optional]
#' @field nAssayEndpointsTestedSc Count of sc endpoints tested for the chemical (in the collection) integer [optional]
#' @field pctAssayEndpointsActiveSc Percent of tested sc endpoints active: active/tested x 100 numeric [optional]
#' @field logkow Predicted octanol-water partition coefficient (log Kow) from OPERA numeric [optional]
#' @field logkowUnits Units for the log Kow measurement character [optional]
#' @field averageMass Average molecular mass of the chemical numeric [optional]
#' @field vaporPressure Predicted vapor pressure value for the chemical numeric [optional]
#' @field vaporPressureUnits Units for the vapor pressure measurement character [optional]
#' @field representativeQuality Analytical QC call for the substance sample (pass or caution) character [optional]
#' @field t0 Analytical QC sample purity/stability grade at time 0 character [optional]
#' @field t4 Analytical QC sample purity/stability grade at time 4 character [optional]
#' @field stabilityOverTime Analytical QC stability call comparing the t0 and t4 timepoints character [optional]
#' @field annotation Free-text analytical QC annotation for the substance character [optional]
#' @field flags Analytical QC flags for the substance sample character [optional]
#' @field exportDate Date the source data were exported from invitrodb/HTTK character
#' @field dataVersion Version tag of the served data snapshot character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
BioactivitySummaryCipherAssaySummaryResponse <- R6::R6Class(
  "BioactivitySummaryCipherAssaySummaryResponse",
  public = list(
    `cichemId` = NULL,
    `dsstoxSubstanceId` = NULL,
    `nAssayEndpointsActive` = NULL,
    `nAssayEndpointsTested` = NULL,
    `pctAssayEndpointsActive` = NULL,
    `rangeAc50` = NULL,
    `ac50RangeNum` = NULL,
    `medianAc50` = NULL,
    `nAssayEndpointsActiveSc` = NULL,
    `nAssayEndpointsTestedSc` = NULL,
    `pctAssayEndpointsActiveSc` = NULL,
    `logkow` = NULL,
    `logkowUnits` = NULL,
    `averageMass` = NULL,
    `vaporPressure` = NULL,
    `vaporPressureUnits` = NULL,
    `representativeQuality` = NULL,
    `t0` = NULL,
    `t4` = NULL,
    `stabilityOverTime` = NULL,
    `annotation` = NULL,
    `flags` = NULL,
    `exportDate` = NULL,
    `dataVersion` = NULL,

    #' @description
    #' Initialize a new BioactivitySummaryCipherAssaySummaryResponse class.
    #'
    #' @param cichemId CIChem checksum chemical identifier used to join to CIRI chemical records
    #' @param exportDate Date the source data were exported from invitrodb/HTTK
    #' @param dataVersion Version tag of the served data snapshot
    #' @param dsstoxSubstanceId DSSTox substance identifier (DTXSID) for the tested chemical
    #' @param nAssayEndpointsActive Count of mc endpoints active for the chemical (in the collection)
    #' @param nAssayEndpointsTested Count of mc endpoints tested for the chemical (in the collection)
    #' @param pctAssayEndpointsActive Percent of tested mc endpoints active: active/tested x 100
    #' @param rangeAc50 AC50 range as text min - max at 2 significant figures (uM)
    #' @param ac50RangeNum Numeric AC50 range: max_ac50_active - min_ac50_active (uM)
    #' @param medianAc50 Median AC50 among active mc endpoints, 2 significant figures (uM)
    #' @param nAssayEndpointsActiveSc Count of sc endpoints active for the chemical (in the collection)
    #' @param nAssayEndpointsTestedSc Count of sc endpoints tested for the chemical (in the collection)
    #' @param pctAssayEndpointsActiveSc Percent of tested sc endpoints active: active/tested x 100
    #' @param logkow Predicted octanol-water partition coefficient (log Kow) from OPERA
    #' @param logkowUnits Units for the log Kow measurement
    #' @param averageMass Average molecular mass of the chemical
    #' @param vaporPressure Predicted vapor pressure value for the chemical
    #' @param vaporPressureUnits Units for the vapor pressure measurement
    #' @param representativeQuality Analytical QC call for the substance sample (pass or caution)
    #' @param t0 Analytical QC sample purity/stability grade at time 0
    #' @param t4 Analytical QC sample purity/stability grade at time 4
    #' @param stabilityOverTime Analytical QC stability call comparing the t0 and t4 timepoints
    #' @param annotation Free-text analytical QC annotation for the substance
    #' @param flags Analytical QC flags for the substance sample
    #' @param ... Other optional arguments.
    initialize = function(`cichemId`, `exportDate`, `dataVersion`, `dsstoxSubstanceId` = NULL, `nAssayEndpointsActive` = NULL, `nAssayEndpointsTested` = NULL, `pctAssayEndpointsActive` = NULL, `rangeAc50` = NULL, `ac50RangeNum` = NULL, `medianAc50` = NULL, `nAssayEndpointsActiveSc` = NULL, `nAssayEndpointsTestedSc` = NULL, `pctAssayEndpointsActiveSc` = NULL, `logkow` = NULL, `logkowUnits` = NULL, `averageMass` = NULL, `vaporPressure` = NULL, `vaporPressureUnits` = NULL, `representativeQuality` = NULL, `t0` = NULL, `t4` = NULL, `stabilityOverTime` = NULL, `annotation` = NULL, `flags` = NULL, ...) {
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
      if (!is.null(`nAssayEndpointsActive`)) {
        if (!(is.numeric(`nAssayEndpointsActive`) && length(`nAssayEndpointsActive`) == 1)) {
          stop(paste("Error! Invalid data for `nAssayEndpointsActive`. Must be an integer:", `nAssayEndpointsActive`))
        }
        self$`nAssayEndpointsActive` <- `nAssayEndpointsActive`
      }
      if (!is.null(`nAssayEndpointsTested`)) {
        if (!(is.numeric(`nAssayEndpointsTested`) && length(`nAssayEndpointsTested`) == 1)) {
          stop(paste("Error! Invalid data for `nAssayEndpointsTested`. Must be an integer:", `nAssayEndpointsTested`))
        }
        self$`nAssayEndpointsTested` <- `nAssayEndpointsTested`
      }
      if (!is.null(`pctAssayEndpointsActive`)) {
        self$`pctAssayEndpointsActive` <- `pctAssayEndpointsActive`
      }
      if (!is.null(`rangeAc50`)) {
        if (!(is.character(`rangeAc50`) && length(`rangeAc50`) == 1)) {
          stop(paste("Error! Invalid data for `rangeAc50`. Must be a string:", `rangeAc50`))
        }
        self$`rangeAc50` <- `rangeAc50`
      }
      if (!is.null(`ac50RangeNum`)) {
        self$`ac50RangeNum` <- `ac50RangeNum`
      }
      if (!is.null(`medianAc50`)) {
        self$`medianAc50` <- `medianAc50`
      }
      if (!is.null(`nAssayEndpointsActiveSc`)) {
        if (!(is.numeric(`nAssayEndpointsActiveSc`) && length(`nAssayEndpointsActiveSc`) == 1)) {
          stop(paste("Error! Invalid data for `nAssayEndpointsActiveSc`. Must be an integer:", `nAssayEndpointsActiveSc`))
        }
        self$`nAssayEndpointsActiveSc` <- `nAssayEndpointsActiveSc`
      }
      if (!is.null(`nAssayEndpointsTestedSc`)) {
        if (!(is.numeric(`nAssayEndpointsTestedSc`) && length(`nAssayEndpointsTestedSc`) == 1)) {
          stop(paste("Error! Invalid data for `nAssayEndpointsTestedSc`. Must be an integer:", `nAssayEndpointsTestedSc`))
        }
        self$`nAssayEndpointsTestedSc` <- `nAssayEndpointsTestedSc`
      }
      if (!is.null(`pctAssayEndpointsActiveSc`)) {
        self$`pctAssayEndpointsActiveSc` <- `pctAssayEndpointsActiveSc`
      }
      if (!is.null(`logkow`)) {
        self$`logkow` <- `logkow`
      }
      if (!is.null(`logkowUnits`)) {
        if (!(is.character(`logkowUnits`) && length(`logkowUnits`) == 1)) {
          stop(paste("Error! Invalid data for `logkowUnits`. Must be a string:", `logkowUnits`))
        }
        self$`logkowUnits` <- `logkowUnits`
      }
      if (!is.null(`averageMass`)) {
        self$`averageMass` <- `averageMass`
      }
      if (!is.null(`vaporPressure`)) {
        self$`vaporPressure` <- `vaporPressure`
      }
      if (!is.null(`vaporPressureUnits`)) {
        if (!(is.character(`vaporPressureUnits`) && length(`vaporPressureUnits`) == 1)) {
          stop(paste("Error! Invalid data for `vaporPressureUnits`. Must be a string:", `vaporPressureUnits`))
        }
        self$`vaporPressureUnits` <- `vaporPressureUnits`
      }
      if (!is.null(`representativeQuality`)) {
        if (!(is.character(`representativeQuality`) && length(`representativeQuality`) == 1)) {
          stop(paste("Error! Invalid data for `representativeQuality`. Must be a string:", `representativeQuality`))
        }
        self$`representativeQuality` <- `representativeQuality`
      }
      if (!is.null(`t0`)) {
        if (!(is.character(`t0`) && length(`t0`) == 1)) {
          stop(paste("Error! Invalid data for `t0`. Must be a string:", `t0`))
        }
        self$`t0` <- `t0`
      }
      if (!is.null(`t4`)) {
        if (!(is.character(`t4`) && length(`t4`) == 1)) {
          stop(paste("Error! Invalid data for `t4`. Must be a string:", `t4`))
        }
        self$`t4` <- `t4`
      }
      if (!is.null(`stabilityOverTime`)) {
        if (!(is.character(`stabilityOverTime`) && length(`stabilityOverTime`) == 1)) {
          stop(paste("Error! Invalid data for `stabilityOverTime`. Must be a string:", `stabilityOverTime`))
        }
        self$`stabilityOverTime` <- `stabilityOverTime`
      }
      if (!is.null(`annotation`)) {
        if (!(is.character(`annotation`) && length(`annotation`) == 1)) {
          stop(paste("Error! Invalid data for `annotation`. Must be a string:", `annotation`))
        }
        self$`annotation` <- `annotation`
      }
      if (!is.null(`flags`)) {
        if (!(is.character(`flags`) && length(`flags`) == 1)) {
          stop(paste("Error! Invalid data for `flags`. Must be a string:", `flags`))
        }
        self$`flags` <- `flags`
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
    #' @return BioactivitySummaryCipherAssaySummaryResponse as a base R list.
    #' @examples
    #' # convert array of BioactivitySummaryCipherAssaySummaryResponse (x) to a data frame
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
    #' Convert BioactivitySummaryCipherAssaySummaryResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      BioactivitySummaryCipherAssaySummaryResponseObject <- list()
      if (!is.null(self$`cichemId`)) {
        BioactivitySummaryCipherAssaySummaryResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`dsstoxSubstanceId`)) {
        BioactivitySummaryCipherAssaySummaryResponseObject[["dsstoxSubstanceId"]] <-
          self$`dsstoxSubstanceId`
      }
      if (!is.null(self$`nAssayEndpointsActive`)) {
        BioactivitySummaryCipherAssaySummaryResponseObject[["nAssayEndpointsActive"]] <-
          self$`nAssayEndpointsActive`
      }
      if (!is.null(self$`nAssayEndpointsTested`)) {
        BioactivitySummaryCipherAssaySummaryResponseObject[["nAssayEndpointsTested"]] <-
          self$`nAssayEndpointsTested`
      }
      if (!is.null(self$`pctAssayEndpointsActive`)) {
        BioactivitySummaryCipherAssaySummaryResponseObject[["pctAssayEndpointsActive"]] <-
          self$`pctAssayEndpointsActive`
      }
      if (!is.null(self$`rangeAc50`)) {
        BioactivitySummaryCipherAssaySummaryResponseObject[["rangeAc50"]] <-
          self$`rangeAc50`
      }
      if (!is.null(self$`ac50RangeNum`)) {
        BioactivitySummaryCipherAssaySummaryResponseObject[["ac50RangeNum"]] <-
          self$`ac50RangeNum`
      }
      if (!is.null(self$`medianAc50`)) {
        BioactivitySummaryCipherAssaySummaryResponseObject[["medianAc50"]] <-
          self$`medianAc50`
      }
      if (!is.null(self$`nAssayEndpointsActiveSc`)) {
        BioactivitySummaryCipherAssaySummaryResponseObject[["nAssayEndpointsActiveSc"]] <-
          self$`nAssayEndpointsActiveSc`
      }
      if (!is.null(self$`nAssayEndpointsTestedSc`)) {
        BioactivitySummaryCipherAssaySummaryResponseObject[["nAssayEndpointsTestedSc"]] <-
          self$`nAssayEndpointsTestedSc`
      }
      if (!is.null(self$`pctAssayEndpointsActiveSc`)) {
        BioactivitySummaryCipherAssaySummaryResponseObject[["pctAssayEndpointsActiveSc"]] <-
          self$`pctAssayEndpointsActiveSc`
      }
      if (!is.null(self$`logkow`)) {
        BioactivitySummaryCipherAssaySummaryResponseObject[["logkow"]] <-
          self$`logkow`
      }
      if (!is.null(self$`logkowUnits`)) {
        BioactivitySummaryCipherAssaySummaryResponseObject[["logkowUnits"]] <-
          self$`logkowUnits`
      }
      if (!is.null(self$`averageMass`)) {
        BioactivitySummaryCipherAssaySummaryResponseObject[["averageMass"]] <-
          self$`averageMass`
      }
      if (!is.null(self$`vaporPressure`)) {
        BioactivitySummaryCipherAssaySummaryResponseObject[["vaporPressure"]] <-
          self$`vaporPressure`
      }
      if (!is.null(self$`vaporPressureUnits`)) {
        BioactivitySummaryCipherAssaySummaryResponseObject[["vaporPressureUnits"]] <-
          self$`vaporPressureUnits`
      }
      if (!is.null(self$`representativeQuality`)) {
        BioactivitySummaryCipherAssaySummaryResponseObject[["representativeQuality"]] <-
          self$`representativeQuality`
      }
      if (!is.null(self$`t0`)) {
        BioactivitySummaryCipherAssaySummaryResponseObject[["t0"]] <-
          self$`t0`
      }
      if (!is.null(self$`t4`)) {
        BioactivitySummaryCipherAssaySummaryResponseObject[["t4"]] <-
          self$`t4`
      }
      if (!is.null(self$`stabilityOverTime`)) {
        BioactivitySummaryCipherAssaySummaryResponseObject[["stabilityOverTime"]] <-
          self$`stabilityOverTime`
      }
      if (!is.null(self$`annotation`)) {
        BioactivitySummaryCipherAssaySummaryResponseObject[["annotation"]] <-
          self$`annotation`
      }
      if (!is.null(self$`flags`)) {
        BioactivitySummaryCipherAssaySummaryResponseObject[["flags"]] <-
          self$`flags`
      }
      if (!is.null(self$`exportDate`)) {
        BioactivitySummaryCipherAssaySummaryResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        BioactivitySummaryCipherAssaySummaryResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      return(BioactivitySummaryCipherAssaySummaryResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of BioactivitySummaryCipherAssaySummaryResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of BioactivitySummaryCipherAssaySummaryResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`cichemId`)) {
        self$`cichemId` <- this_object$`cichemId`
      }
      if (!is.null(this_object$`dsstoxSubstanceId`)) {
        self$`dsstoxSubstanceId` <- this_object$`dsstoxSubstanceId`
      }
      if (!is.null(this_object$`nAssayEndpointsActive`)) {
        self$`nAssayEndpointsActive` <- this_object$`nAssayEndpointsActive`
      }
      if (!is.null(this_object$`nAssayEndpointsTested`)) {
        self$`nAssayEndpointsTested` <- this_object$`nAssayEndpointsTested`
      }
      if (!is.null(this_object$`pctAssayEndpointsActive`)) {
        self$`pctAssayEndpointsActive` <- this_object$`pctAssayEndpointsActive`
      }
      if (!is.null(this_object$`rangeAc50`)) {
        self$`rangeAc50` <- this_object$`rangeAc50`
      }
      if (!is.null(this_object$`ac50RangeNum`)) {
        self$`ac50RangeNum` <- this_object$`ac50RangeNum`
      }
      if (!is.null(this_object$`medianAc50`)) {
        self$`medianAc50` <- this_object$`medianAc50`
      }
      if (!is.null(this_object$`nAssayEndpointsActiveSc`)) {
        self$`nAssayEndpointsActiveSc` <- this_object$`nAssayEndpointsActiveSc`
      }
      if (!is.null(this_object$`nAssayEndpointsTestedSc`)) {
        self$`nAssayEndpointsTestedSc` <- this_object$`nAssayEndpointsTestedSc`
      }
      if (!is.null(this_object$`pctAssayEndpointsActiveSc`)) {
        self$`pctAssayEndpointsActiveSc` <- this_object$`pctAssayEndpointsActiveSc`
      }
      if (!is.null(this_object$`logkow`)) {
        self$`logkow` <- this_object$`logkow`
      }
      if (!is.null(this_object$`logkowUnits`)) {
        self$`logkowUnits` <- this_object$`logkowUnits`
      }
      if (!is.null(this_object$`averageMass`)) {
        self$`averageMass` <- this_object$`averageMass`
      }
      if (!is.null(this_object$`vaporPressure`)) {
        self$`vaporPressure` <- this_object$`vaporPressure`
      }
      if (!is.null(this_object$`vaporPressureUnits`)) {
        self$`vaporPressureUnits` <- this_object$`vaporPressureUnits`
      }
      if (!is.null(this_object$`representativeQuality`)) {
        self$`representativeQuality` <- this_object$`representativeQuality`
      }
      if (!is.null(this_object$`t0`)) {
        self$`t0` <- this_object$`t0`
      }
      if (!is.null(this_object$`t4`)) {
        self$`t4` <- this_object$`t4`
      }
      if (!is.null(this_object$`stabilityOverTime`)) {
        self$`stabilityOverTime` <- this_object$`stabilityOverTime`
      }
      if (!is.null(this_object$`annotation`)) {
        self$`annotation` <- this_object$`annotation`
      }
      if (!is.null(this_object$`flags`)) {
        self$`flags` <- this_object$`flags`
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
    #' @return BioactivitySummaryCipherAssaySummaryResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of BioactivitySummaryCipherAssaySummaryResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of BioactivitySummaryCipherAssaySummaryResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`cichemId` <- this_object$`cichemId`
      self$`dsstoxSubstanceId` <- this_object$`dsstoxSubstanceId`
      self$`nAssayEndpointsActive` <- this_object$`nAssayEndpointsActive`
      self$`nAssayEndpointsTested` <- this_object$`nAssayEndpointsTested`
      self$`pctAssayEndpointsActive` <- this_object$`pctAssayEndpointsActive`
      self$`rangeAc50` <- this_object$`rangeAc50`
      self$`ac50RangeNum` <- this_object$`ac50RangeNum`
      self$`medianAc50` <- this_object$`medianAc50`
      self$`nAssayEndpointsActiveSc` <- this_object$`nAssayEndpointsActiveSc`
      self$`nAssayEndpointsTestedSc` <- this_object$`nAssayEndpointsTestedSc`
      self$`pctAssayEndpointsActiveSc` <- this_object$`pctAssayEndpointsActiveSc`
      self$`logkow` <- this_object$`logkow`
      self$`logkowUnits` <- this_object$`logkowUnits`
      self$`averageMass` <- this_object$`averageMass`
      self$`vaporPressure` <- this_object$`vaporPressure`
      self$`vaporPressureUnits` <- this_object$`vaporPressureUnits`
      self$`representativeQuality` <- this_object$`representativeQuality`
      self$`t0` <- this_object$`t0`
      self$`t4` <- this_object$`t4`
      self$`stabilityOverTime` <- this_object$`stabilityOverTime`
      self$`annotation` <- this_object$`annotation`
      self$`flags` <- this_object$`flags`
      self$`exportDate` <- this_object$`exportDate`
      self$`dataVersion` <- this_object$`dataVersion`
      self
    },

    #' @description
    #' Validate JSON input with respect to BioactivitySummaryCipherAssaySummaryResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for BioactivitySummaryCipherAssaySummaryResponse: the required field `cichemId` is missing."))
      }
      # check the required field `exportDate`
      if (!is.null(input_json$`exportDate`)) {
        if (!(is.character(input_json$`exportDate`) && length(input_json$`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", input_json$`exportDate`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for BioactivitySummaryCipherAssaySummaryResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for BioactivitySummaryCipherAssaySummaryResponse: the required field `dataVersion` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of BioactivitySummaryCipherAssaySummaryResponse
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
# BioactivitySummaryCipherAssaySummaryResponse$unlock()
#
## Below is an example to define the print function
# BioactivitySummaryCipherAssaySummaryResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# BioactivitySummaryCipherAssaySummaryResponse$lock()

