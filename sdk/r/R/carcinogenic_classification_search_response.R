#' Create a new CarcinogenicClassificationSearchResponse
#'
#' @description
#' Search response wrapper for carcinogenic classification
#'
#' @docType class
#' @title CarcinogenicClassificationSearchResponse
#' @description CarcinogenicClassificationSearchResponse Class
#' @format An \code{R6Class} generator object
#' @field data Carcinogenic classification search results list(\link{CarcinogenicClassificationResponse}) [optional]
#' @field total Total number of results integer [optional]
#' @field suggestions Optional suggestions for related search values list(character) [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
CarcinogenicClassificationSearchResponse <- R6::R6Class(
  "CarcinogenicClassificationSearchResponse",
  public = list(
    `data` = NULL,
    `total` = NULL,
    `suggestions` = NULL,

    #' @description
    #' Initialize a new CarcinogenicClassificationSearchResponse class.
    #'
    #' @param data Carcinogenic classification search results
    #' @param total Total number of results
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
    #' @return CarcinogenicClassificationSearchResponse as a base R list.
    #' @examples
    #' # convert array of CarcinogenicClassificationSearchResponse (x) to a data frame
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
    #' Convert CarcinogenicClassificationSearchResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      CarcinogenicClassificationSearchResponseObject <- list()
      if (!is.null(self$`data`)) {
        CarcinogenicClassificationSearchResponseObject[["data"]] <-
          self$extractSimpleType(self$`data`)
      }
      if (!is.null(self$`total`)) {
        CarcinogenicClassificationSearchResponseObject[["total"]] <-
          self$`total`
      }
      if (!is.null(self$`suggestions`)) {
        CarcinogenicClassificationSearchResponseObject[["suggestions"]] <-
          as.list(self$`suggestions`) # patched: an array even when it holds one value
      }
      return(CarcinogenicClassificationSearchResponseObject)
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
    #' Deserialize JSON string into an instance of CarcinogenicClassificationSearchResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of CarcinogenicClassificationSearchResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`data`)) {
        self$`data` <- ApiClient$new()$deserializeObj(this_object$`data`, "array[CarcinogenicClassificationResponse]", loadNamespace("chemicalinsights"))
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
    #' @return CarcinogenicClassificationSearchResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of CarcinogenicClassificationSearchResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of CarcinogenicClassificationSearchResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`data` <- ApiClient$new()$deserializeObj(this_object$`data`, "array[CarcinogenicClassificationResponse]", loadNamespace("chemicalinsights"))
      self$`total` <- this_object$`total`
      self$`suggestions` <- ApiClient$new()$deserializeObj(this_object$`suggestions`, "array[character]", loadNamespace("chemicalinsights"))
      self
    },

    #' @description
    #' Validate JSON input with respect to CarcinogenicClassificationSearchResponse and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of CarcinogenicClassificationSearchResponse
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
# CarcinogenicClassificationSearchResponse$unlock()
#
## Below is an example to define the print function
# CarcinogenicClassificationSearchResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# CarcinogenicClassificationSearchResponse$lock()

