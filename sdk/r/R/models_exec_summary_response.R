#' Create a new ModelsExecSummaryResponse
#'
#' @description
#' Executive summary row indicating whether hazard model data is present for a chemical
#'
#' @docType class
#' @title ModelsExecSummaryResponse
#' @description ModelsExecSummaryResponse Class
#' @format An \code{R6Class} generator object
#' @field modelType Type of model character [optional]
#' @field model Model name character [optional]
#' @field present Presence flag: 1 when model data is present and positive/reliable, 0 otherwise integer [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
ModelsExecSummaryResponse <- R6::R6Class(
  "ModelsExecSummaryResponse",
  public = list(
    `modelType` = NULL,
    `model` = NULL,
    `present` = NULL,

    #' @description
    #' Initialize a new ModelsExecSummaryResponse class.
    #'
    #' @param modelType Type of model
    #' @param model Model name
    #' @param present Presence flag: 1 when model data is present and positive/reliable, 0 otherwise
    #' @param ... Other optional arguments.
    initialize = function(`modelType` = NULL, `model` = NULL, `present` = NULL, ...) {
      if (!is.null(`modelType`)) {
        if (!(is.character(`modelType`) && length(`modelType`) == 1)) {
          stop(paste("Error! Invalid data for `modelType`. Must be a string:", `modelType`))
        }
        self$`modelType` <- `modelType`
      }
      if (!is.null(`model`)) {
        if (!(is.character(`model`) && length(`model`) == 1)) {
          stop(paste("Error! Invalid data for `model`. Must be a string:", `model`))
        }
        self$`model` <- `model`
      }
      if (!is.null(`present`)) {
        if (!(is.numeric(`present`) && length(`present`) == 1)) {
          stop(paste("Error! Invalid data for `present`. Must be an integer:", `present`))
        }
        self$`present` <- `present`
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
    #' @return ModelsExecSummaryResponse as a base R list.
    #' @examples
    #' # convert array of ModelsExecSummaryResponse (x) to a data frame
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
    #' Convert ModelsExecSummaryResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      ModelsExecSummaryResponseObject <- list()
      if (!is.null(self$`modelType`)) {
        ModelsExecSummaryResponseObject[["modelType"]] <-
          self$`modelType`
      }
      if (!is.null(self$`model`)) {
        ModelsExecSummaryResponseObject[["model"]] <-
          self$`model`
      }
      if (!is.null(self$`present`)) {
        ModelsExecSummaryResponseObject[["present"]] <-
          self$`present`
      }
      return(ModelsExecSummaryResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of ModelsExecSummaryResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ModelsExecSummaryResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`modelType`)) {
        self$`modelType` <- this_object$`modelType`
      }
      if (!is.null(this_object$`model`)) {
        self$`model` <- this_object$`model`
      }
      if (!is.null(this_object$`present`)) {
        self$`present` <- this_object$`present`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return ModelsExecSummaryResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of ModelsExecSummaryResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ModelsExecSummaryResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`modelType` <- this_object$`modelType`
      self$`model` <- this_object$`model`
      self$`present` <- this_object$`present`
      self
    },

    #' @description
    #' Validate JSON input with respect to ModelsExecSummaryResponse and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of ModelsExecSummaryResponse
    toString = function() {
      self$toJSONString()
    },

    #' @description
    #' Return true if the values in all fields are valid.
    #'
    #' @return true if the values in all fields are valid.
    isValid = function() {
      if (self$`present` > 1) {
        return(FALSE)
      }
      if (self$`present` < 0) {
        return(FALSE)
      }

      TRUE
    },

    #' @description
    #' Return a list of invalid fields (if any).
    #'
    #' @return A list of invalid fields (if any).
    getInvalidFields = function() {
      invalid_fields <- list()
      if (self$`present` > 1) {
        invalid_fields["present"] <- "Invalid value for `present`, must be smaller than or equal to 1."
      }
      if (self$`present` < 0) {
        invalid_fields["present"] <- "Invalid value for `present`, must be bigger than or equal to 0."
      }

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
# ModelsExecSummaryResponse$unlock()
#
## Below is an example to define the print function
# ModelsExecSummaryResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# ModelsExecSummaryResponse$lock()

