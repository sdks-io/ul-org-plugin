#' Create a new IviveFullResponse
#'
#' @description
#' IVIVE factors predicted with HTTK (including metadata).
#'
#' @docType class
#' @title IviveFullResponse
#' @description IviveFullResponse Class
#' @format An \code{R6Class} generator object
#' @field cichemId Internal chemical identifier used by Chemical Insights. character
#' @field reference Citation text for the reference for the IVIVE data. character [optional]
#' @field pmid PubMed ID (PMID) of the reference for the IVIVE data, if available. character [optional]
#' @field doi Digital Object Identifier (DOI) of the reference for the IVIVE data, if available. character [optional]
#' @field model Name of the toxicokinetic model (e.g. sumclearancespfas, 3compartmentss). character [optional]
#' @field modelRefDoi Digital Object Identifier (DOI) of the reference describing the model, if available. character [optional]
#' @field modelRefPmid PubMed ID (PMID) of the reference describing the model, if available. character [optional]
#' @field modelRef Citation text for the reference describing the model. character [optional]
#' @field cohortPercentile Percentile of the population represented by this cohort/simulation. character [optional]
#' @field cohortSpecies Species represented by the cohort (e.g. human, rat). character [optional]
#' @field cohortSource Source of the population data used to build the cohort. character [optional]
#' @field cohortDescription Free-text description of the cohort. character [optional]
#' @field routeDescription Description of the route of exposure (e.g. oral, dermal, inhalation). character [optional]
#' @field routeUnits Units of the unit exposure magnitude (e.g. mg/kg/day, ppm). character [optional]
#' @field routeMagnitude Magnitude of the unit exposure used for the Css calculation. numeric [optional]
#' @field iviveParameter Description of the predicted parameter (e.g. Css). character [optional]
#' @field iviveType Whether the value is a measurement or a prediction. character [optional]
#' @field iviveValue Value of the parameter. numeric [optional]
#' @field invivoforal Whether an in vivo measured oral bioavailability (Foral) was used for this calculation. character [optional]
#' @field httkbasis Whether the underlying HTTK parameters were measured, QSPR-predicted, or a mix. character [optional]
#' @field iviveUnits Units of the parameter value. character [optional]
#' @field iviveSpecies Species for which the prediction was made. character [optional]
#' @field datasourcespecies Species from which the underlying HTTK parameters were derived (e.g. human, rat, mouse). character [optional]
#' @field exportDate Date this materialized view was refreshed/exported. character
#' @field dataVersion Semantic version of the data contract for this materialized view. character
#' @field cohortUncertainty Whether the Monte Carlo simulation includes measurement uncertainty. character [optional]
#' @field cohortVariability Whether the Monte Carlo simulation includes biological variability. character [optional]
#' @field route Route of exposure (e.g. oral, dermal, inhalation). character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
IviveFullResponse <- R6::R6Class(
  "IviveFullResponse",
  public = list(
    `cichemId` = NULL,
    `reference` = NULL,
    `pmid` = NULL,
    `doi` = NULL,
    `model` = NULL,
    `modelRefDoi` = NULL,
    `modelRefPmid` = NULL,
    `modelRef` = NULL,
    `cohortPercentile` = NULL,
    `cohortSpecies` = NULL,
    `cohortSource` = NULL,
    `cohortDescription` = NULL,
    `routeDescription` = NULL,
    `routeUnits` = NULL,
    `routeMagnitude` = NULL,
    `iviveParameter` = NULL,
    `iviveType` = NULL,
    `iviveValue` = NULL,
    `invivoforal` = NULL,
    `httkbasis` = NULL,
    `iviveUnits` = NULL,
    `iviveSpecies` = NULL,
    `datasourcespecies` = NULL,
    `exportDate` = NULL,
    `dataVersion` = NULL,
    `cohortUncertainty` = NULL,
    `cohortVariability` = NULL,
    `route` = NULL,

    #' @description
    #' Initialize a new IviveFullResponse class.
    #'
    #' @param cichemId Internal chemical identifier used by Chemical Insights.
    #' @param exportDate Date this materialized view was refreshed/exported.
    #' @param dataVersion Semantic version of the data contract for this materialized view.
    #' @param reference Citation text for the reference for the IVIVE data.
    #' @param pmid PubMed ID (PMID) of the reference for the IVIVE data, if available.
    #' @param doi Digital Object Identifier (DOI) of the reference for the IVIVE data, if available.
    #' @param model Name of the toxicokinetic model (e.g. sumclearancespfas, 3compartmentss).
    #' @param modelRefDoi Digital Object Identifier (DOI) of the reference describing the model, if available.
    #' @param modelRefPmid PubMed ID (PMID) of the reference describing the model, if available.
    #' @param modelRef Citation text for the reference describing the model.
    #' @param cohortPercentile Percentile of the population represented by this cohort/simulation.
    #' @param cohortSpecies Species represented by the cohort (e.g. human, rat).
    #' @param cohortSource Source of the population data used to build the cohort.
    #' @param cohortDescription Free-text description of the cohort.
    #' @param routeDescription Description of the route of exposure (e.g. oral, dermal, inhalation).
    #' @param routeUnits Units of the unit exposure magnitude (e.g. mg/kg/day, ppm).
    #' @param routeMagnitude Magnitude of the unit exposure used for the Css calculation.
    #' @param iviveParameter Description of the predicted parameter (e.g. Css).
    #' @param iviveType Whether the value is a measurement or a prediction.
    #' @param iviveValue Value of the parameter.
    #' @param invivoforal Whether an in vivo measured oral bioavailability (Foral) was used for this calculation.
    #' @param httkbasis Whether the underlying HTTK parameters were measured, QSPR-predicted, or a mix.
    #' @param iviveUnits Units of the parameter value.
    #' @param iviveSpecies Species for which the prediction was made.
    #' @param datasourcespecies Species from which the underlying HTTK parameters were derived (e.g. human, rat, mouse).
    #' @param cohortUncertainty Whether the Monte Carlo simulation includes measurement uncertainty.
    #' @param cohortVariability Whether the Monte Carlo simulation includes biological variability.
    #' @param route Route of exposure (e.g. oral, dermal, inhalation).
    #' @param ... Other optional arguments.
    initialize = function(`cichemId`, `exportDate`, `dataVersion`, `reference` = NULL, `pmid` = NULL, `doi` = NULL, `model` = NULL, `modelRefDoi` = NULL, `modelRefPmid` = NULL, `modelRef` = NULL, `cohortPercentile` = NULL, `cohortSpecies` = NULL, `cohortSource` = NULL, `cohortDescription` = NULL, `routeDescription` = NULL, `routeUnits` = NULL, `routeMagnitude` = NULL, `iviveParameter` = NULL, `iviveType` = NULL, `iviveValue` = NULL, `invivoforal` = NULL, `httkbasis` = NULL, `iviveUnits` = NULL, `iviveSpecies` = NULL, `datasourcespecies` = NULL, `cohortUncertainty` = NULL, `cohortVariability` = NULL, `route` = NULL, ...) {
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
      if (!is.null(`reference`)) {
        if (!(is.character(`reference`) && length(`reference`) == 1)) {
          stop(paste("Error! Invalid data for `reference`. Must be a string:", `reference`))
        }
        self$`reference` <- `reference`
      }
      if (!is.null(`pmid`)) {
        if (!(is.character(`pmid`) && length(`pmid`) == 1)) {
          stop(paste("Error! Invalid data for `pmid`. Must be a string:", `pmid`))
        }
        self$`pmid` <- `pmid`
      }
      if (!is.null(`doi`)) {
        if (!(is.character(`doi`) && length(`doi`) == 1)) {
          stop(paste("Error! Invalid data for `doi`. Must be a string:", `doi`))
        }
        self$`doi` <- `doi`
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
      if (!is.null(`cohortPercentile`)) {
        if (!(is.character(`cohortPercentile`) && length(`cohortPercentile`) == 1)) {
          stop(paste("Error! Invalid data for `cohortPercentile`. Must be a string:", `cohortPercentile`))
        }
        self$`cohortPercentile` <- `cohortPercentile`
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
      if (!is.null(`cohortDescription`)) {
        if (!(is.character(`cohortDescription`) && length(`cohortDescription`) == 1)) {
          stop(paste("Error! Invalid data for `cohortDescription`. Must be a string:", `cohortDescription`))
        }
        self$`cohortDescription` <- `cohortDescription`
      }
      if (!is.null(`routeDescription`)) {
        if (!(is.character(`routeDescription`) && length(`routeDescription`) == 1)) {
          stop(paste("Error! Invalid data for `routeDescription`. Must be a string:", `routeDescription`))
        }
        self$`routeDescription` <- `routeDescription`
      }
      if (!is.null(`routeUnits`)) {
        if (!(is.character(`routeUnits`) && length(`routeUnits`) == 1)) {
          stop(paste("Error! Invalid data for `routeUnits`. Must be a string:", `routeUnits`))
        }
        self$`routeUnits` <- `routeUnits`
      }
      if (!is.null(`routeMagnitude`)) {
        self$`routeMagnitude` <- `routeMagnitude`
      }
      if (!is.null(`iviveParameter`)) {
        if (!(is.character(`iviveParameter`) && length(`iviveParameter`) == 1)) {
          stop(paste("Error! Invalid data for `iviveParameter`. Must be a string:", `iviveParameter`))
        }
        self$`iviveParameter` <- `iviveParameter`
      }
      if (!is.null(`iviveType`)) {
        if (!(is.character(`iviveType`) && length(`iviveType`) == 1)) {
          stop(paste("Error! Invalid data for `iviveType`. Must be a string:", `iviveType`))
        }
        self$`iviveType` <- `iviveType`
      }
      if (!is.null(`iviveValue`)) {
        self$`iviveValue` <- `iviveValue`
      }
      if (!is.null(`invivoforal`)) {
        if (!(is.logical(`invivoforal`) && length(`invivoforal`) == 1)) {
          stop(paste("Error! Invalid data for `invivoforal`. Must be a boolean:", `invivoforal`))
        }
        self$`invivoforal` <- `invivoforal`
      }
      if (!is.null(`httkbasis`)) {
        if (!(is.character(`httkbasis`) && length(`httkbasis`) == 1)) {
          stop(paste("Error! Invalid data for `httkbasis`. Must be a string:", `httkbasis`))
        }
        self$`httkbasis` <- `httkbasis`
      }
      if (!is.null(`iviveUnits`)) {
        if (!(is.character(`iviveUnits`) && length(`iviveUnits`) == 1)) {
          stop(paste("Error! Invalid data for `iviveUnits`. Must be a string:", `iviveUnits`))
        }
        self$`iviveUnits` <- `iviveUnits`
      }
      if (!is.null(`iviveSpecies`)) {
        if (!(is.character(`iviveSpecies`) && length(`iviveSpecies`) == 1)) {
          stop(paste("Error! Invalid data for `iviveSpecies`. Must be a string:", `iviveSpecies`))
        }
        self$`iviveSpecies` <- `iviveSpecies`
      }
      if (!is.null(`datasourcespecies`)) {
        if (!(is.character(`datasourcespecies`) && length(`datasourcespecies`) == 1)) {
          stop(paste("Error! Invalid data for `datasourcespecies`. Must be a string:", `datasourcespecies`))
        }
        self$`datasourcespecies` <- `datasourcespecies`
      }
      if (!is.null(`cohortUncertainty`)) {
        if (!(is.logical(`cohortUncertainty`) && length(`cohortUncertainty`) == 1)) {
          stop(paste("Error! Invalid data for `cohortUncertainty`. Must be a boolean:", `cohortUncertainty`))
        }
        self$`cohortUncertainty` <- `cohortUncertainty`
      }
      if (!is.null(`cohortVariability`)) {
        if (!(is.logical(`cohortVariability`) && length(`cohortVariability`) == 1)) {
          stop(paste("Error! Invalid data for `cohortVariability`. Must be a boolean:", `cohortVariability`))
        }
        self$`cohortVariability` <- `cohortVariability`
      }
      if (!is.null(`route`)) {
        if (!(is.character(`route`) && length(`route`) == 1)) {
          stop(paste("Error! Invalid data for `route`. Must be a string:", `route`))
        }
        self$`route` <- `route`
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
    #' @return IviveFullResponse as a base R list.
    #' @examples
    #' # convert array of IviveFullResponse (x) to a data frame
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
    #' Convert IviveFullResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      IviveFullResponseObject <- list()
      if (!is.null(self$`cichemId`)) {
        IviveFullResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`reference`)) {
        IviveFullResponseObject[["reference"]] <-
          self$`reference`
      }
      if (!is.null(self$`pmid`)) {
        IviveFullResponseObject[["pmid"]] <-
          self$`pmid`
      }
      if (!is.null(self$`doi`)) {
        IviveFullResponseObject[["doi"]] <-
          self$`doi`
      }
      if (!is.null(self$`model`)) {
        IviveFullResponseObject[["model"]] <-
          self$`model`
      }
      if (!is.null(self$`modelRefDoi`)) {
        IviveFullResponseObject[["modelRefDoi"]] <-
          self$`modelRefDoi`
      }
      if (!is.null(self$`modelRefPmid`)) {
        IviveFullResponseObject[["modelRefPmid"]] <-
          self$`modelRefPmid`
      }
      if (!is.null(self$`modelRef`)) {
        IviveFullResponseObject[["modelRef"]] <-
          self$`modelRef`
      }
      if (!is.null(self$`cohortPercentile`)) {
        IviveFullResponseObject[["cohortPercentile"]] <-
          self$`cohortPercentile`
      }
      if (!is.null(self$`cohortSpecies`)) {
        IviveFullResponseObject[["cohortSpecies"]] <-
          self$`cohortSpecies`
      }
      if (!is.null(self$`cohortSource`)) {
        IviveFullResponseObject[["cohortSource"]] <-
          self$`cohortSource`
      }
      if (!is.null(self$`cohortDescription`)) {
        IviveFullResponseObject[["cohortDescription"]] <-
          self$`cohortDescription`
      }
      if (!is.null(self$`routeDescription`)) {
        IviveFullResponseObject[["routeDescription"]] <-
          self$`routeDescription`
      }
      if (!is.null(self$`routeUnits`)) {
        IviveFullResponseObject[["routeUnits"]] <-
          self$`routeUnits`
      }
      if (!is.null(self$`routeMagnitude`)) {
        IviveFullResponseObject[["routeMagnitude"]] <-
          self$`routeMagnitude`
      }
      if (!is.null(self$`iviveParameter`)) {
        IviveFullResponseObject[["iviveParameter"]] <-
          self$`iviveParameter`
      }
      if (!is.null(self$`iviveType`)) {
        IviveFullResponseObject[["iviveType"]] <-
          self$`iviveType`
      }
      if (!is.null(self$`iviveValue`)) {
        IviveFullResponseObject[["iviveValue"]] <-
          self$`iviveValue`
      }
      if (!is.null(self$`invivoforal`)) {
        IviveFullResponseObject[["invivoforal"]] <-
          self$`invivoforal`
      }
      if (!is.null(self$`httkbasis`)) {
        IviveFullResponseObject[["httkbasis"]] <-
          self$`httkbasis`
      }
      if (!is.null(self$`iviveUnits`)) {
        IviveFullResponseObject[["iviveUnits"]] <-
          self$`iviveUnits`
      }
      if (!is.null(self$`iviveSpecies`)) {
        IviveFullResponseObject[["iviveSpecies"]] <-
          self$`iviveSpecies`
      }
      if (!is.null(self$`datasourcespecies`)) {
        IviveFullResponseObject[["datasourcespecies"]] <-
          self$`datasourcespecies`
      }
      if (!is.null(self$`exportDate`)) {
        IviveFullResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        IviveFullResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      if (!is.null(self$`cohortUncertainty`)) {
        IviveFullResponseObject[["cohortUncertainty"]] <-
          self$`cohortUncertainty`
      }
      if (!is.null(self$`cohortVariability`)) {
        IviveFullResponseObject[["cohortVariability"]] <-
          self$`cohortVariability`
      }
      if (!is.null(self$`route`)) {
        IviveFullResponseObject[["route"]] <-
          self$`route`
      }
      return(IviveFullResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of IviveFullResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of IviveFullResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`cichemId`)) {
        self$`cichemId` <- this_object$`cichemId`
      }
      if (!is.null(this_object$`reference`)) {
        self$`reference` <- this_object$`reference`
      }
      if (!is.null(this_object$`pmid`)) {
        self$`pmid` <- this_object$`pmid`
      }
      if (!is.null(this_object$`doi`)) {
        self$`doi` <- this_object$`doi`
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
      if (!is.null(this_object$`cohortPercentile`)) {
        self$`cohortPercentile` <- this_object$`cohortPercentile`
      }
      if (!is.null(this_object$`cohortSpecies`)) {
        self$`cohortSpecies` <- this_object$`cohortSpecies`
      }
      if (!is.null(this_object$`cohortSource`)) {
        self$`cohortSource` <- this_object$`cohortSource`
      }
      if (!is.null(this_object$`cohortDescription`)) {
        self$`cohortDescription` <- this_object$`cohortDescription`
      }
      if (!is.null(this_object$`routeDescription`)) {
        self$`routeDescription` <- this_object$`routeDescription`
      }
      if (!is.null(this_object$`routeUnits`)) {
        self$`routeUnits` <- this_object$`routeUnits`
      }
      if (!is.null(this_object$`routeMagnitude`)) {
        self$`routeMagnitude` <- this_object$`routeMagnitude`
      }
      if (!is.null(this_object$`iviveParameter`)) {
        self$`iviveParameter` <- this_object$`iviveParameter`
      }
      if (!is.null(this_object$`iviveType`)) {
        self$`iviveType` <- this_object$`iviveType`
      }
      if (!is.null(this_object$`iviveValue`)) {
        self$`iviveValue` <- this_object$`iviveValue`
      }
      if (!is.null(this_object$`invivoforal`)) {
        self$`invivoforal` <- this_object$`invivoforal`
      }
      if (!is.null(this_object$`httkbasis`)) {
        self$`httkbasis` <- this_object$`httkbasis`
      }
      if (!is.null(this_object$`iviveUnits`)) {
        self$`iviveUnits` <- this_object$`iviveUnits`
      }
      if (!is.null(this_object$`iviveSpecies`)) {
        self$`iviveSpecies` <- this_object$`iviveSpecies`
      }
      if (!is.null(this_object$`datasourcespecies`)) {
        self$`datasourcespecies` <- this_object$`datasourcespecies`
      }
      if (!is.null(this_object$`exportDate`)) {
        self$`exportDate` <- this_object$`exportDate`
      }
      if (!is.null(this_object$`dataVersion`)) {
        self$`dataVersion` <- this_object$`dataVersion`
      }
      if (!is.null(this_object$`cohortUncertainty`)) {
        self$`cohortUncertainty` <- this_object$`cohortUncertainty`
      }
      if (!is.null(this_object$`cohortVariability`)) {
        self$`cohortVariability` <- this_object$`cohortVariability`
      }
      if (!is.null(this_object$`route`)) {
        self$`route` <- this_object$`route`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return IviveFullResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of IviveFullResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of IviveFullResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`cichemId` <- this_object$`cichemId`
      self$`reference` <- this_object$`reference`
      self$`pmid` <- this_object$`pmid`
      self$`doi` <- this_object$`doi`
      self$`model` <- this_object$`model`
      self$`modelRefDoi` <- this_object$`modelRefDoi`
      self$`modelRefPmid` <- this_object$`modelRefPmid`
      self$`modelRef` <- this_object$`modelRef`
      self$`cohortPercentile` <- this_object$`cohortPercentile`
      self$`cohortSpecies` <- this_object$`cohortSpecies`
      self$`cohortSource` <- this_object$`cohortSource`
      self$`cohortDescription` <- this_object$`cohortDescription`
      self$`routeDescription` <- this_object$`routeDescription`
      self$`routeUnits` <- this_object$`routeUnits`
      self$`routeMagnitude` <- this_object$`routeMagnitude`
      self$`iviveParameter` <- this_object$`iviveParameter`
      self$`iviveType` <- this_object$`iviveType`
      self$`iviveValue` <- this_object$`iviveValue`
      self$`invivoforal` <- this_object$`invivoforal`
      self$`httkbasis` <- this_object$`httkbasis`
      self$`iviveUnits` <- this_object$`iviveUnits`
      self$`iviveSpecies` <- this_object$`iviveSpecies`
      self$`datasourcespecies` <- this_object$`datasourcespecies`
      self$`exportDate` <- this_object$`exportDate`
      self$`dataVersion` <- this_object$`dataVersion`
      self$`cohortUncertainty` <- this_object$`cohortUncertainty`
      self$`cohortVariability` <- this_object$`cohortVariability`
      self$`route` <- this_object$`route`
      self
    },

    #' @description
    #' Validate JSON input with respect to IviveFullResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for IviveFullResponse: the required field `cichemId` is missing."))
      }
      # check the required field `exportDate`
      if (!is.null(input_json$`exportDate`)) {
        if (!(is.character(input_json$`exportDate`) && length(input_json$`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", input_json$`exportDate`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for IviveFullResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for IviveFullResponse: the required field `dataVersion` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of IviveFullResponse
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
# IviveFullResponse$unlock()
#
## Below is an example to define the print function
# IviveFullResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# IviveFullResponse$lock()

