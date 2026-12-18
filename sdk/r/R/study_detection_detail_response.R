#' Create a new StudyDetectionDetailResponse
#'
#' @description
#' Study detection detailed response with all available fields including location, detection limits, and references
#'
#' @docType class
#' @title StudyDetectionDetailResponse
#' @description StudyDetectionDetailResponse Class
#' @format An \code{R6Class} generator object
#' @field id Unique identifier integer
#' @field cichemId Chemical identifier character
#' @field dtxsid DSSTox substance identifier character
#' @field reportedChemicalName Reported chemical name character [optional]
#' @field reportedCasrn Reported CASRN character [optional]
#' @field reportedMedium Reported medium character [optional]
#' @field reportedSpecies Reported species character [optional]
#' @field reportedPopulation Reported population character [optional]
#' @field reportedSubpopulation Reported subpopulation character [optional]
#' @field harmonizedMedium Harmonized medium classification character [optional]
#' @field chemicalStudygroupId Chemical study group identifier character [optional]
#' @field reportedStatistic Reported statistic type character [optional]
#' @field reportedResult Reported result value character [optional]
#' @field reportedUnits Reported units character [optional]
#' @field reportedDates Reported dates character [optional]
#' @field years Study years character [optional]
#' @field cleanedUnits Cleaned/standardized units character [optional]
#' @field loq Limit of quantification character [optional]
#' @field lod Limit of detection character [optional]
#' @field reportedN Sample size integer [optional]
#' @field reportedNumDetects Number of detections integer [optional]
#' @field reportedDetectRate Detection rate character [optional]
#' @field detectNote Detection note character [optional]
#' @field detected Detection flag (0=not detected, 1=detected) integer [optional]
#' @field reportedLocation Reported location character [optional]
#' @field country Country character [optional]
#' @field stateOrProvince State or province character [optional]
#' @field reportedReference Reported reference character [optional]
#' @field reportedLink Reported link/URL character [optional]
#' @field fullSourceName Full source name character [optional]
#' @field shortSourceName Short source name character [optional]
#' @field sourceDescription Source description character [optional]
#' @field exportDate Export timestamp character
#' @field dataVersion Data version character
#' @field projection  character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
StudyDetectionDetailResponse <- R6::R6Class(
  "StudyDetectionDetailResponse",
  public = list(
    `id` = NULL,
    `cichemId` = NULL,
    `dtxsid` = NULL,
    `reportedChemicalName` = NULL,
    `reportedCasrn` = NULL,
    `reportedMedium` = NULL,
    `reportedSpecies` = NULL,
    `reportedPopulation` = NULL,
    `reportedSubpopulation` = NULL,
    `harmonizedMedium` = NULL,
    `chemicalStudygroupId` = NULL,
    `reportedStatistic` = NULL,
    `reportedResult` = NULL,
    `reportedUnits` = NULL,
    `reportedDates` = NULL,
    `years` = NULL,
    `cleanedUnits` = NULL,
    `loq` = NULL,
    `lod` = NULL,
    `reportedN` = NULL,
    `reportedNumDetects` = NULL,
    `reportedDetectRate` = NULL,
    `detectNote` = NULL,
    `detected` = NULL,
    `reportedLocation` = NULL,
    `country` = NULL,
    `stateOrProvince` = NULL,
    `reportedReference` = NULL,
    `reportedLink` = NULL,
    `fullSourceName` = NULL,
    `shortSourceName` = NULL,
    `sourceDescription` = NULL,
    `exportDate` = NULL,
    `dataVersion` = NULL,
    `projection` = NULL,

    #' @description
    #' Initialize a new StudyDetectionDetailResponse class.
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
    #' @param reportedPopulation Reported population
    #' @param reportedSubpopulation Reported subpopulation
    #' @param harmonizedMedium Harmonized medium classification
    #' @param chemicalStudygroupId Chemical study group identifier
    #' @param reportedStatistic Reported statistic type
    #' @param reportedResult Reported result value
    #' @param reportedUnits Reported units
    #' @param reportedDates Reported dates
    #' @param years Study years
    #' @param cleanedUnits Cleaned/standardized units
    #' @param loq Limit of quantification
    #' @param lod Limit of detection
    #' @param reportedN Sample size
    #' @param reportedNumDetects Number of detections
    #' @param reportedDetectRate Detection rate
    #' @param detectNote Detection note
    #' @param detected Detection flag (0=not detected, 1=detected)
    #' @param reportedLocation Reported location
    #' @param country Country
    #' @param stateOrProvince State or province
    #' @param reportedReference Reported reference
    #' @param reportedLink Reported link/URL
    #' @param fullSourceName Full source name
    #' @param shortSourceName Short source name
    #' @param sourceDescription Source description
    #' @param ... Other optional arguments.
    initialize = function(`id`, `cichemId`, `dtxsid`, `exportDate`, `dataVersion`, `projection`, `reportedChemicalName` = NULL, `reportedCasrn` = NULL, `reportedMedium` = NULL, `reportedSpecies` = NULL, `reportedPopulation` = NULL, `reportedSubpopulation` = NULL, `harmonizedMedium` = NULL, `chemicalStudygroupId` = NULL, `reportedStatistic` = NULL, `reportedResult` = NULL, `reportedUnits` = NULL, `reportedDates` = NULL, `years` = NULL, `cleanedUnits` = NULL, `loq` = NULL, `lod` = NULL, `reportedN` = NULL, `reportedNumDetects` = NULL, `reportedDetectRate` = NULL, `detectNote` = NULL, `detected` = NULL, `reportedLocation` = NULL, `country` = NULL, `stateOrProvince` = NULL, `reportedReference` = NULL, `reportedLink` = NULL, `fullSourceName` = NULL, `shortSourceName` = NULL, `sourceDescription` = NULL, ...) {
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
      if (!is.null(`reportedPopulation`)) {
        if (!(is.character(`reportedPopulation`) && length(`reportedPopulation`) == 1)) {
          stop(paste("Error! Invalid data for `reportedPopulation`. Must be a string:", `reportedPopulation`))
        }
        self$`reportedPopulation` <- `reportedPopulation`
      }
      if (!is.null(`reportedSubpopulation`)) {
        if (!(is.character(`reportedSubpopulation`) && length(`reportedSubpopulation`) == 1)) {
          stop(paste("Error! Invalid data for `reportedSubpopulation`. Must be a string:", `reportedSubpopulation`))
        }
        self$`reportedSubpopulation` <- `reportedSubpopulation`
      }
      if (!is.null(`harmonizedMedium`)) {
        if (!(is.character(`harmonizedMedium`) && length(`harmonizedMedium`) == 1)) {
          stop(paste("Error! Invalid data for `harmonizedMedium`. Must be a string:", `harmonizedMedium`))
        }
        self$`harmonizedMedium` <- `harmonizedMedium`
      }
      if (!is.null(`chemicalStudygroupId`)) {
        if (!(is.character(`chemicalStudygroupId`) && length(`chemicalStudygroupId`) == 1)) {
          stop(paste("Error! Invalid data for `chemicalStudygroupId`. Must be a string:", `chemicalStudygroupId`))
        }
        self$`chemicalStudygroupId` <- `chemicalStudygroupId`
      }
      if (!is.null(`reportedStatistic`)) {
        if (!(is.character(`reportedStatistic`) && length(`reportedStatistic`) == 1)) {
          stop(paste("Error! Invalid data for `reportedStatistic`. Must be a string:", `reportedStatistic`))
        }
        self$`reportedStatistic` <- `reportedStatistic`
      }
      if (!is.null(`reportedResult`)) {
        if (!(is.character(`reportedResult`) && length(`reportedResult`) == 1)) {
          stop(paste("Error! Invalid data for `reportedResult`. Must be a string:", `reportedResult`))
        }
        self$`reportedResult` <- `reportedResult`
      }
      if (!is.null(`reportedUnits`)) {
        if (!(is.character(`reportedUnits`) && length(`reportedUnits`) == 1)) {
          stop(paste("Error! Invalid data for `reportedUnits`. Must be a string:", `reportedUnits`))
        }
        self$`reportedUnits` <- `reportedUnits`
      }
      if (!is.null(`reportedDates`)) {
        if (!(is.character(`reportedDates`) && length(`reportedDates`) == 1)) {
          stop(paste("Error! Invalid data for `reportedDates`. Must be a string:", `reportedDates`))
        }
        self$`reportedDates` <- `reportedDates`
      }
      if (!is.null(`years`)) {
        if (!(is.character(`years`) && length(`years`) == 1)) {
          stop(paste("Error! Invalid data for `years`. Must be a string:", `years`))
        }
        self$`years` <- `years`
      }
      if (!is.null(`cleanedUnits`)) {
        if (!(is.character(`cleanedUnits`) && length(`cleanedUnits`) == 1)) {
          stop(paste("Error! Invalid data for `cleanedUnits`. Must be a string:", `cleanedUnits`))
        }
        self$`cleanedUnits` <- `cleanedUnits`
      }
      if (!is.null(`loq`)) {
        if (!(is.character(`loq`) && length(`loq`) == 1)) {
          stop(paste("Error! Invalid data for `loq`. Must be a string:", `loq`))
        }
        self$`loq` <- `loq`
      }
      if (!is.null(`lod`)) {
        if (!(is.character(`lod`) && length(`lod`) == 1)) {
          stop(paste("Error! Invalid data for `lod`. Must be a string:", `lod`))
        }
        self$`lod` <- `lod`
      }
      if (!is.null(`reportedN`)) {
        if (!(is.numeric(`reportedN`) && length(`reportedN`) == 1)) {
          stop(paste("Error! Invalid data for `reportedN`. Must be an integer:", `reportedN`))
        }
        self$`reportedN` <- `reportedN`
      }
      if (!is.null(`reportedNumDetects`)) {
        if (!(is.numeric(`reportedNumDetects`) && length(`reportedNumDetects`) == 1)) {
          stop(paste("Error! Invalid data for `reportedNumDetects`. Must be an integer:", `reportedNumDetects`))
        }
        self$`reportedNumDetects` <- `reportedNumDetects`
      }
      if (!is.null(`reportedDetectRate`)) {
        if (!(is.character(`reportedDetectRate`) && length(`reportedDetectRate`) == 1)) {
          stop(paste("Error! Invalid data for `reportedDetectRate`. Must be a string:", `reportedDetectRate`))
        }
        self$`reportedDetectRate` <- `reportedDetectRate`
      }
      if (!is.null(`detectNote`)) {
        if (!(is.character(`detectNote`) && length(`detectNote`) == 1)) {
          stop(paste("Error! Invalid data for `detectNote`. Must be a string:", `detectNote`))
        }
        self$`detectNote` <- `detectNote`
      }
      if (!is.null(`detected`)) {
        if (!(is.numeric(`detected`) && length(`detected`) == 1)) {
          stop(paste("Error! Invalid data for `detected`. Must be an integer:", `detected`))
        }
        self$`detected` <- `detected`
      }
      if (!is.null(`reportedLocation`)) {
        if (!(is.character(`reportedLocation`) && length(`reportedLocation`) == 1)) {
          stop(paste("Error! Invalid data for `reportedLocation`. Must be a string:", `reportedLocation`))
        }
        self$`reportedLocation` <- `reportedLocation`
      }
      if (!is.null(`country`)) {
        if (!(is.character(`country`) && length(`country`) == 1)) {
          stop(paste("Error! Invalid data for `country`. Must be a string:", `country`))
        }
        self$`country` <- `country`
      }
      if (!is.null(`stateOrProvince`)) {
        if (!(is.character(`stateOrProvince`) && length(`stateOrProvince`) == 1)) {
          stop(paste("Error! Invalid data for `stateOrProvince`. Must be a string:", `stateOrProvince`))
        }
        self$`stateOrProvince` <- `stateOrProvince`
      }
      if (!is.null(`reportedReference`)) {
        if (!(is.character(`reportedReference`) && length(`reportedReference`) == 1)) {
          stop(paste("Error! Invalid data for `reportedReference`. Must be a string:", `reportedReference`))
        }
        self$`reportedReference` <- `reportedReference`
      }
      if (!is.null(`reportedLink`)) {
        if (!(is.character(`reportedLink`) && length(`reportedLink`) == 1)) {
          stop(paste("Error! Invalid data for `reportedLink`. Must be a string:", `reportedLink`))
        }
        self$`reportedLink` <- `reportedLink`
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
    #' @return StudyDetectionDetailResponse as a base R list.
    #' @examples
    #' # convert array of StudyDetectionDetailResponse (x) to a data frame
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
    #' Convert StudyDetectionDetailResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      StudyDetectionDetailResponseObject <- list()
      if (!is.null(self$`id`)) {
        StudyDetectionDetailResponseObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`cichemId`)) {
        StudyDetectionDetailResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`dtxsid`)) {
        StudyDetectionDetailResponseObject[["dtxsid"]] <-
          self$`dtxsid`
      }
      if (!is.null(self$`reportedChemicalName`)) {
        StudyDetectionDetailResponseObject[["reportedChemicalName"]] <-
          self$`reportedChemicalName`
      }
      if (!is.null(self$`reportedCasrn`)) {
        StudyDetectionDetailResponseObject[["reportedCasrn"]] <-
          self$`reportedCasrn`
      }
      if (!is.null(self$`reportedMedium`)) {
        StudyDetectionDetailResponseObject[["reportedMedium"]] <-
          self$`reportedMedium`
      }
      if (!is.null(self$`reportedSpecies`)) {
        StudyDetectionDetailResponseObject[["reportedSpecies"]] <-
          self$`reportedSpecies`
      }
      if (!is.null(self$`reportedPopulation`)) {
        StudyDetectionDetailResponseObject[["reportedPopulation"]] <-
          self$`reportedPopulation`
      }
      if (!is.null(self$`reportedSubpopulation`)) {
        StudyDetectionDetailResponseObject[["reportedSubpopulation"]] <-
          self$`reportedSubpopulation`
      }
      if (!is.null(self$`harmonizedMedium`)) {
        StudyDetectionDetailResponseObject[["harmonizedMedium"]] <-
          self$`harmonizedMedium`
      }
      if (!is.null(self$`chemicalStudygroupId`)) {
        StudyDetectionDetailResponseObject[["chemicalStudygroupId"]] <-
          self$`chemicalStudygroupId`
      }
      if (!is.null(self$`reportedStatistic`)) {
        StudyDetectionDetailResponseObject[["reportedStatistic"]] <-
          self$`reportedStatistic`
      }
      if (!is.null(self$`reportedResult`)) {
        StudyDetectionDetailResponseObject[["reportedResult"]] <-
          self$`reportedResult`
      }
      if (!is.null(self$`reportedUnits`)) {
        StudyDetectionDetailResponseObject[["reportedUnits"]] <-
          self$`reportedUnits`
      }
      if (!is.null(self$`reportedDates`)) {
        StudyDetectionDetailResponseObject[["reportedDates"]] <-
          self$`reportedDates`
      }
      if (!is.null(self$`years`)) {
        StudyDetectionDetailResponseObject[["years"]] <-
          self$`years`
      }
      if (!is.null(self$`cleanedUnits`)) {
        StudyDetectionDetailResponseObject[["cleanedUnits"]] <-
          self$`cleanedUnits`
      }
      if (!is.null(self$`loq`)) {
        StudyDetectionDetailResponseObject[["loq"]] <-
          self$`loq`
      }
      if (!is.null(self$`lod`)) {
        StudyDetectionDetailResponseObject[["lod"]] <-
          self$`lod`
      }
      if (!is.null(self$`reportedN`)) {
        StudyDetectionDetailResponseObject[["reportedN"]] <-
          self$`reportedN`
      }
      if (!is.null(self$`reportedNumDetects`)) {
        StudyDetectionDetailResponseObject[["reportedNumDetects"]] <-
          self$`reportedNumDetects`
      }
      if (!is.null(self$`reportedDetectRate`)) {
        StudyDetectionDetailResponseObject[["reportedDetectRate"]] <-
          self$`reportedDetectRate`
      }
      if (!is.null(self$`detectNote`)) {
        StudyDetectionDetailResponseObject[["detectNote"]] <-
          self$`detectNote`
      }
      if (!is.null(self$`detected`)) {
        StudyDetectionDetailResponseObject[["detected"]] <-
          self$`detected`
      }
      if (!is.null(self$`reportedLocation`)) {
        StudyDetectionDetailResponseObject[["reportedLocation"]] <-
          self$`reportedLocation`
      }
      if (!is.null(self$`country`)) {
        StudyDetectionDetailResponseObject[["country"]] <-
          self$`country`
      }
      if (!is.null(self$`stateOrProvince`)) {
        StudyDetectionDetailResponseObject[["stateOrProvince"]] <-
          self$`stateOrProvince`
      }
      if (!is.null(self$`reportedReference`)) {
        StudyDetectionDetailResponseObject[["reportedReference"]] <-
          self$`reportedReference`
      }
      if (!is.null(self$`reportedLink`)) {
        StudyDetectionDetailResponseObject[["reportedLink"]] <-
          self$`reportedLink`
      }
      if (!is.null(self$`fullSourceName`)) {
        StudyDetectionDetailResponseObject[["fullSourceName"]] <-
          self$`fullSourceName`
      }
      if (!is.null(self$`shortSourceName`)) {
        StudyDetectionDetailResponseObject[["shortSourceName"]] <-
          self$`shortSourceName`
      }
      if (!is.null(self$`sourceDescription`)) {
        StudyDetectionDetailResponseObject[["sourceDescription"]] <-
          self$`sourceDescription`
      }
      if (!is.null(self$`exportDate`)) {
        StudyDetectionDetailResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        StudyDetectionDetailResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      if (!is.null(self$`projection`)) {
        StudyDetectionDetailResponseObject[["projection"]] <-
          self$`projection`
      }
      return(StudyDetectionDetailResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of StudyDetectionDetailResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of StudyDetectionDetailResponse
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
      if (!is.null(this_object$`reportedPopulation`)) {
        self$`reportedPopulation` <- this_object$`reportedPopulation`
      }
      if (!is.null(this_object$`reportedSubpopulation`)) {
        self$`reportedSubpopulation` <- this_object$`reportedSubpopulation`
      }
      if (!is.null(this_object$`harmonizedMedium`)) {
        self$`harmonizedMedium` <- this_object$`harmonizedMedium`
      }
      if (!is.null(this_object$`chemicalStudygroupId`)) {
        self$`chemicalStudygroupId` <- this_object$`chemicalStudygroupId`
      }
      if (!is.null(this_object$`reportedStatistic`)) {
        self$`reportedStatistic` <- this_object$`reportedStatistic`
      }
      if (!is.null(this_object$`reportedResult`)) {
        self$`reportedResult` <- this_object$`reportedResult`
      }
      if (!is.null(this_object$`reportedUnits`)) {
        self$`reportedUnits` <- this_object$`reportedUnits`
      }
      if (!is.null(this_object$`reportedDates`)) {
        self$`reportedDates` <- this_object$`reportedDates`
      }
      if (!is.null(this_object$`years`)) {
        self$`years` <- this_object$`years`
      }
      if (!is.null(this_object$`cleanedUnits`)) {
        self$`cleanedUnits` <- this_object$`cleanedUnits`
      }
      if (!is.null(this_object$`loq`)) {
        self$`loq` <- this_object$`loq`
      }
      if (!is.null(this_object$`lod`)) {
        self$`lod` <- this_object$`lod`
      }
      if (!is.null(this_object$`reportedN`)) {
        self$`reportedN` <- this_object$`reportedN`
      }
      if (!is.null(this_object$`reportedNumDetects`)) {
        self$`reportedNumDetects` <- this_object$`reportedNumDetects`
      }
      if (!is.null(this_object$`reportedDetectRate`)) {
        self$`reportedDetectRate` <- this_object$`reportedDetectRate`
      }
      if (!is.null(this_object$`detectNote`)) {
        self$`detectNote` <- this_object$`detectNote`
      }
      if (!is.null(this_object$`detected`)) {
        self$`detected` <- this_object$`detected`
      }
      if (!is.null(this_object$`reportedLocation`)) {
        self$`reportedLocation` <- this_object$`reportedLocation`
      }
      if (!is.null(this_object$`country`)) {
        self$`country` <- this_object$`country`
      }
      if (!is.null(this_object$`stateOrProvince`)) {
        self$`stateOrProvince` <- this_object$`stateOrProvince`
      }
      if (!is.null(this_object$`reportedReference`)) {
        self$`reportedReference` <- this_object$`reportedReference`
      }
      if (!is.null(this_object$`reportedLink`)) {
        self$`reportedLink` <- this_object$`reportedLink`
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
    #' @return StudyDetectionDetailResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of StudyDetectionDetailResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of StudyDetectionDetailResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`cichemId` <- this_object$`cichemId`
      self$`dtxsid` <- this_object$`dtxsid`
      self$`reportedChemicalName` <- this_object$`reportedChemicalName`
      self$`reportedCasrn` <- this_object$`reportedCasrn`
      self$`reportedMedium` <- this_object$`reportedMedium`
      self$`reportedSpecies` <- this_object$`reportedSpecies`
      self$`reportedPopulation` <- this_object$`reportedPopulation`
      self$`reportedSubpopulation` <- this_object$`reportedSubpopulation`
      self$`harmonizedMedium` <- this_object$`harmonizedMedium`
      self$`chemicalStudygroupId` <- this_object$`chemicalStudygroupId`
      self$`reportedStatistic` <- this_object$`reportedStatistic`
      self$`reportedResult` <- this_object$`reportedResult`
      self$`reportedUnits` <- this_object$`reportedUnits`
      self$`reportedDates` <- this_object$`reportedDates`
      self$`years` <- this_object$`years`
      self$`cleanedUnits` <- this_object$`cleanedUnits`
      self$`loq` <- this_object$`loq`
      self$`lod` <- this_object$`lod`
      self$`reportedN` <- this_object$`reportedN`
      self$`reportedNumDetects` <- this_object$`reportedNumDetects`
      self$`reportedDetectRate` <- this_object$`reportedDetectRate`
      self$`detectNote` <- this_object$`detectNote`
      self$`detected` <- this_object$`detected`
      self$`reportedLocation` <- this_object$`reportedLocation`
      self$`country` <- this_object$`country`
      self$`stateOrProvince` <- this_object$`stateOrProvince`
      self$`reportedReference` <- this_object$`reportedReference`
      self$`reportedLink` <- this_object$`reportedLink`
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
    #' Validate JSON input with respect to StudyDetectionDetailResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for StudyDetectionDetailResponse: the required field `id` is missing."))
      }
      # check the required field `cichemId`
      if (!is.null(input_json$`cichemId`)) {
        if (!(is.character(input_json$`cichemId`) && length(input_json$`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", input_json$`cichemId`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for StudyDetectionDetailResponse: the required field `cichemId` is missing."))
      }
      # check the required field `dtxsid`
      if (!is.null(input_json$`dtxsid`)) {
        if (!(is.character(input_json$`dtxsid`) && length(input_json$`dtxsid`) == 1)) {
          stop(paste("Error! Invalid data for `dtxsid`. Must be a string:", input_json$`dtxsid`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for StudyDetectionDetailResponse: the required field `dtxsid` is missing."))
      }
      # check the required field `exportDate`
      if (!is.null(input_json$`exportDate`)) {
        if (!(is.character(input_json$`exportDate`) && length(input_json$`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", input_json$`exportDate`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for StudyDetectionDetailResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for StudyDetectionDetailResponse: the required field `dataVersion` is missing."))
      }
      # check the required field `projection`
      if (!is.null(input_json$`projection`)) {
        if (!(is.character(input_json$`projection`) && length(input_json$`projection`) == 1)) {
          stop(paste("Error! Invalid data for `projection`. Must be a string:", input_json$`projection`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for StudyDetectionDetailResponse: the required field `projection` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of StudyDetectionDetailResponse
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
# StudyDetectionDetailResponse$unlock()
#
## Below is an example to define the print function
# StudyDetectionDetailResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# StudyDetectionDetailResponse$lock()

