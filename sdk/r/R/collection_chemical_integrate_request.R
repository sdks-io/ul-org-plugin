#' Create a new CollectionChemicalIntegrateRequest
#'
#' @description
#' Collection groups to combine using union within each group and intersection across groups
#'
#' @docType class
#' @title CollectionChemicalIntegrateRequest
#' @description CollectionChemicalIntegrateRequest Class
#' @format An \code{R6Class} generator object
#' @field collections Up to three collection groups, with at most five collection_id values per group. Empty groups are ignored. list(list(integer)) [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
CollectionChemicalIntegrateRequest <- R6::R6Class(
  "CollectionChemicalIntegrateRequest",
  public = list(
    `collections` = NULL,

    #' @description
    #' Initialize a new CollectionChemicalIntegrateRequest class.
    #'
    #' @param collections Up to three collection groups, with at most five collection_id values per group. Empty groups are ignored.
    #' @param ... Other optional arguments.
    initialize = function(`collections` = NULL, ...) {
      if (!is.null(`collections`)) {
        stopifnot(is.vector(`collections`), length(`collections`) != 0)
        sapply(`collections`, function(x) stopifnot(is.atomic(x))) # patched: groups of scalars, not R6 models
        self$`collections` <- `collections`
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
    #' @return CollectionChemicalIntegrateRequest as a base R list.
    #' @examples
    #' # convert array of CollectionChemicalIntegrateRequest (x) to a data frame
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
    #' Convert CollectionChemicalIntegrateRequest to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      CollectionChemicalIntegrateRequestObject <- list()
      if (!is.null(self$`collections`)) {
        CollectionChemicalIntegrateRequestObject[["collections"]] <-
          self$extractSimpleType(self$`collections`)
      }
      return(CollectionChemicalIntegrateRequestObject)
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
    #' Deserialize JSON string into an instance of CollectionChemicalIntegrateRequest
    #'
    #' @param input_json the JSON input
    #' @return the instance of CollectionChemicalIntegrateRequest
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`collections`)) {
        self$`collections` <- ApiClient$new()$deserializeObj(this_object$`collections`, "array[array[integer]]", loadNamespace("chemicalinsights"))
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return CollectionChemicalIntegrateRequest in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of CollectionChemicalIntegrateRequest
    #'
    #' @param input_json the JSON input
    #' @return the instance of CollectionChemicalIntegrateRequest
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`collections` <- ApiClient$new()$deserializeObj(this_object$`collections`, "array[array[integer]]", loadNamespace("chemicalinsights"))
      self
    },

    #' @description
    #' Validate JSON input with respect to CollectionChemicalIntegrateRequest and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of CollectionChemicalIntegrateRequest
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
# CollectionChemicalIntegrateRequest$unlock()
#
## Below is an example to define the print function
# CollectionChemicalIntegrateRequest$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# CollectionChemicalIntegrateRequest$lock()

