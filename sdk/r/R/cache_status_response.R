#' Create a new CacheStatusResponse
#'
#' @description
#' Status summary for an exposure cache
#'
#' @docType class
#' @title CacheStatusResponse
#' @description CacheStatusResponse Class
#' @format An \code{R6Class} generator object
#' @field cacheName Cache bean name character [optional]
#' @field status Current cache status character [optional]
#' @field lastRefreshed Timestamp of the last successful refresh character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
CacheStatusResponse <- R6::R6Class(
  "CacheStatusResponse",
  public = list(
    `cacheName` = NULL,
    `status` = NULL,
    `lastRefreshed` = NULL,

    #' @description
    #' Initialize a new CacheStatusResponse class.
    #'
    #' @param cacheName Cache bean name
    #' @param status Current cache status
    #' @param lastRefreshed Timestamp of the last successful refresh
    #' @param ... Other optional arguments.
    initialize = function(`cacheName` = NULL, `status` = NULL, `lastRefreshed` = NULL, ...) {
      if (!is.null(`cacheName`)) {
        if (!(is.character(`cacheName`) && length(`cacheName`) == 1)) {
          stop(paste("Error! Invalid data for `cacheName`. Must be a string:", `cacheName`))
        }
        self$`cacheName` <- `cacheName`
      }
      if (!is.null(`status`)) {
        if (!(`status` %in% c("READY", "LOADING", "NOT_READY"))) {
          stop(paste("Error! \"", `status`, "\" cannot be assigned to `status`. Must be \"READY\", \"LOADING\", \"NOT_READY\".", sep = ""))
        }
        if (!(is.character(`status`) && length(`status`) == 1)) {
          stop(paste("Error! Invalid data for `status`. Must be a string:", `status`))
        }
        self$`status` <- `status`
      }
      if (!is.null(`lastRefreshed`)) {
        if (!is.character(`lastRefreshed`)) {
          stop(paste("Error! Invalid data for `lastRefreshed`. Must be a string:", `lastRefreshed`))
        }
        self$`lastRefreshed` <- `lastRefreshed`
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
    #' @return CacheStatusResponse as a base R list.
    #' @examples
    #' # convert array of CacheStatusResponse (x) to a data frame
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
    #' Convert CacheStatusResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      CacheStatusResponseObject <- list()
      if (!is.null(self$`cacheName`)) {
        CacheStatusResponseObject[["cacheName"]] <-
          self$`cacheName`
      }
      if (!is.null(self$`status`)) {
        CacheStatusResponseObject[["status"]] <-
          self$`status`
      }
      if (!is.null(self$`lastRefreshed`)) {
        CacheStatusResponseObject[["lastRefreshed"]] <-
          self$`lastRefreshed`
      }
      return(CacheStatusResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of CacheStatusResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of CacheStatusResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`cacheName`)) {
        self$`cacheName` <- this_object$`cacheName`
      }
      if (!is.null(this_object$`status`)) {
        if (!is.null(this_object$`status`) && !(this_object$`status` %in% c("READY", "LOADING", "NOT_READY"))) {
          stop(paste("Error! \"", this_object$`status`, "\" cannot be assigned to `status`. Must be \"READY\", \"LOADING\", \"NOT_READY\".", sep = ""))
        }
        self$`status` <- this_object$`status`
      }
      if (!is.null(this_object$`lastRefreshed`)) {
        self$`lastRefreshed` <- this_object$`lastRefreshed`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return CacheStatusResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of CacheStatusResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of CacheStatusResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`cacheName` <- this_object$`cacheName`
      if (!is.null(this_object$`status`) && !(this_object$`status` %in% c("READY", "LOADING", "NOT_READY"))) {
        stop(paste("Error! \"", this_object$`status`, "\" cannot be assigned to `status`. Must be \"READY\", \"LOADING\", \"NOT_READY\".", sep = ""))
      }
      self$`status` <- this_object$`status`
      self$`lastRefreshed` <- this_object$`lastRefreshed`
      self
    },

    #' @description
    #' Validate JSON input with respect to CacheStatusResponse and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of CacheStatusResponse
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
# CacheStatusResponse$unlock()
#
## Below is an example to define the print function
# CacheStatusResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# CacheStatusResponse$lock()

