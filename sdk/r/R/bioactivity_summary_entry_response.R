#' Create a new BioactivitySummaryEntryResponse
#'
#' @description
#' Per-substance combined mc + sc bioactivity summary (full outer join) with QC/stability.
#'
#' @docType class
#' @title BioactivitySummaryEntryResponse
#' @description BioactivitySummaryEntryResponse Class
#' @format An \code{R6Class} generator object
#' @field id Surrogate bigint row key for this materialized view (ROW_NUMBER) integer
#' @field cichemId CIChem checksum chemical identifier used to join to CIRI chemical records character
#' @field dsstoxSubstanceId DSSTox substance identifier (DTXSID) for the tested chemical character [optional]
#' @field nAssayEndpointsActive Count of mc endpoints active for the chemical (in the collection) integer [optional]
#' @field nAssayEndpointsTested Count of mc endpoints tested for the chemical (in the collection) integer [optional]
#' @field pctAssayEndpointsActive Percent of tested mc endpoints active: active/tested x 100 numeric [optional]
#' @field minAc50Active Minimum AC50 among active mc endpoints (uM) numeric [optional]
#' @field maxAc50Active Maximum AC50 among active mc endpoints (uM) numeric [optional]
#' @field rangeAc50 AC50 range as text min - max at 2 significant figures (uM) character [optional]
#' @field medianAc50 Median AC50 among active mc endpoints, 2 significant figures (uM) numeric [optional]
#' @field nAssayEndpointsActiveSc Count of sc endpoints active for the chemical (in the collection) integer [optional]
#' @field nAssayEndpointsTestedSc Count of sc endpoints tested for the chemical (in the collection) integer [optional]
#' @field pctAssayEndpointsActiveSc Percent of tested sc endpoints active: active/tested x 100 numeric [optional]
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
BioactivitySummaryEntryResponse <- R6::R6Class(
  "BioactivitySummaryEntryResponse",
  public = list(
    `id` = NULL,
    `cichemId` = NULL,
    `dsstoxSubstanceId` = NULL,
    `nAssayEndpointsActive` = NULL,
    `nAssayEndpointsTested` = NULL,
    `pctAssayEndpointsActive` = NULL,
    `minAc50Active` = NULL,
    `maxAc50Active` = NULL,
    `rangeAc50` = NULL,
    `medianAc50` = NULL,
    `nAssayEndpointsActiveSc` = NULL,
    `nAssayEndpointsTestedSc` = NULL,
    `pctAssayEndpointsActiveSc` = NULL,
    `representativeQuality` = NULL,
    `t0` = NULL,
    `t4` = NULL,
    `stabilityOverTime` = NULL,
    `annotation` = NULL,
    `flags` = NULL,
    `exportDate` = NULL,
    `dataVersion` = NULL,

    #' @description
    #' Initialize a new BioactivitySummaryEntryResponse class.
    #'
    #' @param id Surrogate bigint row key for this materialized view (ROW_NUMBER)
    #' @param cichemId CIChem checksum chemical identifier used to join to CIRI chemical records
    #' @param exportDate Date the source data were exported from invitrodb/HTTK
    #' @param dataVersion Version tag of the served data snapshot
    #' @param dsstoxSubstanceId DSSTox substance identifier (DTXSID) for the tested chemical
    #' @param nAssayEndpointsActive Count of mc endpoints active for the chemical (in the collection)
    #' @param nAssayEndpointsTested Count of mc endpoints tested for the chemical (in the collection)
    #' @param pctAssayEndpointsActive Percent of tested mc endpoints active: active/tested x 100
    #' @param minAc50Active Minimum AC50 among active mc endpoints (uM)
    #' @param maxAc50Active Maximum AC50 among active mc endpoints (uM)
    #' @param rangeAc50 AC50 range as text min - max at 2 significant figures (uM)
    #' @param medianAc50 Median AC50 among active mc endpoints, 2 significant figures (uM)
    #' @param nAssayEndpointsActiveSc Count of sc endpoints active for the chemical (in the collection)
    #' @param nAssayEndpointsTestedSc Count of sc endpoints tested for the chemical (in the collection)
    #' @param pctAssayEndpointsActiveSc Percent of tested sc endpoints active: active/tested x 100
    #' @param representativeQuality Analytical QC call for the substance sample (pass or caution)
    #' @param t0 Analytical QC sample purity/stability grade at time 0
    #' @param t4 Analytical QC sample purity/stability grade at time 4
    #' @param stabilityOverTime Analytical QC stability call comparing the t0 and t4 timepoints
    #' @param annotation Free-text analytical QC annotation for the substance
    #' @param flags Analytical QC flags for the substance sample
    #' @param ... Other optional arguments.
    initialize = function(`id`, `cichemId`, `exportDate`, `dataVersion`, `dsstoxSubstanceId` = NULL, `nAssayEndpointsActive` = NULL, `nAssayEndpointsTested` = NULL, `pctAssayEndpointsActive` = NULL, `minAc50Active` = NULL, `maxAc50Active` = NULL, `rangeAc50` = NULL, `medianAc50` = NULL, `nAssayEndpointsActiveSc` = NULL, `nAssayEndpointsTestedSc` = NULL, `pctAssayEndpointsActiveSc` = NULL, `representativeQuality` = NULL, `t0` = NULL, `t4` = NULL, `stabilityOverTime` = NULL, `annotation` = NULL, `flags` = NULL, ...) {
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
      if (!is.null(`minAc50Active`)) {
        self$`minAc50Active` <- `minAc50Active`
      }
      if (!is.null(`maxAc50Active`)) {
        self$`maxAc50Active` <- `maxAc50Active`
      }
      if (!is.null(`rangeAc50`)) {
        if (!(is.character(`rangeAc50`) && length(`rangeAc50`) == 1)) {
          stop(paste("Error! Invalid data for `rangeAc50`. Must be a string:", `rangeAc50`))
        }
        self$`rangeAc50` <- `rangeAc50`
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
    #' @return BioactivitySummaryEntryResponse as a base R list.
    #' @examples
    #' # convert array of BioactivitySummaryEntryResponse (x) to a data frame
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
    #' Convert BioactivitySummaryEntryResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      BioactivitySummaryEntryResponseObject <- list()
      if (!is.null(self$`id`)) {
        BioactivitySummaryEntryResponseObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`cichemId`)) {
        BioactivitySummaryEntryResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`dsstoxSubstanceId`)) {
        BioactivitySummaryEntryResponseObject[["dsstoxSubstanceId"]] <-
          self$`dsstoxSubstanceId`
      }
      if (!is.null(self$`nAssayEndpointsActive`)) {
        BioactivitySummaryEntryResponseObject[["nAssayEndpointsActive"]] <-
          self$`nAssayEndpointsActive`
      }
      if (!is.null(self$`nAssayEndpointsTested`)) {
        BioactivitySummaryEntryResponseObject[["nAssayEndpointsTested"]] <-
          self$`nAssayEndpointsTested`
      }
      if (!is.null(self$`pctAssayEndpointsActive`)) {
        BioactivitySummaryEntryResponseObject[["pctAssayEndpointsActive"]] <-
          self$`pctAssayEndpointsActive`
      }
      if (!is.null(self$`minAc50Active`)) {
        BioactivitySummaryEntryResponseObject[["minAc50Active"]] <-
          self$`minAc50Active`
      }
      if (!is.null(self$`maxAc50Active`)) {
        BioactivitySummaryEntryResponseObject[["maxAc50Active"]] <-
          self$`maxAc50Active`
      }
      if (!is.null(self$`rangeAc50`)) {
        BioactivitySummaryEntryResponseObject[["rangeAc50"]] <-
          self$`rangeAc50`
      }
      if (!is.null(self$`medianAc50`)) {
        BioactivitySummaryEntryResponseObject[["medianAc50"]] <-
          self$`medianAc50`
      }
      if (!is.null(self$`nAssayEndpointsActiveSc`)) {
        BioactivitySummaryEntryResponseObject[["nAssayEndpointsActiveSc"]] <-
          self$`nAssayEndpointsActiveSc`
      }
      if (!is.null(self$`nAssayEndpointsTestedSc`)) {
        BioactivitySummaryEntryResponseObject[["nAssayEndpointsTestedSc"]] <-
          self$`nAssayEndpointsTestedSc`
      }
      if (!is.null(self$`pctAssayEndpointsActiveSc`)) {
        BioactivitySummaryEntryResponseObject[["pctAssayEndpointsActiveSc"]] <-
          self$`pctAssayEndpointsActiveSc`
      }
      if (!is.null(self$`representativeQuality`)) {
        BioactivitySummaryEntryResponseObject[["representativeQuality"]] <-
          self$`representativeQuality`
      }
      if (!is.null(self$`t0`)) {
        BioactivitySummaryEntryResponseObject[["t0"]] <-
          self$`t0`
      }
      if (!is.null(self$`t4`)) {
        BioactivitySummaryEntryResponseObject[["t4"]] <-
          self$`t4`
      }
      if (!is.null(self$`stabilityOverTime`)) {
        BioactivitySummaryEntryResponseObject[["stabilityOverTime"]] <-
          self$`stabilityOverTime`
      }
      if (!is.null(self$`annotation`)) {
        BioactivitySummaryEntryResponseObject[["annotation"]] <-
          self$`annotation`
      }
      if (!is.null(self$`flags`)) {
        BioactivitySummaryEntryResponseObject[["flags"]] <-
          self$`flags`
      }
      if (!is.null(self$`exportDate`)) {
        BioactivitySummaryEntryResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        BioactivitySummaryEntryResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      return(BioactivitySummaryEntryResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of BioactivitySummaryEntryResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of BioactivitySummaryEntryResponse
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
      if (!is.null(this_object$`nAssayEndpointsActive`)) {
        self$`nAssayEndpointsActive` <- this_object$`nAssayEndpointsActive`
      }
      if (!is.null(this_object$`nAssayEndpointsTested`)) {
        self$`nAssayEndpointsTested` <- this_object$`nAssayEndpointsTested`
      }
      if (!is.null(this_object$`pctAssayEndpointsActive`)) {
        self$`pctAssayEndpointsActive` <- this_object$`pctAssayEndpointsActive`
      }
      if (!is.null(this_object$`minAc50Active`)) {
        self$`minAc50Active` <- this_object$`minAc50Active`
      }
      if (!is.null(this_object$`maxAc50Active`)) {
        self$`maxAc50Active` <- this_object$`maxAc50Active`
      }
      if (!is.null(this_object$`rangeAc50`)) {
        self$`rangeAc50` <- this_object$`rangeAc50`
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
    #' @return BioactivitySummaryEntryResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of BioactivitySummaryEntryResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of BioactivitySummaryEntryResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`cichemId` <- this_object$`cichemId`
      self$`dsstoxSubstanceId` <- this_object$`dsstoxSubstanceId`
      self$`nAssayEndpointsActive` <- this_object$`nAssayEndpointsActive`
      self$`nAssayEndpointsTested` <- this_object$`nAssayEndpointsTested`
      self$`pctAssayEndpointsActive` <- this_object$`pctAssayEndpointsActive`
      self$`minAc50Active` <- this_object$`minAc50Active`
      self$`maxAc50Active` <- this_object$`maxAc50Active`
      self$`rangeAc50` <- this_object$`rangeAc50`
      self$`medianAc50` <- this_object$`medianAc50`
      self$`nAssayEndpointsActiveSc` <- this_object$`nAssayEndpointsActiveSc`
      self$`nAssayEndpointsTestedSc` <- this_object$`nAssayEndpointsTestedSc`
      self$`pctAssayEndpointsActiveSc` <- this_object$`pctAssayEndpointsActiveSc`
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
    #' Validate JSON input with respect to BioactivitySummaryEntryResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for BioactivitySummaryEntryResponse: the required field `id` is missing."))
      }
      # check the required field `cichemId`
      if (!is.null(input_json$`cichemId`)) {
        if (!(is.character(input_json$`cichemId`) && length(input_json$`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", input_json$`cichemId`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for BioactivitySummaryEntryResponse: the required field `cichemId` is missing."))
      }
      # check the required field `exportDate`
      if (!is.null(input_json$`exportDate`)) {
        if (!(is.character(input_json$`exportDate`) && length(input_json$`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", input_json$`exportDate`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for BioactivitySummaryEntryResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for BioactivitySummaryEntryResponse: the required field `dataVersion` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of BioactivitySummaryEntryResponse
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
# BioactivitySummaryEntryResponse$unlock()
#
## Below is an example to define the print function
# BioactivitySummaryEntryResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# BioactivitySummaryEntryResponse$lock()

