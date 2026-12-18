#' Create a new PredictedFunctionalUseResponse
#'
#' @description
#' Predicted functional use for chemicals in CiExpo-Use based on Quantitative Structure Use Relationship models of Phillips et al., doi: 10.1039/C6GC02744J
#'
#' @docType class
#' @title PredictedFunctionalUseResponse
#' @description PredictedFunctionalUseResponse Class
#' @format An \code{R6Class} generator object
#' @field id Table primary key integer
#' @field cichemId Chemical Insights Registry of Chemicals Identifier character
#' @field harmonizedFunctionalUse Harmonized functional use as defined in Phillips et al., doi: 10.1039/C6GC02744J character [optional]
#' @field probability Probability of the chemical having the harmonized functional use, as predicted by the QSUR model in Phillips et al., doi: 10.1039/C6GC02744J numeric [optional]
#' @field exportDate Date exported from database character
#' @field dataVersion Database version character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
PredictedFunctionalUseResponse <- R6::R6Class(
  "PredictedFunctionalUseResponse",
  public = list(
    `id` = NULL,
    `cichemId` = NULL,
    `harmonizedFunctionalUse` = NULL,
    `probability` = NULL,
    `exportDate` = NULL,
    `dataVersion` = NULL,

    #' @description
    #' Initialize a new PredictedFunctionalUseResponse class.
    #'
    #' @param id Table primary key
    #' @param cichemId Chemical Insights Registry of Chemicals Identifier
    #' @param exportDate Date exported from database
    #' @param dataVersion Database version
    #' @param harmonizedFunctionalUse Harmonized functional use as defined in Phillips et al., doi: 10.1039/C6GC02744J
    #' @param probability Probability of the chemical having the harmonized functional use, as predicted by the QSUR model in Phillips et al., doi: 10.1039/C6GC02744J
    #' @param ... Other optional arguments.
    initialize = function(`id`, `cichemId`, `exportDate`, `dataVersion`, `harmonizedFunctionalUse` = NULL, `probability` = NULL, ...) {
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
      if (!is.null(`harmonizedFunctionalUse`)) {
        if (!(is.character(`harmonizedFunctionalUse`) && length(`harmonizedFunctionalUse`) == 1)) {
          stop(paste("Error! Invalid data for `harmonizedFunctionalUse`. Must be a string:", `harmonizedFunctionalUse`))
        }
        self$`harmonizedFunctionalUse` <- `harmonizedFunctionalUse`
      }
      if (!is.null(`probability`)) {
        self$`probability` <- `probability`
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
    #' @return PredictedFunctionalUseResponse as a base R list.
    #' @examples
    #' # convert array of PredictedFunctionalUseResponse (x) to a data frame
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
    #' Convert PredictedFunctionalUseResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      PredictedFunctionalUseResponseObject <- list()
      if (!is.null(self$`id`)) {
        PredictedFunctionalUseResponseObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`cichemId`)) {
        PredictedFunctionalUseResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`harmonizedFunctionalUse`)) {
        PredictedFunctionalUseResponseObject[["harmonizedFunctionalUse"]] <-
          self$`harmonizedFunctionalUse`
      }
      if (!is.null(self$`probability`)) {
        PredictedFunctionalUseResponseObject[["probability"]] <-
          self$`probability`
      }
      if (!is.null(self$`exportDate`)) {
        PredictedFunctionalUseResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        PredictedFunctionalUseResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      return(PredictedFunctionalUseResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of PredictedFunctionalUseResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of PredictedFunctionalUseResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`cichemId`)) {
        self$`cichemId` <- this_object$`cichemId`
      }
      if (!is.null(this_object$`harmonizedFunctionalUse`)) {
        self$`harmonizedFunctionalUse` <- this_object$`harmonizedFunctionalUse`
      }
      if (!is.null(this_object$`probability`)) {
        self$`probability` <- this_object$`probability`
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
    #' @return PredictedFunctionalUseResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of PredictedFunctionalUseResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of PredictedFunctionalUseResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`cichemId` <- this_object$`cichemId`
      self$`harmonizedFunctionalUse` <- this_object$`harmonizedFunctionalUse`
      self$`probability` <- this_object$`probability`
      self$`exportDate` <- this_object$`exportDate`
      self$`dataVersion` <- this_object$`dataVersion`
      self
    },

    #' @description
    #' Validate JSON input with respect to PredictedFunctionalUseResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for PredictedFunctionalUseResponse: the required field `id` is missing."))
      }
      # check the required field `cichemId`
      if (!is.null(input_json$`cichemId`)) {
        if (!(is.character(input_json$`cichemId`) && length(input_json$`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", input_json$`cichemId`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for PredictedFunctionalUseResponse: the required field `cichemId` is missing."))
      }
      # check the required field `exportDate`
      if (!is.null(input_json$`exportDate`)) {
        if (!(is.character(input_json$`exportDate`) && length(input_json$`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", input_json$`exportDate`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for PredictedFunctionalUseResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for PredictedFunctionalUseResponse: the required field `dataVersion` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of PredictedFunctionalUseResponse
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
# PredictedFunctionalUseResponse$unlock()
#
## Below is an example to define the print function
# PredictedFunctionalUseResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# PredictedFunctionalUseResponse$lock()

