#' Create a new CarcinogenicClassificationBatchByCichemIdRequest
#'
#' @description
#' Batch lookup request for carcinogenic classification by cichem_id
#'
#' @docType class
#' @title CarcinogenicClassificationBatchByCichemIdRequest
#' @description CarcinogenicClassificationBatchByCichemIdRequest Class
#' @format An \code{R6Class} generator object
#' @field cichemIds List of cichem_id values (required, non-empty) list(character)
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
CarcinogenicClassificationBatchByCichemIdRequest <- R6::R6Class(
  "CarcinogenicClassificationBatchByCichemIdRequest",
  public = list(
    `cichemIds` = NULL,

    #' @description
    #' Initialize a new CarcinogenicClassificationBatchByCichemIdRequest class.
    #'
    #' @param cichemIds List of cichem_id values (required, non-empty)
    #' @param ... Other optional arguments.
    initialize = function(`cichemIds`, ...) {
      if (!missing(`cichemIds`)) {
        stopifnot(is.vector(`cichemIds`), length(`cichemIds`) != 0)
        sapply(`cichemIds`, function(x) stopifnot(is.character(x)))
        self$`cichemIds` <- `cichemIds`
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
    #' @return CarcinogenicClassificationBatchByCichemIdRequest as a base R list.
    #' @examples
    #' # convert array of CarcinogenicClassificationBatchByCichemIdRequest (x) to a data frame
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
    #' Convert CarcinogenicClassificationBatchByCichemIdRequest to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      CarcinogenicClassificationBatchByCichemIdRequestObject <- list()
      if (!is.null(self$`cichemIds`)) {
        CarcinogenicClassificationBatchByCichemIdRequestObject[["cichemIds"]] <-
          as.list(self$`cichemIds`) # patched: an array even when it holds one value
      }
      return(CarcinogenicClassificationBatchByCichemIdRequestObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of CarcinogenicClassificationBatchByCichemIdRequest
    #'
    #' @param input_json the JSON input
    #' @return the instance of CarcinogenicClassificationBatchByCichemIdRequest
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`cichemIds`)) {
        self$`cichemIds` <- ApiClient$new()$deserializeObj(this_object$`cichemIds`, "array[character]", loadNamespace("chemicalinsights"))
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return CarcinogenicClassificationBatchByCichemIdRequest in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of CarcinogenicClassificationBatchByCichemIdRequest
    #'
    #' @param input_json the JSON input
    #' @return the instance of CarcinogenicClassificationBatchByCichemIdRequest
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`cichemIds` <- ApiClient$new()$deserializeObj(this_object$`cichemIds`, "array[character]", loadNamespace("chemicalinsights"))
      self
    },

    #' @description
    #' Validate JSON input with respect to CarcinogenicClassificationBatchByCichemIdRequest and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
      # check the required field `cichemIds`
      if (!is.null(input_json$`cichemIds`)) {
        stopifnot(is.vector(input_json$`cichemIds`), length(input_json$`cichemIds`) != 0)
        tmp <- sapply(input_json$`cichemIds`, function(x) stopifnot(is.character(x)))
      } else {
        stop(paste("The JSON input `", input, "` is invalid for CarcinogenicClassificationBatchByCichemIdRequest: the required field `cichemIds` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of CarcinogenicClassificationBatchByCichemIdRequest
    toString = function() {
      self$toJSONString()
    },

    #' @description
    #' Return true if the values in all fields are valid.
    #'
    #' @return true if the values in all fields are valid.
    isValid = function() {
      # check if the required `cichemIds` is null
      if (is.null(self$`cichemIds`)) {
        return(FALSE)
      }

      if (length(self$`cichemIds`) > 2000) {
        return(FALSE)
      }
      if (length(self$`cichemIds`) < 1) {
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
      # check if the required `cichemIds` is null
      if (is.null(self$`cichemIds`)) {
        invalid_fields["cichemIds"] <- "Non-nullable required field `cichemIds` cannot be null."
      }

      if (length(self$`cichemIds`) > 2000) {
        invalid_fields["cichemIds"] <- "Invalid length for `cichemIds`, number of items must be less than or equal to 2000."
      }
      if (length(self$`cichemIds`) < 1) {
        invalid_fields["cichemIds"] <- "Invalid length for ``, number of items must be greater than or equal to 1."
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
# CarcinogenicClassificationBatchByCichemIdRequest$unlock()
#
## Below is an example to define the print function
# CarcinogenicClassificationBatchByCichemIdRequest$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# CarcinogenicClassificationBatchByCichemIdRequest$lock()

