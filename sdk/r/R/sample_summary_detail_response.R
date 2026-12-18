#' Create a new SampleSummaryDetailResponse
#'
#' @description
#' Sample summary detailed response with all available fields
#'
#' @docType class
#' @title SampleSummaryDetailResponse
#' @description SampleSummaryDetailResponse Class
#' @format An \code{R6Class} generator object
#' @field id Unique identifier integer
#' @field cichemId Chemical identifier character
#' @field dtxsid DSSTox substance identifier character
#' @field reportedChemicalName Reported chemical name character [optional]
#' @field reportedCasrn Reported CASRN character [optional]
#' @field reportedMedium Reported medium character [optional]
#' @field reportedSpecies Reported species character [optional]
#' @field harmonizedMedium Harmonized medium classification character [optional]
#' @field detectionCount Number of detections integer [optional]
#' @field measurementCount Number of measurements integer [optional]
#' @field fullSourceName Full source name character [optional]
#' @field shortSourceName Short source name character [optional]
#' @field sourceDescription Source description character [optional]
#' @field exportDate Export timestamp character
#' @field dataVersion Data version character
#' @field projection  character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
SampleSummaryDetailResponse <- R6::R6Class(
  "SampleSummaryDetailResponse",
  public = list(
    `id` = NULL,
    `cichemId` = NULL,
    `dtxsid` = NULL,
    `reportedChemicalName` = NULL,
    `reportedCasrn` = NULL,
    `reportedMedium` = NULL,
    `reportedSpecies` = NULL,
    `harmonizedMedium` = NULL,
    `detectionCount` = NULL,
    `measurementCount` = NULL,
    `fullSourceName` = NULL,
    `shortSourceName` = NULL,
    `sourceDescription` = NULL,
    `exportDate` = NULL,
    `dataVersion` = NULL,
    `projection` = NULL,

    #' @description
    #' Initialize a new SampleSummaryDetailResponse class.
    #'
    #' @param id Unique identifier
    #' @param cichemId Chemical identifier
    #' @param dtxsid DSSTox substance identifier
    #' @param exportDate Export timestamp
    #' @param dataVersion Data version
    #' @param projection projection
    #' @param reportedChemicalName Reported chemical name
    #' @param reportedCasrn Reported CASRN
    #' @param reportedMedium Reported medium
    #' @param reportedSpecies Reported species
    #' @param harmonizedMedium Harmonized medium classification
    #' @param detectionCount Number of detections
    #' @param measurementCount Number of measurements
    #' @param fullSourceName Full source name
    #' @param shortSourceName Short source name
    #' @param sourceDescription Source description
    #' @param ... Other optional arguments.
    initialize = function(`id`, `cichemId`, `dtxsid`, `exportDate`, `dataVersion`, `projection`, `reportedChemicalName` = NULL, `reportedCasrn` = NULL, `reportedMedium` = NULL, `reportedSpecies` = NULL, `harmonizedMedium` = NULL, `detectionCount` = NULL, `measurementCount` = NULL, `fullSourceName` = NULL, `shortSourceName` = NULL, `sourceDescription` = NULL, ...) {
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
      if (!missing(`dtxsid`)) {
        if (!(is.character(`dtxsid`) && length(`dtxsid`) == 1)) {
          stop(paste("Error! Invalid data for `dtxsid`. Must be a string:", `dtxsid`))
        }
        self$`dtxsid` <- `dtxsid`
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
        if (!(`projection` %in% c("detail"))) {
          stop(paste("Error! \"", `projection`, "\" cannot be assigned to `projection`. Must be \"detail\".", sep = ""))
        }
        if (!(is.character(`projection`) && length(`projection`) == 1)) {
          stop(paste("Error! Invalid data for `projection`. Must be a string:", `projection`))
        }
        self$`projection` <- `projection`
      }
      if (!is.null(`reportedChemicalName`)) {
        if (!(is.character(`reportedChemicalName`) && length(`reportedChemicalName`) == 1)) {
          stop(paste("Error! Invalid data for `reportedChemicalName`. Must be a string:", `reportedChemicalName`))
        }
        self$`reportedChemicalName` <- `reportedChemicalName`
      }
      if (!is.null(`reportedCasrn`)) {
        if (!(is.character(`reportedCasrn`) && length(`reportedCasrn`) == 1)) {
          stop(paste("Error! Invalid data for `reportedCasrn`. Must be a string:", `reportedCasrn`))
        }
        self$`reportedCasrn` <- `reportedCasrn`
      }
      if (!is.null(`reportedMedium`)) {
        if (!(is.character(`reportedMedium`) && length(`reportedMedium`) == 1)) {
          stop(paste("Error! Invalid data for `reportedMedium`. Must be a string:", `reportedMedium`))
        }
        self$`reportedMedium` <- `reportedMedium`
      }
      if (!is.null(`reportedSpecies`)) {
        if (!(is.character(`reportedSpecies`) && length(`reportedSpecies`) == 1)) {
          stop(paste("Error! Invalid data for `reportedSpecies`. Must be a string:", `reportedSpecies`))
        }
        self$`reportedSpecies` <- `reportedSpecies`
      }
      if (!is.null(`harmonizedMedium`)) {
        if (!(is.character(`harmonizedMedium`) && length(`harmonizedMedium`) == 1)) {
          stop(paste("Error! Invalid data for `harmonizedMedium`. Must be a string:", `harmonizedMedium`))
        }
        self$`harmonizedMedium` <- `harmonizedMedium`
      }
      if (!is.null(`detectionCount`)) {
        if (!(is.numeric(`detectionCount`) && length(`detectionCount`) == 1)) {
          stop(paste("Error! Invalid data for `detectionCount`. Must be an integer:", `detectionCount`))
        }
        self$`detectionCount` <- `detectionCount`
      }
      if (!is.null(`measurementCount`)) {
        if (!(is.numeric(`measurementCount`) && length(`measurementCount`) == 1)) {
          stop(paste("Error! Invalid data for `measurementCount`. Must be an integer:", `measurementCount`))
        }
        self$`measurementCount` <- `measurementCount`
      }
      if (!is.null(`fullSourceName`)) {
        if (!(is.character(`fullSourceName`) && length(`fullSourceName`) == 1)) {
          stop(paste("Error! Invalid data for `fullSourceName`. Must be a string:", `fullSourceName`))
        }
        self$`fullSourceName` <- `fullSourceName`
      }
      if (!is.null(`shortSourceName`)) {
        if (!(is.character(`shortSourceName`) && length(`shortSourceName`) == 1)) {
          stop(paste("Error! Invalid data for `shortSourceName`. Must be a string:", `shortSourceName`))
        }
        self$`shortSourceName` <- `shortSourceName`
      }
      if (!is.null(`sourceDescription`)) {
        if (!(is.character(`sourceDescription`) && length(`sourceDescription`) == 1)) {
          stop(paste("Error! Invalid data for `sourceDescription`. Must be a string:", `sourceDescription`))
        }
        self$`sourceDescription` <- `sourceDescription`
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
    #' @return SampleSummaryDetailResponse as a base R list.
    #' @examples
    #' # convert array of SampleSummaryDetailResponse (x) to a data frame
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
    #' Convert SampleSummaryDetailResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      SampleSummaryDetailResponseObject <- list()
      if (!is.null(self$`id`)) {
        SampleSummaryDetailResponseObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`cichemId`)) {
        SampleSummaryDetailResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`dtxsid`)) {
        SampleSummaryDetailResponseObject[["dtxsid"]] <-
          self$`dtxsid`
      }
      if (!is.null(self$`reportedChemicalName`)) {
        SampleSummaryDetailResponseObject[["reportedChemicalName"]] <-
          self$`reportedChemicalName`
      }
      if (!is.null(self$`reportedCasrn`)) {
        SampleSummaryDetailResponseObject[["reportedCasrn"]] <-
          self$`reportedCasrn`
      }
      if (!is.null(self$`reportedMedium`)) {
        SampleSummaryDetailResponseObject[["reportedMedium"]] <-
          self$`reportedMedium`
      }
      if (!is.null(self$`reportedSpecies`)) {
        SampleSummaryDetailResponseObject[["reportedSpecies"]] <-
          self$`reportedSpecies`
      }
      if (!is.null(self$`harmonizedMedium`)) {
        SampleSummaryDetailResponseObject[["harmonizedMedium"]] <-
          self$`harmonizedMedium`
      }
      if (!is.null(self$`detectionCount`)) {
        SampleSummaryDetailResponseObject[["detectionCount"]] <-
          self$`detectionCount`
      }
      if (!is.null(self$`measurementCount`)) {
        SampleSummaryDetailResponseObject[["measurementCount"]] <-
          self$`measurementCount`
      }
      if (!is.null(self$`fullSourceName`)) {
        SampleSummaryDetailResponseObject[["fullSourceName"]] <-
          self$`fullSourceName`
      }
      if (!is.null(self$`shortSourceName`)) {
        SampleSummaryDetailResponseObject[["shortSourceName"]] <-
          self$`shortSourceName`
      }
      if (!is.null(self$`sourceDescription`)) {
        SampleSummaryDetailResponseObject[["sourceDescription"]] <-
          self$`sourceDescription`
      }
      if (!is.null(self$`exportDate`)) {
        SampleSummaryDetailResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        SampleSummaryDetailResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      if (!is.null(self$`projection`)) {
        SampleSummaryDetailResponseObject[["projection"]] <-
          self$`projection`
      }
      return(SampleSummaryDetailResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of SampleSummaryDetailResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of SampleSummaryDetailResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`cichemId`)) {
        self$`cichemId` <- this_object$`cichemId`
      }
      if (!is.null(this_object$`dtxsid`)) {
        self$`dtxsid` <- this_object$`dtxsid`
      }
      if (!is.null(this_object$`reportedChemicalName`)) {
        self$`reportedChemicalName` <- this_object$`reportedChemicalName`
      }
      if (!is.null(this_object$`reportedCasrn`)) {
        self$`reportedCasrn` <- this_object$`reportedCasrn`
      }
      if (!is.null(this_object$`reportedMedium`)) {
        self$`reportedMedium` <- this_object$`reportedMedium`
      }
      if (!is.null(this_object$`reportedSpecies`)) {
        self$`reportedSpecies` <- this_object$`reportedSpecies`
      }
      if (!is.null(this_object$`harmonizedMedium`)) {
        self$`harmonizedMedium` <- this_object$`harmonizedMedium`
      }
      if (!is.null(this_object$`detectionCount`)) {
        self$`detectionCount` <- this_object$`detectionCount`
      }
      if (!is.null(this_object$`measurementCount`)) {
        self$`measurementCount` <- this_object$`measurementCount`
      }
      if (!is.null(this_object$`fullSourceName`)) {
        self$`fullSourceName` <- this_object$`fullSourceName`
      }
      if (!is.null(this_object$`shortSourceName`)) {
        self$`shortSourceName` <- this_object$`shortSourceName`
      }
      if (!is.null(this_object$`sourceDescription`)) {
        self$`sourceDescription` <- this_object$`sourceDescription`
      }
      if (!is.null(this_object$`exportDate`)) {
        self$`exportDate` <- this_object$`exportDate`
      }
      if (!is.null(this_object$`dataVersion`)) {
        self$`dataVersion` <- this_object$`dataVersion`
      }
      if (!is.null(this_object$`projection`)) {
        if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("detail"))) {
          stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"detail\".", sep = ""))
        }
        self$`projection` <- this_object$`projection`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return SampleSummaryDetailResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of SampleSummaryDetailResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of SampleSummaryDetailResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`cichemId` <- this_object$`cichemId`
      self$`dtxsid` <- this_object$`dtxsid`
      self$`reportedChemicalName` <- this_object$`reportedChemicalName`
      self$`reportedCasrn` <- this_object$`reportedCasrn`
      self$`reportedMedium` <- this_object$`reportedMedium`
      self$`reportedSpecies` <- this_object$`reportedSpecies`
      self$`harmonizedMedium` <- this_object$`harmonizedMedium`
      self$`detectionCount` <- this_object$`detectionCount`
      self$`measurementCount` <- this_object$`measurementCount`
      self$`fullSourceName` <- this_object$`fullSourceName`
      self$`shortSourceName` <- this_object$`shortSourceName`
      self$`sourceDescription` <- this_object$`sourceDescription`
      self$`exportDate` <- this_object$`exportDate`
      self$`dataVersion` <- this_object$`dataVersion`
      if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("detail"))) {
        stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"detail\".", sep = ""))
      }
      self$`projection` <- this_object$`projection`
      self
    },

    #' @description
    #' Validate JSON input with respect to SampleSummaryDetailResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for SampleSummaryDetailResponse: the required field `id` is missing."))
      }
      # check the required field `cichemId`
      if (!is.null(input_json$`cichemId`)) {
        if (!(is.character(input_json$`cichemId`) && length(input_json$`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", input_json$`cichemId`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for SampleSummaryDetailResponse: the required field `cichemId` is missing."))
      }
      # check the required field `dtxsid`
      if (!is.null(input_json$`dtxsid`)) {
        if (!(is.character(input_json$`dtxsid`) && length(input_json$`dtxsid`) == 1)) {
          stop(paste("Error! Invalid data for `dtxsid`. Must be a string:", input_json$`dtxsid`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for SampleSummaryDetailResponse: the required field `dtxsid` is missing."))
      }
      # check the required field `exportDate`
      if (!is.null(input_json$`exportDate`)) {
        if (!(is.character(input_json$`exportDate`) && length(input_json$`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", input_json$`exportDate`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for SampleSummaryDetailResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for SampleSummaryDetailResponse: the required field `dataVersion` is missing."))
      }
      # check the required field `projection`
      if (!is.null(input_json$`projection`)) {
        if (!(is.character(input_json$`projection`) && length(input_json$`projection`) == 1)) {
          stop(paste("Error! Invalid data for `projection`. Must be a string:", input_json$`projection`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for SampleSummaryDetailResponse: the required field `projection` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of SampleSummaryDetailResponse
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

      # check if the required `dtxsid` is null
      if (is.null(self$`dtxsid`)) {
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

      # check if the required `dtxsid` is null
      if (is.null(self$`dtxsid`)) {
        invalid_fields["dtxsid"] <- "Non-nullable required field `dtxsid` cannot be null."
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
# SampleSummaryDetailResponse$unlock()
#
## Below is an example to define the print function
# SampleSummaryDetailResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# SampleSummaryDetailResponse$lock()

