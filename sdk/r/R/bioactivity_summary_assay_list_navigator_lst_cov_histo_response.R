#' Create a new BioactivitySummaryAssayListNavigatorLstCovHistoResponse
#'
#' @description
#' Cipher assay-list coverage histogram projection: per-substance x assay-list screening coverage.
#'
#' @docType class
#' @title BioactivitySummaryAssayListNavigatorLstCovHistoResponse
#' @description BioactivitySummaryAssayListNavigatorLstCovHistoResponse Class
#' @format An \code{R6Class} generator object
#' @field cichemId  character
#' @field dsstoxSubstanceId  character [optional]
#' @field assayListName  character [optional]
#' @field nAssayEndpointsInList  integer [optional]
#' @field nAssayEndpointsTested  integer [optional]
#' @field pctScreened  numeric [optional]
#' @field nAssayEndpointsTestedSc  integer [optional]
#' @field pctScreenedSc  numeric [optional]
#' @field exportDate  character
#' @field dataVersion  character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
BioactivitySummaryAssayListNavigatorLstCovHistoResponse <- R6::R6Class(
  "BioactivitySummaryAssayListNavigatorLstCovHistoResponse",
  public = list(
    `cichemId` = NULL,
    `dsstoxSubstanceId` = NULL,
    `assayListName` = NULL,
    `nAssayEndpointsInList` = NULL,
    `nAssayEndpointsTested` = NULL,
    `pctScreened` = NULL,
    `nAssayEndpointsTestedSc` = NULL,
    `pctScreenedSc` = NULL,
    `exportDate` = NULL,
    `dataVersion` = NULL,

    #' @description
    #' Initialize a new BioactivitySummaryAssayListNavigatorLstCovHistoResponse class.
    #'
    #' @param cichemId cichemId
    #' @param exportDate exportDate
    #' @param dataVersion dataVersion
    #' @param dsstoxSubstanceId dsstoxSubstanceId
    #' @param assayListName assayListName
    #' @param nAssayEndpointsInList nAssayEndpointsInList
    #' @param nAssayEndpointsTested nAssayEndpointsTested
    #' @param pctScreened pctScreened
    #' @param nAssayEndpointsTestedSc nAssayEndpointsTestedSc
    #' @param pctScreenedSc pctScreenedSc
    #' @param ... Other optional arguments.
    initialize = function(`cichemId`, `exportDate`, `dataVersion`, `dsstoxSubstanceId` = NULL, `assayListName` = NULL, `nAssayEndpointsInList` = NULL, `nAssayEndpointsTested` = NULL, `pctScreened` = NULL, `nAssayEndpointsTestedSc` = NULL, `pctScreenedSc` = NULL, ...) {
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
      if (!is.null(`assayListName`)) {
        if (!(is.character(`assayListName`) && length(`assayListName`) == 1)) {
          stop(paste("Error! Invalid data for `assayListName`. Must be a string:", `assayListName`))
        }
        self$`assayListName` <- `assayListName`
      }
      if (!is.null(`nAssayEndpointsInList`)) {
        if (!(is.numeric(`nAssayEndpointsInList`) && length(`nAssayEndpointsInList`) == 1)) {
          stop(paste("Error! Invalid data for `nAssayEndpointsInList`. Must be an integer:", `nAssayEndpointsInList`))
        }
        self$`nAssayEndpointsInList` <- `nAssayEndpointsInList`
      }
      if (!is.null(`nAssayEndpointsTested`)) {
        if (!(is.numeric(`nAssayEndpointsTested`) && length(`nAssayEndpointsTested`) == 1)) {
          stop(paste("Error! Invalid data for `nAssayEndpointsTested`. Must be an integer:", `nAssayEndpointsTested`))
        }
        self$`nAssayEndpointsTested` <- `nAssayEndpointsTested`
      }
      if (!is.null(`pctScreened`)) {
        self$`pctScreened` <- `pctScreened`
      }
      if (!is.null(`nAssayEndpointsTestedSc`)) {
        if (!(is.numeric(`nAssayEndpointsTestedSc`) && length(`nAssayEndpointsTestedSc`) == 1)) {
          stop(paste("Error! Invalid data for `nAssayEndpointsTestedSc`. Must be an integer:", `nAssayEndpointsTestedSc`))
        }
        self$`nAssayEndpointsTestedSc` <- `nAssayEndpointsTestedSc`
      }
      if (!is.null(`pctScreenedSc`)) {
        self$`pctScreenedSc` <- `pctScreenedSc`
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
    #' @return BioactivitySummaryAssayListNavigatorLstCovHistoResponse as a base R list.
    #' @examples
    #' # convert array of BioactivitySummaryAssayListNavigatorLstCovHistoResponse (x) to a data frame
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
    #' Convert BioactivitySummaryAssayListNavigatorLstCovHistoResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      BioactivitySummaryAssayListNavigatorLstCovHistoResponseObject <- list()
      if (!is.null(self$`cichemId`)) {
        BioactivitySummaryAssayListNavigatorLstCovHistoResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`dsstoxSubstanceId`)) {
        BioactivitySummaryAssayListNavigatorLstCovHistoResponseObject[["dsstoxSubstanceId"]] <-
          self$`dsstoxSubstanceId`
      }
      if (!is.null(self$`assayListName`)) {
        BioactivitySummaryAssayListNavigatorLstCovHistoResponseObject[["assayListName"]] <-
          self$`assayListName`
      }
      if (!is.null(self$`nAssayEndpointsInList`)) {
        BioactivitySummaryAssayListNavigatorLstCovHistoResponseObject[["nAssayEndpointsInList"]] <-
          self$`nAssayEndpointsInList`
      }
      if (!is.null(self$`nAssayEndpointsTested`)) {
        BioactivitySummaryAssayListNavigatorLstCovHistoResponseObject[["nAssayEndpointsTested"]] <-
          self$`nAssayEndpointsTested`
      }
      if (!is.null(self$`pctScreened`)) {
        BioactivitySummaryAssayListNavigatorLstCovHistoResponseObject[["pctScreened"]] <-
          self$`pctScreened`
      }
      if (!is.null(self$`nAssayEndpointsTestedSc`)) {
        BioactivitySummaryAssayListNavigatorLstCovHistoResponseObject[["nAssayEndpointsTestedSc"]] <-
          self$`nAssayEndpointsTestedSc`
      }
      if (!is.null(self$`pctScreenedSc`)) {
        BioactivitySummaryAssayListNavigatorLstCovHistoResponseObject[["pctScreenedSc"]] <-
          self$`pctScreenedSc`
      }
      if (!is.null(self$`exportDate`)) {
        BioactivitySummaryAssayListNavigatorLstCovHistoResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        BioactivitySummaryAssayListNavigatorLstCovHistoResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      return(BioactivitySummaryAssayListNavigatorLstCovHistoResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of BioactivitySummaryAssayListNavigatorLstCovHistoResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of BioactivitySummaryAssayListNavigatorLstCovHistoResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`cichemId`)) {
        self$`cichemId` <- this_object$`cichemId`
      }
      if (!is.null(this_object$`dsstoxSubstanceId`)) {
        self$`dsstoxSubstanceId` <- this_object$`dsstoxSubstanceId`
      }
      if (!is.null(this_object$`assayListName`)) {
        self$`assayListName` <- this_object$`assayListName`
      }
      if (!is.null(this_object$`nAssayEndpointsInList`)) {
        self$`nAssayEndpointsInList` <- this_object$`nAssayEndpointsInList`
      }
      if (!is.null(this_object$`nAssayEndpointsTested`)) {
        self$`nAssayEndpointsTested` <- this_object$`nAssayEndpointsTested`
      }
      if (!is.null(this_object$`pctScreened`)) {
        self$`pctScreened` <- this_object$`pctScreened`
      }
      if (!is.null(this_object$`nAssayEndpointsTestedSc`)) {
        self$`nAssayEndpointsTestedSc` <- this_object$`nAssayEndpointsTestedSc`
      }
      if (!is.null(this_object$`pctScreenedSc`)) {
        self$`pctScreenedSc` <- this_object$`pctScreenedSc`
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
    #' @return BioactivitySummaryAssayListNavigatorLstCovHistoResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of BioactivitySummaryAssayListNavigatorLstCovHistoResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of BioactivitySummaryAssayListNavigatorLstCovHistoResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`cichemId` <- this_object$`cichemId`
      self$`dsstoxSubstanceId` <- this_object$`dsstoxSubstanceId`
      self$`assayListName` <- this_object$`assayListName`
      self$`nAssayEndpointsInList` <- this_object$`nAssayEndpointsInList`
      self$`nAssayEndpointsTested` <- this_object$`nAssayEndpointsTested`
      self$`pctScreened` <- this_object$`pctScreened`
      self$`nAssayEndpointsTestedSc` <- this_object$`nAssayEndpointsTestedSc`
      self$`pctScreenedSc` <- this_object$`pctScreenedSc`
      self$`exportDate` <- this_object$`exportDate`
      self$`dataVersion` <- this_object$`dataVersion`
      self
    },

    #' @description
    #' Validate JSON input with respect to BioactivitySummaryAssayListNavigatorLstCovHistoResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for BioactivitySummaryAssayListNavigatorLstCovHistoResponse: the required field `cichemId` is missing."))
      }
      # check the required field `exportDate`
      if (!is.null(input_json$`exportDate`)) {
        if (!(is.character(input_json$`exportDate`) && length(input_json$`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", input_json$`exportDate`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for BioactivitySummaryAssayListNavigatorLstCovHistoResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for BioactivitySummaryAssayListNavigatorLstCovHistoResponse: the required field `dataVersion` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of BioactivitySummaryAssayListNavigatorLstCovHistoResponse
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
# BioactivitySummaryAssayListNavigatorLstCovHistoResponse$unlock()
#
## Below is an example to define the print function
# BioactivitySummaryAssayListNavigatorLstCovHistoResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# BioactivitySummaryAssayListNavigatorLstCovHistoResponse$lock()

