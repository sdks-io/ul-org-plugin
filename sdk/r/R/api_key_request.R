#' Create a new ApiKeyRequest
#'
#' @description
#' Request body for asking for an API key.
#'
#' @docType class
#' @title ApiKeyRequest
#' @description ApiKeyRequest Class
#' @format An \code{R6Class} generator object
#' @field email Contact email address. Only one request is accepted per email address. Maximum 100 characters. character [optional]
#' @field name Requester name. Maximum 100 characters. character [optional]
#' @field organization Requester organization. Maximum 100 characters. character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
ApiKeyRequest <- R6::R6Class(
  "ApiKeyRequest",
  public = list(
    `email` = NULL,
    `name` = NULL,
    `organization` = NULL,

    #' @description
    #' Initialize a new ApiKeyRequest class.
    #'
    #' @param email Contact email address. Only one request is accepted per email address. Maximum 100 characters.
    #' @param name Requester name. Maximum 100 characters.
    #' @param organization Requester organization. Maximum 100 characters.
    #' @param ... Other optional arguments.
    initialize = function(`email` = NULL, `name` = NULL, `organization` = NULL, ...) {
      if (!is.null(`email`)) {
        if (!(is.character(`email`) && length(`email`) == 1)) {
          stop(paste("Error! Invalid data for `email`. Must be a string:", `email`))
        }
        self$`email` <- `email`
      }
      if (!is.null(`name`)) {
        if (!(is.character(`name`) && length(`name`) == 1)) {
          stop(paste("Error! Invalid data for `name`. Must be a string:", `name`))
        }
        self$`name` <- `name`
      }
      if (!is.null(`organization`)) {
        if (!(is.character(`organization`) && length(`organization`) == 1)) {
          stop(paste("Error! Invalid data for `organization`. Must be a string:", `organization`))
        }
        self$`organization` <- `organization`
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
    #' @return ApiKeyRequest as a base R list.
    #' @examples
    #' # convert array of ApiKeyRequest (x) to a data frame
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
    #' Convert ApiKeyRequest to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      ApiKeyRequestObject <- list()
      if (!is.null(self$`email`)) {
        ApiKeyRequestObject[["email"]] <-
          self$`email`
      }
      if (!is.null(self$`name`)) {
        ApiKeyRequestObject[["name"]] <-
          self$`name`
      }
      if (!is.null(self$`organization`)) {
        ApiKeyRequestObject[["organization"]] <-
          self$`organization`
      }
      return(ApiKeyRequestObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of ApiKeyRequest
    #'
    #' @param input_json the JSON input
    #' @return the instance of ApiKeyRequest
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`email`)) {
        self$`email` <- this_object$`email`
      }
      if (!is.null(this_object$`name`)) {
        self$`name` <- this_object$`name`
      }
      if (!is.null(this_object$`organization`)) {
        self$`organization` <- this_object$`organization`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return ApiKeyRequest in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of ApiKeyRequest
    #'
    #' @param input_json the JSON input
    #' @return the instance of ApiKeyRequest
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`email` <- this_object$`email`
      self$`name` <- this_object$`name`
      self$`organization` <- this_object$`organization`
      self
    },

    #' @description
    #' Validate JSON input with respect to ApiKeyRequest and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of ApiKeyRequest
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
# ApiKeyRequest$unlock()
#
## Below is an example to define the print function
# ApiKeyRequest$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# ApiKeyRequest$lock()

