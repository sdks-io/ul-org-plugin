#' Create a new HttrSignatureNavigatorWrapperResponse
#'
#' @description
#' HTTR signature navigator wrapper response with signatures and celltype data
#'
#' @docType class
#' @title HttrSignatureNavigatorWrapperResponse
#' @description HttrSignatureNavigatorWrapperResponse Class
#' @format An \code{R6Class} generator object
#' @field signatures List of signature records list(\link{HttrSignatureNavigatorResponse}) [optional]
#' @field celltype List of cell type and treatment condition combinations list(\link{HttrSignatureCelltypeResponse}) [optional]
#' @field projection  character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
HttrSignatureNavigatorWrapperResponse <- R6::R6Class(
  "HttrSignatureNavigatorWrapperResponse",
  public = list(
    `signatures` = NULL,
    `celltype` = NULL,
    `projection` = NULL,

    #' @description
    #' Initialize a new HttrSignatureNavigatorWrapperResponse class.
    #'
    #' @param projection projection
    #' @param signatures List of signature records
    #' @param celltype List of cell type and treatment condition combinations
    #' @param ... Other optional arguments.
    initialize = function(`projection`, `signatures` = NULL, `celltype` = NULL, ...) {
      if (!missing(`projection`)) {
        if (!(`projection` %in% c("cipher-httr-signature"))) {
          stop(paste("Error! \"", `projection`, "\" cannot be assigned to `projection`. Must be \"cipher-httr-signature\".", sep = ""))
        }
        if (!(is.character(`projection`) && length(`projection`) == 1)) {
          stop(paste("Error! Invalid data for `projection`. Must be a string:", `projection`))
        }
        self$`projection` <- `projection`
      }
      if (!is.null(`signatures`)) {
        stopifnot(is.vector(`signatures`), length(`signatures`) != 0)
        sapply(`signatures`, function(x) stopifnot(R6::is.R6(x)))
        self$`signatures` <- `signatures`
      }
      if (!is.null(`celltype`)) {
        stopifnot(is.vector(`celltype`), length(`celltype`) != 0)
        sapply(`celltype`, function(x) stopifnot(R6::is.R6(x)))
        self$`celltype` <- `celltype`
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
    #' @return HttrSignatureNavigatorWrapperResponse as a base R list.
    #' @examples
    #' # convert array of HttrSignatureNavigatorWrapperResponse (x) to a data frame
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
    #' Convert HttrSignatureNavigatorWrapperResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      HttrSignatureNavigatorWrapperResponseObject <- list()
      if (!is.null(self$`signatures`)) {
        HttrSignatureNavigatorWrapperResponseObject[["signatures"]] <-
          self$extractSimpleType(self$`signatures`)
      }
      if (!is.null(self$`celltype`)) {
        HttrSignatureNavigatorWrapperResponseObject[["celltype"]] <-
          self$extractSimpleType(self$`celltype`)
      }
      if (!is.null(self$`projection`)) {
        HttrSignatureNavigatorWrapperResponseObject[["projection"]] <-
          self$`projection`
      }
      return(HttrSignatureNavigatorWrapperResponseObject)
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
    #' Deserialize JSON string into an instance of HttrSignatureNavigatorWrapperResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of HttrSignatureNavigatorWrapperResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`signatures`)) {
        self$`signatures` <- ApiClient$new()$deserializeObj(this_object$`signatures`, "array[HttrSignatureNavigatorResponse]", loadNamespace("chemicalinsights"))
      }
      if (!is.null(this_object$`celltype`)) {
        self$`celltype` <- ApiClient$new()$deserializeObj(this_object$`celltype`, "array[HttrSignatureCelltypeResponse]", loadNamespace("chemicalinsights"))
      }
      if (!is.null(this_object$`projection`)) {
        if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("cipher-httr-signature"))) {
          stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"cipher-httr-signature\".", sep = ""))
        }
        self$`projection` <- this_object$`projection`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return HttrSignatureNavigatorWrapperResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of HttrSignatureNavigatorWrapperResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of HttrSignatureNavigatorWrapperResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`signatures` <- ApiClient$new()$deserializeObj(this_object$`signatures`, "array[HttrSignatureNavigatorResponse]", loadNamespace("chemicalinsights"))
      self$`celltype` <- ApiClient$new()$deserializeObj(this_object$`celltype`, "array[HttrSignatureCelltypeResponse]", loadNamespace("chemicalinsights"))
      if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("cipher-httr-signature"))) {
        stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"cipher-httr-signature\".", sep = ""))
      }
      self$`projection` <- this_object$`projection`
      self
    },

    #' @description
    #' Validate JSON input with respect to HttrSignatureNavigatorWrapperResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for HttrSignatureNavigatorWrapperResponse: the required field `projection` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of HttrSignatureNavigatorWrapperResponse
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
# HttrSignatureNavigatorWrapperResponse$unlock()
#
## Below is an example to define the print function
# HttrSignatureNavigatorWrapperResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# HttrSignatureNavigatorWrapperResponse$lock()

