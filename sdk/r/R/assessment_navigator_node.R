#' Create a new AssessmentNavigatorNode
#'
#' @description
#' Hierarchical assessment summary node for navigator visualization
#'
#' @docType class
#' @title AssessmentNavigatorNode
#' @description AssessmentNavigatorNode Class
#' @format An \code{R6Class} generator object
#' @field labels Node label (Total, exposure route, or assessment value type) character [optional]
#' @field n Count of assessment records at this hierarchy level numeric [optional]
#' @field parents Parent node label for hierarchical relationship (null for root) character [optional]
#' @field ids Full hierarchical path identifier for unique node identification character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
AssessmentNavigatorNode <- R6::R6Class(
  "AssessmentNavigatorNode",
  public = list(
    `labels` = NULL,
    `n` = NULL,
    `parents` = NULL,
    `ids` = NULL,

    #' @description
    #' Initialize a new AssessmentNavigatorNode class.
    #'
    #' @param labels Node label (Total, exposure route, or assessment value type)
    #' @param n Count of assessment records at this hierarchy level
    #' @param parents Parent node label for hierarchical relationship (null for root)
    #' @param ids Full hierarchical path identifier for unique node identification
    #' @param ... Other optional arguments.
    initialize = function(`labels` = NULL, `n` = NULL, `parents` = NULL, `ids` = NULL, ...) {
      if (!is.null(`labels`)) {
        if (!(is.character(`labels`) && length(`labels`) == 1)) {
          stop(paste("Error! Invalid data for `labels`. Must be a string:", `labels`))
        }
        self$`labels` <- `labels`
      }
      if (!is.null(`n`)) {
        self$`n` <- `n`
      }
      if (!is.null(`parents`)) {
        if (!(is.character(`parents`) && length(`parents`) == 1)) {
          stop(paste("Error! Invalid data for `parents`. Must be a string:", `parents`))
        }
        self$`parents` <- `parents`
      }
      if (!is.null(`ids`)) {
        if (!(is.character(`ids`) && length(`ids`) == 1)) {
          stop(paste("Error! Invalid data for `ids`. Must be a string:", `ids`))
        }
        self$`ids` <- `ids`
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
    #' @return AssessmentNavigatorNode as a base R list.
    #' @examples
    #' # convert array of AssessmentNavigatorNode (x) to a data frame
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
    #' Convert AssessmentNavigatorNode to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      AssessmentNavigatorNodeObject <- list()
      if (!is.null(self$`labels`)) {
        AssessmentNavigatorNodeObject[["labels"]] <-
          self$`labels`
      }
      if (!is.null(self$`n`)) {
        AssessmentNavigatorNodeObject[["n"]] <-
          self$`n`
      }
      if (!is.null(self$`parents`)) {
        AssessmentNavigatorNodeObject[["parents"]] <-
          self$`parents`
      }
      if (!is.null(self$`ids`)) {
        AssessmentNavigatorNodeObject[["ids"]] <-
          self$`ids`
      }
      return(AssessmentNavigatorNodeObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of AssessmentNavigatorNode
    #'
    #' @param input_json the JSON input
    #' @return the instance of AssessmentNavigatorNode
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`labels`)) {
        self$`labels` <- this_object$`labels`
      }
      if (!is.null(this_object$`n`)) {
        self$`n` <- this_object$`n`
      }
      if (!is.null(this_object$`parents`)) {
        self$`parents` <- this_object$`parents`
      }
      if (!is.null(this_object$`ids`)) {
        self$`ids` <- this_object$`ids`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return AssessmentNavigatorNode in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of AssessmentNavigatorNode
    #'
    #' @param input_json the JSON input
    #' @return the instance of AssessmentNavigatorNode
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`labels` <- this_object$`labels`
      self$`n` <- this_object$`n`
      self$`parents` <- this_object$`parents`
      self$`ids` <- this_object$`ids`
      self
    },

    #' @description
    #' Validate JSON input with respect to AssessmentNavigatorNode and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of AssessmentNavigatorNode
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
# AssessmentNavigatorNode$unlock()
#
## Below is an example to define the print function
# AssessmentNavigatorNode$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# AssessmentNavigatorNode$lock()

