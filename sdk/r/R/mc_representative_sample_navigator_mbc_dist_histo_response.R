#' Create a new McRepresentativeSampleNavigatorMbcDistHistoResponse
#'
#' @description
#' Cipher mBC distribution histogram projection: active-hit assay endpoint name and AC50 potency.
#'
#' @docType class
#' @title McRepresentativeSampleNavigatorMbcDistHistoResponse
#' @description McRepresentativeSampleNavigatorMbcDistHistoResponse Class
#' @format An \code{R6Class} generator object
#' @field cichemId CIChem checksum chemical identifier used to join to CIRI chemical records character
#' @field dsstoxSubstanceId DSSTox substance identifier (DTXSID) for the tested chemical character [optional]
#' @field assayComponentEndpointName Name of the assay component endpoint (aeid) character [optional]
#' @field ac50 Half-maximal activity concentration, AC50 (uM) numeric [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
McRepresentativeSampleNavigatorMbcDistHistoResponse <- R6::R6Class(
  "McRepresentativeSampleNavigatorMbcDistHistoResponse",
  public = list(
    `cichemId` = NULL,
    `dsstoxSubstanceId` = NULL,
    `assayComponentEndpointName` = NULL,
    `ac50` = NULL,

    #' @description
    #' Initialize a new McRepresentativeSampleNavigatorMbcDistHistoResponse class.
    #'
    #' @param cichemId CIChem checksum chemical identifier used to join to CIRI chemical records
    #' @param dsstoxSubstanceId DSSTox substance identifier (DTXSID) for the tested chemical
    #' @param assayComponentEndpointName Name of the assay component endpoint (aeid)
    #' @param ac50 Half-maximal activity concentration, AC50 (uM)
    #' @param ... Other optional arguments.
    initialize = function(`cichemId`, `dsstoxSubstanceId` = NULL, `assayComponentEndpointName` = NULL, `ac50` = NULL, ...) {
      if (!missing(`cichemId`)) {
        if (!(is.character(`cichemId`) && length(`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", `cichemId`))
        }
        self$`cichemId` <- `cichemId`
      }
      if (!is.null(`dsstoxSubstanceId`)) {
        if (!(is.character(`dsstoxSubstanceId`) && length(`dsstoxSubstanceId`) == 1)) {
          stop(paste("Error! Invalid data for `dsstoxSubstanceId`. Must be a string:", `dsstoxSubstanceId`))
        }
        self$`dsstoxSubstanceId` <- `dsstoxSubstanceId`
      }
      if (!is.null(`assayComponentEndpointName`)) {
        if (!(is.character(`assayComponentEndpointName`) && length(`assayComponentEndpointName`) == 1)) {
          stop(paste("Error! Invalid data for `assayComponentEndpointName`. Must be a string:", `assayComponentEndpointName`))
        }
        self$`assayComponentEndpointName` <- `assayComponentEndpointName`
      }
      if (!is.null(`ac50`)) {
        self$`ac50` <- `ac50`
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
    #' @return McRepresentativeSampleNavigatorMbcDistHistoResponse as a base R list.
    #' @examples
    #' # convert array of McRepresentativeSampleNavigatorMbcDistHistoResponse (x) to a data frame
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
    #' Convert McRepresentativeSampleNavigatorMbcDistHistoResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      McRepresentativeSampleNavigatorMbcDistHistoResponseObject <- list()
      if (!is.null(self$`cichemId`)) {
        McRepresentativeSampleNavigatorMbcDistHistoResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`dsstoxSubstanceId`)) {
        McRepresentativeSampleNavigatorMbcDistHistoResponseObject[["dsstoxSubstanceId"]] <-
          self$`dsstoxSubstanceId`
      }
      if (!is.null(self$`assayComponentEndpointName`)) {
        McRepresentativeSampleNavigatorMbcDistHistoResponseObject[["assayComponentEndpointName"]] <-
          self$`assayComponentEndpointName`
      }
      if (!is.null(self$`ac50`)) {
        McRepresentativeSampleNavigatorMbcDistHistoResponseObject[["ac50"]] <-
          self$`ac50`
      }
      return(McRepresentativeSampleNavigatorMbcDistHistoResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of McRepresentativeSampleNavigatorMbcDistHistoResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of McRepresentativeSampleNavigatorMbcDistHistoResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`cichemId`)) {
        self$`cichemId` <- this_object$`cichemId`
      }
      if (!is.null(this_object$`dsstoxSubstanceId`)) {
        self$`dsstoxSubstanceId` <- this_object$`dsstoxSubstanceId`
      }
      if (!is.null(this_object$`assayComponentEndpointName`)) {
        self$`assayComponentEndpointName` <- this_object$`assayComponentEndpointName`
      }
      if (!is.null(this_object$`ac50`)) {
        self$`ac50` <- this_object$`ac50`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return McRepresentativeSampleNavigatorMbcDistHistoResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of McRepresentativeSampleNavigatorMbcDistHistoResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of McRepresentativeSampleNavigatorMbcDistHistoResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`cichemId` <- this_object$`cichemId`
      self$`dsstoxSubstanceId` <- this_object$`dsstoxSubstanceId`
      self$`assayComponentEndpointName` <- this_object$`assayComponentEndpointName`
      self$`ac50` <- this_object$`ac50`
      self
    },

    #' @description
    #' Validate JSON input with respect to McRepresentativeSampleNavigatorMbcDistHistoResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for McRepresentativeSampleNavigatorMbcDistHistoResponse: the required field `cichemId` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of McRepresentativeSampleNavigatorMbcDistHistoResponse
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
# McRepresentativeSampleNavigatorMbcDistHistoResponse$unlock()
#
## Below is an example to define the print function
# McRepresentativeSampleNavigatorMbcDistHistoResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# McRepresentativeSampleNavigatorMbcDistHistoResponse$lock()

