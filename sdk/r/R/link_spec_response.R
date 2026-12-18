#' Create a new LinkSpecResponse
#'
#' @description
#' A single active UI link specification.
#'
#' @docType class
#' @title LinkSpecResponse
#' @description LinkSpecResponse Class
#' @format An \code{R6Class} generator object
#' @field linkKey Unique key used by the frontend to resolve link behavior. character [optional]
#' @field linkType Type of link: FIXED_URL or ATTRIBUTE_TEMPLATE. character [optional]
#' @field fixedUrl Static URL used when linkType is FIXED_URL. character [optional]
#' @field urlTemplate URL template with a placeholder used when linkType is ATTRIBUTE_TEMPLATE. character [optional]
#' @field replacementAttributeName Name of the attribute from the current UI data object substituted into the urlTemplate. character [optional]
#' @field description Human-readable description of what this link does. character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
LinkSpecResponse <- R6::R6Class(
  "LinkSpecResponse",
  public = list(
    `linkKey` = NULL,
    `linkType` = NULL,
    `fixedUrl` = NULL,
    `urlTemplate` = NULL,
    `replacementAttributeName` = NULL,
    `description` = NULL,

    #' @description
    #' Initialize a new LinkSpecResponse class.
    #'
    #' @param linkKey Unique key used by the frontend to resolve link behavior.
    #' @param linkType Type of link: FIXED_URL or ATTRIBUTE_TEMPLATE.
    #' @param fixedUrl Static URL used when linkType is FIXED_URL.
    #' @param urlTemplate URL template with a placeholder used when linkType is ATTRIBUTE_TEMPLATE.
    #' @param replacementAttributeName Name of the attribute from the current UI data object substituted into the urlTemplate.
    #' @param description Human-readable description of what this link does.
    #' @param ... Other optional arguments.
    initialize = function(`linkKey` = NULL, `linkType` = NULL, `fixedUrl` = NULL, `urlTemplate` = NULL, `replacementAttributeName` = NULL, `description` = NULL, ...) {
      if (!is.null(`linkKey`)) {
        if (!(is.character(`linkKey`) && length(`linkKey`) == 1)) {
          stop(paste("Error! Invalid data for `linkKey`. Must be a string:", `linkKey`))
        }
        self$`linkKey` <- `linkKey`
      }
      if (!is.null(`linkType`)) {
        if (!(is.character(`linkType`) && length(`linkType`) == 1)) {
          stop(paste("Error! Invalid data for `linkType`. Must be a string:", `linkType`))
        }
        self$`linkType` <- `linkType`
      }
      if (!is.null(`fixedUrl`)) {
        if (!(is.character(`fixedUrl`) && length(`fixedUrl`) == 1)) {
          stop(paste("Error! Invalid data for `fixedUrl`. Must be a string:", `fixedUrl`))
        }
        self$`fixedUrl` <- `fixedUrl`
      }
      if (!is.null(`urlTemplate`)) {
        if (!(is.character(`urlTemplate`) && length(`urlTemplate`) == 1)) {
          stop(paste("Error! Invalid data for `urlTemplate`. Must be a string:", `urlTemplate`))
        }
        self$`urlTemplate` <- `urlTemplate`
      }
      if (!is.null(`replacementAttributeName`)) {
        if (!(is.character(`replacementAttributeName`) && length(`replacementAttributeName`) == 1)) {
          stop(paste("Error! Invalid data for `replacementAttributeName`. Must be a string:", `replacementAttributeName`))
        }
        self$`replacementAttributeName` <- `replacementAttributeName`
      }
      if (!is.null(`description`)) {
        if (!(is.character(`description`) && length(`description`) == 1)) {
          stop(paste("Error! Invalid data for `description`. Must be a string:", `description`))
        }
        self$`description` <- `description`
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
    #' @return LinkSpecResponse as a base R list.
    #' @examples
    #' # convert array of LinkSpecResponse (x) to a data frame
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
    #' Convert LinkSpecResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      LinkSpecResponseObject <- list()
      if (!is.null(self$`linkKey`)) {
        LinkSpecResponseObject[["linkKey"]] <-
          self$`linkKey`
      }
      if (!is.null(self$`linkType`)) {
        LinkSpecResponseObject[["linkType"]] <-
          self$`linkType`
      }
      if (!is.null(self$`fixedUrl`)) {
        LinkSpecResponseObject[["fixedUrl"]] <-
          self$`fixedUrl`
      }
      if (!is.null(self$`urlTemplate`)) {
        LinkSpecResponseObject[["urlTemplate"]] <-
          self$`urlTemplate`
      }
      if (!is.null(self$`replacementAttributeName`)) {
        LinkSpecResponseObject[["replacementAttributeName"]] <-
          self$`replacementAttributeName`
      }
      if (!is.null(self$`description`)) {
        LinkSpecResponseObject[["description"]] <-
          self$`description`
      }
      return(LinkSpecResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of LinkSpecResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of LinkSpecResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`linkKey`)) {
        self$`linkKey` <- this_object$`linkKey`
      }
      if (!is.null(this_object$`linkType`)) {
        self$`linkType` <- this_object$`linkType`
      }
      if (!is.null(this_object$`fixedUrl`)) {
        self$`fixedUrl` <- this_object$`fixedUrl`
      }
      if (!is.null(this_object$`urlTemplate`)) {
        self$`urlTemplate` <- this_object$`urlTemplate`
      }
      if (!is.null(this_object$`replacementAttributeName`)) {
        self$`replacementAttributeName` <- this_object$`replacementAttributeName`
      }
      if (!is.null(this_object$`description`)) {
        self$`description` <- this_object$`description`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return LinkSpecResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of LinkSpecResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of LinkSpecResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`linkKey` <- this_object$`linkKey`
      self$`linkType` <- this_object$`linkType`
      self$`fixedUrl` <- this_object$`fixedUrl`
      self$`urlTemplate` <- this_object$`urlTemplate`
      self$`replacementAttributeName` <- this_object$`replacementAttributeName`
      self$`description` <- this_object$`description`
      self
    },

    #' @description
    #' Validate JSON input with respect to LinkSpecResponse and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of LinkSpecResponse
    toString = function() {
      self$toJSONString()
    },

    #' @description
    #' Return true if the values in all fields are valid.
    #'
    #' @return true if the values in all fields are valid.
    isValid = function() {
      TRUE
    },

    #' @description
    #' Return a list of invalid fields (if any).
    #'
    #' @return A list of invalid fields (if any).
    getInvalidFields = function() {
      invalid_fields <- list()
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
# LinkSpecResponse$unlock()
#
## Below is an example to define the print function
# LinkSpecResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# LinkSpecResponse$lock()

