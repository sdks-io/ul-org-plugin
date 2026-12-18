#' Create a new ApiKeyRequestResponse
#'
#' @description
#' Confirmation that an API key request was recorded. The key itself is never returned.
#'
#' @docType class
#' @title ApiKeyRequestResponse
#' @description ApiKeyRequestResponse Class
#' @format An \code{R6Class} generator object
#' @field status Status of the request. character [optional]
#' @field message Human-readable next step. character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
ApiKeyRequestResponse <- R6::R6Class(
  "ApiKeyRequestResponse",
  public = list(
    `status` = NULL,
    `message` = NULL,

    #' @description
    #' Initialize a new ApiKeyRequestResponse class.
    #'
    #' @param status Status of the request.
    #' @param message Human-readable next step.
    #' @param ... Other optional arguments.
    initialize = function(`status` = NULL, `message` = NULL, ...) {
      if (!is.null(`status`)) {
        if (!(is.character(`status`) && length(`status`) == 1)) {
          stop(paste("Error! Invalid data for `status`. Must be a string:", `status`))
        }
        self$`status` <- `status`
      }
      if (!is.null(`message`)) {
        if (!(is.character(`message`) && length(`message`) == 1)) {
          stop(paste("Error! Invalid data for `message`. Must be a string:", `message`))
        }
        self$`message` <- `message`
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
    #' @return ApiKeyRequestResponse as a base R list.
    #' @examples
    #' # convert array of ApiKeyRequestResponse (x) to a data frame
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
    #' Convert ApiKeyRequestResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      ApiKeyRequestResponseObject <- list()
      if (!is.null(self$`status`)) {
        ApiKeyRequestResponseObject[["status"]] <-
          self$`status`
      }
      if (!is.null(self$`message`)) {
        ApiKeyRequestResponseObject[["message"]] <-
          self$`message`
      }
      return(ApiKeyRequestResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of ApiKeyRequestResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ApiKeyRequestResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`status`)) {
        self$`status` <- this_object$`status`
      }
      if (!is.null(this_object$`message`)) {
        self$`message` <- this_object$`message`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return ApiKeyRequestResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of ApiKeyRequestResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ApiKeyRequestResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`status` <- this_object$`status`
      self$`message` <- this_object$`message`
      self
    },

    #' @description
    #' Validate JSON input with respect to ApiKeyRequestResponse and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of ApiKeyRequestResponse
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
# ApiKeyRequestResponse$unlock()
#
## Below is an example to define the print function
# ApiKeyRequestResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# ApiKeyRequestResponse$lock()

