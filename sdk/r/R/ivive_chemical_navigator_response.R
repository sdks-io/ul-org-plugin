#' Create a new IviveChemicalNavigatorResponse
#'
#' @description
#' IVIVE chemicals Cipher projection with display-formatted values for UI consumption
#'
#' @docType class
#' @title IviveChemicalNavigatorResponse
#' @description IviveChemicalNavigatorResponse Class
#' @format An \code{R6Class} generator object
#' @field id Surrogate row identifier for the materialized view. integer
#' @field cichemId Internal chemical identifier used by Chemical Insights. character
#' @field chempropProperty Name of the physico-chemical property (e.g. molecular weight, logP, pKa). character [optional]
#' @field chempropValue Value of the physico-chemical property. character [optional]
#' @field exportDate Date this materialized view was refreshed/exported. character
#' @field dataVersion Semantic version of the data contract for this materialized view. character
#' @field displayValue Display-formatted value with business logic applied for UI rendering. Format varies by property: logP shows 'logP: {value}', logHenry includes volatility classification, plasmaIonization shows capitalized value with pH suffix, pKa fields show equilibria or absence message, logD74 and logMA have descriptive prefixes. Returns null for unrecognized properties. character [optional]
#' @field projection  character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
IviveChemicalNavigatorResponse <- R6::R6Class(
  "IviveChemicalNavigatorResponse",
  public = list(
    `id` = NULL,
    `cichemId` = NULL,
    `chempropProperty` = NULL,
    `chempropValue` = NULL,
    `exportDate` = NULL,
    `dataVersion` = NULL,
    `displayValue` = NULL,
    `projection` = NULL,

    #' @description
    #' Initialize a new IviveChemicalNavigatorResponse class.
    #'
    #' @param id Surrogate row identifier for the materialized view.
    #' @param cichemId Internal chemical identifier used by Chemical Insights.
    #' @param exportDate Date this materialized view was refreshed/exported.
    #' @param dataVersion Semantic version of the data contract for this materialized view.
    #' @param projection projection
    #' @param chempropProperty Name of the physico-chemical property (e.g. molecular weight, logP, pKa).
    #' @param chempropValue Value of the physico-chemical property.
    #' @param displayValue Display-formatted value with business logic applied for UI rendering. Format varies by property: logP shows 'logP: {value}', logHenry includes volatility classification, plasmaIonization shows capitalized value with pH suffix, pKa fields show equilibria or absence message, logD74 and logMA have descriptive prefixes. Returns null for unrecognized properties.
    #' @param ... Other optional arguments.
    initialize = function(`id`, `cichemId`, `exportDate`, `dataVersion`, `projection`, `chempropProperty` = NULL, `chempropValue` = NULL, `displayValue` = NULL, ...) {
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
      if (!missing(`projection`)) {
        if (!(`projection` %in% c("cipher-ivive-chemicals"))) {
          stop(paste("Error! \"", `projection`, "\" cannot be assigned to `projection`. Must be \"cipher-ivive-chemicals\".", sep = ""))
        }
        if (!(is.character(`projection`) && length(`projection`) == 1)) {
          stop(paste("Error! Invalid data for `projection`. Must be a string:", `projection`))
        }
        self$`projection` <- `projection`
      }
      if (!is.null(`chempropProperty`)) {
        if (!(is.character(`chempropProperty`) && length(`chempropProperty`) == 1)) {
          stop(paste("Error! Invalid data for `chempropProperty`. Must be a string:", `chempropProperty`))
        }
        self$`chempropProperty` <- `chempropProperty`
      }
      if (!is.null(`chempropValue`)) {
        if (!(is.character(`chempropValue`) && length(`chempropValue`) == 1)) {
          stop(paste("Error! Invalid data for `chempropValue`. Must be a string:", `chempropValue`))
        }
        self$`chempropValue` <- `chempropValue`
      }
      if (!is.null(`displayValue`)) {
        if (!(is.character(`displayValue`) && length(`displayValue`) == 1)) {
          stop(paste("Error! Invalid data for `displayValue`. Must be a string:", `displayValue`))
        }
        self$`displayValue` <- `displayValue`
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
    #' @return IviveChemicalNavigatorResponse as a base R list.
    #' @examples
    #' # convert array of IviveChemicalNavigatorResponse (x) to a data frame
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
    #' Convert IviveChemicalNavigatorResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      IviveChemicalNavigatorResponseObject <- list()
      if (!is.null(self$`id`)) {
        IviveChemicalNavigatorResponseObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`cichemId`)) {
        IviveChemicalNavigatorResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`chempropProperty`)) {
        IviveChemicalNavigatorResponseObject[["chempropProperty"]] <-
          self$`chempropProperty`
      }
      if (!is.null(self$`chempropValue`)) {
        IviveChemicalNavigatorResponseObject[["chempropValue"]] <-
          self$`chempropValue`
      }
      if (!is.null(self$`exportDate`)) {
        IviveChemicalNavigatorResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        IviveChemicalNavigatorResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      if (!is.null(self$`displayValue`)) {
        IviveChemicalNavigatorResponseObject[["displayValue"]] <-
          self$`displayValue`
      }
      if (!is.null(self$`projection`)) {
        IviveChemicalNavigatorResponseObject[["projection"]] <-
          self$`projection`
      }
      return(IviveChemicalNavigatorResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of IviveChemicalNavigatorResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of IviveChemicalNavigatorResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`cichemId`)) {
        self$`cichemId` <- this_object$`cichemId`
      }
      if (!is.null(this_object$`chempropProperty`)) {
        self$`chempropProperty` <- this_object$`chempropProperty`
      }
      if (!is.null(this_object$`chempropValue`)) {
        self$`chempropValue` <- this_object$`chempropValue`
      }
      if (!is.null(this_object$`exportDate`)) {
        self$`exportDate` <- this_object$`exportDate`
      }
      if (!is.null(this_object$`dataVersion`)) {
        self$`dataVersion` <- this_object$`dataVersion`
      }
      if (!is.null(this_object$`displayValue`)) {
        self$`displayValue` <- this_object$`displayValue`
      }
      if (!is.null(this_object$`projection`)) {
        if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("cipher-ivive-chemicals"))) {
          stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"cipher-ivive-chemicals\".", sep = ""))
        }
        self$`projection` <- this_object$`projection`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return IviveChemicalNavigatorResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of IviveChemicalNavigatorResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of IviveChemicalNavigatorResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`cichemId` <- this_object$`cichemId`
      self$`chempropProperty` <- this_object$`chempropProperty`
      self$`chempropValue` <- this_object$`chempropValue`
      self$`exportDate` <- this_object$`exportDate`
      self$`dataVersion` <- this_object$`dataVersion`
      self$`displayValue` <- this_object$`displayValue`
      if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("cipher-ivive-chemicals"))) {
        stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"cipher-ivive-chemicals\".", sep = ""))
      }
      self$`projection` <- this_object$`projection`
      self
    },

    #' @description
    #' Validate JSON input with respect to IviveChemicalNavigatorResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for IviveChemicalNavigatorResponse: the required field `id` is missing."))
      }
      # check the required field `cichemId`
      if (!is.null(input_json$`cichemId`)) {
        if (!(is.character(input_json$`cichemId`) && length(input_json$`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", input_json$`cichemId`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for IviveChemicalNavigatorResponse: the required field `cichemId` is missing."))
      }
      # check the required field `exportDate`
      if (!is.null(input_json$`exportDate`)) {
        if (!(is.character(input_json$`exportDate`) && length(input_json$`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", input_json$`exportDate`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for IviveChemicalNavigatorResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for IviveChemicalNavigatorResponse: the required field `dataVersion` is missing."))
      }
      # check the required field `projection`
      if (!is.null(input_json$`projection`)) {
        if (!(is.character(input_json$`projection`) && length(input_json$`projection`) == 1)) {
          stop(paste("Error! Invalid data for `projection`. Must be a string:", input_json$`projection`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for IviveChemicalNavigatorResponse: the required field `projection` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of IviveChemicalNavigatorResponse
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
# IviveChemicalNavigatorResponse$unlock()
#
## Below is an example to define the print function
# IviveChemicalNavigatorResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# IviveChemicalNavigatorResponse$lock()

