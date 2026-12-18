#' Create a new BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse
#'
#' @description
#' Search response wrapper for the cipher-lst-cov-histo projection of bioactivity summary by assay list
#'
#' @docType class
#' @title BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse
#' @description BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse Class
#' @format An \code{R6Class} generator object
#' @field data  list(\link{BioactivitySummaryAssayListNavigatorLstCovHistoResponse}) [optional]
#' @field total  integer [optional]
#' @field suggestions  list(character) [optional]
#' @field projection  character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse <- R6::R6Class(
  "BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse",
  public = list(
    `data` = NULL,
    `total` = NULL,
    `suggestions` = NULL,
    `projection` = NULL,

    #' @description
    #' Initialize a new BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse class.
    #'
    #' @param projection projection
    #' @param data data
    #' @param total total
    #' @param suggestions suggestions
    #' @param ... Other optional arguments.
    initialize = function(`projection`, `data` = NULL, `total` = NULL, `suggestions` = NULL, ...) {
      if (!missing(`projection`)) {
        if (!(`projection` %in% c("cipher-lst-cov-histo"))) {
          stop(paste("Error! \"", `projection`, "\" cannot be assigned to `projection`. Must be \"cipher-lst-cov-histo\".", sep = ""))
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
    #' @return BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse as a base R list.
    #' @examples
    #' # convert array of BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse (x) to a data frame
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
    #' Convert BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponseObject <- list()
      if (!is.null(self$`data`)) {
        BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponseObject[["data"]] <-
          self$extractSimpleType(self$`data`)
      }
      if (!is.null(self$`total`)) {
        BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponseObject[["total"]] <-
          self$`total`
      }
      if (!is.null(self$`suggestions`)) {
        BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponseObject[["suggestions"]] <-
          as.list(self$`suggestions`) # patched: an array even when it holds one value
      }
      if (!is.null(self$`projection`)) {
        BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponseObject[["projection"]] <-
          self$`projection`
      }
      return(BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponseObject)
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
    #' Deserialize JSON string into an instance of BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`data`)) {
        self$`data` <- ApiClient$new()$deserializeObj(this_object$`data`, "array[BioactivitySummaryAssayListNavigatorLstCovHistoResponse]", loadNamespace("chemicalinsights"))
      }
      if (!is.null(this_object$`total`)) {
        self$`total` <- this_object$`total`
      }
      if (!is.null(this_object$`suggestions`)) {
        self$`suggestions` <- ApiClient$new()$deserializeObj(this_object$`suggestions`, "array[character]", loadNamespace("chemicalinsights"))
      }
      if (!is.null(this_object$`projection`)) {
        if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("cipher-lst-cov-histo"))) {
          stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"cipher-lst-cov-histo\".", sep = ""))
        }
        self$`projection` <- this_object$`projection`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`data` <- ApiClient$new()$deserializeObj(this_object$`data`, "array[BioactivitySummaryAssayListNavigatorLstCovHistoResponse]", loadNamespace("chemicalinsights"))
      self$`total` <- this_object$`total`
      self$`suggestions` <- ApiClient$new()$deserializeObj(this_object$`suggestions`, "array[character]", loadNamespace("chemicalinsights"))
      if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("cipher-lst-cov-histo"))) {
        stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"cipher-lst-cov-histo\".", sep = ""))
      }
      self$`projection` <- this_object$`projection`
      self
    },

    #' @description
    #' Validate JSON input with respect to BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse: the required field `projection` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse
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
# BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse$unlock()
#
## Below is an example to define the print function
# BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse$lock()

