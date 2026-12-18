#' Create a new ChemicalPropertyDetailResponse
#'
#' @description
#' Detail projection of chemical properties using the current v1 schema
#'
#' @docType class
#' @title ChemicalPropertyDetailResponse
#' @description ChemicalPropertyDetailResponse Class
#' @format An \code{R6Class} generator object
#' @field id Internal record identifier integer
#' @field cichemId Chemical identifier (cichem_id) character
#' @field exportDate Data export date (ISO-8601 timestamp) character
#' @field dataVersion Data version character
#' @field valueStd Standardized property value numeric [optional]
#' @field unitsStd Standard units for value_std character [optional]
#' @field originalValue Numeric property value before unit standardization numeric [optional]
#' @field originalUnits Units reported by the source character [optional]
#' @field details Record-level metadata as JSON; structure varies by source \link{AnyType} [optional]
#' @field sourceName Source name for the record character [optional]
#' @field sourceText Full citation or reference text for the source character [optional]
#' @field url URL associated with the source character [optional]
#' @field empirical Whether the record is empirical/measured character [optional]
#' @field propertyName Name of the property character [optional]
#' @field description Description of the property character [optional]
#' @field qcLevel QC level for the record character [optional]
#' @field qcDescription QC level description character [optional]
#' @field projection Projection discriminator identifying this response variant character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
ChemicalPropertyDetailResponse <- R6::R6Class(
  "ChemicalPropertyDetailResponse",
  public = list(
    `id` = NULL,
    `cichemId` = NULL,
    `exportDate` = NULL,
    `dataVersion` = NULL,
    `valueStd` = NULL,
    `unitsStd` = NULL,
    `originalValue` = NULL,
    `originalUnits` = NULL,
    `details` = NULL,
    `sourceName` = NULL,
    `sourceText` = NULL,
    `url` = NULL,
    `empirical` = NULL,
    `propertyName` = NULL,
    `description` = NULL,
    `qcLevel` = NULL,
    `qcDescription` = NULL,
    `projection` = NULL,

    #' @description
    #' Initialize a new ChemicalPropertyDetailResponse class.
    #'
    #' @param id Internal record identifier
    #' @param cichemId Chemical identifier (cichem_id)
    #' @param exportDate Data export date (ISO-8601 timestamp)
    #' @param dataVersion Data version
    #' @param projection Projection discriminator identifying this response variant
    #' @param valueStd Standardized property value
    #' @param unitsStd Standard units for value_std
    #' @param originalValue Numeric property value before unit standardization
    #' @param originalUnits Units reported by the source
    #' @param details Record-level metadata as JSON; structure varies by source
    #' @param sourceName Source name for the record
    #' @param sourceText Full citation or reference text for the source
    #' @param url URL associated with the source
    #' @param empirical Whether the record is empirical/measured
    #' @param propertyName Name of the property
    #' @param description Description of the property
    #' @param qcLevel QC level for the record
    #' @param qcDescription QC level description
    #' @param ... Other optional arguments.
    initialize = function(`id`, `cichemId`, `exportDate`, `dataVersion`, `projection`, `valueStd` = NULL, `unitsStd` = NULL, `originalValue` = NULL, `originalUnits` = NULL, `details` = NULL, `sourceName` = NULL, `sourceText` = NULL, `url` = NULL, `empirical` = NULL, `propertyName` = NULL, `description` = NULL, `qcLevel` = NULL, `qcDescription` = NULL, ...) {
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
        if (!(`projection` %in% c("detail"))) {
          stop(paste("Error! \"", `projection`, "\" cannot be assigned to `projection`. Must be \"detail\".", sep = ""))
        }
        if (!(is.character(`projection`) && length(`projection`) == 1)) {
          stop(paste("Error! Invalid data for `projection`. Must be a string:", `projection`))
        }
        self$`projection` <- `projection`
      }
      if (!is.null(`valueStd`)) {
        self$`valueStd` <- `valueStd`
      }
      if (!is.null(`unitsStd`)) {
        if (!(is.character(`unitsStd`) && length(`unitsStd`) == 1)) {
          stop(paste("Error! Invalid data for `unitsStd`. Must be a string:", `unitsStd`))
        }
        self$`unitsStd` <- `unitsStd`
      }
      if (!is.null(`originalValue`)) {
        self$`originalValue` <- `originalValue`
      }
      if (!is.null(`originalUnits`)) {
        if (!(is.character(`originalUnits`) && length(`originalUnits`) == 1)) {
          stop(paste("Error! Invalid data for `originalUnits`. Must be a string:", `originalUnits`))
        }
        self$`originalUnits` <- `originalUnits`
      }
      if (!is.null(`details`)) {
        stopifnot(R6::is.R6(`details`))
        self$`details` <- `details`
      }
      if (!is.null(`sourceName`)) {
        if (!(is.character(`sourceName`) && length(`sourceName`) == 1)) {
          stop(paste("Error! Invalid data for `sourceName`. Must be a string:", `sourceName`))
        }
        self$`sourceName` <- `sourceName`
      }
      if (!is.null(`sourceText`)) {
        if (!(is.character(`sourceText`) && length(`sourceText`) == 1)) {
          stop(paste("Error! Invalid data for `sourceText`. Must be a string:", `sourceText`))
        }
        self$`sourceText` <- `sourceText`
      }
      if (!is.null(`url`)) {
        if (!(is.character(`url`) && length(`url`) == 1)) {
          stop(paste("Error! Invalid data for `url`. Must be a string:", `url`))
        }
        self$`url` <- `url`
      }
      if (!is.null(`empirical`)) {
        if (!(is.logical(`empirical`) && length(`empirical`) == 1)) {
          stop(paste("Error! Invalid data for `empirical`. Must be a boolean:", `empirical`))
        }
        self$`empirical` <- `empirical`
      }
      if (!is.null(`propertyName`)) {
        if (!(is.character(`propertyName`) && length(`propertyName`) == 1)) {
          stop(paste("Error! Invalid data for `propertyName`. Must be a string:", `propertyName`))
        }
        self$`propertyName` <- `propertyName`
      }
      if (!is.null(`description`)) {
        if (!(is.character(`description`) && length(`description`) == 1)) {
          stop(paste("Error! Invalid data for `description`. Must be a string:", `description`))
        }
        self$`description` <- `description`
      }
      if (!is.null(`qcLevel`)) {
        if (!(is.character(`qcLevel`) && length(`qcLevel`) == 1)) {
          stop(paste("Error! Invalid data for `qcLevel`. Must be a string:", `qcLevel`))
        }
        self$`qcLevel` <- `qcLevel`
      }
      if (!is.null(`qcDescription`)) {
        if (!(is.character(`qcDescription`) && length(`qcDescription`) == 1)) {
          stop(paste("Error! Invalid data for `qcDescription`. Must be a string:", `qcDescription`))
        }
        self$`qcDescription` <- `qcDescription`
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
    #' @return ChemicalPropertyDetailResponse as a base R list.
    #' @examples
    #' # convert array of ChemicalPropertyDetailResponse (x) to a data frame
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
    #' Convert ChemicalPropertyDetailResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      ChemicalPropertyDetailResponseObject <- list()
      if (!is.null(self$`id`)) {
        ChemicalPropertyDetailResponseObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`cichemId`)) {
        ChemicalPropertyDetailResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`exportDate`)) {
        ChemicalPropertyDetailResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        ChemicalPropertyDetailResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      if (!is.null(self$`valueStd`)) {
        ChemicalPropertyDetailResponseObject[["valueStd"]] <-
          self$`valueStd`
      }
      if (!is.null(self$`unitsStd`)) {
        ChemicalPropertyDetailResponseObject[["unitsStd"]] <-
          self$`unitsStd`
      }
      if (!is.null(self$`originalValue`)) {
        ChemicalPropertyDetailResponseObject[["originalValue"]] <-
          self$`originalValue`
      }
      if (!is.null(self$`originalUnits`)) {
        ChemicalPropertyDetailResponseObject[["originalUnits"]] <-
          self$`originalUnits`
      }
      if (!is.null(self$`details`)) {
        ChemicalPropertyDetailResponseObject[["details"]] <-
          self$extractSimpleType(self$`details`)
      }
      if (!is.null(self$`sourceName`)) {
        ChemicalPropertyDetailResponseObject[["sourceName"]] <-
          self$`sourceName`
      }
      if (!is.null(self$`sourceText`)) {
        ChemicalPropertyDetailResponseObject[["sourceText"]] <-
          self$`sourceText`
      }
      if (!is.null(self$`url`)) {
        ChemicalPropertyDetailResponseObject[["url"]] <-
          self$`url`
      }
      if (!is.null(self$`empirical`)) {
        ChemicalPropertyDetailResponseObject[["empirical"]] <-
          self$`empirical`
      }
      if (!is.null(self$`propertyName`)) {
        ChemicalPropertyDetailResponseObject[["propertyName"]] <-
          self$`propertyName`
      }
      if (!is.null(self$`description`)) {
        ChemicalPropertyDetailResponseObject[["description"]] <-
          self$`description`
      }
      if (!is.null(self$`qcLevel`)) {
        ChemicalPropertyDetailResponseObject[["qcLevel"]] <-
          self$`qcLevel`
      }
      if (!is.null(self$`qcDescription`)) {
        ChemicalPropertyDetailResponseObject[["qcDescription"]] <-
          self$`qcDescription`
      }
      if (!is.null(self$`projection`)) {
        ChemicalPropertyDetailResponseObject[["projection"]] <-
          self$`projection`
      }
      return(ChemicalPropertyDetailResponseObject)
    },

    extractSimpleType = function(x) {
      if (R6::is.R6(x)) {
        return(x$toSimpleType())
      } else if (!self$hasNestedR6(x)) {
        return(x)
      }
      lapply(x, self$extractSimpleType)
    },

    hasNestedR6 = function(x) {
      if (R6::is.R6(x)) {
        return(TRUE)
      }
      if (is.list(x)) {
        for (item in x) {
          if (self$hasNestedR6(item)) {
            return(TRUE)
          }
        }
      }
      FALSE
    },

    #' @description
    #' Deserialize JSON string into an instance of ChemicalPropertyDetailResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ChemicalPropertyDetailResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`cichemId`)) {
        self$`cichemId` <- this_object$`cichemId`
      }
      if (!is.null(this_object$`exportDate`)) {
        self$`exportDate` <- this_object$`exportDate`
      }
      if (!is.null(this_object$`dataVersion`)) {
        self$`dataVersion` <- this_object$`dataVersion`
      }
      if (!is.null(this_object$`valueStd`)) {
        self$`valueStd` <- this_object$`valueStd`
      }
      if (!is.null(this_object$`unitsStd`)) {
        self$`unitsStd` <- this_object$`unitsStd`
      }
      if (!is.null(this_object$`originalValue`)) {
        self$`originalValue` <- this_object$`originalValue`
      }
      if (!is.null(this_object$`originalUnits`)) {
        self$`originalUnits` <- this_object$`originalUnits`
      }
      if (!is.null(this_object$`details`)) {
        `details_object` <- AnyType$new()
        `details_object`$fromJSON(jsonlite::toJSON(this_object$`details`, auto_unbox = TRUE, digits = NA))
        self$`details` <- `details_object`
      }
      if (!is.null(this_object$`sourceName`)) {
        self$`sourceName` <- this_object$`sourceName`
      }
      if (!is.null(this_object$`sourceText`)) {
        self$`sourceText` <- this_object$`sourceText`
      }
      if (!is.null(this_object$`url`)) {
        self$`url` <- this_object$`url`
      }
      if (!is.null(this_object$`empirical`)) {
        self$`empirical` <- this_object$`empirical`
      }
      if (!is.null(this_object$`propertyName`)) {
        self$`propertyName` <- this_object$`propertyName`
      }
      if (!is.null(this_object$`description`)) {
        self$`description` <- this_object$`description`
      }
      if (!is.null(this_object$`qcLevel`)) {
        self$`qcLevel` <- this_object$`qcLevel`
      }
      if (!is.null(this_object$`qcDescription`)) {
        self$`qcDescription` <- this_object$`qcDescription`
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
    #' @return ChemicalPropertyDetailResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of ChemicalPropertyDetailResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ChemicalPropertyDetailResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`cichemId` <- this_object$`cichemId`
      self$`exportDate` <- this_object$`exportDate`
      self$`dataVersion` <- this_object$`dataVersion`
      self$`valueStd` <- this_object$`valueStd`
      self$`unitsStd` <- this_object$`unitsStd`
      self$`originalValue` <- this_object$`originalValue`
      self$`originalUnits` <- this_object$`originalUnits`
      self$`details` <- AnyType$new()$fromJSON(jsonlite::toJSON(this_object$`details`, auto_unbox = TRUE, digits = NA))
      self$`sourceName` <- this_object$`sourceName`
      self$`sourceText` <- this_object$`sourceText`
      self$`url` <- this_object$`url`
      self$`empirical` <- this_object$`empirical`
      self$`propertyName` <- this_object$`propertyName`
      self$`description` <- this_object$`description`
      self$`qcLevel` <- this_object$`qcLevel`
      self$`qcDescription` <- this_object$`qcDescription`
      if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("detail"))) {
        stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"detail\".", sep = ""))
      }
      self$`projection` <- this_object$`projection`
      self
    },

    #' @description
    #' Validate JSON input with respect to ChemicalPropertyDetailResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for ChemicalPropertyDetailResponse: the required field `id` is missing."))
      }
      # check the required field `cichemId`
      if (!is.null(input_json$`cichemId`)) {
        if (!(is.character(input_json$`cichemId`) && length(input_json$`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", input_json$`cichemId`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ChemicalPropertyDetailResponse: the required field `cichemId` is missing."))
      }
      # check the required field `exportDate`
      if (!is.null(input_json$`exportDate`)) {
        if (!(is.character(input_json$`exportDate`) && length(input_json$`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", input_json$`exportDate`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ChemicalPropertyDetailResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ChemicalPropertyDetailResponse: the required field `dataVersion` is missing."))
      }
      # check the required field `projection`
      if (!is.null(input_json$`projection`)) {
        if (!(is.character(input_json$`projection`) && length(input_json$`projection`) == 1)) {
          stop(paste("Error! Invalid data for `projection`. Must be a string:", input_json$`projection`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ChemicalPropertyDetailResponse: the required field `projection` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of ChemicalPropertyDetailResponse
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
# ChemicalPropertyDetailResponse$unlock()
#
## Below is an example to define the print function
# ChemicalPropertyDetailResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# ChemicalPropertyDetailResponse$lock()

