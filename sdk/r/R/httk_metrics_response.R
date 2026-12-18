#' Create a new HttkMetricsResponse
#'
#' @description
#' HTTK and IVIVE metrics including chemical counts, in-vivo data, and HTTK measurements
#'
#' @docType class
#' @title HttkMetricsResponse
#' @description HttkMetricsResponse Class
#' @format An \code{R6Class} generator object
#' @field metricGroup Metric group category character [optional]
#' @field metricName Metric name within the group character [optional]
#' @field resultCount Count of records for this metric integer [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
HttkMetricsResponse <- R6::R6Class(
  "HttkMetricsResponse",
  public = list(
    `metricGroup` = NULL,
    `metricName` = NULL,
    `resultCount` = NULL,

    #' @description
    #' Initialize a new HttkMetricsResponse class.
    #'
    #' @param metricGroup Metric group category
    #' @param metricName Metric name within the group
    #' @param resultCount Count of records for this metric
    #' @param ... Other optional arguments.
    initialize = function(`metricGroup` = NULL, `metricName` = NULL, `resultCount` = NULL, ...) {
      if (!is.null(`metricGroup`)) {
        if (!(is.character(`metricGroup`) && length(`metricGroup`) == 1)) {
          stop(paste("Error! Invalid data for `metricGroup`. Must be a string:", `metricGroup`))
        }
        self$`metricGroup` <- `metricGroup`
      }
      if (!is.null(`metricName`)) {
        if (!(is.character(`metricName`) && length(`metricName`) == 1)) {
          stop(paste("Error! Invalid data for `metricName`. Must be a string:", `metricName`))
        }
        self$`metricName` <- `metricName`
      }
      if (!is.null(`resultCount`)) {
        if (!(is.numeric(`resultCount`) && length(`resultCount`) == 1)) {
          stop(paste("Error! Invalid data for `resultCount`. Must be an integer:", `resultCount`))
        }
        self$`resultCount` <- `resultCount`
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
    #' @return HttkMetricsResponse as a base R list.
    #' @examples
    #' # convert array of HttkMetricsResponse (x) to a data frame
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
    #' Convert HttkMetricsResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      HttkMetricsResponseObject <- list()
      if (!is.null(self$`metricGroup`)) {
        HttkMetricsResponseObject[["metricGroup"]] <-
          self$`metricGroup`
      }
      if (!is.null(self$`metricName`)) {
        HttkMetricsResponseObject[["metricName"]] <-
          self$`metricName`
      }
      if (!is.null(self$`resultCount`)) {
        HttkMetricsResponseObject[["resultCount"]] <-
          self$`resultCount`
      }
      return(HttkMetricsResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of HttkMetricsResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of HttkMetricsResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`metricGroup`)) {
        self$`metricGroup` <- this_object$`metricGroup`
      }
      if (!is.null(this_object$`metricName`)) {
        self$`metricName` <- this_object$`metricName`
      }
      if (!is.null(this_object$`resultCount`)) {
        self$`resultCount` <- this_object$`resultCount`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return HttkMetricsResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of HttkMetricsResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of HttkMetricsResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`metricGroup` <- this_object$`metricGroup`
      self$`metricName` <- this_object$`metricName`
      self$`resultCount` <- this_object$`resultCount`
      self
    },

    #' @description
    #' Validate JSON input with respect to HttkMetricsResponse and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of HttkMetricsResponse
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
# HttkMetricsResponse$unlock()
#
## Below is an example to define the print function
# HttkMetricsResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# HttkMetricsResponse$lock()

