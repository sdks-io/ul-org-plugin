#' Create a new ListPresenceResponse
#'
#' @description
#' List presence data for chemicals in CiExpo-Use
#'
#' @docType class
#' @title ListPresenceResponse
#' @description ListPresenceResponse Class
#' @format An \code{R6Class} generator object
#' @field id Table primary key integer
#' @field cichemId Chemical Insights Registry of Chemicals Identifier character
#' @field documentTitle Title of source document reporting functional use character [optional]
#' @field documentKeywords List presence keywords associated with chemical list in source document character [optional]
#' @field exportDate Date exported from database character
#' @field dataVersion Database version character
#' @field documentType Document type character [optional]
#' @field organization Organization character [optional]
#' @field documentDate Document date character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
ListPresenceResponse <- R6::R6Class(
  "ListPresenceResponse",
  public = list(
    `id` = NULL,
    `cichemId` = NULL,
    `documentTitle` = NULL,
    `documentKeywords` = NULL,
    `exportDate` = NULL,
    `dataVersion` = NULL,
    `documentType` = NULL,
    `organization` = NULL,
    `documentDate` = NULL,

    #' @description
    #' Initialize a new ListPresenceResponse class.
    #'
    #' @param id Table primary key
    #' @param cichemId Chemical Insights Registry of Chemicals Identifier
    #' @param exportDate Date exported from database
    #' @param dataVersion Database version
    #' @param documentTitle Title of source document reporting functional use
    #' @param documentKeywords List presence keywords associated with chemical list in source document
    #' @param documentType Document type
    #' @param organization Organization
    #' @param documentDate Document date
    #' @param ... Other optional arguments.
    initialize = function(`id`, `cichemId`, `exportDate`, `dataVersion`, `documentTitle` = NULL, `documentKeywords` = NULL, `documentType` = NULL, `organization` = NULL, `documentDate` = NULL, ...) {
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
      if (!is.null(`documentTitle`)) {
        if (!(is.character(`documentTitle`) && length(`documentTitle`) == 1)) {
          stop(paste("Error! Invalid data for `documentTitle`. Must be a string:", `documentTitle`))
        }
        self$`documentTitle` <- `documentTitle`
      }
      if (!is.null(`documentKeywords`)) {
        if (!(is.character(`documentKeywords`) && length(`documentKeywords`) == 1)) {
          stop(paste("Error! Invalid data for `documentKeywords`. Must be a string:", `documentKeywords`))
        }
        self$`documentKeywords` <- `documentKeywords`
      }
      if (!is.null(`documentType`)) {
        if (!(is.character(`documentType`) && length(`documentType`) == 1)) {
          stop(paste("Error! Invalid data for `documentType`. Must be a string:", `documentType`))
        }
        self$`documentType` <- `documentType`
      }
      if (!is.null(`organization`)) {
        if (!(is.character(`organization`) && length(`organization`) == 1)) {
          stop(paste("Error! Invalid data for `organization`. Must be a string:", `organization`))
        }
        self$`organization` <- `organization`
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
    #' @return ListPresenceResponse as a base R list.
    #' @examples
    #' # convert array of ListPresenceResponse (x) to a data frame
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
    #' Convert ListPresenceResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      ListPresenceResponseObject <- list()
      if (!is.null(self$`id`)) {
        ListPresenceResponseObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`cichemId`)) {
        ListPresenceResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`documentTitle`)) {
        ListPresenceResponseObject[["documentTitle"]] <-
          self$`documentTitle`
      }
      if (!is.null(self$`documentKeywords`)) {
        ListPresenceResponseObject[["documentKeywords"]] <-
          self$`documentKeywords`
      }
      if (!is.null(self$`exportDate`)) {
        ListPresenceResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        ListPresenceResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      if (!is.null(self$`documentType`)) {
        ListPresenceResponseObject[["documentType"]] <-
          self$`documentType`
      }
      if (!is.null(self$`organization`)) {
        ListPresenceResponseObject[["organization"]] <-
          self$`organization`
      }
      if (!is.null(self$`documentDate`)) {
        ListPresenceResponseObject[["documentDate"]] <-
          self$`documentDate`
      }
      return(ListPresenceResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of ListPresenceResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ListPresenceResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`cichemId`)) {
        self$`cichemId` <- this_object$`cichemId`
      }
      if (!is.null(this_object$`documentTitle`)) {
        self$`documentTitle` <- this_object$`documentTitle`
      }
      if (!is.null(this_object$`documentKeywords`)) {
        self$`documentKeywords` <- this_object$`documentKeywords`
      }
      if (!is.null(this_object$`exportDate`)) {
        self$`exportDate` <- this_object$`exportDate`
      }
      if (!is.null(this_object$`dataVersion`)) {
        self$`dataVersion` <- this_object$`dataVersion`
      }
      if (!is.null(this_object$`documentType`)) {
        self$`documentType` <- this_object$`documentType`
      }
      if (!is.null(this_object$`organization`)) {
        self$`organization` <- this_object$`organization`
      }
      if (!is.null(this_object$`documentDate`)) {
        self$`documentDate` <- this_object$`documentDate`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return ListPresenceResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of ListPresenceResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ListPresenceResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`cichemId` <- this_object$`cichemId`
      self$`documentTitle` <- this_object$`documentTitle`
      self$`documentKeywords` <- this_object$`documentKeywords`
      self$`exportDate` <- this_object$`exportDate`
      self$`dataVersion` <- this_object$`dataVersion`
      self$`documentType` <- this_object$`documentType`
      self$`organization` <- this_object$`organization`
      self$`documentDate` <- this_object$`documentDate`
      self
    },

    #' @description
    #' Validate JSON input with respect to ListPresenceResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for ListPresenceResponse: the required field `id` is missing."))
      }
      # check the required field `cichemId`
      if (!is.null(input_json$`cichemId`)) {
        if (!(is.character(input_json$`cichemId`) && length(input_json$`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", input_json$`cichemId`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ListPresenceResponse: the required field `cichemId` is missing."))
      }
      # check the required field `exportDate`
      if (!is.null(input_json$`exportDate`)) {
        if (!(is.character(input_json$`exportDate`) && length(input_json$`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", input_json$`exportDate`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ListPresenceResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ListPresenceResponse: the required field `dataVersion` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of ListPresenceResponse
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
# ListPresenceResponse$unlock()
#
## Below is an example to define the print function
# ListPresenceResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# ListPresenceResponse$lock()

