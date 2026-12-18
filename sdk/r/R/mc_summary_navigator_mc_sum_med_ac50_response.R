#' Create a new McSummaryNavigatorMcSumMedAc50Response
#'
#' @description
#' Cipher mc summary median AC50 projection: cichem/DTXSID, median AC50, and its log10.
#'
#' @docType class
#' @title McSummaryNavigatorMcSumMedAc50Response
#' @description McSummaryNavigatorMcSumMedAc50Response Class
#' @format An \code{R6Class} generator object
#' @field cichemId  character
#' @field dsstoxSubstanceId  character [optional]
#' @field medianAc50  numeric [optional]
#' @field log10MedianAc50  numeric [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
McSummaryNavigatorMcSumMedAc50Response <- R6::R6Class(
  "McSummaryNavigatorMcSumMedAc50Response",
  public = list(
    `cichemId` = NULL,
    `dsstoxSubstanceId` = NULL,
    `medianAc50` = NULL,
    `log10MedianAc50` = NULL,

    #' @description
    #' Initialize a new McSummaryNavigatorMcSumMedAc50Response class.
    #'
    #' @param cichemId cichemId
    #' @param dsstoxSubstanceId dsstoxSubstanceId
    #' @param medianAc50 medianAc50
    #' @param log10MedianAc50 log10MedianAc50
    #' @param ... Other optional arguments.
    initialize = function(`cichemId`, `dsstoxSubstanceId` = NULL, `medianAc50` = NULL, `log10MedianAc50` = NULL, ...) {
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
      if (!is.null(`medianAc50`)) {
        self$`medianAc50` <- `medianAc50`
      }
      if (!is.null(`log10MedianAc50`)) {
        self$`log10MedianAc50` <- `log10MedianAc50`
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
    #' @return McSummaryNavigatorMcSumMedAc50Response as a base R list.
    #' @examples
    #' # convert array of McSummaryNavigatorMcSumMedAc50Response (x) to a data frame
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
    #' Convert McSummaryNavigatorMcSumMedAc50Response to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      McSummaryNavigatorMcSumMedAc50ResponseObject <- list()
      if (!is.null(self$`cichemId`)) {
        McSummaryNavigatorMcSumMedAc50ResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`dsstoxSubstanceId`)) {
        McSummaryNavigatorMcSumMedAc50ResponseObject[["dsstoxSubstanceId"]] <-
          self$`dsstoxSubstanceId`
      }
      if (!is.null(self$`medianAc50`)) {
        McSummaryNavigatorMcSumMedAc50ResponseObject[["medianAc50"]] <-
          self$`medianAc50`
      }
      if (!is.null(self$`log10MedianAc50`)) {
        McSummaryNavigatorMcSumMedAc50ResponseObject[["log10MedianAc50"]] <-
          self$`log10MedianAc50`
      }
      return(McSummaryNavigatorMcSumMedAc50ResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of McSummaryNavigatorMcSumMedAc50Response
    #'
    #' @param input_json the JSON input
    #' @return the instance of McSummaryNavigatorMcSumMedAc50Response
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`cichemId`)) {
        self$`cichemId` <- this_object$`cichemId`
      }
      if (!is.null(this_object$`dsstoxSubstanceId`)) {
        self$`dsstoxSubstanceId` <- this_object$`dsstoxSubstanceId`
      }
      if (!is.null(this_object$`medianAc50`)) {
        self$`medianAc50` <- this_object$`medianAc50`
      }
      if (!is.null(this_object$`log10MedianAc50`)) {
        self$`log10MedianAc50` <- this_object$`log10MedianAc50`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return McSummaryNavigatorMcSumMedAc50Response in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of McSummaryNavigatorMcSumMedAc50Response
    #'
    #' @param input_json the JSON input
    #' @return the instance of McSummaryNavigatorMcSumMedAc50Response
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`cichemId` <- this_object$`cichemId`
      self$`dsstoxSubstanceId` <- this_object$`dsstoxSubstanceId`
      self$`medianAc50` <- this_object$`medianAc50`
      self$`log10MedianAc50` <- this_object$`log10MedianAc50`
      self
    },

    #' @description
    #' Validate JSON input with respect to McSummaryNavigatorMcSumMedAc50Response and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for McSummaryNavigatorMcSumMedAc50Response: the required field `cichemId` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of McSummaryNavigatorMcSumMedAc50Response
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
# McSummaryNavigatorMcSumMedAc50Response$unlock()
#
## Below is an example to define the print function
# McSummaryNavigatorMcSumMedAc50Response$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# McSummaryNavigatorMcSumMedAc50Response$lock()

