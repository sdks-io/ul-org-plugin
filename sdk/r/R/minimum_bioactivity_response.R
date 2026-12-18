#' Create a new MinimumBioactivityResponse
#'
#' @description
#' Minimum bioactive concentrations (MBC) and MBC-derived AEDs per substance.
#'
#' @docType class
#' @title MinimumBioactivityResponse
#' @description MinimumBioactivityResponse Class
#' @format An \code{R6Class} generator object
#' @field id Surrogate bigint row key for this materialized view (ROW_NUMBER) integer
#' @field cichemId CIChem checksum chemical identifier used to join to CIRI chemical records character
#' @field dsstoxSubstanceId DSSTox substance identifier (DTXSID) for the tested chemical character [optional]
#' @field mbcTargetedBattery Minimum bioactive concentration across the targeted assay battery (uM) numeric [optional]
#' @field mbcAccP05 5th-percentile ACC minimum bioactive concentration (uM) numeric [optional]
#' @field mbcAc50P05 5th-percentile AC50 minimum bioactive concentration (uM) numeric [optional]
#' @field mbcTargetedBatteryAedSumcl50 AED of the targeted-battery MBC, sum-of-clearances 50th-pct Css (mg/kg/day) numeric [optional]
#' @field mbcAccP05AedSumcl50 AED of the 5th-pct ACC MBC, sum-of-clearances 50th-pct Css (mg/kg/day) numeric [optional]
#' @field mbcAc50P05AedSumcl50 AED of the 5th-pct AC50 MBC, sum-of-clearances 50th-pct Css (mg/kg/day) numeric [optional]
#' @field mbcTargetedBatteryAedSumcl95 AED of the targeted-battery MBC, sum-of-clearances 95th-pct Css (mg/kg/day) numeric [optional]
#' @field mbcAccP05AedSumcl95 AED of the 5th-pct ACC MBC, sum-of-clearances 95th-pct Css (mg/kg/day) numeric [optional]
#' @field mbcAc50P05AedSumcl95 AED of the 5th-pct AC50 MBC, sum-of-clearances 95th-pct Css (mg/kg/day) numeric [optional]
#' @field exportDate Date the source data were exported from invitrodb/HTTK character
#' @field dataVersion Version tag of the served data snapshot character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
MinimumBioactivityResponse <- R6::R6Class(
  "MinimumBioactivityResponse",
  public = list(
    `id` = NULL,
    `cichemId` = NULL,
    `dsstoxSubstanceId` = NULL,
    `mbcTargetedBattery` = NULL,
    `mbcAccP05` = NULL,
    `mbcAc50P05` = NULL,
    `mbcTargetedBatteryAedSumcl50` = NULL,
    `mbcAccP05AedSumcl50` = NULL,
    `mbcAc50P05AedSumcl50` = NULL,
    `mbcTargetedBatteryAedSumcl95` = NULL,
    `mbcAccP05AedSumcl95` = NULL,
    `mbcAc50P05AedSumcl95` = NULL,
    `exportDate` = NULL,
    `dataVersion` = NULL,

    #' @description
    #' Initialize a new MinimumBioactivityResponse class.
    #'
    #' @param id Surrogate bigint row key for this materialized view (ROW_NUMBER)
    #' @param cichemId CIChem checksum chemical identifier used to join to CIRI chemical records
    #' @param exportDate Date the source data were exported from invitrodb/HTTK
    #' @param dataVersion Version tag of the served data snapshot
    #' @param dsstoxSubstanceId DSSTox substance identifier (DTXSID) for the tested chemical
    #' @param mbcTargetedBattery Minimum bioactive concentration across the targeted assay battery (uM)
    #' @param mbcAccP05 5th-percentile ACC minimum bioactive concentration (uM)
    #' @param mbcAc50P05 5th-percentile AC50 minimum bioactive concentration (uM)
    #' @param mbcTargetedBatteryAedSumcl50 AED of the targeted-battery MBC, sum-of-clearances 50th-pct Css (mg/kg/day)
    #' @param mbcAccP05AedSumcl50 AED of the 5th-pct ACC MBC, sum-of-clearances 50th-pct Css (mg/kg/day)
    #' @param mbcAc50P05AedSumcl50 AED of the 5th-pct AC50 MBC, sum-of-clearances 50th-pct Css (mg/kg/day)
    #' @param mbcTargetedBatteryAedSumcl95 AED of the targeted-battery MBC, sum-of-clearances 95th-pct Css (mg/kg/day)
    #' @param mbcAccP05AedSumcl95 AED of the 5th-pct ACC MBC, sum-of-clearances 95th-pct Css (mg/kg/day)
    #' @param mbcAc50P05AedSumcl95 AED of the 5th-pct AC50 MBC, sum-of-clearances 95th-pct Css (mg/kg/day)
    #' @param ... Other optional arguments.
    initialize = function(`id`, `cichemId`, `exportDate`, `dataVersion`, `dsstoxSubstanceId` = NULL, `mbcTargetedBattery` = NULL, `mbcAccP05` = NULL, `mbcAc50P05` = NULL, `mbcTargetedBatteryAedSumcl50` = NULL, `mbcAccP05AedSumcl50` = NULL, `mbcAc50P05AedSumcl50` = NULL, `mbcTargetedBatteryAedSumcl95` = NULL, `mbcAccP05AedSumcl95` = NULL, `mbcAc50P05AedSumcl95` = NULL, ...) {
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
      if (!is.null(`dsstoxSubstanceId`)) {
        if (!(is.character(`dsstoxSubstanceId`) && length(`dsstoxSubstanceId`) == 1)) {
          stop(paste("Error! Invalid data for `dsstoxSubstanceId`. Must be a string:", `dsstoxSubstanceId`))
        }
        self$`dsstoxSubstanceId` <- `dsstoxSubstanceId`
      }
      if (!is.null(`mbcTargetedBattery`)) {
        if (!(is.numeric(`mbcTargetedBattery`) && length(`mbcTargetedBattery`) == 1)) {
          stop(paste("Error! Invalid data for `mbcTargetedBattery`. Must be a number:", `mbcTargetedBattery`))
        }
        self$`mbcTargetedBattery` <- `mbcTargetedBattery`
      }
      if (!is.null(`mbcAccP05`)) {
        if (!(is.numeric(`mbcAccP05`) && length(`mbcAccP05`) == 1)) {
          stop(paste("Error! Invalid data for `mbcAccP05`. Must be a number:", `mbcAccP05`))
        }
        self$`mbcAccP05` <- `mbcAccP05`
      }
      if (!is.null(`mbcAc50P05`)) {
        if (!(is.numeric(`mbcAc50P05`) && length(`mbcAc50P05`) == 1)) {
          stop(paste("Error! Invalid data for `mbcAc50P05`. Must be a number:", `mbcAc50P05`))
        }
        self$`mbcAc50P05` <- `mbcAc50P05`
      }
      if (!is.null(`mbcTargetedBatteryAedSumcl50`)) {
        if (!(is.numeric(`mbcTargetedBatteryAedSumcl50`) && length(`mbcTargetedBatteryAedSumcl50`) == 1)) {
          stop(paste("Error! Invalid data for `mbcTargetedBatteryAedSumcl50`. Must be a number:", `mbcTargetedBatteryAedSumcl50`))
        }
        self$`mbcTargetedBatteryAedSumcl50` <- `mbcTargetedBatteryAedSumcl50`
      }
      if (!is.null(`mbcAccP05AedSumcl50`)) {
        if (!(is.numeric(`mbcAccP05AedSumcl50`) && length(`mbcAccP05AedSumcl50`) == 1)) {
          stop(paste("Error! Invalid data for `mbcAccP05AedSumcl50`. Must be a number:", `mbcAccP05AedSumcl50`))
        }
        self$`mbcAccP05AedSumcl50` <- `mbcAccP05AedSumcl50`
      }
      if (!is.null(`mbcAc50P05AedSumcl50`)) {
        if (!(is.numeric(`mbcAc50P05AedSumcl50`) && length(`mbcAc50P05AedSumcl50`) == 1)) {
          stop(paste("Error! Invalid data for `mbcAc50P05AedSumcl50`. Must be a number:", `mbcAc50P05AedSumcl50`))
        }
        self$`mbcAc50P05AedSumcl50` <- `mbcAc50P05AedSumcl50`
      }
      if (!is.null(`mbcTargetedBatteryAedSumcl95`)) {
        if (!(is.numeric(`mbcTargetedBatteryAedSumcl95`) && length(`mbcTargetedBatteryAedSumcl95`) == 1)) {
          stop(paste("Error! Invalid data for `mbcTargetedBatteryAedSumcl95`. Must be a number:", `mbcTargetedBatteryAedSumcl95`))
        }
        self$`mbcTargetedBatteryAedSumcl95` <- `mbcTargetedBatteryAedSumcl95`
      }
      if (!is.null(`mbcAccP05AedSumcl95`)) {
        if (!(is.numeric(`mbcAccP05AedSumcl95`) && length(`mbcAccP05AedSumcl95`) == 1)) {
          stop(paste("Error! Invalid data for `mbcAccP05AedSumcl95`. Must be a number:", `mbcAccP05AedSumcl95`))
        }
        self$`mbcAccP05AedSumcl95` <- `mbcAccP05AedSumcl95`
      }
      if (!is.null(`mbcAc50P05AedSumcl95`)) {
        if (!(is.numeric(`mbcAc50P05AedSumcl95`) && length(`mbcAc50P05AedSumcl95`) == 1)) {
          stop(paste("Error! Invalid data for `mbcAc50P05AedSumcl95`. Must be a number:", `mbcAc50P05AedSumcl95`))
        }
        self$`mbcAc50P05AedSumcl95` <- `mbcAc50P05AedSumcl95`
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
    #' @return MinimumBioactivityResponse as a base R list.
    #' @examples
    #' # convert array of MinimumBioactivityResponse (x) to a data frame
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
    #' Convert MinimumBioactivityResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      MinimumBioactivityResponseObject <- list()
      if (!is.null(self$`id`)) {
        MinimumBioactivityResponseObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`cichemId`)) {
        MinimumBioactivityResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`dsstoxSubstanceId`)) {
        MinimumBioactivityResponseObject[["dsstoxSubstanceId"]] <-
          self$`dsstoxSubstanceId`
      }
      if (!is.null(self$`mbcTargetedBattery`)) {
        MinimumBioactivityResponseObject[["mbcTargetedBattery"]] <-
          self$`mbcTargetedBattery`
      }
      if (!is.null(self$`mbcAccP05`)) {
        MinimumBioactivityResponseObject[["mbcAccP05"]] <-
          self$`mbcAccP05`
      }
      if (!is.null(self$`mbcAc50P05`)) {
        MinimumBioactivityResponseObject[["mbcAc50P05"]] <-
          self$`mbcAc50P05`
      }
      if (!is.null(self$`mbcTargetedBatteryAedSumcl50`)) {
        MinimumBioactivityResponseObject[["mbcTargetedBatteryAedSumcl50"]] <-
          self$`mbcTargetedBatteryAedSumcl50`
      }
      if (!is.null(self$`mbcAccP05AedSumcl50`)) {
        MinimumBioactivityResponseObject[["mbcAccP05AedSumcl50"]] <-
          self$`mbcAccP05AedSumcl50`
      }
      if (!is.null(self$`mbcAc50P05AedSumcl50`)) {
        MinimumBioactivityResponseObject[["mbcAc50P05AedSumcl50"]] <-
          self$`mbcAc50P05AedSumcl50`
      }
      if (!is.null(self$`mbcTargetedBatteryAedSumcl95`)) {
        MinimumBioactivityResponseObject[["mbcTargetedBatteryAedSumcl95"]] <-
          self$`mbcTargetedBatteryAedSumcl95`
      }
      if (!is.null(self$`mbcAccP05AedSumcl95`)) {
        MinimumBioactivityResponseObject[["mbcAccP05AedSumcl95"]] <-
          self$`mbcAccP05AedSumcl95`
      }
      if (!is.null(self$`mbcAc50P05AedSumcl95`)) {
        MinimumBioactivityResponseObject[["mbcAc50P05AedSumcl95"]] <-
          self$`mbcAc50P05AedSumcl95`
      }
      if (!is.null(self$`exportDate`)) {
        MinimumBioactivityResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        MinimumBioactivityResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      return(MinimumBioactivityResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of MinimumBioactivityResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of MinimumBioactivityResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`cichemId`)) {
        self$`cichemId` <- this_object$`cichemId`
      }
      if (!is.null(this_object$`dsstoxSubstanceId`)) {
        self$`dsstoxSubstanceId` <- this_object$`dsstoxSubstanceId`
      }
      if (!is.null(this_object$`mbcTargetedBattery`)) {
        self$`mbcTargetedBattery` <- this_object$`mbcTargetedBattery`
      }
      if (!is.null(this_object$`mbcAccP05`)) {
        self$`mbcAccP05` <- this_object$`mbcAccP05`
      }
      if (!is.null(this_object$`mbcAc50P05`)) {
        self$`mbcAc50P05` <- this_object$`mbcAc50P05`
      }
      if (!is.null(this_object$`mbcTargetedBatteryAedSumcl50`)) {
        self$`mbcTargetedBatteryAedSumcl50` <- this_object$`mbcTargetedBatteryAedSumcl50`
      }
      if (!is.null(this_object$`mbcAccP05AedSumcl50`)) {
        self$`mbcAccP05AedSumcl50` <- this_object$`mbcAccP05AedSumcl50`
      }
      if (!is.null(this_object$`mbcAc50P05AedSumcl50`)) {
        self$`mbcAc50P05AedSumcl50` <- this_object$`mbcAc50P05AedSumcl50`
      }
      if (!is.null(this_object$`mbcTargetedBatteryAedSumcl95`)) {
        self$`mbcTargetedBatteryAedSumcl95` <- this_object$`mbcTargetedBatteryAedSumcl95`
      }
      if (!is.null(this_object$`mbcAccP05AedSumcl95`)) {
        self$`mbcAccP05AedSumcl95` <- this_object$`mbcAccP05AedSumcl95`
      }
      if (!is.null(this_object$`mbcAc50P05AedSumcl95`)) {
        self$`mbcAc50P05AedSumcl95` <- this_object$`mbcAc50P05AedSumcl95`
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
    #' @return MinimumBioactivityResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of MinimumBioactivityResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of MinimumBioactivityResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`cichemId` <- this_object$`cichemId`
      self$`dsstoxSubstanceId` <- this_object$`dsstoxSubstanceId`
      self$`mbcTargetedBattery` <- this_object$`mbcTargetedBattery`
      self$`mbcAccP05` <- this_object$`mbcAccP05`
      self$`mbcAc50P05` <- this_object$`mbcAc50P05`
      self$`mbcTargetedBatteryAedSumcl50` <- this_object$`mbcTargetedBatteryAedSumcl50`
      self$`mbcAccP05AedSumcl50` <- this_object$`mbcAccP05AedSumcl50`
      self$`mbcAc50P05AedSumcl50` <- this_object$`mbcAc50P05AedSumcl50`
      self$`mbcTargetedBatteryAedSumcl95` <- this_object$`mbcTargetedBatteryAedSumcl95`
      self$`mbcAccP05AedSumcl95` <- this_object$`mbcAccP05AedSumcl95`
      self$`mbcAc50P05AedSumcl95` <- this_object$`mbcAc50P05AedSumcl95`
      self$`exportDate` <- this_object$`exportDate`
      self$`dataVersion` <- this_object$`dataVersion`
      self
    },

    #' @description
    #' Validate JSON input with respect to MinimumBioactivityResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for MinimumBioactivityResponse: the required field `id` is missing."))
      }
      # check the required field `cichemId`
      if (!is.null(input_json$`cichemId`)) {
        if (!(is.character(input_json$`cichemId`) && length(input_json$`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", input_json$`cichemId`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for MinimumBioactivityResponse: the required field `cichemId` is missing."))
      }
      # check the required field `exportDate`
      if (!is.null(input_json$`exportDate`)) {
        if (!(is.character(input_json$`exportDate`) && length(input_json$`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", input_json$`exportDate`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for MinimumBioactivityResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for MinimumBioactivityResponse: the required field `dataVersion` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of MinimumBioactivityResponse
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
# MinimumBioactivityResponse$unlock()
#
## Below is an example to define the print function
# MinimumBioactivityResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# MinimumBioactivityResponse$lock()

