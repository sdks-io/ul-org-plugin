#' Create a new HelpContentResponse
#'
#' @description
#' A single UI help content record.
#'
#' @docType class
#' @title HelpContentResponse
#' @description HelpContentResponse Class
#' @format An \code{R6Class} generator object
#' @field id Primary key for the help content record. integer
#' @field lookupKey Unique key used by the frontend to resolve help content. character [optional]
#' @field displayType Display type of the help content: tooltip or panel. character [optional]
#' @field title Title of the help content. Required for panel type; optional for tooltip. character [optional]
#' @field contentSource Source of the content: static (markdown_text) or attribute (content_attribute). character [optional]
#' @field markdownText Static Markdown content when contentSource is static. character [optional]
#' @field contentAttribute Attribute name from the current UI data object when contentSource is attribute. character [optional]
#' @field updateDate Timestamp of the last update. character [optional]
#' @field updateBy User or process that last updated the record. character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
HelpContentResponse <- R6::R6Class(
  "HelpContentResponse",
  public = list(
    `id` = NULL,
    `lookupKey` = NULL,
    `displayType` = NULL,
    `title` = NULL,
    `contentSource` = NULL,
    `markdownText` = NULL,
    `contentAttribute` = NULL,
    `updateDate` = NULL,
    `updateBy` = NULL,

    #' @description
    #' Initialize a new HelpContentResponse class.
    #'
    #' @param id Primary key for the help content record.
    #' @param lookupKey Unique key used by the frontend to resolve help content.
    #' @param displayType Display type of the help content: tooltip or panel.
    #' @param title Title of the help content. Required for panel type; optional for tooltip.
    #' @param contentSource Source of the content: static (markdown_text) or attribute (content_attribute).
    #' @param markdownText Static Markdown content when contentSource is static.
    #' @param contentAttribute Attribute name from the current UI data object when contentSource is attribute.
    #' @param updateDate Timestamp of the last update.
    #' @param updateBy User or process that last updated the record.
    #' @param ... Other optional arguments.
    initialize = function(`id`, `lookupKey` = NULL, `displayType` = NULL, `title` = NULL, `contentSource` = NULL, `markdownText` = NULL, `contentAttribute` = NULL, `updateDate` = NULL, `updateBy` = NULL, ...) {
      if (!missing(`id`)) {
        if (!(is.numeric(`id`) && length(`id`) == 1)) {
          stop(paste("Error! Invalid data for `id`. Must be an integer:", `id`))
        }
        self$`id` <- `id`
      }
      if (!is.null(`lookupKey`)) {
        if (!(is.character(`lookupKey`) && length(`lookupKey`) == 1)) {
          stop(paste("Error! Invalid data for `lookupKey`. Must be a string:", `lookupKey`))
        }
        self$`lookupKey` <- `lookupKey`
      }
      if (!is.null(`displayType`)) {
        if (!(is.character(`displayType`) && length(`displayType`) == 1)) {
          stop(paste("Error! Invalid data for `displayType`. Must be a string:", `displayType`))
        }
        self$`displayType` <- `displayType`
      }
      if (!is.null(`title`)) {
        if (!(is.character(`title`) && length(`title`) == 1)) {
          stop(paste("Error! Invalid data for `title`. Must be a string:", `title`))
        }
        self$`title` <- `title`
      }
      if (!is.null(`contentSource`)) {
        if (!(is.character(`contentSource`) && length(`contentSource`) == 1)) {
          stop(paste("Error! Invalid data for `contentSource`. Must be a string:", `contentSource`))
        }
        self$`contentSource` <- `contentSource`
      }
      if (!is.null(`markdownText`)) {
        if (!(is.character(`markdownText`) && length(`markdownText`) == 1)) {
          stop(paste("Error! Invalid data for `markdownText`. Must be a string:", `markdownText`))
        }
        self$`markdownText` <- `markdownText`
      }
      if (!is.null(`contentAttribute`)) {
        if (!(is.character(`contentAttribute`) && length(`contentAttribute`) == 1)) {
          stop(paste("Error! Invalid data for `contentAttribute`. Must be a string:", `contentAttribute`))
        }
        self$`contentAttribute` <- `contentAttribute`
      }
      if (!is.null(`updateDate`)) {
        if (!is.character(`updateDate`)) {
          stop(paste("Error! Invalid data for `updateDate`. Must be a string:", `updateDate`))
        }
        self$`updateDate` <- `updateDate`
      }
      if (!is.null(`updateBy`)) {
        if (!(is.character(`updateBy`) && length(`updateBy`) == 1)) {
          stop(paste("Error! Invalid data for `updateBy`. Must be a string:", `updateBy`))
        }
        self$`updateBy` <- `updateBy`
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
    #' @return HelpContentResponse as a base R list.
    #' @examples
    #' # convert array of HelpContentResponse (x) to a data frame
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
    #' Convert HelpContentResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      HelpContentResponseObject <- list()
      if (!is.null(self$`id`)) {
        HelpContentResponseObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`lookupKey`)) {
        HelpContentResponseObject[["lookupKey"]] <-
          self$`lookupKey`
      }
      if (!is.null(self$`displayType`)) {
        HelpContentResponseObject[["displayType"]] <-
          self$`displayType`
      }
      if (!is.null(self$`title`)) {
        HelpContentResponseObject[["title"]] <-
          self$`title`
      }
      if (!is.null(self$`contentSource`)) {
        HelpContentResponseObject[["contentSource"]] <-
          self$`contentSource`
      }
      if (!is.null(self$`markdownText`)) {
        HelpContentResponseObject[["markdownText"]] <-
          self$`markdownText`
      }
      if (!is.null(self$`contentAttribute`)) {
        HelpContentResponseObject[["contentAttribute"]] <-
          self$`contentAttribute`
      }
      if (!is.null(self$`updateDate`)) {
        HelpContentResponseObject[["updateDate"]] <-
          self$`updateDate`
      }
      if (!is.null(self$`updateBy`)) {
        HelpContentResponseObject[["updateBy"]] <-
          self$`updateBy`
      }
      return(HelpContentResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of HelpContentResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of HelpContentResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`lookupKey`)) {
        self$`lookupKey` <- this_object$`lookupKey`
      }
      if (!is.null(this_object$`displayType`)) {
        self$`displayType` <- this_object$`displayType`
      }
      if (!is.null(this_object$`title`)) {
        self$`title` <- this_object$`title`
      }
      if (!is.null(this_object$`contentSource`)) {
        self$`contentSource` <- this_object$`contentSource`
      }
      if (!is.null(this_object$`markdownText`)) {
        self$`markdownText` <- this_object$`markdownText`
      }
      if (!is.null(this_object$`contentAttribute`)) {
        self$`contentAttribute` <- this_object$`contentAttribute`
      }
      if (!is.null(this_object$`updateDate`)) {
        self$`updateDate` <- this_object$`updateDate`
      }
      if (!is.null(this_object$`updateBy`)) {
        self$`updateBy` <- this_object$`updateBy`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return HelpContentResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of HelpContentResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of HelpContentResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`lookupKey` <- this_object$`lookupKey`
      self$`displayType` <- this_object$`displayType`
      self$`title` <- this_object$`title`
      self$`contentSource` <- this_object$`contentSource`
      self$`markdownText` <- this_object$`markdownText`
      self$`contentAttribute` <- this_object$`contentAttribute`
      self$`updateDate` <- this_object$`updateDate`
      self$`updateBy` <- this_object$`updateBy`
      self
    },

    #' @description
    #' Validate JSON input with respect to HelpContentResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for HelpContentResponse: the required field `id` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of HelpContentResponse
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
# HelpContentResponse$unlock()
#
## Below is an example to define the print function
# HelpContentResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# HelpContentResponse$lock()

