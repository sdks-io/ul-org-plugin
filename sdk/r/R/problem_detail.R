#' Create a new ProblemDetail
#'
#' @description
#' RFC 9457 problem details returned for every error response, with media type application/problem+json. Additional members may be added in the future.
#'
#' @docType class
#' @title ProblemDetail
#' @description ProblemDetail Class
#' @format An \code{R6Class} generator object
#' @field type URI reference identifying the problem type. character [optional]
#' @field title Short, human-readable summary of the problem type. character [optional]
#' @field status HTTP status code of the response. integer [optional]
#' @field detail Human-readable explanation specific to this occurrence of the problem. character [optional]
#' @field instance URI reference identifying the request that caused the problem. character [optional]
#' @field errorCode Stable machine-readable error code. character [optional]
#' @field invalidValue Rejected input value; present on projection errors. character [optional]
#' @field allowedValues Accepted values for the rejected input; present on projection errors. list(character) [optional]
#' @field _field_list a list of fields list(character)
#' @field additional_properties additional properties list(character) [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
ProblemDetail <- R6::R6Class(
  "ProblemDetail",
  inherit = AnyType,
  public = list(
    `type` = NULL,
    `title` = NULL,
    `status` = NULL,
    `detail` = NULL,
    `instance` = NULL,
    `errorCode` = NULL,
    `invalidValue` = NULL,
    `allowedValues` = NULL,
    `_field_list` = c("type", "title", "status", "detail", "instance", "errorCode", "invalidValue", "allowedValues"),
    `additional_properties` = list(),

    #' @description
    #' Initialize a new ProblemDetail class.
    #'
    #' @param type URI reference identifying the problem type.
    #' @param title Short, human-readable summary of the problem type.
    #' @param status HTTP status code of the response.
    #' @param detail Human-readable explanation specific to this occurrence of the problem.
    #' @param instance URI reference identifying the request that caused the problem.
    #' @param errorCode Stable machine-readable error code.
    #' @param invalidValue Rejected input value; present on projection errors.
    #' @param allowedValues Accepted values for the rejected input; present on projection errors.
    #' @param additional_properties additional properties (optional)
    #' @param ... Other optional arguments.
    initialize = function(`type` = NULL, `title` = NULL, `status` = NULL, `detail` = NULL, `instance` = NULL, `errorCode` = NULL, `invalidValue` = NULL, `allowedValues` = NULL, additional_properties = NULL, ...) {
      if (!is.null(`type`)) {
        if (!(is.character(`type`) && length(`type`) == 1)) {
          stop(paste("Error! Invalid data for `type`. Must be a string:", `type`))
        }
        # to validate URL. ref: https://stackoverflow.com/questions/73952024/url-validation-in-r
        if (!stringr::str_detect(`type`, "(https?|ftp)://[^ /$.?#].[^\\s]*")) {
          stop(paste("Error! Invalid data for `type`. Must be a URL:", `type`))
        }
        self$`type` <- `type`
      }
      if (!is.null(`title`)) {
        if (!(is.character(`title`) && length(`title`) == 1)) {
          stop(paste("Error! Invalid data for `title`. Must be a string:", `title`))
        }
        self$`title` <- `title`
      }
      if (!is.null(`status`)) {
        if (!(is.numeric(`status`) && length(`status`) == 1)) {
          stop(paste("Error! Invalid data for `status`. Must be an integer:", `status`))
        }
        self$`status` <- `status`
      }
      if (!is.null(`detail`)) {
        if (!(is.character(`detail`) && length(`detail`) == 1)) {
          stop(paste("Error! Invalid data for `detail`. Must be a string:", `detail`))
        }
        self$`detail` <- `detail`
      }
      if (!is.null(`instance`)) {
        if (!(is.character(`instance`) && length(`instance`) == 1)) {
          stop(paste("Error! Invalid data for `instance`. Must be a string:", `instance`))
        }
        # to validate URL. ref: https://stackoverflow.com/questions/73952024/url-validation-in-r
        if (!stringr::str_detect(`instance`, "(https?|ftp)://[^ /$.?#].[^\\s]*")) {
          stop(paste("Error! Invalid data for `instance`. Must be a URL:", `instance`))
        }
        self$`instance` <- `instance`
      }
      if (!is.null(`errorCode`)) {
        if (!(`errorCode` %in% c("CONFLICT", "INTERNAL_ERROR", "INVALID_PROJECTION", "NOT_FOUND", "PAYLOAD_TOO_LARGE", "SMILES_UNAVAILABLE", "SUBSTRUCTURE_NOT_FOUND", "UNSUPPORTED_MEDIA_TYPE", "VALIDATION_ERROR"))) {
          stop(paste("Error! \"", `errorCode`, "\" cannot be assigned to `errorCode`. Must be \"CONFLICT\", \"INTERNAL_ERROR\", \"INVALID_PROJECTION\", \"NOT_FOUND\", \"PAYLOAD_TOO_LARGE\", \"SMILES_UNAVAILABLE\", \"SUBSTRUCTURE_NOT_FOUND\", \"UNSUPPORTED_MEDIA_TYPE\", \"VALIDATION_ERROR\".", sep = ""))
        }
        if (!(is.character(`errorCode`) && length(`errorCode`) == 1)) {
          stop(paste("Error! Invalid data for `errorCode`. Must be a string:", `errorCode`))
        }
        self$`errorCode` <- `errorCode`
      }
      if (!is.null(`invalidValue`)) {
        if (!(is.character(`invalidValue`) && length(`invalidValue`) == 1)) {
          stop(paste("Error! Invalid data for `invalidValue`. Must be a string:", `invalidValue`))
        }
        self$`invalidValue` <- `invalidValue`
      }
      if (!is.null(`allowedValues`)) {
        stopifnot(is.vector(`allowedValues`), length(`allowedValues`) != 0)
        sapply(`allowedValues`, function(x) stopifnot(is.character(x)))
        self$`allowedValues` <- `allowedValues`
      }
      if (!is.null(additional_properties)) {
        for (key in names(additional_properties)) {
          self$additional_properties[[key]] <- additional_properties[[key]]
        }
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
    #' @return ProblemDetail as a base R list.
    #' @examples
    #' # convert array of ProblemDetail (x) to a data frame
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
    #' Convert ProblemDetail to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      ProblemDetailObject <- list()
      if (!is.null(self$`type`)) {
        ProblemDetailObject[["type"]] <-
          self$`type`
      }
      if (!is.null(self$`title`)) {
        ProblemDetailObject[["title"]] <-
          self$`title`
      }
      if (!is.null(self$`status`)) {
        ProblemDetailObject[["status"]] <-
          self$`status`
      }
      if (!is.null(self$`detail`)) {
        ProblemDetailObject[["detail"]] <-
          self$`detail`
      }
      if (!is.null(self$`instance`)) {
        ProblemDetailObject[["instance"]] <-
          self$`instance`
      }
      if (!is.null(self$`errorCode`)) {
        ProblemDetailObject[["errorCode"]] <-
          self$`errorCode`
      }
      if (!is.null(self$`invalidValue`)) {
        ProblemDetailObject[["invalidValue"]] <-
          self$`invalidValue`
      }
      if (!is.null(self$`allowedValues`)) {
        ProblemDetailObject[["allowedValues"]] <-
          as.list(self$`allowedValues`) # patched: an array even when it holds one value
      }
      for (key in names(self$additional_properties)) {
        ProblemDetailObject[[key]] <- self$additional_properties[[key]]
      }

      return(ProblemDetailObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of ProblemDetail
    #'
    #' @param input_json the JSON input
    #' @return the instance of ProblemDetail
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`type`)) {
        # to validate URL. ref: https://stackoverflow.com/questions/73952024/url-validation-in-r
        if (!stringr::str_detect(this_object$`type`, "(https?|ftp)://[^ /$.?#].[^\\s]*")) {
          stop(paste("Error! Invalid data for `type`. Must be a URL:", this_object$`type`))
        }
        self$`type` <- this_object$`type`
      }
      if (!is.null(this_object$`title`)) {
        self$`title` <- this_object$`title`
      }
      if (!is.null(this_object$`status`)) {
        self$`status` <- this_object$`status`
      }
      if (!is.null(this_object$`detail`)) {
        self$`detail` <- this_object$`detail`
      }
      if (!is.null(this_object$`instance`)) {
        # to validate URL. ref: https://stackoverflow.com/questions/73952024/url-validation-in-r
        if (!stringr::str_detect(this_object$`instance`, "(https?|ftp)://[^ /$.?#].[^\\s]*")) {
          stop(paste("Error! Invalid data for `instance`. Must be a URL:", this_object$`instance`))
        }
        self$`instance` <- this_object$`instance`
      }
      if (!is.null(this_object$`errorCode`)) {
        if (!is.null(this_object$`errorCode`) && !(this_object$`errorCode` %in% c("CONFLICT", "INTERNAL_ERROR", "INVALID_PROJECTION", "NOT_FOUND", "PAYLOAD_TOO_LARGE", "SMILES_UNAVAILABLE", "SUBSTRUCTURE_NOT_FOUND", "UNSUPPORTED_MEDIA_TYPE", "VALIDATION_ERROR"))) {
          stop(paste("Error! \"", this_object$`errorCode`, "\" cannot be assigned to `errorCode`. Must be \"CONFLICT\", \"INTERNAL_ERROR\", \"INVALID_PROJECTION\", \"NOT_FOUND\", \"PAYLOAD_TOO_LARGE\", \"SMILES_UNAVAILABLE\", \"SUBSTRUCTURE_NOT_FOUND\", \"UNSUPPORTED_MEDIA_TYPE\", \"VALIDATION_ERROR\".", sep = ""))
        }
        self$`errorCode` <- this_object$`errorCode`
      }
      if (!is.null(this_object$`invalidValue`)) {
        self$`invalidValue` <- this_object$`invalidValue`
      }
      if (!is.null(this_object$`allowedValues`)) {
        self$`allowedValues` <- ApiClient$new()$deserializeObj(this_object$`allowedValues`, "array[character]", loadNamespace("chemicalinsights"))
      }
      # process additional properties/fields in the payload
      for (key in names(this_object)) {
        if (!(key %in% self$`_field_list`)) { # json key not in list of fields
          self$additional_properties[[key]] <- this_object[[key]]
        }
      }

      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return ProblemDetail in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      for (key in names(self$additional_properties)) {
        simple[[key]] <- self$additional_properties[[key]]
      }
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of ProblemDetail
    #'
    #' @param input_json the JSON input
    #' @return the instance of ProblemDetail
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      # to validate URL. ref: https://stackoverflow.com/questions/73952024/url-validation-in-r
      if (!stringr::str_detect(this_object$`type`, "(https?|ftp)://[^ /$.?#].[^\\s]*")) {
        stop(paste("Error! Invalid data for `type`. Must be a URL:", this_object$`type`))
      }
      self$`type` <- this_object$`type`
      self$`title` <- this_object$`title`
      self$`status` <- this_object$`status`
      self$`detail` <- this_object$`detail`
      # to validate URL. ref: https://stackoverflow.com/questions/73952024/url-validation-in-r
      if (!stringr::str_detect(this_object$`instance`, "(https?|ftp)://[^ /$.?#].[^\\s]*")) {
        stop(paste("Error! Invalid data for `instance`. Must be a URL:", this_object$`instance`))
      }
      self$`instance` <- this_object$`instance`
      if (!is.null(this_object$`errorCode`) && !(this_object$`errorCode` %in% c("CONFLICT", "INTERNAL_ERROR", "INVALID_PROJECTION", "NOT_FOUND", "PAYLOAD_TOO_LARGE", "SMILES_UNAVAILABLE", "SUBSTRUCTURE_NOT_FOUND", "UNSUPPORTED_MEDIA_TYPE", "VALIDATION_ERROR"))) {
        stop(paste("Error! \"", this_object$`errorCode`, "\" cannot be assigned to `errorCode`. Must be \"CONFLICT\", \"INTERNAL_ERROR\", \"INVALID_PROJECTION\", \"NOT_FOUND\", \"PAYLOAD_TOO_LARGE\", \"SMILES_UNAVAILABLE\", \"SUBSTRUCTURE_NOT_FOUND\", \"UNSUPPORTED_MEDIA_TYPE\", \"VALIDATION_ERROR\".", sep = ""))
      }
      self$`errorCode` <- this_object$`errorCode`
      self$`invalidValue` <- this_object$`invalidValue`
      self$`allowedValues` <- ApiClient$new()$deserializeObj(this_object$`allowedValues`, "array[character]", loadNamespace("chemicalinsights"))
      # process additional properties/fields in the payload
      for (key in names(this_object)) {
        if (!(key %in% self$`_field_list`)) { # json key not in list of fields
          self$additional_properties[[key]] <- this_object[[key]]
        }
      }

      self
    },

    #' @description
    #' Validate JSON input with respect to ProblemDetail and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of ProblemDetail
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
# ProblemDetail$unlock()
#
## Below is an example to define the print function
# ProblemDetail$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# ProblemDetail$lock()

