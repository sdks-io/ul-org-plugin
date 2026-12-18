#' Create a new ListPresenceKeywordDefinitionDetailResponse
#'
#' @description
#' ListPresenceKeywordDefinitionDetailResponse Class
#'
#' @docType class
#' @title ListPresenceKeywordDefinitionDetailResponse
#' @description ListPresenceKeywordDefinitionDetailResponse Class
#' @format An \code{R6Class} generator object
#' @field id Table primary key integer
#' @field listPresenceKeyword List Presence Keyword character [optional]
#' @field listPresenceKeywordDefinition List Presence Keyword definition character [optional]
#' @field listPresenceKeywordKind List Presence Keyword kind character [optional]
#' @field exportDate Date exported from database character
#' @field dataVersion Database version character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
ListPresenceKeywordDefinitionDetailResponse <- R6::R6Class(
  "ListPresenceKeywordDefinitionDetailResponse",
  public = list(
    `id` = NULL,
    `listPresenceKeyword` = NULL,
    `listPresenceKeywordDefinition` = NULL,
    `listPresenceKeywordKind` = NULL,
    `exportDate` = NULL,
    `dataVersion` = NULL,

    #' @description
    #' Initialize a new ListPresenceKeywordDefinitionDetailResponse class.
    #'
    #' @param id Table primary key
    #' @param exportDate Date exported from database
    #' @param dataVersion Database version
    #' @param listPresenceKeyword List Presence Keyword
    #' @param listPresenceKeywordDefinition List Presence Keyword definition
    #' @param listPresenceKeywordKind List Presence Keyword kind
    #' @param ... Other optional arguments.
    initialize = function(`id`, `exportDate`, `dataVersion`, `listPresenceKeyword` = NULL, `listPresenceKeywordDefinition` = NULL, `listPresenceKeywordKind` = NULL, ...) {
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
      if (!is.null(`listPresenceKeyword`)) {
        if (!(is.character(`listPresenceKeyword`) && length(`listPresenceKeyword`) == 1)) {
          stop(paste("Error! Invalid data for `listPresenceKeyword`. Must be a string:", `listPresenceKeyword`))
        }
        self$`listPresenceKeyword` <- `listPresenceKeyword`
      }
      if (!is.null(`listPresenceKeywordDefinition`)) {
        if (!(is.character(`listPresenceKeywordDefinition`) && length(`listPresenceKeywordDefinition`) == 1)) {
          stop(paste("Error! Invalid data for `listPresenceKeywordDefinition`. Must be a string:", `listPresenceKeywordDefinition`))
        }
        self$`listPresenceKeywordDefinition` <- `listPresenceKeywordDefinition`
      }
      if (!is.null(`listPresenceKeywordKind`)) {
        if (!(is.character(`listPresenceKeywordKind`) && length(`listPresenceKeywordKind`) == 1)) {
          stop(paste("Error! Invalid data for `listPresenceKeywordKind`. Must be a string:", `listPresenceKeywordKind`))
        }
        self$`listPresenceKeywordKind` <- `listPresenceKeywordKind`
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
    #' @return ListPresenceKeywordDefinitionDetailResponse as a base R list.
    #' @examples
    #' # convert array of ListPresenceKeywordDefinitionDetailResponse (x) to a data frame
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
    #' Convert ListPresenceKeywordDefinitionDetailResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      ListPresenceKeywordDefinitionDetailResponseObject <- list()
      if (!is.null(self$`id`)) {
        ListPresenceKeywordDefinitionDetailResponseObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`listPresenceKeyword`)) {
        ListPresenceKeywordDefinitionDetailResponseObject[["listPresenceKeyword"]] <-
          self$`listPresenceKeyword`
      }
      if (!is.null(self$`listPresenceKeywordDefinition`)) {
        ListPresenceKeywordDefinitionDetailResponseObject[["listPresenceKeywordDefinition"]] <-
          self$`listPresenceKeywordDefinition`
      }
      if (!is.null(self$`listPresenceKeywordKind`)) {
        ListPresenceKeywordDefinitionDetailResponseObject[["listPresenceKeywordKind"]] <-
          self$`listPresenceKeywordKind`
      }
      if (!is.null(self$`exportDate`)) {
        ListPresenceKeywordDefinitionDetailResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        ListPresenceKeywordDefinitionDetailResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      return(ListPresenceKeywordDefinitionDetailResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of ListPresenceKeywordDefinitionDetailResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ListPresenceKeywordDefinitionDetailResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`listPresenceKeyword`)) {
        self$`listPresenceKeyword` <- this_object$`listPresenceKeyword`
      }
      if (!is.null(this_object$`listPresenceKeywordDefinition`)) {
        self$`listPresenceKeywordDefinition` <- this_object$`listPresenceKeywordDefinition`
      }
      if (!is.null(this_object$`listPresenceKeywordKind`)) {
        self$`listPresenceKeywordKind` <- this_object$`listPresenceKeywordKind`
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
    #' @return ListPresenceKeywordDefinitionDetailResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of ListPresenceKeywordDefinitionDetailResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ListPresenceKeywordDefinitionDetailResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`listPresenceKeyword` <- this_object$`listPresenceKeyword`
      self$`listPresenceKeywordDefinition` <- this_object$`listPresenceKeywordDefinition`
      self$`listPresenceKeywordKind` <- this_object$`listPresenceKeywordKind`
      self$`exportDate` <- this_object$`exportDate`
      self$`dataVersion` <- this_object$`dataVersion`
      self
    },

    #' @description
    #' Validate JSON input with respect to ListPresenceKeywordDefinitionDetailResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for ListPresenceKeywordDefinitionDetailResponse: the required field `id` is missing."))
      }
      # check the required field `exportDate`
      if (!is.null(input_json$`exportDate`)) {
        if (!(is.character(input_json$`exportDate`) && length(input_json$`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", input_json$`exportDate`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ListPresenceKeywordDefinitionDetailResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ListPresenceKeywordDefinitionDetailResponse: the required field `dataVersion` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of ListPresenceKeywordDefinitionDetailResponse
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
# ListPresenceKeywordDefinitionDetailResponse$unlock()
#
## Below is an example to define the print function
# ListPresenceKeywordDefinitionDetailResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# ListPresenceKeywordDefinitionDetailResponse$lock()

