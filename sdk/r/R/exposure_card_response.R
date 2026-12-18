#' Create a new ExposureCardResponse
#'
#' @description
#' Exposure card summary row from the exposure cache
#'
#' @docType class
#' @title ExposureCardResponse
#' @description ExposureCardResponse Class
#' @format An \code{R6Class} generator object
#' @field displayOrder Display order for the fixed exposure card row integer [optional]
#' @field sourceData Source data label for the exposure card row character [optional]
#' @field cichemCount Distinct CiChem identifier count integer [optional]
#' @field totalCount Distinct CiChem identifier count across all exposure card sources integer [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
ExposureCardResponse <- R6::R6Class(
  "ExposureCardResponse",
  public = list(
    `displayOrder` = NULL,
    `sourceData` = NULL,
    `cichemCount` = NULL,
    `totalCount` = NULL,

    #' @description
    #' Initialize a new ExposureCardResponse class.
    #'
    #' @param displayOrder Display order for the fixed exposure card row
    #' @param sourceData Source data label for the exposure card row
    #' @param cichemCount Distinct CiChem identifier count
    #' @param totalCount Distinct CiChem identifier count across all exposure card sources
    #' @param ... Other optional arguments.
    initialize = function(`displayOrder` = NULL, `sourceData` = NULL, `cichemCount` = NULL, `totalCount` = NULL, ...) {
      if (!is.null(`displayOrder`)) {
        if (!(is.numeric(`displayOrder`) && length(`displayOrder`) == 1)) {
          stop(paste("Error! Invalid data for `displayOrder`. Must be an integer:", `displayOrder`))
        }
        self$`displayOrder` <- `displayOrder`
      }
      if (!is.null(`sourceData`)) {
        if (!(is.character(`sourceData`) && length(`sourceData`) == 1)) {
          stop(paste("Error! Invalid data for `sourceData`. Must be a string:", `sourceData`))
        }
        self$`sourceData` <- `sourceData`
      }
      if (!is.null(`cichemCount`)) {
        if (!(is.numeric(`cichemCount`) && length(`cichemCount`) == 1)) {
          stop(paste("Error! Invalid data for `cichemCount`. Must be an integer:", `cichemCount`))
        }
        self$`cichemCount` <- `cichemCount`
      }
      if (!is.null(`totalCount`)) {
        if (!(is.numeric(`totalCount`) && length(`totalCount`) == 1)) {
          stop(paste("Error! Invalid data for `totalCount`. Must be an integer:", `totalCount`))
        }
        self$`totalCount` <- `totalCount`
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
    #' @return ExposureCardResponse as a base R list.
    #' @examples
    #' # convert array of ExposureCardResponse (x) to a data frame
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
    #' Convert ExposureCardResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      ExposureCardResponseObject <- list()
      if (!is.null(self$`displayOrder`)) {
        ExposureCardResponseObject[["displayOrder"]] <-
          self$`displayOrder`
      }
      if (!is.null(self$`sourceData`)) {
        ExposureCardResponseObject[["sourceData"]] <-
          self$`sourceData`
      }
      if (!is.null(self$`cichemCount`)) {
        ExposureCardResponseObject[["cichemCount"]] <-
          self$`cichemCount`
      }
      if (!is.null(self$`totalCount`)) {
        ExposureCardResponseObject[["totalCount"]] <-
          self$`totalCount`
      }
      return(ExposureCardResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of ExposureCardResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ExposureCardResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`displayOrder`)) {
        self$`displayOrder` <- this_object$`displayOrder`
      }
      if (!is.null(this_object$`sourceData`)) {
        self$`sourceData` <- this_object$`sourceData`
      }
      if (!is.null(this_object$`cichemCount`)) {
        self$`cichemCount` <- this_object$`cichemCount`
      }
      if (!is.null(this_object$`totalCount`)) {
        self$`totalCount` <- this_object$`totalCount`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return ExposureCardResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of ExposureCardResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ExposureCardResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`displayOrder` <- this_object$`displayOrder`
      self$`sourceData` <- this_object$`sourceData`
      self$`cichemCount` <- this_object$`cichemCount`
      self$`totalCount` <- this_object$`totalCount`
      self
    },

    #' @description
    #' Validate JSON input with respect to ExposureCardResponse and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of ExposureCardResponse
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
# ExposureCardResponse$unlock()
#
## Below is an example to define the print function
# ExposureCardResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# ExposureCardResponse$lock()

