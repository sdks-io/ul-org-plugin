#' Create a new FunctionalUseResponse
#'
#' @description
#' Functional use data for chemicals in CiExpo-Use
#'
#' @docType class
#' @title FunctionalUseResponse
#' @description FunctionalUseResponse Class
#' @format An \code{R6Class} generator object
#' @field id Table primary key integer
#' @field cichemId Chemical Insights Registry of Chemicals Identifier character
#' @field reportedFunctionalUse Functional use as reported in source document character [optional]
#' @field functionCategory Chemical function category, either OECD harmonized category or custom harmonized category character [optional]
#' @field documentTitle Title of source document reporting functional use character [optional]
#' @field organization Organization associated with source document character [optional]
#' @field documentType Type of source document character [optional]
#' @field documentDate Date of source document, if available character [optional]
#' @field exportDate Date exported from database character
#' @field dataVersion Database version character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
FunctionalUseResponse <- R6::R6Class(
  "FunctionalUseResponse",
  public = list(
    `id` = NULL,
    `cichemId` = NULL,
    `reportedFunctionalUse` = NULL,
    `functionCategory` = NULL,
    `documentTitle` = NULL,
    `organization` = NULL,
    `documentType` = NULL,
    `documentDate` = NULL,
    `exportDate` = NULL,
    `dataVersion` = NULL,

    #' @description
    #' Initialize a new FunctionalUseResponse class.
    #'
    #' @param id Table primary key
    #' @param cichemId Chemical Insights Registry of Chemicals Identifier
    #' @param exportDate Date exported from database
    #' @param dataVersion Database version
    #' @param reportedFunctionalUse Functional use as reported in source document
    #' @param functionCategory Chemical function category, either OECD harmonized category or custom harmonized category
    #' @param documentTitle Title of source document reporting functional use
    #' @param organization Organization associated with source document
    #' @param documentType Type of source document
    #' @param documentDate Date of source document, if available
    #' @param ... Other optional arguments.
    initialize = function(`id`, `cichemId`, `exportDate`, `dataVersion`, `reportedFunctionalUse` = NULL, `functionCategory` = NULL, `documentTitle` = NULL, `organization` = NULL, `documentType` = NULL, `documentDate` = NULL, ...) {
      if (!missing(`id`)) {
        if (!(is.numeric(`id`) && length(`id`) == 1)) {
          stop(paste("Error! Invalid data for `id`. Must be an integer:", `id`))
        }
        self$`id` <- `id`
      }
      if (!missing(`cichemId`)) {
        if (!(is.character(`cichemId`) && length(`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", `cichemId`))
        }
        self$`cichemId` <- `cichemId`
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
      if (!is.null(`reportedFunctionalUse`)) {
        if (!(is.character(`reportedFunctionalUse`) && length(`reportedFunctionalUse`) == 1)) {
          stop(paste("Error! Invalid data for `reportedFunctionalUse`. Must be a string:", `reportedFunctionalUse`))
        }
        self$`reportedFunctionalUse` <- `reportedFunctionalUse`
      }
      if (!is.null(`functionCategory`)) {
        if (!(is.character(`functionCategory`) && length(`functionCategory`) == 1)) {
          stop(paste("Error! Invalid data for `functionCategory`. Must be a string:", `functionCategory`))
        }
        self$`functionCategory` <- `functionCategory`
      }
      if (!is.null(`documentTitle`)) {
        if (!(is.character(`documentTitle`) && length(`documentTitle`) == 1)) {
          stop(paste("Error! Invalid data for `documentTitle`. Must be a string:", `documentTitle`))
        }
        self$`documentTitle` <- `documentTitle`
      }
      if (!is.null(`organization`)) {
        if (!(is.character(`organization`) && length(`organization`) == 1)) {
          stop(paste("Error! Invalid data for `organization`. Must be a string:", `organization`))
        }
        self$`organization` <- `organization`
      }
      if (!is.null(`documentType`)) {
        if (!(is.character(`documentType`) && length(`documentType`) == 1)) {
          stop(paste("Error! Invalid data for `documentType`. Must be a string:", `documentType`))
        }
        self$`documentType` <- `documentType`
      }
      if (!is.null(`documentDate`)) {
        if (!(is.character(`documentDate`) && length(`documentDate`) == 1)) {
          stop(paste("Error! Invalid data for `documentDate`. Must be a string:", `documentDate`))
        }
        self$`documentDate` <- `documentDate`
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
    #' @return FunctionalUseResponse as a base R list.
    #' @examples
    #' # convert array of FunctionalUseResponse (x) to a data frame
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
    #' Convert FunctionalUseResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      FunctionalUseResponseObject <- list()
      if (!is.null(self$`id`)) {
        FunctionalUseResponseObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`cichemId`)) {
        FunctionalUseResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`reportedFunctionalUse`)) {
        FunctionalUseResponseObject[["reportedFunctionalUse"]] <-
          self$`reportedFunctionalUse`
      }
      if (!is.null(self$`functionCategory`)) {
        FunctionalUseResponseObject[["functionCategory"]] <-
          self$`functionCategory`
      }
      if (!is.null(self$`documentTitle`)) {
        FunctionalUseResponseObject[["documentTitle"]] <-
          self$`documentTitle`
      }
      if (!is.null(self$`organization`)) {
        FunctionalUseResponseObject[["organization"]] <-
          self$`organization`
      }
      if (!is.null(self$`documentType`)) {
        FunctionalUseResponseObject[["documentType"]] <-
          self$`documentType`
      }
      if (!is.null(self$`documentDate`)) {
        FunctionalUseResponseObject[["documentDate"]] <-
          self$`documentDate`
      }
      if (!is.null(self$`exportDate`)) {
        FunctionalUseResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        FunctionalUseResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      return(FunctionalUseResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of FunctionalUseResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of FunctionalUseResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`cichemId`)) {
        self$`cichemId` <- this_object$`cichemId`
      }
      if (!is.null(this_object$`reportedFunctionalUse`)) {
        self$`reportedFunctionalUse` <- this_object$`reportedFunctionalUse`
      }
      if (!is.null(this_object$`functionCategory`)) {
        self$`functionCategory` <- this_object$`functionCategory`
      }
      if (!is.null(this_object$`documentTitle`)) {
        self$`documentTitle` <- this_object$`documentTitle`
      }
      if (!is.null(this_object$`organization`)) {
        self$`organization` <- this_object$`organization`
      }
      if (!is.null(this_object$`documentType`)) {
        self$`documentType` <- this_object$`documentType`
      }
      if (!is.null(this_object$`documentDate`)) {
        self$`documentDate` <- this_object$`documentDate`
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
    #' @return FunctionalUseResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of FunctionalUseResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of FunctionalUseResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`cichemId` <- this_object$`cichemId`
      self$`reportedFunctionalUse` <- this_object$`reportedFunctionalUse`
      self$`functionCategory` <- this_object$`functionCategory`
      self$`documentTitle` <- this_object$`documentTitle`
      self$`organization` <- this_object$`organization`
      self$`documentType` <- this_object$`documentType`
      self$`documentDate` <- this_object$`documentDate`
      self$`exportDate` <- this_object$`exportDate`
      self$`dataVersion` <- this_object$`dataVersion`
      self
    },

    #' @description
    #' Validate JSON input with respect to FunctionalUseResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for FunctionalUseResponse: the required field `id` is missing."))
      }
      # check the required field `cichemId`
      if (!is.null(input_json$`cichemId`)) {
        if (!(is.character(input_json$`cichemId`) && length(input_json$`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", input_json$`cichemId`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FunctionalUseResponse: the required field `cichemId` is missing."))
      }
      # check the required field `exportDate`
      if (!is.null(input_json$`exportDate`)) {
        if (!(is.character(input_json$`exportDate`) && length(input_json$`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", input_json$`exportDate`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FunctionalUseResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for FunctionalUseResponse: the required field `dataVersion` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of FunctionalUseResponse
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

      # check if the required `cichemId` is null
      if (is.null(self$`cichemId`)) {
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

      # check if the required `cichemId` is null
      if (is.null(self$`cichemId`)) {
        invalid_fields["cichemId"] <- "Non-nullable required field `cichemId` cannot be null."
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
# FunctionalUseResponse$unlock()
#
## Below is an example to define the print function
# FunctionalUseResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# FunctionalUseResponse$lock()

