#' Create a new InVitroTkFullResponse
#'
#' @description
#' In vitro measurements of toxicokinetic properties (including metadata).
#'
#' @docType class
#' @title InVitroTkFullResponse
#' @description InVitroTkFullResponse Class
#' @format An \code{R6Class} generator object
#' @field cichemId Internal chemical identifier used by Chemical Insights. character
#' @field reference Citation text for the reference for the in vitro data. character [optional]
#' @field pmid PubMed ID (PMID) of the reference for the in vitro data, if available. character [optional]
#' @field doi Digital Object Identifier (DOI) of the reference for the in vitro data, if available. character [optional]
#' @field invitrotkParameter Description of the parameter (e.g. Clint, fup, Caco-2 permeability). character [optional]
#' @field invitrotkType Whether the value is a measurement or a prediction. character [optional]
#' @field invitrotkValue Value of the parameter. numeric [optional]
#' @field units Units of the parameter value. character [optional]
#' @field species Species for which the measurement was made. character [optional]
#' @field exportDate Date this materialized view was refreshed/exported. character
#' @field dataVersion Semantic version of the data contract for this materialized view. character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
InVitroTkFullResponse <- R6::R6Class(
  "InVitroTkFullResponse",
  public = list(
    `cichemId` = NULL,
    `reference` = NULL,
    `pmid` = NULL,
    `doi` = NULL,
    `invitrotkParameter` = NULL,
    `invitrotkType` = NULL,
    `invitrotkValue` = NULL,
    `units` = NULL,
    `species` = NULL,
    `exportDate` = NULL,
    `dataVersion` = NULL,

    #' @description
    #' Initialize a new InVitroTkFullResponse class.
    #'
    #' @param cichemId Internal chemical identifier used by Chemical Insights.
    #' @param exportDate Date this materialized view was refreshed/exported.
    #' @param dataVersion Semantic version of the data contract for this materialized view.
    #' @param reference Citation text for the reference for the in vitro data.
    #' @param pmid PubMed ID (PMID) of the reference for the in vitro data, if available.
    #' @param doi Digital Object Identifier (DOI) of the reference for the in vitro data, if available.
    #' @param invitrotkParameter Description of the parameter (e.g. Clint, fup, Caco-2 permeability).
    #' @param invitrotkType Whether the value is a measurement or a prediction.
    #' @param invitrotkValue Value of the parameter.
    #' @param units Units of the parameter value.
    #' @param species Species for which the measurement was made.
    #' @param ... Other optional arguments.
    initialize = function(`cichemId`, `exportDate`, `dataVersion`, `reference` = NULL, `pmid` = NULL, `doi` = NULL, `invitrotkParameter` = NULL, `invitrotkType` = NULL, `invitrotkValue` = NULL, `units` = NULL, `species` = NULL, ...) {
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
      if (!is.null(`reference`)) {
        if (!(is.character(`reference`) && length(`reference`) == 1)) {
          stop(paste("Error! Invalid data for `reference`. Must be a string:", `reference`))
        }
        self$`reference` <- `reference`
      }
      if (!is.null(`pmid`)) {
        if (!(is.character(`pmid`) && length(`pmid`) == 1)) {
          stop(paste("Error! Invalid data for `pmid`. Must be a string:", `pmid`))
        }
        self$`pmid` <- `pmid`
      }
      if (!is.null(`doi`)) {
        if (!(is.character(`doi`) && length(`doi`) == 1)) {
          stop(paste("Error! Invalid data for `doi`. Must be a string:", `doi`))
        }
        self$`doi` <- `doi`
      }
      if (!is.null(`invitrotkParameter`)) {
        if (!(is.character(`invitrotkParameter`) && length(`invitrotkParameter`) == 1)) {
          stop(paste("Error! Invalid data for `invitrotkParameter`. Must be a string:", `invitrotkParameter`))
        }
        self$`invitrotkParameter` <- `invitrotkParameter`
      }
      if (!is.null(`invitrotkType`)) {
        if (!(is.character(`invitrotkType`) && length(`invitrotkType`) == 1)) {
          stop(paste("Error! Invalid data for `invitrotkType`. Must be a string:", `invitrotkType`))
        }
        self$`invitrotkType` <- `invitrotkType`
      }
      if (!is.null(`invitrotkValue`)) {
        self$`invitrotkValue` <- `invitrotkValue`
      }
      if (!is.null(`units`)) {
        if (!(is.character(`units`) && length(`units`) == 1)) {
          stop(paste("Error! Invalid data for `units`. Must be a string:", `units`))
        }
        self$`units` <- `units`
      }
      if (!is.null(`species`)) {
        if (!(is.character(`species`) && length(`species`) == 1)) {
          stop(paste("Error! Invalid data for `species`. Must be a string:", `species`))
        }
        self$`species` <- `species`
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
    #' @return InVitroTkFullResponse as a base R list.
    #' @examples
    #' # convert array of InVitroTkFullResponse (x) to a data frame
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
    #' Convert InVitroTkFullResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      InVitroTkFullResponseObject <- list()
      if (!is.null(self$`cichemId`)) {
        InVitroTkFullResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`reference`)) {
        InVitroTkFullResponseObject[["reference"]] <-
          self$`reference`
      }
      if (!is.null(self$`pmid`)) {
        InVitroTkFullResponseObject[["pmid"]] <-
          self$`pmid`
      }
      if (!is.null(self$`doi`)) {
        InVitroTkFullResponseObject[["doi"]] <-
          self$`doi`
      }
      if (!is.null(self$`invitrotkParameter`)) {
        InVitroTkFullResponseObject[["invitrotkParameter"]] <-
          self$`invitrotkParameter`
      }
      if (!is.null(self$`invitrotkType`)) {
        InVitroTkFullResponseObject[["invitrotkType"]] <-
          self$`invitrotkType`
      }
      if (!is.null(self$`invitrotkValue`)) {
        InVitroTkFullResponseObject[["invitrotkValue"]] <-
          self$`invitrotkValue`
      }
      if (!is.null(self$`units`)) {
        InVitroTkFullResponseObject[["units"]] <-
          self$`units`
      }
      if (!is.null(self$`species`)) {
        InVitroTkFullResponseObject[["species"]] <-
          self$`species`
      }
      if (!is.null(self$`exportDate`)) {
        InVitroTkFullResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        InVitroTkFullResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      return(InVitroTkFullResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of InVitroTkFullResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of InVitroTkFullResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`cichemId`)) {
        self$`cichemId` <- this_object$`cichemId`
      }
      if (!is.null(this_object$`reference`)) {
        self$`reference` <- this_object$`reference`
      }
      if (!is.null(this_object$`pmid`)) {
        self$`pmid` <- this_object$`pmid`
      }
      if (!is.null(this_object$`doi`)) {
        self$`doi` <- this_object$`doi`
      }
      if (!is.null(this_object$`invitrotkParameter`)) {
        self$`invitrotkParameter` <- this_object$`invitrotkParameter`
      }
      if (!is.null(this_object$`invitrotkType`)) {
        self$`invitrotkType` <- this_object$`invitrotkType`
      }
      if (!is.null(this_object$`invitrotkValue`)) {
        self$`invitrotkValue` <- this_object$`invitrotkValue`
      }
      if (!is.null(this_object$`units`)) {
        self$`units` <- this_object$`units`
      }
      if (!is.null(this_object$`species`)) {
        self$`species` <- this_object$`species`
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
    #' @return InVitroTkFullResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of InVitroTkFullResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of InVitroTkFullResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`cichemId` <- this_object$`cichemId`
      self$`reference` <- this_object$`reference`
      self$`pmid` <- this_object$`pmid`
      self$`doi` <- this_object$`doi`
      self$`invitrotkParameter` <- this_object$`invitrotkParameter`
      self$`invitrotkType` <- this_object$`invitrotkType`
      self$`invitrotkValue` <- this_object$`invitrotkValue`
      self$`units` <- this_object$`units`
      self$`species` <- this_object$`species`
      self$`exportDate` <- this_object$`exportDate`
      self$`dataVersion` <- this_object$`dataVersion`
      self
    },

    #' @description
    #' Validate JSON input with respect to InVitroTkFullResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for InVitroTkFullResponse: the required field `cichemId` is missing."))
      }
      # check the required field `exportDate`
      if (!is.null(input_json$`exportDate`)) {
        if (!(is.character(input_json$`exportDate`) && length(input_json$`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", input_json$`exportDate`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for InVitroTkFullResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for InVitroTkFullResponse: the required field `dataVersion` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of InVitroTkFullResponse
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
# InVitroTkFullResponse$unlock()
#
## Below is an example to define the print function
# InVitroTkFullResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# InVitroTkFullResponse$lock()

