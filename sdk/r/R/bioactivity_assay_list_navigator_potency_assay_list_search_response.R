#' Create a new BioactivityAssayListNavigatorPotencyAssayListSearchResponse
#'
#' @description
#' Search result wrapper for the cipher-potency-assay-list projection of bioactivity-by-assay-list.
#'
#' @docType class
#' @title BioactivityAssayListNavigatorPotencyAssayListSearchResponse
#' @description BioactivityAssayListNavigatorPotencyAssayListSearchResponse Class
#' @format An \code{R6Class} generator object
#' @field data Matching records list(\link{BioactivityAssayListNavigatorPotencyAssayListResponse}) [optional]
#' @field total Total number of matching records integer [optional]
#' @field suggestions Suggested alternative search terms, empty when not applicable list(character) [optional]
#' @field projection  character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
BioactivityAssayListNavigatorPotencyAssayListSearchResponse <- R6::R6Class(
  "BioactivityAssayListNavigatorPotencyAssayListSearchResponse",
  public = list(
    `data` = NULL,
    `total` = NULL,
    `suggestions` = NULL,
    `projection` = NULL,

    #' @description
    #' Initialize a new BioactivityAssayListNavigatorPotencyAssayListSearchResponse class.
    #'
    #' @param projection projection
    #' @param data Matching records
    #' @param total Total number of matching records
    #' @param suggestions Suggested alternative search terms, empty when not applicable
    #' @param ... Other optional arguments.
    initialize = function(`projection`, `data` = NULL, `total` = NULL, `suggestions` = NULL, ...) {
      if (!missing(`projection`)) {
        if (!(`projection` %in% c("cipher-potency-assay-list"))) {
          stop(paste("Error! \"", `projection`, "\" cannot be assigned to `projection`. Must be \"cipher-potency-assay-list\".", sep = ""))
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
    #' @return BioactivityAssayListNavigatorPotencyAssayListSearchResponse as a base R list.
    #' @examples
    #' # convert array of BioactivityAssayListNavigatorPotencyAssayListSearchResponse (x) to a data frame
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
    #' Convert BioactivityAssayListNavigatorPotencyAssayListSearchResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      BioactivityAssayListNavigatorPotencyAssayListSearchResponseObject <- list()
      if (!is.null(self$`data`)) {
        BioactivityAssayListNavigatorPotencyAssayListSearchResponseObject[["data"]] <-
          self$extractSimpleType(self$`data`)
      }
      if (!is.null(self$`total`)) {
        BioactivityAssayListNavigatorPotencyAssayListSearchResponseObject[["total"]] <-
          self$`total`
      }
      if (!is.null(self$`suggestions`)) {
        BioactivityAssayListNavigatorPotencyAssayListSearchResponseObject[["suggestions"]] <-
          as.list(self$`suggestions`) # patched: an array even when it holds one value
      }
      if (!is.null(self$`projection`)) {
        BioactivityAssayListNavigatorPotencyAssayListSearchResponseObject[["projection"]] <-
          self$`projection`
      }
      return(BioactivityAssayListNavigatorPotencyAssayListSearchResponseObject)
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
    #' Deserialize JSON string into an instance of BioactivityAssayListNavigatorPotencyAssayListSearchResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of BioactivityAssayListNavigatorPotencyAssayListSearchResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`data`)) {
        self$`data` <- ApiClient$new()$deserializeObj(this_object$`data`, "array[BioactivityAssayListNavigatorPotencyAssayListResponse]", loadNamespace("chemicalinsights"))
      }
      if (!is.null(this_object$`total`)) {
        self$`total` <- this_object$`total`
      }
      if (!is.null(this_object$`suggestions`)) {
        self$`suggestions` <- ApiClient$new()$deserializeObj(this_object$`suggestions`, "array[character]", loadNamespace("chemicalinsights"))
      }
      if (!is.null(this_object$`projection`)) {
        if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("cipher-potency-assay-list"))) {
          stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"cipher-potency-assay-list\".", sep = ""))
        }
        self$`projection` <- this_object$`projection`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return BioactivityAssayListNavigatorPotencyAssayListSearchResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of BioactivityAssayListNavigatorPotencyAssayListSearchResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of BioactivityAssayListNavigatorPotencyAssayListSearchResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`data` <- ApiClient$new()$deserializeObj(this_object$`data`, "array[BioactivityAssayListNavigatorPotencyAssayListResponse]", loadNamespace("chemicalinsights"))
      self$`total` <- this_object$`total`
      self$`suggestions` <- ApiClient$new()$deserializeObj(this_object$`suggestions`, "array[character]", loadNamespace("chemicalinsights"))
      if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("cipher-potency-assay-list"))) {
        stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"cipher-potency-assay-list\".", sep = ""))
      }
      self$`projection` <- this_object$`projection`
      self
    },

    #' @description
    #' Validate JSON input with respect to BioactivityAssayListNavigatorPotencyAssayListSearchResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for BioactivityAssayListNavigatorPotencyAssayListSearchResponse: the required field `projection` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of BioactivityAssayListNavigatorPotencyAssayListSearchResponse
    toString = function() {
      self$toJSONString()
    },

    #' @description
    #' Return true if the values in all fields are valid.
    #'
    #' @return true if the values in all fields are valid.
    isValid = function() {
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
# BioactivityAssayListNavigatorPotencyAssayListSearchResponse$unlock()
#
## Below is an example to define the print function
# BioactivityAssayListNavigatorPotencyAssayListSearchResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# BioactivityAssayListNavigatorPotencyAssayListSearchResponse$lock()

