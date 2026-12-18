#' Create a new PredictedEmissionDetailResponse
#'
#' @description
#' Detailed response for predicted emission data with all available fields
#'
#' @docType class
#' @title PredictedEmissionDetailResponse
#' @description PredictedEmissionDetailResponse Class
#' @format An \code{R6Class} generator object
#' @field id Predicted emission record ID integer
#' @field cichemId Chemical identifier character
#' @field dtxsid DSSTox substance identifier character
#' @field reportedChemicalName Reported chemical name character [optional]
#' @field reportedChemicalId Reported chemical identifier from source character [optional]
#' @field compartmentActivity Compartment and activity type character [optional]
#' @field predictedAmount Predicted emission amount numeric [optional]
#' @field units Units of measurement character [optional]
#' @field predictedAmountKg Predicted emission amount normalized to kilograms numeric [optional]
#' @field countryRegion Country or region character [optional]
#' @field sourceName Data source name character [optional]
#' @field shortName Short source name character [optional]
#' @field sourceType Source type classification character [optional]
#' @field description Source description character [optional]
#' @field link Source reference link character [optional]
#' @field exportDate Export date of the data character
#' @field dataVersion Data version character
#' @field projection  character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
PredictedEmissionDetailResponse <- R6::R6Class(
  "PredictedEmissionDetailResponse",
  public = list(
    `id` = NULL,
    `cichemId` = NULL,
    `dtxsid` = NULL,
    `reportedChemicalName` = NULL,
    `reportedChemicalId` = NULL,
    `compartmentActivity` = NULL,
    `predictedAmount` = NULL,
    `units` = NULL,
    `predictedAmountKg` = NULL,
    `countryRegion` = NULL,
    `sourceName` = NULL,
    `shortName` = NULL,
    `sourceType` = NULL,
    `description` = NULL,
    `link` = NULL,
    `exportDate` = NULL,
    `dataVersion` = NULL,
    `projection` = NULL,

    #' @description
    #' Initialize a new PredictedEmissionDetailResponse class.
    #'
    #' @param id Predicted emission record ID
    #' @param cichemId Chemical identifier
    #' @param dtxsid DSSTox substance identifier
    #' @param exportDate Export date of the data
    #' @param dataVersion Data version
    #' @param projection projection
    #' @param reportedChemicalName Reported chemical name
    #' @param reportedChemicalId Reported chemical identifier from source
    #' @param compartmentActivity Compartment and activity type
    #' @param predictedAmount Predicted emission amount
    #' @param units Units of measurement
    #' @param predictedAmountKg Predicted emission amount normalized to kilograms
    #' @param countryRegion Country or region
    #' @param sourceName Data source name
    #' @param shortName Short source name
    #' @param sourceType Source type classification
    #' @param description Source description
    #' @param link Source reference link
    #' @param ... Other optional arguments.
    initialize = function(`id`, `cichemId`, `dtxsid`, `exportDate`, `dataVersion`, `projection`, `reportedChemicalName` = NULL, `reportedChemicalId` = NULL, `compartmentActivity` = NULL, `predictedAmount` = NULL, `units` = NULL, `predictedAmountKg` = NULL, `countryRegion` = NULL, `sourceName` = NULL, `shortName` = NULL, `sourceType` = NULL, `description` = NULL, `link` = NULL, ...) {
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
      if (!is.null(`reportedChemicalId`)) {
        if (!(is.character(`reportedChemicalId`) && length(`reportedChemicalId`) == 1)) {
          stop(paste("Error! Invalid data for `reportedChemicalId`. Must be a string:", `reportedChemicalId`))
        }
        self$`reportedChemicalId` <- `reportedChemicalId`
      }
      if (!is.null(`compartmentActivity`)) {
        if (!(is.character(`compartmentActivity`) && length(`compartmentActivity`) == 1)) {
          stop(paste("Error! Invalid data for `compartmentActivity`. Must be a string:", `compartmentActivity`))
        }
        self$`compartmentActivity` <- `compartmentActivity`
      }
      if (!is.null(`predictedAmount`)) {
        self$`predictedAmount` <- `predictedAmount`
      }
      if (!is.null(`units`)) {
        if (!(is.character(`units`) && length(`units`) == 1)) {
          stop(paste("Error! Invalid data for `units`. Must be a string:", `units`))
        }
        self$`units` <- `units`
      }
      if (!is.null(`predictedAmountKg`)) {
        self$`predictedAmountKg` <- `predictedAmountKg`
      }
      if (!is.null(`countryRegion`)) {
        if (!(is.character(`countryRegion`) && length(`countryRegion`) == 1)) {
          stop(paste("Error! Invalid data for `countryRegion`. Must be a string:", `countryRegion`))
        }
        self$`countryRegion` <- `countryRegion`
      }
      if (!is.null(`sourceName`)) {
        if (!(is.character(`sourceName`) && length(`sourceName`) == 1)) {
          stop(paste("Error! Invalid data for `sourceName`. Must be a string:", `sourceName`))
        }
        self$`sourceName` <- `sourceName`
      }
      if (!is.null(`shortName`)) {
        if (!(is.character(`shortName`) && length(`shortName`) == 1)) {
          stop(paste("Error! Invalid data for `shortName`. Must be a string:", `shortName`))
        }
        self$`shortName` <- `shortName`
      }
      if (!is.null(`sourceType`)) {
        if (!(is.character(`sourceType`) && length(`sourceType`) == 1)) {
          stop(paste("Error! Invalid data for `sourceType`. Must be a string:", `sourceType`))
        }
        self$`sourceType` <- `sourceType`
      }
      if (!is.null(`description`)) {
        if (!(is.character(`description`) && length(`description`) == 1)) {
          stop(paste("Error! Invalid data for `description`. Must be a string:", `description`))
        }
        self$`description` <- `description`
      }
      if (!is.null(`link`)) {
        if (!(is.character(`link`) && length(`link`) == 1)) {
          stop(paste("Error! Invalid data for `link`. Must be a string:", `link`))
        }
        self$`link` <- `link`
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
    #' @return PredictedEmissionDetailResponse as a base R list.
    #' @examples
    #' # convert array of PredictedEmissionDetailResponse (x) to a data frame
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
    #' Convert PredictedEmissionDetailResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      PredictedEmissionDetailResponseObject <- list()
      if (!is.null(self$`id`)) {
        PredictedEmissionDetailResponseObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`cichemId`)) {
        PredictedEmissionDetailResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`dtxsid`)) {
        PredictedEmissionDetailResponseObject[["dtxsid"]] <-
          self$`dtxsid`
      }
      if (!is.null(self$`reportedChemicalName`)) {
        PredictedEmissionDetailResponseObject[["reportedChemicalName"]] <-
          self$`reportedChemicalName`
      }
      if (!is.null(self$`reportedChemicalId`)) {
        PredictedEmissionDetailResponseObject[["reportedChemicalId"]] <-
          self$`reportedChemicalId`
      }
      if (!is.null(self$`compartmentActivity`)) {
        PredictedEmissionDetailResponseObject[["compartmentActivity"]] <-
          self$`compartmentActivity`
      }
      if (!is.null(self$`predictedAmount`)) {
        PredictedEmissionDetailResponseObject[["predictedAmount"]] <-
          self$`predictedAmount`
      }
      if (!is.null(self$`units`)) {
        PredictedEmissionDetailResponseObject[["units"]] <-
          self$`units`
      }
      if (!is.null(self$`predictedAmountKg`)) {
        PredictedEmissionDetailResponseObject[["predictedAmountKg"]] <-
          self$`predictedAmountKg`
      }
      if (!is.null(self$`countryRegion`)) {
        PredictedEmissionDetailResponseObject[["countryRegion"]] <-
          self$`countryRegion`
      }
      if (!is.null(self$`sourceName`)) {
        PredictedEmissionDetailResponseObject[["sourceName"]] <-
          self$`sourceName`
      }
      if (!is.null(self$`shortName`)) {
        PredictedEmissionDetailResponseObject[["shortName"]] <-
          self$`shortName`
      }
      if (!is.null(self$`sourceType`)) {
        PredictedEmissionDetailResponseObject[["sourceType"]] <-
          self$`sourceType`
      }
      if (!is.null(self$`description`)) {
        PredictedEmissionDetailResponseObject[["description"]] <-
          self$`description`
      }
      if (!is.null(self$`link`)) {
        PredictedEmissionDetailResponseObject[["link"]] <-
          self$`link`
      }
      if (!is.null(self$`exportDate`)) {
        PredictedEmissionDetailResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        PredictedEmissionDetailResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      if (!is.null(self$`projection`)) {
        PredictedEmissionDetailResponseObject[["projection"]] <-
          self$`projection`
      }
      return(PredictedEmissionDetailResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of PredictedEmissionDetailResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of PredictedEmissionDetailResponse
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
      if (!is.null(this_object$`reportedChemicalId`)) {
        self$`reportedChemicalId` <- this_object$`reportedChemicalId`
      }
      if (!is.null(this_object$`compartmentActivity`)) {
        self$`compartmentActivity` <- this_object$`compartmentActivity`
      }
      if (!is.null(this_object$`predictedAmount`)) {
        self$`predictedAmount` <- this_object$`predictedAmount`
      }
      if (!is.null(this_object$`units`)) {
        self$`units` <- this_object$`units`
      }
      if (!is.null(this_object$`predictedAmountKg`)) {
        self$`predictedAmountKg` <- this_object$`predictedAmountKg`
      }
      if (!is.null(this_object$`countryRegion`)) {
        self$`countryRegion` <- this_object$`countryRegion`
      }
      if (!is.null(this_object$`sourceName`)) {
        self$`sourceName` <- this_object$`sourceName`
      }
      if (!is.null(this_object$`shortName`)) {
        self$`shortName` <- this_object$`shortName`
      }
      if (!is.null(this_object$`sourceType`)) {
        self$`sourceType` <- this_object$`sourceType`
      }
      if (!is.null(this_object$`description`)) {
        self$`description` <- this_object$`description`
      }
      if (!is.null(this_object$`link`)) {
        self$`link` <- this_object$`link`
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
    #' @return PredictedEmissionDetailResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of PredictedEmissionDetailResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of PredictedEmissionDetailResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`cichemId` <- this_object$`cichemId`
      self$`dtxsid` <- this_object$`dtxsid`
      self$`reportedChemicalName` <- this_object$`reportedChemicalName`
      self$`reportedChemicalId` <- this_object$`reportedChemicalId`
      self$`compartmentActivity` <- this_object$`compartmentActivity`
      self$`predictedAmount` <- this_object$`predictedAmount`
      self$`units` <- this_object$`units`
      self$`predictedAmountKg` <- this_object$`predictedAmountKg`
      self$`countryRegion` <- this_object$`countryRegion`
      self$`sourceName` <- this_object$`sourceName`
      self$`shortName` <- this_object$`shortName`
      self$`sourceType` <- this_object$`sourceType`
      self$`description` <- this_object$`description`
      self$`link` <- this_object$`link`
      self$`exportDate` <- this_object$`exportDate`
      self$`dataVersion` <- this_object$`dataVersion`
      if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("detail"))) {
        stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"detail\".", sep = ""))
      }
      self$`projection` <- this_object$`projection`
      self
    },

    #' @description
    #' Validate JSON input with respect to PredictedEmissionDetailResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for PredictedEmissionDetailResponse: the required field `id` is missing."))
      }
      # check the required field `cichemId`
      if (!is.null(input_json$`cichemId`)) {
        if (!(is.character(input_json$`cichemId`) && length(input_json$`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", input_json$`cichemId`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for PredictedEmissionDetailResponse: the required field `cichemId` is missing."))
      }
      # check the required field `dtxsid`
      if (!is.null(input_json$`dtxsid`)) {
        if (!(is.character(input_json$`dtxsid`) && length(input_json$`dtxsid`) == 1)) {
          stop(paste("Error! Invalid data for `dtxsid`. Must be a string:", input_json$`dtxsid`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for PredictedEmissionDetailResponse: the required field `dtxsid` is missing."))
      }
      # check the required field `exportDate`
      if (!is.null(input_json$`exportDate`)) {
        if (!(is.character(input_json$`exportDate`) && length(input_json$`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", input_json$`exportDate`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for PredictedEmissionDetailResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for PredictedEmissionDetailResponse: the required field `dataVersion` is missing."))
      }
      # check the required field `projection`
      if (!is.null(input_json$`projection`)) {
        if (!(is.character(input_json$`projection`) && length(input_json$`projection`) == 1)) {
          stop(paste("Error! Invalid data for `projection`. Must be a string:", input_json$`projection`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for PredictedEmissionDetailResponse: the required field `projection` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of PredictedEmissionDetailResponse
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
# PredictedEmissionDetailResponse$unlock()
#
## Below is an example to define the print function
# PredictedEmissionDetailResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# PredictedEmissionDetailResponse$lock()

