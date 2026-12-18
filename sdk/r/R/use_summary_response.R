#' Create a new UseSummaryResponse
#'
#' @description
#' UseSummaryResponse Class
#'
#' @docType class
#' @title UseSummaryResponse
#' @description UseSummaryResponse Class
#' @format An \code{R6Class} generator object
#' @field label Category label describing the type of data being counted character [optional]
#' @field totalCount Total count of distinct records in this category for the given chemical integer [optional]
#' @field displayOrder Display order for UI presentation integer [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
UseSummaryResponse <- R6::R6Class(
  "UseSummaryResponse",
  public = list(
    `label` = NULL,
    `totalCount` = NULL,
    `displayOrder` = NULL,

    #' @description
    #' Initialize a new UseSummaryResponse class.
    #'
    #' @param label Category label describing the type of data being counted
    #' @param totalCount Total count of distinct records in this category for the given chemical
    #' @param displayOrder Display order for UI presentation
    #' @param ... Other optional arguments.
    initialize = function(`label` = NULL, `totalCount` = NULL, `displayOrder` = NULL, ...) {
      if (!is.null(`label`)) {
        if (!(is.character(`label`) && length(`label`) == 1)) {
          stop(paste("Error! Invalid data for `label`. Must be a string:", `label`))
        }
        self$`label` <- `label`
      }
      if (!is.null(`totalCount`)) {
        if (!(is.numeric(`totalCount`) && length(`totalCount`) == 1)) {
          stop(paste("Error! Invalid data for `totalCount`. Must be an integer:", `totalCount`))
        }
        self$`totalCount` <- `totalCount`
      }
      if (!is.null(`displayOrder`)) {
        if (!(is.numeric(`displayOrder`) && length(`displayOrder`) == 1)) {
          stop(paste("Error! Invalid data for `displayOrder`. Must be an integer:", `displayOrder`))
        }
        self$`displayOrder` <- `displayOrder`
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
    #' @return UseSummaryResponse as a base R list.
    #' @examples
    #' # convert array of UseSummaryResponse (x) to a data frame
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
    #' Convert UseSummaryResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      UseSummaryResponseObject <- list()
      if (!is.null(self$`label`)) {
        UseSummaryResponseObject[["label"]] <-
          self$`label`
      }
      if (!is.null(self$`totalCount`)) {
        UseSummaryResponseObject[["totalCount"]] <-
          self$`totalCount`
      }
      if (!is.null(self$`displayOrder`)) {
        UseSummaryResponseObject[["displayOrder"]] <-
          self$`displayOrder`
      }
      return(UseSummaryResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of UseSummaryResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of UseSummaryResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`label`)) {
        self$`label` <- this_object$`label`
      }
      if (!is.null(this_object$`totalCount`)) {
        self$`totalCount` <- this_object$`totalCount`
      }
      if (!is.null(this_object$`displayOrder`)) {
        self$`displayOrder` <- this_object$`displayOrder`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return UseSummaryResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of UseSummaryResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of UseSummaryResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`label` <- this_object$`label`
      self$`totalCount` <- this_object$`totalCount`
      self$`displayOrder` <- this_object$`displayOrder`
      self
    },

    #' @description
    #' Validate JSON input with respect to UseSummaryResponse and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of UseSummaryResponse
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
# UseSummaryResponse$unlock()
#
## Below is an example to define the print function
# UseSummaryResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# UseSummaryResponse$lock()

