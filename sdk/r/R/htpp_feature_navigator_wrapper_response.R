#' Create a new HtppFeatureNavigatorWrapperResponse
#'
#' @description
#' HTPP feature navigator wrapper response with features and category data
#'
#' @docType class
#' @title HtppFeatureNavigatorWrapperResponse
#' @description HtppFeatureNavigatorWrapperResponse Class
#' @format An \code{R6Class} generator object
#' @field features List of HTPP feature records list(\link{HtppFeatureNavigatorResponse}) [optional]
#' @field categories List of category and treatment condition combinations list(\link{HtppCategoryNavigatorResponse}) [optional]
#' @field projection  character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
HtppFeatureNavigatorWrapperResponse <- R6::R6Class(
  "HtppFeatureNavigatorWrapperResponse",
  public = list(
    `features` = NULL,
    `categories` = NULL,
    `projection` = NULL,

    #' @description
    #' Initialize a new HtppFeatureNavigatorWrapperResponse class.
    #'
    #' @param projection projection
    #' @param features List of HTPP feature records
    #' @param categories List of category and treatment condition combinations
    #' @param ... Other optional arguments.
    initialize = function(`projection`, `features` = NULL, `categories` = NULL, ...) {
      if (!missing(`projection`)) {
        if (!(`projection` %in% c("cipher-htpp-feature"))) {
          stop(paste("Error! \"", `projection`, "\" cannot be assigned to `projection`. Must be \"cipher-htpp-feature\".", sep = ""))
        }
        if (!(is.character(`projection`) && length(`projection`) == 1)) {
          stop(paste("Error! Invalid data for `projection`. Must be a string:", `projection`))
        }
        self$`projection` <- `projection`
      }
      if (!is.null(`features`)) {
        stopifnot(is.vector(`features`), length(`features`) != 0)
        sapply(`features`, function(x) stopifnot(R6::is.R6(x)))
        self$`features` <- `features`
      }
      if (!is.null(`categories`)) {
        stopifnot(is.vector(`categories`), length(`categories`) != 0)
        sapply(`categories`, function(x) stopifnot(R6::is.R6(x)))
        self$`categories` <- `categories`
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
    #' @return HtppFeatureNavigatorWrapperResponse as a base R list.
    #' @examples
    #' # convert array of HtppFeatureNavigatorWrapperResponse (x) to a data frame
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
    #' Convert HtppFeatureNavigatorWrapperResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      HtppFeatureNavigatorWrapperResponseObject <- list()
      if (!is.null(self$`features`)) {
        HtppFeatureNavigatorWrapperResponseObject[["features"]] <-
          self$extractSimpleType(self$`features`)
      }
      if (!is.null(self$`categories`)) {
        HtppFeatureNavigatorWrapperResponseObject[["categories"]] <-
          self$extractSimpleType(self$`categories`)
      }
      if (!is.null(self$`projection`)) {
        HtppFeatureNavigatorWrapperResponseObject[["projection"]] <-
          self$`projection`
      }
      return(HtppFeatureNavigatorWrapperResponseObject)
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
    #' Deserialize JSON string into an instance of HtppFeatureNavigatorWrapperResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of HtppFeatureNavigatorWrapperResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`features`)) {
        self$`features` <- ApiClient$new()$deserializeObj(this_object$`features`, "array[HtppFeatureNavigatorResponse]", loadNamespace("chemicalinsights"))
      }
      if (!is.null(this_object$`categories`)) {
        self$`categories` <- ApiClient$new()$deserializeObj(this_object$`categories`, "array[HtppCategoryNavigatorResponse]", loadNamespace("chemicalinsights"))
      }
      if (!is.null(this_object$`projection`)) {
        if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("cipher-htpp-feature"))) {
          stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"cipher-htpp-feature\".", sep = ""))
        }
        self$`projection` <- this_object$`projection`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return HtppFeatureNavigatorWrapperResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of HtppFeatureNavigatorWrapperResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of HtppFeatureNavigatorWrapperResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`features` <- ApiClient$new()$deserializeObj(this_object$`features`, "array[HtppFeatureNavigatorResponse]", loadNamespace("chemicalinsights"))
      self$`categories` <- ApiClient$new()$deserializeObj(this_object$`categories`, "array[HtppCategoryNavigatorResponse]", loadNamespace("chemicalinsights"))
      if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("cipher-htpp-feature"))) {
        stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"cipher-htpp-feature\".", sep = ""))
      }
      self$`projection` <- this_object$`projection`
      self
    },

    #' @description
    #' Validate JSON input with respect to HtppFeatureNavigatorWrapperResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for HtppFeatureNavigatorWrapperResponse: the required field `projection` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of HtppFeatureNavigatorWrapperResponse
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
# HtppFeatureNavigatorWrapperResponse$unlock()
#
## Below is an example to define the print function
# HtppFeatureNavigatorWrapperResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# HtppFeatureNavigatorWrapperResponse$lock()

