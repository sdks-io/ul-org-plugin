#' Create a new HttkFullResponse
#'
#' @description
#' Toxicokinetic parameters predicted using HTTK models (including metadata).
#'
#' @docType class
#' @title HttkFullResponse
#' @description HttkFullResponse Class
#' @format An \code{R6Class} generator object
#' @field id Surrogate row identifier for the materialized view. integer
#' @field cichemId Internal chemical identifier used by Chemical Insights. character
#' @field httkParameter Description of the toxicokinetic parameter (e.g. half-life, total clearance). character [optional]
#' @field httkValue Value of the parameter. character [optional]
#' @field units Units of the parameter value. character [optional]
#' @field httkSpecies Species for which the prediction was made. character [optional]
#' @field datasourcespecies Species from which the underlying HTTK parameters were derived (e.g. human, rat, mouse). character [optional]
#' @field httkRefDoi Digital Object Identifier (DOI) of the reference for the HTTK data, if available. character [optional]
#' @field httkRefPid PubMed ID (PMID) of the reference for the HTTK data, if available. character [optional]
#' @field httkReference Citation text for the reference for the HTTK data. character [optional]
#' @field model Name of the toxicokinetic model (e.g. sumclearancespfas, 3compartmentss). character [optional]
#' @field modelRefDoi Digital Object Identifier (DOI) of the reference describing the model, if available. character [optional]
#' @field modelRefPmid PubMed ID (PMID) of the reference describing the model, if available. character [optional]
#' @field modelRef Citation text for the reference describing the model. character [optional]
#' @field percentile Percentile of the population represented by this cohort/simulation. character [optional]
#' @field cohortSpecies Species represented by the cohort (e.g. human, rat). character [optional]
#' @field cohortSource Source of the population data used to build the cohort. character [optional]
#' @field description Free-text description of the cohort. character [optional]
#' @field uncertainty Whether the Monte Carlo simulation includes measurement uncertainty. character [optional]
#' @field variability Whether the Monte Carlo simulation includes biological variability. character [optional]
#' @field exportDate Date this materialized view was refreshed/exported. character
#' @field dataVersion Semantic version of the data contract for this materialized view. character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
HttkFullResponse <- R6::R6Class(
  "HttkFullResponse",
  public = list(
    `id` = NULL,
    `cichemId` = NULL,
    `httkParameter` = NULL,
    `httkValue` = NULL,
    `units` = NULL,
    `httkSpecies` = NULL,
    `datasourcespecies` = NULL,
    `httkRefDoi` = NULL,
    `httkRefPid` = NULL,
    `httkReference` = NULL,
    `model` = NULL,
    `modelRefDoi` = NULL,
    `modelRefPmid` = NULL,
    `modelRef` = NULL,
    `percentile` = NULL,
    `cohortSpecies` = NULL,
    `cohortSource` = NULL,
    `description` = NULL,
    `uncertainty` = NULL,
    `variability` = NULL,
    `exportDate` = NULL,
    `dataVersion` = NULL,

    #' @description
    #' Initialize a new HttkFullResponse class.
    #'
    #' @param id Surrogate row identifier for the materialized view.
    #' @param cichemId Internal chemical identifier used by Chemical Insights.
    #' @param exportDate Date this materialized view was refreshed/exported.
    #' @param dataVersion Semantic version of the data contract for this materialized view.
    #' @param httkParameter Description of the toxicokinetic parameter (e.g. half-life, total clearance).
    #' @param httkValue Value of the parameter.
    #' @param units Units of the parameter value.
    #' @param httkSpecies Species for which the prediction was made.
    #' @param datasourcespecies Species from which the underlying HTTK parameters were derived (e.g. human, rat, mouse).
    #' @param httkRefDoi Digital Object Identifier (DOI) of the reference for the HTTK data, if available.
    #' @param httkRefPid PubMed ID (PMID) of the reference for the HTTK data, if available.
    #' @param httkReference Citation text for the reference for the HTTK data.
    #' @param model Name of the toxicokinetic model (e.g. sumclearancespfas, 3compartmentss).
    #' @param modelRefDoi Digital Object Identifier (DOI) of the reference describing the model, if available.
    #' @param modelRefPmid PubMed ID (PMID) of the reference describing the model, if available.
    #' @param modelRef Citation text for the reference describing the model.
    #' @param percentile Percentile of the population represented by this cohort/simulation.
    #' @param cohortSpecies Species represented by the cohort (e.g. human, rat).
    #' @param cohortSource Source of the population data used to build the cohort.
    #' @param description Free-text description of the cohort.
    #' @param uncertainty Whether the Monte Carlo simulation includes measurement uncertainty.
    #' @param variability Whether the Monte Carlo simulation includes biological variability.
    #' @param ... Other optional arguments.
    initialize = function(`id`, `cichemId`, `exportDate`, `dataVersion`, `httkParameter` = NULL, `httkValue` = NULL, `units` = NULL, `httkSpecies` = NULL, `datasourcespecies` = NULL, `httkRefDoi` = NULL, `httkRefPid` = NULL, `httkReference` = NULL, `model` = NULL, `modelRefDoi` = NULL, `modelRefPmid` = NULL, `modelRef` = NULL, `percentile` = NULL, `cohortSpecies` = NULL, `cohortSource` = NULL, `description` = NULL, `uncertainty` = NULL, `variability` = NULL, ...) {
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
      if (!is.null(`httkParameter`)) {
        if (!(is.character(`httkParameter`) && length(`httkParameter`) == 1)) {
          stop(paste("Error! Invalid data for `httkParameter`. Must be a string:", `httkParameter`))
        }
        self$`httkParameter` <- `httkParameter`
      }
      if (!is.null(`httkValue`)) {
        if (!(is.character(`httkValue`) && length(`httkValue`) == 1)) {
          stop(paste("Error! Invalid data for `httkValue`. Must be a string:", `httkValue`))
        }
        self$`httkValue` <- `httkValue`
      }
      if (!is.null(`units`)) {
        if (!(is.character(`units`) && length(`units`) == 1)) {
          stop(paste("Error! Invalid data for `units`. Must be a string:", `units`))
        }
        self$`units` <- `units`
      }
      if (!is.null(`httkSpecies`)) {
        if (!(is.character(`httkSpecies`) && length(`httkSpecies`) == 1)) {
          stop(paste("Error! Invalid data for `httkSpecies`. Must be a string:", `httkSpecies`))
        }
        self$`httkSpecies` <- `httkSpecies`
      }
      if (!is.null(`datasourcespecies`)) {
        if (!(is.character(`datasourcespecies`) && length(`datasourcespecies`) == 1)) {
          stop(paste("Error! Invalid data for `datasourcespecies`. Must be a string:", `datasourcespecies`))
        }
        self$`datasourcespecies` <- `datasourcespecies`
      }
      if (!is.null(`httkRefDoi`)) {
        if (!(is.character(`httkRefDoi`) && length(`httkRefDoi`) == 1)) {
          stop(paste("Error! Invalid data for `httkRefDoi`. Must be a string:", `httkRefDoi`))
        }
        self$`httkRefDoi` <- `httkRefDoi`
      }
      if (!is.null(`httkRefPid`)) {
        if (!(is.character(`httkRefPid`) && length(`httkRefPid`) == 1)) {
          stop(paste("Error! Invalid data for `httkRefPid`. Must be a string:", `httkRefPid`))
        }
        self$`httkRefPid` <- `httkRefPid`
      }
      if (!is.null(`httkReference`)) {
        if (!(is.character(`httkReference`) && length(`httkReference`) == 1)) {
          stop(paste("Error! Invalid data for `httkReference`. Must be a string:", `httkReference`))
        }
        self$`httkReference` <- `httkReference`
      }
      if (!is.null(`model`)) {
        if (!(is.character(`model`) && length(`model`) == 1)) {
          stop(paste("Error! Invalid data for `model`. Must be a string:", `model`))
        }
        self$`model` <- `model`
      }
      if (!is.null(`modelRefDoi`)) {
        if (!(is.character(`modelRefDoi`) && length(`modelRefDoi`) == 1)) {
          stop(paste("Error! Invalid data for `modelRefDoi`. Must be a string:", `modelRefDoi`))
        }
        self$`modelRefDoi` <- `modelRefDoi`
      }
      if (!is.null(`modelRefPmid`)) {
        if (!(is.character(`modelRefPmid`) && length(`modelRefPmid`) == 1)) {
          stop(paste("Error! Invalid data for `modelRefPmid`. Must be a string:", `modelRefPmid`))
        }
        self$`modelRefPmid` <- `modelRefPmid`
      }
      if (!is.null(`modelRef`)) {
        if (!(is.character(`modelRef`) && length(`modelRef`) == 1)) {
          stop(paste("Error! Invalid data for `modelRef`. Must be a string:", `modelRef`))
        }
        self$`modelRef` <- `modelRef`
      }
      if (!is.null(`percentile`)) {
        if (!(is.character(`percentile`) && length(`percentile`) == 1)) {
          stop(paste("Error! Invalid data for `percentile`. Must be a string:", `percentile`))
        }
        self$`percentile` <- `percentile`
      }
      if (!is.null(`cohortSpecies`)) {
        if (!(is.character(`cohortSpecies`) && length(`cohortSpecies`) == 1)) {
          stop(paste("Error! Invalid data for `cohortSpecies`. Must be a string:", `cohortSpecies`))
        }
        self$`cohortSpecies` <- `cohortSpecies`
      }
      if (!is.null(`cohortSource`)) {
        if (!(is.character(`cohortSource`) && length(`cohortSource`) == 1)) {
          stop(paste("Error! Invalid data for `cohortSource`. Must be a string:", `cohortSource`))
        }
        self$`cohortSource` <- `cohortSource`
      }
      if (!is.null(`description`)) {
        if (!(is.character(`description`) && length(`description`) == 1)) {
          stop(paste("Error! Invalid data for `description`. Must be a string:", `description`))
        }
        self$`description` <- `description`
      }
      if (!is.null(`uncertainty`)) {
        if (!(is.logical(`uncertainty`) && length(`uncertainty`) == 1)) {
          stop(paste("Error! Invalid data for `uncertainty`. Must be a boolean:", `uncertainty`))
        }
        self$`uncertainty` <- `uncertainty`
      }
      if (!is.null(`variability`)) {
        if (!(is.logical(`variability`) && length(`variability`) == 1)) {
          stop(paste("Error! Invalid data for `variability`. Must be a boolean:", `variability`))
        }
        self$`variability` <- `variability`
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
    #' @return HttkFullResponse as a base R list.
    #' @examples
    #' # convert array of HttkFullResponse (x) to a data frame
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
    #' Convert HttkFullResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      HttkFullResponseObject <- list()
      if (!is.null(self$`id`)) {
        HttkFullResponseObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`cichemId`)) {
        HttkFullResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`httkParameter`)) {
        HttkFullResponseObject[["httkParameter"]] <-
          self$`httkParameter`
      }
      if (!is.null(self$`httkValue`)) {
        HttkFullResponseObject[["httkValue"]] <-
          self$`httkValue`
      }
      if (!is.null(self$`units`)) {
        HttkFullResponseObject[["units"]] <-
          self$`units`
      }
      if (!is.null(self$`httkSpecies`)) {
        HttkFullResponseObject[["httkSpecies"]] <-
          self$`httkSpecies`
      }
      if (!is.null(self$`datasourcespecies`)) {
        HttkFullResponseObject[["datasourcespecies"]] <-
          self$`datasourcespecies`
      }
      if (!is.null(self$`httkRefDoi`)) {
        HttkFullResponseObject[["httkRefDoi"]] <-
          self$`httkRefDoi`
      }
      if (!is.null(self$`httkRefPid`)) {
        HttkFullResponseObject[["httkRefPid"]] <-
          self$`httkRefPid`
      }
      if (!is.null(self$`httkReference`)) {
        HttkFullResponseObject[["httkReference"]] <-
          self$`httkReference`
      }
      if (!is.null(self$`model`)) {
        HttkFullResponseObject[["model"]] <-
          self$`model`
      }
      if (!is.null(self$`modelRefDoi`)) {
        HttkFullResponseObject[["modelRefDoi"]] <-
          self$`modelRefDoi`
      }
      if (!is.null(self$`modelRefPmid`)) {
        HttkFullResponseObject[["modelRefPmid"]] <-
          self$`modelRefPmid`
      }
      if (!is.null(self$`modelRef`)) {
        HttkFullResponseObject[["modelRef"]] <-
          self$`modelRef`
      }
      if (!is.null(self$`percentile`)) {
        HttkFullResponseObject[["percentile"]] <-
          self$`percentile`
      }
      if (!is.null(self$`cohortSpecies`)) {
        HttkFullResponseObject[["cohortSpecies"]] <-
          self$`cohortSpecies`
      }
      if (!is.null(self$`cohortSource`)) {
        HttkFullResponseObject[["cohortSource"]] <-
          self$`cohortSource`
      }
      if (!is.null(self$`description`)) {
        HttkFullResponseObject[["description"]] <-
          self$`description`
      }
      if (!is.null(self$`uncertainty`)) {
        HttkFullResponseObject[["uncertainty"]] <-
          self$`uncertainty`
      }
      if (!is.null(self$`variability`)) {
        HttkFullResponseObject[["variability"]] <-
          self$`variability`
      }
      if (!is.null(self$`exportDate`)) {
        HttkFullResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        HttkFullResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      return(HttkFullResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of HttkFullResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of HttkFullResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`cichemId`)) {
        self$`cichemId` <- this_object$`cichemId`
      }
      if (!is.null(this_object$`httkParameter`)) {
        self$`httkParameter` <- this_object$`httkParameter`
      }
      if (!is.null(this_object$`httkValue`)) {
        self$`httkValue` <- this_object$`httkValue`
      }
      if (!is.null(this_object$`units`)) {
        self$`units` <- this_object$`units`
      }
      if (!is.null(this_object$`httkSpecies`)) {
        self$`httkSpecies` <- this_object$`httkSpecies`
      }
      if (!is.null(this_object$`datasourcespecies`)) {
        self$`datasourcespecies` <- this_object$`datasourcespecies`
      }
      if (!is.null(this_object$`httkRefDoi`)) {
        self$`httkRefDoi` <- this_object$`httkRefDoi`
      }
      if (!is.null(this_object$`httkRefPid`)) {
        self$`httkRefPid` <- this_object$`httkRefPid`
      }
      if (!is.null(this_object$`httkReference`)) {
        self$`httkReference` <- this_object$`httkReference`
      }
      if (!is.null(this_object$`model`)) {
        self$`model` <- this_object$`model`
      }
      if (!is.null(this_object$`modelRefDoi`)) {
        self$`modelRefDoi` <- this_object$`modelRefDoi`
      }
      if (!is.null(this_object$`modelRefPmid`)) {
        self$`modelRefPmid` <- this_object$`modelRefPmid`
      }
      if (!is.null(this_object$`modelRef`)) {
        self$`modelRef` <- this_object$`modelRef`
      }
      if (!is.null(this_object$`percentile`)) {
        self$`percentile` <- this_object$`percentile`
      }
      if (!is.null(this_object$`cohortSpecies`)) {
        self$`cohortSpecies` <- this_object$`cohortSpecies`
      }
      if (!is.null(this_object$`cohortSource`)) {
        self$`cohortSource` <- this_object$`cohortSource`
      }
      if (!is.null(this_object$`description`)) {
        self$`description` <- this_object$`description`
      }
      if (!is.null(this_object$`uncertainty`)) {
        self$`uncertainty` <- this_object$`uncertainty`
      }
      if (!is.null(this_object$`variability`)) {
        self$`variability` <- this_object$`variability`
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
    #' @return HttkFullResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of HttkFullResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of HttkFullResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`cichemId` <- this_object$`cichemId`
      self$`httkParameter` <- this_object$`httkParameter`
      self$`httkValue` <- this_object$`httkValue`
      self$`units` <- this_object$`units`
      self$`httkSpecies` <- this_object$`httkSpecies`
      self$`datasourcespecies` <- this_object$`datasourcespecies`
      self$`httkRefDoi` <- this_object$`httkRefDoi`
      self$`httkRefPid` <- this_object$`httkRefPid`
      self$`httkReference` <- this_object$`httkReference`
      self$`model` <- this_object$`model`
      self$`modelRefDoi` <- this_object$`modelRefDoi`
      self$`modelRefPmid` <- this_object$`modelRefPmid`
      self$`modelRef` <- this_object$`modelRef`
      self$`percentile` <- this_object$`percentile`
      self$`cohortSpecies` <- this_object$`cohortSpecies`
      self$`cohortSource` <- this_object$`cohortSource`
      self$`description` <- this_object$`description`
      self$`uncertainty` <- this_object$`uncertainty`
      self$`variability` <- this_object$`variability`
      self$`exportDate` <- this_object$`exportDate`
      self$`dataVersion` <- this_object$`dataVersion`
      self
    },

    #' @description
    #' Validate JSON input with respect to HttkFullResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for HttkFullResponse: the required field `id` is missing."))
      }
      # check the required field `cichemId`
      if (!is.null(input_json$`cichemId`)) {
        if (!(is.character(input_json$`cichemId`) && length(input_json$`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", input_json$`cichemId`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for HttkFullResponse: the required field `cichemId` is missing."))
      }
      # check the required field `exportDate`
      if (!is.null(input_json$`exportDate`)) {
        if (!(is.character(input_json$`exportDate`) && length(input_json$`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", input_json$`exportDate`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for HttkFullResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for HttkFullResponse: the required field `dataVersion` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of HttkFullResponse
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
# HttkFullResponse$unlock()
#
## Below is an example to define the print function
# HttkFullResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# HttkFullResponse$lock()

