#' Create a new SkinSensitizationSummaryResponse
#'
#' @description
#' Skin sensitization search result
#'
#' @docType class
#' @title SkinSensitizationSummaryResponse
#' @description SkinSensitizationSummaryResponse Class
#' @format An \code{R6Class} generator object
#' @field cichemId Chemical Insights Unique Chemical ID character
#' @field species Common name of the species character [optional]
#' @field source The institution or group that the observation was taken from to insert into toxval character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
SkinSensitizationSummaryResponse <- R6::R6Class(
  "SkinSensitizationSummaryResponse",
  public = list(
    `cichemId` = NULL,
    `species` = NULL,
    `source` = NULL,

    #' @description
    #' Initialize a new SkinSensitizationSummaryResponse class.
    #'
    #' @param cichemId Chemical Insights Unique Chemical ID
    #' @param species Common name of the species
    #' @param source The institution or group that the observation was taken from to insert into toxval
    #' @param ... Other optional arguments.
    initialize = function(`cichemId`, `species` = NULL, `source` = NULL, ...) {
      if (!missing(`cichemId`)) {
        if (!(is.character(`cichemId`) && length(`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", `cichemId`))
        }
        self$`cichemId` <- `cichemId`
      }
      if (!is.null(`species`)) {
        if (!(is.character(`species`) && length(`species`) == 1)) {
          stop(paste("Error! Invalid data for `species`. Must be a string:", `species`))
        }
        self$`species` <- `species`
      }
      if (!is.null(`source`)) {
        if (!(is.character(`source`) && length(`source`) == 1)) {
          stop(paste("Error! Invalid data for `source`. Must be a string:", `source`))
        }
        self$`source` <- `source`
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
    #' @return SkinSensitizationSummaryResponse as a base R list.
    #' @examples
    #' # convert array of SkinSensitizationSummaryResponse (x) to a data frame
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
    #' Convert SkinSensitizationSummaryResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      SkinSensitizationSummaryResponseObject <- list()
      if (!is.null(self$`cichemId`)) {
        SkinSensitizationSummaryResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`species`)) {
        SkinSensitizationSummaryResponseObject[["species"]] <-
          self$`species`
      }
      if (!is.null(self$`source`)) {
        SkinSensitizationSummaryResponseObject[["source"]] <-
          self$`source`
      }
      return(SkinSensitizationSummaryResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of SkinSensitizationSummaryResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of SkinSensitizationSummaryResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`cichemId`)) {
        self$`cichemId` <- this_object$`cichemId`
      }
      if (!is.null(this_object$`species`)) {
        self$`species` <- this_object$`species`
      }
      if (!is.null(this_object$`source`)) {
        self$`source` <- this_object$`source`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return SkinSensitizationSummaryResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of SkinSensitizationSummaryResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of SkinSensitizationSummaryResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`cichemId` <- this_object$`cichemId`
      self$`species` <- this_object$`species`
      self$`source` <- this_object$`source`
      self
    },

    #' @description
    #' Validate JSON input with respect to SkinSensitizationSummaryResponse and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
      # check the required field `cichemId`
      if (!is.null(input_json$`cichemId`)) {
        if (!(is.character(input_json$`cichemId`) && length(input_json$`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", input_json$`cichemId`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for SkinSensitizationSummaryResponse: the required field `cichemId` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of SkinSensitizationSummaryResponse
    toString = function() {
      self$toJSONString()
    },

    #' @description
    #' Return true if the values in all fields are valid.
    #'
    #' @return true if the values in all fields are valid.
    isValid = function() {
      # check if the required `cichemId` is null
      if (is.null(self$`cichemId`)) {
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
      # check if the required `cichemId` is null
      if (is.null(self$`cichemId`)) {
        invalid_fields["cichemId"] <- "Non-nullable required field `cichemId` cannot be null."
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
# SkinSensitizationSummaryResponse$unlock()
#
## Below is an example to define the print function
# SkinSensitizationSummaryResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# SkinSensitizationSummaryResponse$lock()

