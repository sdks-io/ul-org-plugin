#' Create a new HttrSignatureCelltypeResponse
#'
#' @description
#' HTTR signature celltype response
#'
#' @docType class
#' @title HttrSignatureCelltypeResponse
#' @description HttrSignatureCelltypeResponse Class
#' @format An \code{R6Class} generator object
#' @field cellType  character [optional]
#' @field trtCond  character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
HttrSignatureCelltypeResponse <- R6::R6Class(
  "HttrSignatureCelltypeResponse",
  public = list(
    `cellType` = NULL,
    `trtCond` = NULL,

    #' @description
    #' Initialize a new HttrSignatureCelltypeResponse class.
    #'
    #' @param cellType cellType
    #' @param trtCond trtCond
    #' @param ... Other optional arguments.
    initialize = function(`cellType` = NULL, `trtCond` = NULL, ...) {
      if (!is.null(`cellType`)) {
        if (!(is.character(`cellType`) && length(`cellType`) == 1)) {
          stop(paste("Error! Invalid data for `cellType`. Must be a string:", `cellType`))
        }
        self$`cellType` <- `cellType`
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
    #' @return HttrSignatureCelltypeResponse as a base R list.
    #' @examples
    #' # convert array of HttrSignatureCelltypeResponse (x) to a data frame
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
    #' Convert HttrSignatureCelltypeResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      HttrSignatureCelltypeResponseObject <- list()
      if (!is.null(self$`cellType`)) {
        HttrSignatureCelltypeResponseObject[["cellType"]] <-
          self$`cellType`
      }
      if (!is.null(self$`trtCond`)) {
        HttrSignatureCelltypeResponseObject[["trtCond"]] <-
          self$`trtCond`
      }
      return(HttrSignatureCelltypeResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of HttrSignatureCelltypeResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of HttrSignatureCelltypeResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`cellType`)) {
        self$`cellType` <- this_object$`cellType`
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
    #' @return HttrSignatureCelltypeResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of HttrSignatureCelltypeResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of HttrSignatureCelltypeResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`cellType` <- this_object$`cellType`
      self$`trtCond` <- this_object$`trtCond`
      self
    },

    #' @description
    #' Validate JSON input with respect to HttrSignatureCelltypeResponse and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of HttrSignatureCelltypeResponse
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
# HttrSignatureCelltypeResponse$unlock()
#
## Below is an example to define the print function
# HttrSignatureCelltypeResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# HttrSignatureCelltypeResponse$lock()

