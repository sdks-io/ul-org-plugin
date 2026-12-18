#' Create a new HtppCategoryNavigatorResponse
#'
#' @description
#' HTPP category aggregation response for navigator
#'
#' @docType class
#' @title HtppCategoryNavigatorResponse
#' @description HtppCategoryNavigatorResponse Class
#' @format An \code{R6Class} generator object
#' @field catName Category name character [optional]
#' @field trtCond Treatment condition character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
HtppCategoryNavigatorResponse <- R6::R6Class(
  "HtppCategoryNavigatorResponse",
  public = list(
    `catName` = NULL,
    `trtCond` = NULL,

    #' @description
    #' Initialize a new HtppCategoryNavigatorResponse class.
    #'
    #' @param catName Category name
    #' @param trtCond Treatment condition
    #' @param ... Other optional arguments.
    initialize = function(`catName` = NULL, `trtCond` = NULL, ...) {
      if (!is.null(`catName`)) {
        if (!(is.character(`catName`) && length(`catName`) == 1)) {
          stop(paste("Error! Invalid data for `catName`. Must be a string:", `catName`))
        }
        self$`catName` <- `catName`
      }
      if (!is.null(`trtCond`)) {
        if (!(is.character(`trtCond`) && length(`trtCond`) == 1)) {
          stop(paste("Error! Invalid data for `trtCond`. Must be a string:", `trtCond`))
        }
        self$`trtCond` <- `trtCond`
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
    #' @return HtppCategoryNavigatorResponse as a base R list.
    #' @examples
    #' # convert array of HtppCategoryNavigatorResponse (x) to a data frame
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
    #' Convert HtppCategoryNavigatorResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      HtppCategoryNavigatorResponseObject <- list()
      if (!is.null(self$`catName`)) {
        HtppCategoryNavigatorResponseObject[["catName"]] <-
          self$`catName`
      }
      if (!is.null(self$`trtCond`)) {
        HtppCategoryNavigatorResponseObject[["trtCond"]] <-
          self$`trtCond`
      }
      return(HtppCategoryNavigatorResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of HtppCategoryNavigatorResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of HtppCategoryNavigatorResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`catName`)) {
        self$`catName` <- this_object$`catName`
      }
      if (!is.null(this_object$`trtCond`)) {
        self$`trtCond` <- this_object$`trtCond`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return HtppCategoryNavigatorResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of HtppCategoryNavigatorResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of HtppCategoryNavigatorResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`catName` <- this_object$`catName`
      self$`trtCond` <- this_object$`trtCond`
      self
    },

    #' @description
    #' Validate JSON input with respect to HtppCategoryNavigatorResponse and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of HtppCategoryNavigatorResponse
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
# HtppCategoryNavigatorResponse$unlock()
#
## Below is an example to define the print function
# HtppCategoryNavigatorResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# HtppCategoryNavigatorResponse$lock()

