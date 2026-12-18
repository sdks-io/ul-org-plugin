#' Create a new TkExecSummaryResponse
#'
#' @description
#' TK data availability summary for a chemical across different tables
#'
#' @docType class
#' @title TkExecSummaryResponse
#' @description TkExecSummaryResponse Class
#' @format An \code{R6Class} generator object
#' @field tableName Name of the table being checked character [optional]
#' @field result Whether data exists in this table for the chemical character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
TkExecSummaryResponse <- R6::R6Class(
  "TkExecSummaryResponse",
  public = list(
    `tableName` = NULL,
    `result` = NULL,

    #' @description
    #' Initialize a new TkExecSummaryResponse class.
    #'
    #' @param tableName Name of the table being checked
    #' @param result Whether data exists in this table for the chemical
    #' @param ... Other optional arguments.
    initialize = function(`tableName` = NULL, `result` = NULL, ...) {
      if (!is.null(`tableName`)) {
        if (!(is.character(`tableName`) && length(`tableName`) == 1)) {
          stop(paste("Error! Invalid data for `tableName`. Must be a string:", `tableName`))
        }
        self$`tableName` <- `tableName`
      }
      if (!is.null(`result`)) {
        if (!(is.logical(`result`) && length(`result`) == 1)) {
          stop(paste("Error! Invalid data for `result`. Must be a boolean:", `result`))
        }
        self$`result` <- `result`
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
    #' @return TkExecSummaryResponse as a base R list.
    #' @examples
    #' # convert array of TkExecSummaryResponse (x) to a data frame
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
    #' Convert TkExecSummaryResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      TkExecSummaryResponseObject <- list()
      if (!is.null(self$`tableName`)) {
        TkExecSummaryResponseObject[["tableName"]] <-
          self$`tableName`
      }
      if (!is.null(self$`result`)) {
        TkExecSummaryResponseObject[["result"]] <-
          self$`result`
      }
      return(TkExecSummaryResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of TkExecSummaryResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of TkExecSummaryResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`tableName`)) {
        self$`tableName` <- this_object$`tableName`
      }
      if (!is.null(this_object$`result`)) {
        self$`result` <- this_object$`result`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return TkExecSummaryResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of TkExecSummaryResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of TkExecSummaryResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`tableName` <- this_object$`tableName`
      self$`result` <- this_object$`result`
      self
    },

    #' @description
    #' Validate JSON input with respect to TkExecSummaryResponse and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of TkExecSummaryResponse
    toString = function() {
      self$toJSONString()
    },

    #' @description
    #' Return true if the values in all fields are valid.
    #'
    #' @return true if the values in all fields are valid.
    isValid = function() {
      TRUE
    },

    #' @description
    #' Return a list of invalid fields (if any).
    #'
    #' @return A list of invalid fields (if any).
    getInvalidFields = function() {
      invalid_fields <- list()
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
# TkExecSummaryResponse$unlock()
#
## Below is an example to define the print function
# TkExecSummaryResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# TkExecSummaryResponse$lock()

