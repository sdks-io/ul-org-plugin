#' Create a new FunctionCategoryDefinitionDetailResponse
#'
#' @description
#' FunctionCategoryDefinitionDetailResponse Class
#'
#' @docType class
#' @title FunctionCategoryDefinitionDetailResponse
#' @description FunctionCategoryDefinitionDetailResponse Class
#' @format An \code{R6Class} generator object
#' @field id Table primary key integer
#' @field functionCategory Chemical function category, either OECD harmonized category or custom harmonized category character [optional]
#' @field functionCategoryDefinition Function category definition character [optional]
#' @field exportDate Date exported from database character
#' @field dataVersion Database version character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
FunctionCategoryDefinitionDetailResponse <- R6::R6Class(
  "FunctionCategoryDefinitionDetailResponse",
  public = list(
    `id` = NULL,
    `functionCategory` = NULL,
    `functionCategoryDefinition` = NULL,
    `exportDate` = NULL,
    `dataVersion` = NULL,

    #' @description
    #' Initialize a new FunctionCategoryDefinitionDetailResponse class.
    #'
    #' @param id Table primary key
    #' @param exportDate Date exported from database
    #' @param dataVersion Database version
    #' @param functionCategory Chemical function category, either OECD harmonized category or custom harmonized category
    #' @param functionCategoryDefinition Function category definition
    #' @param ... Other optional arguments.
    initialize = function(`id`, `exportDate`, `dataVersion`, `functionCategory` = NULL, `functionCategoryDefinition` = NULL, ...) {
      if (!missing(`id`)) {
        if (!(is.numeric(`id`) && length(`id`) == 1)) {
          stop(paste("Error! Invalid data for `id`. Must be an integer:", `id`))
        }
        self$`id` <- `id`
      }
      if (!missing(`exportDate`)) {
        if (!(is.character(`exportDate`) && length(`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", `exportDate`))
        }
        self$`exportDate` <- `exportDate`
      }
      if (!missing(`dataVersion`)) {
        if (!(is.character(`dataVersion`) && length(`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", `dataVersion`))
        }
        self$`dataVersion` <- `dataVersion`
      }
      if (!is.null(`functionCategory`)) {
        if (!(is.character(`functionCategory`) && length(`functionCategory`) == 1)) {
          stop(paste("Error! Invalid data for `functionCategory`. Must be a string:", `functionCategory`))
        }
        self$`functionCategory` <- `functionCategory`
      }
      if (!is.null(`functionCategoryDefinition`)) {
        if (!(is.character(`functionCategoryDefinition`) && length(`functionCategoryDefinition`) == 1)) {
          stop(paste("Error! Invalid data for `functionCategoryDefinition`. Must be a string:", `functionCategoryDefinition`))
        }
        self$`functionCategoryDefinition` <- `functionCategoryDefinition`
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
    #' @return FunctionCategoryDefinitionDetailResponse as a base R list.
    #' @examples
    #' # convert array of FunctionCategoryDefinitionDetailResponse (x) to a data frame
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
    #' Convert FunctionCategoryDefinitionDetailResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      FunctionCategoryDefinitionDetailResponseObject <- list()
      if (!is.null(self$`id`)) {
        FunctionCategoryDefinitionDetailResponseObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`functionCategory`)) {
        FunctionCategoryDefinitionDetailResponseObject[["functionCategory"]] <-
          self$`functionCategory`
      }
      if (!is.null(self$`functionCategoryDefinition`)) {
        FunctionCategoryDefinitionDetailResponseObject[["functionCategoryDefinition"]] <-
          self$`functionCategoryDefinition`
      }
      if (!is.null(self$`exportDate`)) {
        FunctionCategoryDefinitionDetailResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        FunctionCategoryDefinitionDetailResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      return(FunctionCategoryDefinitionDetailResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of FunctionCategoryDefinitionDetailResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of FunctionCategoryDefinitionDetailResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`functionCategory`)) {
        self$`functionCategory` <- this_object$`functionCategory`
      }
      if (!is.null(this_object$`functionCategoryDefinition`)) {
        self$`functionCategoryDefinition` <- this_object$`functionCategoryDefinition`
      }
      if (!is.null(this_object$`exportDate`)) {
        self$`exportDate` <- this_object$`exportDate`
      }
      if (!is.null(this_object$`dataVersion`)) {
        self$`dataVersion` <- this_object$`dataVersion`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return FunctionCategoryDefinitionDetailResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of FunctionCategoryDefinitionDetailResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of FunctionCategoryDefinitionDetailResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`functionCategory` <- this_object$`functionCategory`
      self$`functionCategoryDefinition` <- this_object$`functionCategoryDefinition`
      self$`exportDate` <- this_object$`exportDate`
      self$`dataVersion` <- this_object$`dataVersion`
      self
    },

    #' @description
    #' Validate JSON input with respect to FunctionCategoryDefinitionDetailResponse and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
      # check the required field `id`
      if (!is.null(input_json$`id`)) {
        if (!(is.numeric(input_json$`id`) && length(input_json$`id`) == 1)) {
          stop(paste("Error! Invalid data for `id`. Must be an integer:", input_json$`id`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FunctionCategoryDefinitionDetailResponse: the required field `id` is missing."))
      }
      # check the required field `exportDate`
      if (!is.null(input_json$`exportDate`)) {
        if (!(is.character(input_json$`exportDate`) && length(input_json$`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", input_json$`exportDate`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FunctionCategoryDefinitionDetailResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FunctionCategoryDefinitionDetailResponse: the required field `dataVersion` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of FunctionCategoryDefinitionDetailResponse
    toString = function() {
      self$toJSONString()
    },

    #' @description
    #' Return true if the values in all fields are valid.
    #'
    #' @return true if the values in all fields are valid.
    isValid = function() {
      # check if the required `id` is null
      if (is.null(self$`id`)) {
        return(FALSE)
      }

      # check if the required `exportDate` is null
      if (is.null(self$`exportDate`)) {
        return(FALSE)
      }

      # check if the required `dataVersion` is null
      if (is.null(self$`dataVersion`)) {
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
      # check if the required `id` is null
      if (is.null(self$`id`)) {
        invalid_fields["id"] <- "Non-nullable required field `id` cannot be null."
      }

      # check if the required `exportDate` is null
      if (is.null(self$`exportDate`)) {
        invalid_fields["exportDate"] <- "Non-nullable required field `exportDate` cannot be null."
      }

      # check if the required `dataVersion` is null
      if (is.null(self$`dataVersion`)) {
        invalid_fields["dataVersion"] <- "Non-nullable required field `dataVersion` cannot be null."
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
# FunctionCategoryDefinitionDetailResponse$unlock()
#
## Below is an example to define the print function
# FunctionCategoryDefinitionDetailResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# FunctionCategoryDefinitionDetailResponse$lock()

