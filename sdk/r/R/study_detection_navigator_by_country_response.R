#' Create a new StudyDetectionNavigatorByCountryResponse
#'
#' @description
#' Study detections aggregated by country and medium for Navigator group population analysis
#'
#' @docType class
#' @title StudyDetectionNavigatorByCountryResponse
#' @description StudyDetectionNavigatorByCountryResponse Class
#' @format An \code{R6Class} generator object
#' @field cichemId Chemical identifier character
#' @field harmonizedMedium Harmonized medium classification character [optional]
#' @field country Country name for grouping character [optional]
#' @field nStudies Count of distinct studies integer [optional]
#' @field projection  character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
StudyDetectionNavigatorByCountryResponse <- R6::R6Class(
  "StudyDetectionNavigatorByCountryResponse",
  public = list(
    `cichemId` = NULL,
    `harmonizedMedium` = NULL,
    `country` = NULL,
    `nStudies` = NULL,
    `projection` = NULL,

    #' @description
    #' Initialize a new StudyDetectionNavigatorByCountryResponse class.
    #'
    #' @param cichemId Chemical identifier
    #' @param projection projection
    #' @param harmonizedMedium Harmonized medium classification
    #' @param country Country name for grouping
    #' @param nStudies Count of distinct studies
    #' @param ... Other optional arguments.
    initialize = function(`cichemId`, `projection`, `harmonizedMedium` = NULL, `country` = NULL, `nStudies` = NULL, ...) {
      if (!missing(`cichemId`)) {
        if (!(is.character(`cichemId`) && length(`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", `cichemId`))
        }
        self$`cichemId` <- `cichemId`
      }
      if (!missing(`projection`)) {
        if (!(`projection` %in% c("cipher-grp-pop-by-country"))) {
          stop(paste("Error! \"", `projection`, "\" cannot be assigned to `projection`. Must be \"cipher-grp-pop-by-country\".", sep = ""))
        }
        if (!(is.character(`projection`) && length(`projection`) == 1)) {
          stop(paste("Error! Invalid data for `projection`. Must be a string:", `projection`))
        }
        self$`projection` <- `projection`
      }
      if (!is.null(`harmonizedMedium`)) {
        if (!(is.character(`harmonizedMedium`) && length(`harmonizedMedium`) == 1)) {
          stop(paste("Error! Invalid data for `harmonizedMedium`. Must be a string:", `harmonizedMedium`))
        }
        self$`harmonizedMedium` <- `harmonizedMedium`
      }
      if (!is.null(`country`)) {
        if (!(is.character(`country`) && length(`country`) == 1)) {
          stop(paste("Error! Invalid data for `country`. Must be a string:", `country`))
        }
        self$`country` <- `country`
      }
      if (!is.null(`nStudies`)) {
        if (!(is.numeric(`nStudies`) && length(`nStudies`) == 1)) {
          stop(paste("Error! Invalid data for `nStudies`. Must be an integer:", `nStudies`))
        }
        self$`nStudies` <- `nStudies`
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
    #' @return StudyDetectionNavigatorByCountryResponse as a base R list.
    #' @examples
    #' # convert array of StudyDetectionNavigatorByCountryResponse (x) to a data frame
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
    #' Convert StudyDetectionNavigatorByCountryResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      StudyDetectionNavigatorByCountryResponseObject <- list()
      if (!is.null(self$`cichemId`)) {
        StudyDetectionNavigatorByCountryResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`harmonizedMedium`)) {
        StudyDetectionNavigatorByCountryResponseObject[["harmonizedMedium"]] <-
          self$`harmonizedMedium`
      }
      if (!is.null(self$`country`)) {
        StudyDetectionNavigatorByCountryResponseObject[["country"]] <-
          self$`country`
      }
      if (!is.null(self$`nStudies`)) {
        StudyDetectionNavigatorByCountryResponseObject[["nStudies"]] <-
          self$`nStudies`
      }
      if (!is.null(self$`projection`)) {
        StudyDetectionNavigatorByCountryResponseObject[["projection"]] <-
          self$`projection`
      }
      return(StudyDetectionNavigatorByCountryResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of StudyDetectionNavigatorByCountryResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of StudyDetectionNavigatorByCountryResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`cichemId`)) {
        self$`cichemId` <- this_object$`cichemId`
      }
      if (!is.null(this_object$`harmonizedMedium`)) {
        self$`harmonizedMedium` <- this_object$`harmonizedMedium`
      }
      if (!is.null(this_object$`country`)) {
        self$`country` <- this_object$`country`
      }
      if (!is.null(this_object$`nStudies`)) {
        self$`nStudies` <- this_object$`nStudies`
      }
      if (!is.null(this_object$`projection`)) {
        if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("cipher-grp-pop-by-country"))) {
          stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"cipher-grp-pop-by-country\".", sep = ""))
        }
        self$`projection` <- this_object$`projection`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return StudyDetectionNavigatorByCountryResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of StudyDetectionNavigatorByCountryResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of StudyDetectionNavigatorByCountryResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`cichemId` <- this_object$`cichemId`
      self$`harmonizedMedium` <- this_object$`harmonizedMedium`
      self$`country` <- this_object$`country`
      self$`nStudies` <- this_object$`nStudies`
      if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("cipher-grp-pop-by-country"))) {
        stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"cipher-grp-pop-by-country\".", sep = ""))
      }
      self$`projection` <- this_object$`projection`
      self
    },

    #' @description
    #' Validate JSON input with respect to StudyDetectionNavigatorByCountryResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for StudyDetectionNavigatorByCountryResponse: the required field `cichemId` is missing."))
      }
      # check the required field `projection`
      if (!is.null(input_json$`projection`)) {
        if (!(is.character(input_json$`projection`) && length(input_json$`projection`) == 1)) {
          stop(paste("Error! Invalid data for `projection`. Must be a string:", input_json$`projection`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for StudyDetectionNavigatorByCountryResponse: the required field `projection` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of StudyDetectionNavigatorByCountryResponse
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
      # check if the required `cichemId` is null
      if (is.null(self$`cichemId`)) {
        invalid_fields["cichemId"] <- "Non-nullable required field `cichemId` cannot be null."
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
# StudyDetectionNavigatorByCountryResponse$unlock()
#
## Below is an example to define the print function
# StudyDetectionNavigatorByCountryResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# StudyDetectionNavigatorByCountryResponse$lock()

