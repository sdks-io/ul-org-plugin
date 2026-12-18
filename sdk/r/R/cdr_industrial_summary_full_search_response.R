#' Create a new CdrIndustrialSummaryFullSearchResponse
#'
#' @description
#' Search response wrapper for Summary of industrial processing and use categories in EPA CDR batch search
#'
#' @docType class
#' @title CdrIndustrialSummaryFullSearchResponse
#' @description CdrIndustrialSummaryFullSearchResponse Class
#' @format An \code{R6Class} generator object
#' @field data Summary of industrial processing and use categories in EPA CDR full records list(\link{CdrIndustrialSummaryResponse}) [optional]
#' @field total Total number of matching records integer [optional]
#' @field suggestions Optional suggestions for related search values list(character) [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
CdrIndustrialSummaryFullSearchResponse <- R6::R6Class(
  "CdrIndustrialSummaryFullSearchResponse",
  public = list(
    `data` = NULL,
    `total` = NULL,
    `suggestions` = NULL,

    #' @description
    #' Initialize a new CdrIndustrialSummaryFullSearchResponse class.
    #'
    #' @param data Summary of industrial processing and use categories in EPA CDR full records
    #' @param total Total number of matching records
    #' @param suggestions Optional suggestions for related search values
    #' @param ... Other optional arguments.
    initialize = function(`data` = NULL, `total` = NULL, `suggestions` = NULL, ...) {
      if (!is.null(`data`)) {
        stopifnot(is.vector(`data`), length(`data`) != 0)
        sapply(`data`, function(x) stopifnot(R6::is.R6(x)))
        self$`data` <- `data`
      }
      if (!is.null(`total`)) {
        if (!(is.numeric(`total`) && length(`total`) == 1)) {
          stop(paste("Error! Invalid data for `total`. Must be an integer:", `total`))
        }
        self$`total` <- `total`
      }
      if (!is.null(`suggestions`)) {
        stopifnot(is.vector(`suggestions`), length(`suggestions`) != 0)
        sapply(`suggestions`, function(x) stopifnot(is.character(x)))
        self$`suggestions` <- `suggestions`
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
    #' @return CdrIndustrialSummaryFullSearchResponse as a base R list.
    #' @examples
    #' # convert array of CdrIndustrialSummaryFullSearchResponse (x) to a data frame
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
    #' Convert CdrIndustrialSummaryFullSearchResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      CdrIndustrialSummaryFullSearchResponseObject <- list()
      if (!is.null(self$`data`)) {
        CdrIndustrialSummaryFullSearchResponseObject[["data"]] <-
          self$extractSimpleType(self$`data`)
      }
      if (!is.null(self$`total`)) {
        CdrIndustrialSummaryFullSearchResponseObject[["total"]] <-
          self$`total`
      }
      if (!is.null(self$`suggestions`)) {
        CdrIndustrialSummaryFullSearchResponseObject[["suggestions"]] <-
          as.list(self$`suggestions`) # patched: an array even when it holds one value
      }
      return(CdrIndustrialSummaryFullSearchResponseObject)
    },

    extractSimpleType = function(x) {
      if (R6::is.R6(x)) {
        return(x$toSimpleType())
      } else if (!self$hasNestedR6(x)) {
        return(x)
      }
      lapply(x, self$extractSimpleType)
    },

    hasNestedR6 = function(x) {
      if (R6::is.R6(x)) {
        return(TRUE)
      }
      if (is.list(x)) {
        for (item in x) {
          if (self$hasNestedR6(item)) {
            return(TRUE)
          }
        }
      }
      FALSE
    },

    #' @description
    #' Deserialize JSON string into an instance of CdrIndustrialSummaryFullSearchResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of CdrIndustrialSummaryFullSearchResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`data`)) {
        self$`data` <- ApiClient$new()$deserializeObj(this_object$`data`, "array[CdrIndustrialSummaryResponse]", loadNamespace("chemicalinsights"))
      }
      if (!is.null(this_object$`total`)) {
        self$`total` <- this_object$`total`
      }
      if (!is.null(this_object$`suggestions`)) {
        self$`suggestions` <- ApiClient$new()$deserializeObj(this_object$`suggestions`, "array[character]", loadNamespace("chemicalinsights"))
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return CdrIndustrialSummaryFullSearchResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of CdrIndustrialSummaryFullSearchResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of CdrIndustrialSummaryFullSearchResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`data` <- ApiClient$new()$deserializeObj(this_object$`data`, "array[CdrIndustrialSummaryResponse]", loadNamespace("chemicalinsights"))
      self$`total` <- this_object$`total`
      self$`suggestions` <- ApiClient$new()$deserializeObj(this_object$`suggestions`, "array[character]", loadNamespace("chemicalinsights"))
      self
    },

    #' @description
    #' Validate JSON input with respect to CdrIndustrialSummaryFullSearchResponse and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of CdrIndustrialSummaryFullSearchResponse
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
# CdrIndustrialSummaryFullSearchResponse$unlock()
#
## Below is an example to define the print function
# CdrIndustrialSummaryFullSearchResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# CdrIndustrialSummaryFullSearchResponse$lock()

