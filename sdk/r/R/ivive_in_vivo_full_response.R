#' Create a new IviveInVivoFullResponse
#'
#' @description
#' In vivo experimental measurements of toxicokinetic properties (including metadata).
#'
#' @docType class
#' @title IviveInVivoFullResponse
#' @description IviveInVivoFullResponse Class
#' @format An \code{R6Class} generator object
#' @field cichemId Internal chemical identifier used by Chemical Insights. character
#' @field invivoParameter Description of the toxicokinetic parameter (e.g. half-life, total clearance). character [optional]
#' @field invivoValue Value of the parameter. numeric [optional]
#' @field invivoSpecies Species from which the data were derived (e.g. human, rat, mouse). character [optional]
#' @field invivoUnits Units of the parameter value. character [optional]
#' @field doi Digital Object Identifier (DOI) of the reference, if available. character [optional]
#' @field pmid PubMed ID (PMID) of the reference, if available. character [optional]
#' @field reference Citation text for the reference. character [optional]
#' @field exportDate Date this materialized view was refreshed/exported. character
#' @field dataVersion Semantic version of the data contract for this materialized view. character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
IviveInVivoFullResponse <- R6::R6Class(
  "IviveInVivoFullResponse",
  public = list(
    `cichemId` = NULL,
    `invivoParameter` = NULL,
    `invivoValue` = NULL,
    `invivoSpecies` = NULL,
    `invivoUnits` = NULL,
    `doi` = NULL,
    `pmid` = NULL,
    `reference` = NULL,
    `exportDate` = NULL,
    `dataVersion` = NULL,

    #' @description
    #' Initialize a new IviveInVivoFullResponse class.
    #'
    #' @param cichemId Internal chemical identifier used by Chemical Insights.
    #' @param exportDate Date this materialized view was refreshed/exported.
    #' @param dataVersion Semantic version of the data contract for this materialized view.
    #' @param invivoParameter Description of the toxicokinetic parameter (e.g. half-life, total clearance).
    #' @param invivoValue Value of the parameter.
    #' @param invivoSpecies Species from which the data were derived (e.g. human, rat, mouse).
    #' @param invivoUnits Units of the parameter value.
    #' @param doi Digital Object Identifier (DOI) of the reference, if available.
    #' @param pmid PubMed ID (PMID) of the reference, if available.
    #' @param reference Citation text for the reference.
    #' @param ... Other optional arguments.
    initialize = function(`cichemId`, `exportDate`, `dataVersion`, `invivoParameter` = NULL, `invivoValue` = NULL, `invivoSpecies` = NULL, `invivoUnits` = NULL, `doi` = NULL, `pmid` = NULL, `reference` = NULL, ...) {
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
      if (!is.null(`invivoParameter`)) {
        if (!(is.character(`invivoParameter`) && length(`invivoParameter`) == 1)) {
          stop(paste("Error! Invalid data for `invivoParameter`. Must be a string:", `invivoParameter`))
        }
        self$`invivoParameter` <- `invivoParameter`
      }
      if (!is.null(`invivoValue`)) {
        self$`invivoValue` <- `invivoValue`
      }
      if (!is.null(`invivoSpecies`)) {
        if (!(is.character(`invivoSpecies`) && length(`invivoSpecies`) == 1)) {
          stop(paste("Error! Invalid data for `invivoSpecies`. Must be a string:", `invivoSpecies`))
        }
        self$`invivoSpecies` <- `invivoSpecies`
      }
      if (!is.null(`invivoUnits`)) {
        if (!(is.character(`invivoUnits`) && length(`invivoUnits`) == 1)) {
          stop(paste("Error! Invalid data for `invivoUnits`. Must be a string:", `invivoUnits`))
        }
        self$`invivoUnits` <- `invivoUnits`
      }
      if (!is.null(`doi`)) {
        if (!(is.character(`doi`) && length(`doi`) == 1)) {
          stop(paste("Error! Invalid data for `doi`. Must be a string:", `doi`))
        }
        self$`doi` <- `doi`
      }
      if (!is.null(`pmid`)) {
        if (!(is.character(`pmid`) && length(`pmid`) == 1)) {
          stop(paste("Error! Invalid data for `pmid`. Must be a string:", `pmid`))
        }
        self$`pmid` <- `pmid`
      }
      if (!is.null(`reference`)) {
        if (!(is.character(`reference`) && length(`reference`) == 1)) {
          stop(paste("Error! Invalid data for `reference`. Must be a string:", `reference`))
        }
        self$`reference` <- `reference`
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
    #' @return IviveInVivoFullResponse as a base R list.
    #' @examples
    #' # convert array of IviveInVivoFullResponse (x) to a data frame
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
    #' Convert IviveInVivoFullResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      IviveInVivoFullResponseObject <- list()
      if (!is.null(self$`cichemId`)) {
        IviveInVivoFullResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`invivoParameter`)) {
        IviveInVivoFullResponseObject[["invivoParameter"]] <-
          self$`invivoParameter`
      }
      if (!is.null(self$`invivoValue`)) {
        IviveInVivoFullResponseObject[["invivoValue"]] <-
          self$`invivoValue`
      }
      if (!is.null(self$`invivoSpecies`)) {
        IviveInVivoFullResponseObject[["invivoSpecies"]] <-
          self$`invivoSpecies`
      }
      if (!is.null(self$`invivoUnits`)) {
        IviveInVivoFullResponseObject[["invivoUnits"]] <-
          self$`invivoUnits`
      }
      if (!is.null(self$`doi`)) {
        IviveInVivoFullResponseObject[["doi"]] <-
          self$`doi`
      }
      if (!is.null(self$`pmid`)) {
        IviveInVivoFullResponseObject[["pmid"]] <-
          self$`pmid`
      }
      if (!is.null(self$`reference`)) {
        IviveInVivoFullResponseObject[["reference"]] <-
          self$`reference`
      }
      if (!is.null(self$`exportDate`)) {
        IviveInVivoFullResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        IviveInVivoFullResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      return(IviveInVivoFullResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of IviveInVivoFullResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of IviveInVivoFullResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`cichemId`)) {
        self$`cichemId` <- this_object$`cichemId`
      }
      if (!is.null(this_object$`invivoParameter`)) {
        self$`invivoParameter` <- this_object$`invivoParameter`
      }
      if (!is.null(this_object$`invivoValue`)) {
        self$`invivoValue` <- this_object$`invivoValue`
      }
      if (!is.null(this_object$`invivoSpecies`)) {
        self$`invivoSpecies` <- this_object$`invivoSpecies`
      }
      if (!is.null(this_object$`invivoUnits`)) {
        self$`invivoUnits` <- this_object$`invivoUnits`
      }
      if (!is.null(this_object$`doi`)) {
        self$`doi` <- this_object$`doi`
      }
      if (!is.null(this_object$`pmid`)) {
        self$`pmid` <- this_object$`pmid`
      }
      if (!is.null(this_object$`reference`)) {
        self$`reference` <- this_object$`reference`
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
    #' @return IviveInVivoFullResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of IviveInVivoFullResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of IviveInVivoFullResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`cichemId` <- this_object$`cichemId`
      self$`invivoParameter` <- this_object$`invivoParameter`
      self$`invivoValue` <- this_object$`invivoValue`
      self$`invivoSpecies` <- this_object$`invivoSpecies`
      self$`invivoUnits` <- this_object$`invivoUnits`
      self$`doi` <- this_object$`doi`
      self$`pmid` <- this_object$`pmid`
      self$`reference` <- this_object$`reference`
      self$`exportDate` <- this_object$`exportDate`
      self$`dataVersion` <- this_object$`dataVersion`
      self
    },

    #' @description
    #' Validate JSON input with respect to IviveInVivoFullResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for IviveInVivoFullResponse: the required field `cichemId` is missing."))
      }
      # check the required field `exportDate`
      if (!is.null(input_json$`exportDate`)) {
        if (!(is.character(input_json$`exportDate`) && length(input_json$`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", input_json$`exportDate`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for IviveInVivoFullResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for IviveInVivoFullResponse: the required field `dataVersion` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of IviveInVivoFullResponse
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
# IviveInVivoFullResponse$unlock()
#
## Below is an example to define the print function
# IviveInVivoFullResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# IviveInVivoFullResponse$lock()

