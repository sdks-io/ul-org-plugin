#' Create a new IntakePredictionListResponse
#'
#' @description
#' Keyset page of exposure predictions
#'
#' @docType class
#' @title IntakePredictionListResponse
#' @description IntakePredictionListResponse Class
#' @format An \code{R6Class} generator object
#' @field data  list(\link{IntakePredictionDetailResponse}) [optional]
#' @field total Number of records in this page integer [optional]
#' @field suggestions  list(character) [optional]
#' @field limit Effective page limit integer [optional]
#' @field nextCursor Next cursor, or null on the last page character [optional]
#' @field projection  character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
IntakePredictionListResponse <- R6::R6Class(
  "IntakePredictionListResponse",
  public = list(
    `data` = NULL,
    `total` = NULL,
    `suggestions` = NULL,
    `limit` = NULL,
    `nextCursor` = NULL,
    `projection` = NULL,

    #' @description
    #' Initialize a new IntakePredictionListResponse class.
    #'
    #' @param projection projection
    #' @param data data
    #' @param total Number of records in this page
    #' @param suggestions suggestions
    #' @param limit Effective page limit
    #' @param nextCursor Next cursor, or null on the last page
    #' @param ... Other optional arguments.
    initialize = function(`projection`, `data` = NULL, `total` = NULL, `suggestions` = NULL, `limit` = NULL, `nextCursor` = NULL, ...) {
      if (!missing(`projection`)) {
        if (!(`projection` %in% c("full"))) {
          stop(paste("Error! \"", `projection`, "\" cannot be assigned to `projection`. Must be \"full\".", sep = ""))
        }
        if (!(is.character(`projection`) && length(`projection`) == 1)) {
          stop(paste("Error! Invalid data for `projection`. Must be a string:", `projection`))
        }
        self$`projection` <- `projection`
      }
      if (!is.null(`data`)) {
        stopifnot(is.vector(`data`), length(`data`) != 0)
        sapply(`data`, function(x) stopifnot(R6::is.R6(x)))
        self$`data` <- `data`
      }
      if (!is.null(`total`)) {
        if (!(is.numeric(`total`) && length(`total`) == 1)) {
          stop(paste("Error! Invalid data for `total`. Must be an integer:", `total`))
        }
        self$`total` <- `total`
      }
      if (!is.null(`suggestions`)) {
        stopifnot(is.vector(`suggestions`), length(`suggestions`) != 0)
        sapply(`suggestions`, function(x) stopifnot(is.character(x)))
        self$`suggestions` <- `suggestions`
      }
      if (!is.null(`limit`)) {
        if (!(is.numeric(`limit`) && length(`limit`) == 1)) {
          stop(paste("Error! Invalid data for `limit`. Must be an integer:", `limit`))
        }
        self$`limit` <- `limit`
      }
      if (!is.null(`nextCursor`)) {
        if (!(is.character(`nextCursor`) && length(`nextCursor`) == 1)) {
          stop(paste("Error! Invalid data for `nextCursor`. Must be a string:", `nextCursor`))
        }
        self$`nextCursor` <- `nextCursor`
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
    #' @return IntakePredictionListResponse as a base R list.
    #' @examples
    #' # convert array of IntakePredictionListResponse (x) to a data frame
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
    #' Convert IntakePredictionListResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      IntakePredictionListResponseObject <- list()
      if (!is.null(self$`data`)) {
        IntakePredictionListResponseObject[["data"]] <-
          self$extractSimpleType(self$`data`)
      }
      if (!is.null(self$`total`)) {
        IntakePredictionListResponseObject[["total"]] <-
          self$`total`
      }
      if (!is.null(self$`suggestions`)) {
        IntakePredictionListResponseObject[["suggestions"]] <-
          as.list(self$`suggestions`) # patched: an array even when it holds one value
      }
      if (!is.null(self$`limit`)) {
        IntakePredictionListResponseObject[["limit"]] <-
          self$`limit`
      }
      if (!is.null(self$`nextCursor`)) {
        IntakePredictionListResponseObject[["nextCursor"]] <-
          self$`nextCursor`
      }
      if (!is.null(self$`projection`)) {
        IntakePredictionListResponseObject[["projection"]] <-
          self$`projection`
      }
      return(IntakePredictionListResponseObject)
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
    #' Deserialize JSON string into an instance of IntakePredictionListResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of IntakePredictionListResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`data`)) {
        self$`data` <- ApiClient$new()$deserializeObj(this_object$`data`, "array[IntakePredictionDetailResponse]", loadNamespace("chemicalinsights"))
      }
      if (!is.null(this_object$`total`)) {
        self$`total` <- this_object$`total`
      }
      if (!is.null(this_object$`suggestions`)) {
        self$`suggestions` <- ApiClient$new()$deserializeObj(this_object$`suggestions`, "array[character]", loadNamespace("chemicalinsights"))
      }
      if (!is.null(this_object$`limit`)) {
        self$`limit` <- this_object$`limit`
      }
      if (!is.null(this_object$`nextCursor`)) {
        self$`nextCursor` <- this_object$`nextCursor`
      }
      if (!is.null(this_object$`projection`)) {
        if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("full"))) {
          stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"full\".", sep = ""))
        }
        self$`projection` <- this_object$`projection`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return IntakePredictionListResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of IntakePredictionListResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of IntakePredictionListResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`data` <- ApiClient$new()$deserializeObj(this_object$`data`, "array[IntakePredictionDetailResponse]", loadNamespace("chemicalinsights"))
      self$`total` <- this_object$`total`
      self$`suggestions` <- ApiClient$new()$deserializeObj(this_object$`suggestions`, "array[character]", loadNamespace("chemicalinsights"))
      self$`limit` <- this_object$`limit`
      self$`nextCursor` <- this_object$`nextCursor`
      if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("full"))) {
        stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"full\".", sep = ""))
      }
      self$`projection` <- this_object$`projection`
      self
    },

    #' @description
    #' Validate JSON input with respect to IntakePredictionListResponse and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
      # check the required field `projection`
      if (!is.null(input_json$`projection`)) {
        if (!(is.character(input_json$`projection`) && length(input_json$`projection`) == 1)) {
          stop(paste("Error! Invalid data for `projection`. Must be a string:", input_json$`projection`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for IntakePredictionListResponse: the required field `projection` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of IntakePredictionListResponse
    toString = function() {
      self$toJSONString()
    },

    #' @description
    #' Return true if the values in all fields are valid.
    #'
    #' @return true if the values in all fields are valid.
    isValid = function() {
      if (self$`limit` > 10000) {
        return(FALSE)
      }
      if (self$`limit` < 1) {
        return(FALSE)
      }

      # check if the required `projection` is null
      if (is.null(self$`projection`)) {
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
      if (self$`limit` > 10000) {
        invalid_fields["limit"] <- "Invalid value for `limit`, must be smaller than or equal to 10000."
      }
      if (self$`limit` < 1) {
        invalid_fields["limit"] <- "Invalid value for `limit`, must be bigger than or equal to 1."
      }

      # check if the required `projection` is null
      if (is.null(self$`projection`)) {
        invalid_fields["projection"] <- "Non-nullable required field `projection` cannot be null."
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
# IntakePredictionListResponse$unlock()
#
## Below is an example to define the print function
# IntakePredictionListResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# IntakePredictionListResponse$lock()

