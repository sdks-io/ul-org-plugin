#' Create a new IntakeInferenceFullResponse
#'
#' @description
#' Exposures inferred from biomonitoring
#'
#' @docType class
#' @title IntakeInferenceFullResponse
#' @description IntakeInferenceFullResponse Class
#' @format An \code{R6Class} generator object
#' @field id Table primary key integer
#' @field dtxsid EPA DSSTox Substance Identifier character
#' @field cichemId Chemical Insights Chemical Identifier character
#' @field p2_5 Lower (2.5 percentile) credible interval on median exposure prediction numeric [optional]
#' @field p50 Median exposure prediction numeric [optional]
#' @field p97_5 Upper (97.5 percentile) credible interval on median exposure prediction numeric [optional]
#' @field demographic Cohort associated with prediction character [optional]
#' @field method Exposure prediction method character [optional]
#' @field fullName Full name of exposure prediction method character [optional]
#' @field year Year of publication character [optional]
#' @field reference Publication associated with prediction character [optional]
#' @field doi DOI of publication character [optional]
#' @field units Metric units character [optional]
#' @field demographicPercentile Percentile of inference for chemical within demographic numeric [optional]
#' @field demographicRank Rank of the exposure for the chemical within demographic integer [optional]
#' @field exportDate Date exported from database character
#' @field dataVersion Database version character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
IntakeInferenceFullResponse <- R6::R6Class(
  "IntakeInferenceFullResponse",
  public = list(
    `id` = NULL,
    `dtxsid` = NULL,
    `cichemId` = NULL,
    `p2_5` = NULL,
    `p50` = NULL,
    `p97_5` = NULL,
    `demographic` = NULL,
    `method` = NULL,
    `fullName` = NULL,
    `year` = NULL,
    `reference` = NULL,
    `doi` = NULL,
    `units` = NULL,
    `demographicPercentile` = NULL,
    `demographicRank` = NULL,
    `exportDate` = NULL,
    `dataVersion` = NULL,

    #' @description
    #' Initialize a new IntakeInferenceFullResponse class.
    #'
    #' @param id Table primary key
    #' @param dtxsid EPA DSSTox Substance Identifier
    #' @param cichemId Chemical Insights Chemical Identifier
    #' @param exportDate Date exported from database
    #' @param dataVersion Database version
    #' @param p2_5 Lower (2.5 percentile) credible interval on median exposure prediction
    #' @param p50 Median exposure prediction
    #' @param p97_5 Upper (97.5 percentile) credible interval on median exposure prediction
    #' @param demographic Cohort associated with prediction
    #' @param method Exposure prediction method
    #' @param fullName Full name of exposure prediction method
    #' @param year Year of publication
    #' @param reference Publication associated with prediction
    #' @param doi DOI of publication
    #' @param units Metric units
    #' @param demographicPercentile Percentile of inference for chemical within demographic
    #' @param demographicRank Rank of the exposure for the chemical within demographic
    #' @param ... Other optional arguments.
    initialize = function(`id`, `dtxsid`, `cichemId`, `exportDate`, `dataVersion`, `p2_5` = NULL, `p50` = NULL, `p97_5` = NULL, `demographic` = NULL, `method` = NULL, `fullName` = NULL, `year` = NULL, `reference` = NULL, `doi` = NULL, `units` = NULL, `demographicPercentile` = NULL, `demographicRank` = NULL, ...) {
      if (!missing(`id`)) {
        if (!(is.numeric(`id`) && length(`id`) == 1)) {
          stop(paste("Error! Invalid data for `id`. Must be an integer:", `id`))
        }
        self$`id` <- `id`
      }
      if (!missing(`dtxsid`)) {
        if (!(is.character(`dtxsid`) && length(`dtxsid`) == 1)) {
          stop(paste("Error! Invalid data for `dtxsid`. Must be a string:", `dtxsid`))
        }
        self$`dtxsid` <- `dtxsid`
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
      if (!is.null(`p2_5`)) {
        if (!(is.numeric(`p2_5`) && length(`p2_5`) == 1)) {
          stop(paste("Error! Invalid data for `p2_5`. Must be a number:", `p2_5`))
        }
        self$`p2_5` <- `p2_5`
      }
      if (!is.null(`p50`)) {
        if (!(is.numeric(`p50`) && length(`p50`) == 1)) {
          stop(paste("Error! Invalid data for `p50`. Must be a number:", `p50`))
        }
        self$`p50` <- `p50`
      }
      if (!is.null(`p97_5`)) {
        if (!(is.numeric(`p97_5`) && length(`p97_5`) == 1)) {
          stop(paste("Error! Invalid data for `p97_5`. Must be a number:", `p97_5`))
        }
        self$`p97_5` <- `p97_5`
      }
      if (!is.null(`demographic`)) {
        if (!(is.character(`demographic`) && length(`demographic`) == 1)) {
          stop(paste("Error! Invalid data for `demographic`. Must be a string:", `demographic`))
        }
        self$`demographic` <- `demographic`
      }
      if (!is.null(`method`)) {
        if (!(is.character(`method`) && length(`method`) == 1)) {
          stop(paste("Error! Invalid data for `method`. Must be a string:", `method`))
        }
        self$`method` <- `method`
      }
      if (!is.null(`fullName`)) {
        if (!(is.character(`fullName`) && length(`fullName`) == 1)) {
          stop(paste("Error! Invalid data for `fullName`. Must be a string:", `fullName`))
        }
        self$`fullName` <- `fullName`
      }
      if (!is.null(`year`)) {
        if (!(is.character(`year`) && length(`year`) == 1)) {
          stop(paste("Error! Invalid data for `year`. Must be a string:", `year`))
        }
        self$`year` <- `year`
      }
      if (!is.null(`reference`)) {
        if (!(is.character(`reference`) && length(`reference`) == 1)) {
          stop(paste("Error! Invalid data for `reference`. Must be a string:", `reference`))
        }
        self$`reference` <- `reference`
      }
      if (!is.null(`doi`)) {
        if (!(is.character(`doi`) && length(`doi`) == 1)) {
          stop(paste("Error! Invalid data for `doi`. Must be a string:", `doi`))
        }
        self$`doi` <- `doi`
      }
      if (!is.null(`units`)) {
        if (!(is.character(`units`) && length(`units`) == 1)) {
          stop(paste("Error! Invalid data for `units`. Must be a string:", `units`))
        }
        self$`units` <- `units`
      }
      if (!is.null(`demographicPercentile`)) {
        self$`demographicPercentile` <- `demographicPercentile`
      }
      if (!is.null(`demographicRank`)) {
        if (!(is.numeric(`demographicRank`) && length(`demographicRank`) == 1)) {
          stop(paste("Error! Invalid data for `demographicRank`. Must be an integer:", `demographicRank`))
        }
        self$`demographicRank` <- `demographicRank`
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
    #' @return IntakeInferenceFullResponse as a base R list.
    #' @examples
    #' # convert array of IntakeInferenceFullResponse (x) to a data frame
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
    #' Convert IntakeInferenceFullResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      IntakeInferenceFullResponseObject <- list()
      if (!is.null(self$`id`)) {
        IntakeInferenceFullResponseObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`dtxsid`)) {
        IntakeInferenceFullResponseObject[["dtxsid"]] <-
          self$`dtxsid`
      }
      if (!is.null(self$`cichemId`)) {
        IntakeInferenceFullResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`p2_5`)) {
        IntakeInferenceFullResponseObject[["p2_5"]] <-
          self$`p2_5`
      }
      if (!is.null(self$`p50`)) {
        IntakeInferenceFullResponseObject[["p50"]] <-
          self$`p50`
      }
      if (!is.null(self$`p97_5`)) {
        IntakeInferenceFullResponseObject[["p97_5"]] <-
          self$`p97_5`
      }
      if (!is.null(self$`demographic`)) {
        IntakeInferenceFullResponseObject[["demographic"]] <-
          self$`demographic`
      }
      if (!is.null(self$`method`)) {
        IntakeInferenceFullResponseObject[["method"]] <-
          self$`method`
      }
      if (!is.null(self$`fullName`)) {
        IntakeInferenceFullResponseObject[["fullName"]] <-
          self$`fullName`
      }
      if (!is.null(self$`year`)) {
        IntakeInferenceFullResponseObject[["year"]] <-
          self$`year`
      }
      if (!is.null(self$`reference`)) {
        IntakeInferenceFullResponseObject[["reference"]] <-
          self$`reference`
      }
      if (!is.null(self$`doi`)) {
        IntakeInferenceFullResponseObject[["doi"]] <-
          self$`doi`
      }
      if (!is.null(self$`units`)) {
        IntakeInferenceFullResponseObject[["units"]] <-
          self$`units`
      }
      if (!is.null(self$`demographicPercentile`)) {
        IntakeInferenceFullResponseObject[["demographicPercentile"]] <-
          self$`demographicPercentile`
      }
      if (!is.null(self$`demographicRank`)) {
        IntakeInferenceFullResponseObject[["demographicRank"]] <-
          self$`demographicRank`
      }
      if (!is.null(self$`exportDate`)) {
        IntakeInferenceFullResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        IntakeInferenceFullResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      return(IntakeInferenceFullResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of IntakeInferenceFullResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of IntakeInferenceFullResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`dtxsid`)) {
        self$`dtxsid` <- this_object$`dtxsid`
      }
      if (!is.null(this_object$`cichemId`)) {
        self$`cichemId` <- this_object$`cichemId`
      }
      if (!is.null(this_object$`p2_5`)) {
        self$`p2_5` <- this_object$`p2_5`
      }
      if (!is.null(this_object$`p50`)) {
        self$`p50` <- this_object$`p50`
      }
      if (!is.null(this_object$`p97_5`)) {
        self$`p97_5` <- this_object$`p97_5`
      }
      if (!is.null(this_object$`demographic`)) {
        self$`demographic` <- this_object$`demographic`
      }
      if (!is.null(this_object$`method`)) {
        self$`method` <- this_object$`method`
      }
      if (!is.null(this_object$`fullName`)) {
        self$`fullName` <- this_object$`fullName`
      }
      if (!is.null(this_object$`year`)) {
        self$`year` <- this_object$`year`
      }
      if (!is.null(this_object$`reference`)) {
        self$`reference` <- this_object$`reference`
      }
      if (!is.null(this_object$`doi`)) {
        self$`doi` <- this_object$`doi`
      }
      if (!is.null(this_object$`units`)) {
        self$`units` <- this_object$`units`
      }
      if (!is.null(this_object$`demographicPercentile`)) {
        self$`demographicPercentile` <- this_object$`demographicPercentile`
      }
      if (!is.null(this_object$`demographicRank`)) {
        self$`demographicRank` <- this_object$`demographicRank`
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
    #' @return IntakeInferenceFullResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of IntakeInferenceFullResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of IntakeInferenceFullResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`dtxsid` <- this_object$`dtxsid`
      self$`cichemId` <- this_object$`cichemId`
      self$`p2_5` <- this_object$`p2_5`
      self$`p50` <- this_object$`p50`
      self$`p97_5` <- this_object$`p97_5`
      self$`demographic` <- this_object$`demographic`
      self$`method` <- this_object$`method`
      self$`fullName` <- this_object$`fullName`
      self$`year` <- this_object$`year`
      self$`reference` <- this_object$`reference`
      self$`doi` <- this_object$`doi`
      self$`units` <- this_object$`units`
      self$`demographicPercentile` <- this_object$`demographicPercentile`
      self$`demographicRank` <- this_object$`demographicRank`
      self$`exportDate` <- this_object$`exportDate`
      self$`dataVersion` <- this_object$`dataVersion`
      self
    },

    #' @description
    #' Validate JSON input with respect to IntakeInferenceFullResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for IntakeInferenceFullResponse: the required field `id` is missing."))
      }
      # check the required field `dtxsid`
      if (!is.null(input_json$`dtxsid`)) {
        if (!(is.character(input_json$`dtxsid`) && length(input_json$`dtxsid`) == 1)) {
          stop(paste("Error! Invalid data for `dtxsid`. Must be a string:", input_json$`dtxsid`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for IntakeInferenceFullResponse: the required field `dtxsid` is missing."))
      }
      # check the required field `cichemId`
      if (!is.null(input_json$`cichemId`)) {
        if (!(is.character(input_json$`cichemId`) && length(input_json$`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", input_json$`cichemId`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for IntakeInferenceFullResponse: the required field `cichemId` is missing."))
      }
      # check the required field `exportDate`
      if (!is.null(input_json$`exportDate`)) {
        if (!(is.character(input_json$`exportDate`) && length(input_json$`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", input_json$`exportDate`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for IntakeInferenceFullResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for IntakeInferenceFullResponse: the required field `dataVersion` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of IntakeInferenceFullResponse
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

      # check if the required `dtxsid` is null
      if (is.null(self$`dtxsid`)) {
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

      # check if the required `dtxsid` is null
      if (is.null(self$`dtxsid`)) {
        invalid_fields["dtxsid"] <- "Non-nullable required field `dtxsid` cannot be null."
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
# IntakeInferenceFullResponse$unlock()
#
## Below is an example to define the print function
# IntakeInferenceFullResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# IntakeInferenceFullResponse$lock()

