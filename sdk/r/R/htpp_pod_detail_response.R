#' Create a new HtppPodDetailResponse
#'
#' @description
#' HTPP POD detail response
#'
#' @docType class
#' @title HtppPodDetailResponse
#' @description HtppPodDetailResponse Class
#' @format An \code{R6Class} generator object
#' @field id  integer
#' @field profileSeriesId  integer [optional]
#' @field profileMetricId  integer [optional]
#' @field profileStudyId  integer [optional]
#' @field profileChemSampleId  integer [optional]
#' @field cichemId  character
#' @field studyType  character [optional]
#' @field species  character [optional]
#' @field cellType  character [optional]
#' @field isDisplayed  character [optional]
#' @field pod  numeric [optional]
#' @field isActive  character [optional]
#' @field metricName  character [optional]
#' @field metricTitle  character [optional]
#' @field seriesName  character [optional]
#' @field profileSeriesName  character [optional]
#' @field trtCond  character [optional]
#' @field expLower  numeric [optional]
#' @field expUpper  numeric [optional]
#' @field expUnit  character [optional]
#' @field expN  integer [optional]
#' @field expAll Exposure values as JSON; structure varies by source \link{AnyType} [optional]
#' @field ctrlType  character [optional]
#' @field isRef  character [optional]
#' @field pgId  character [optional]
#' @field blockId  character [optional]
#' @field isEnvSample  character [optional]
#' @field isMixture  character [optional]
#' @field spid  character [optional]
#' @field solvent  character [optional]
#' @field studyName  character [optional]
#' @field studyTitle  character [optional]
#' @field studySource  character [optional]
#' @field minCategoryName  character [optional]
#' @field podExt Extended point-of-departure data as JSON; structure varies by source \link{AnyType} [optional]
#' @field metricDict Data dictionary for the extra fields in podExt \link{AnyType} [optional]
#' @field exportDate  character
#' @field dataVersion  character
#' @field projection  character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
HtppPodDetailResponse <- R6::R6Class(
  "HtppPodDetailResponse",
  public = list(
    `id` = NULL,
    `profileSeriesId` = NULL,
    `profileMetricId` = NULL,
    `profileStudyId` = NULL,
    `profileChemSampleId` = NULL,
    `cichemId` = NULL,
    `studyType` = NULL,
    `species` = NULL,
    `cellType` = NULL,
    `isDisplayed` = NULL,
    `pod` = NULL,
    `isActive` = NULL,
    `metricName` = NULL,
    `metricTitle` = NULL,
    `seriesName` = NULL,
    `profileSeriesName` = NULL,
    `trtCond` = NULL,
    `expLower` = NULL,
    `expUpper` = NULL,
    `expUnit` = NULL,
    `expN` = NULL,
    `expAll` = NULL,
    `ctrlType` = NULL,
    `isRef` = NULL,
    `pgId` = NULL,
    `blockId` = NULL,
    `isEnvSample` = NULL,
    `isMixture` = NULL,
    `spid` = NULL,
    `solvent` = NULL,
    `studyName` = NULL,
    `studyTitle` = NULL,
    `studySource` = NULL,
    `minCategoryName` = NULL,
    `podExt` = NULL,
    `metricDict` = NULL,
    `exportDate` = NULL,
    `dataVersion` = NULL,
    `projection` = NULL,

    #' @description
    #' Initialize a new HtppPodDetailResponse class.
    #'
    #' @param id id
    #' @param cichemId cichemId
    #' @param exportDate exportDate
    #' @param dataVersion dataVersion
    #' @param projection projection
    #' @param profileSeriesId profileSeriesId
    #' @param profileMetricId profileMetricId
    #' @param profileStudyId profileStudyId
    #' @param profileChemSampleId profileChemSampleId
    #' @param studyType studyType
    #' @param species species
    #' @param cellType cellType
    #' @param isDisplayed isDisplayed
    #' @param pod pod
    #' @param isActive isActive
    #' @param metricName metricName
    #' @param metricTitle metricTitle
    #' @param seriesName seriesName
    #' @param profileSeriesName profileSeriesName
    #' @param trtCond trtCond
    #' @param expLower expLower
    #' @param expUpper expUpper
    #' @param expUnit expUnit
    #' @param expN expN
    #' @param expAll Exposure values as JSON; structure varies by source
    #' @param ctrlType ctrlType
    #' @param isRef isRef
    #' @param pgId pgId
    #' @param blockId blockId
    #' @param isEnvSample isEnvSample
    #' @param isMixture isMixture
    #' @param spid spid
    #' @param solvent solvent
    #' @param studyName studyName
    #' @param studyTitle studyTitle
    #' @param studySource studySource
    #' @param minCategoryName minCategoryName
    #' @param podExt Extended point-of-departure data as JSON; structure varies by source
    #' @param metricDict Data dictionary for the extra fields in podExt
    #' @param ... Other optional arguments.
    initialize = function(`id`, `cichemId`, `exportDate`, `dataVersion`, `projection`, `profileSeriesId` = NULL, `profileMetricId` = NULL, `profileStudyId` = NULL, `profileChemSampleId` = NULL, `studyType` = NULL, `species` = NULL, `cellType` = NULL, `isDisplayed` = NULL, `pod` = NULL, `isActive` = NULL, `metricName` = NULL, `metricTitle` = NULL, `seriesName` = NULL, `profileSeriesName` = NULL, `trtCond` = NULL, `expLower` = NULL, `expUpper` = NULL, `expUnit` = NULL, `expN` = NULL, `expAll` = NULL, `ctrlType` = NULL, `isRef` = NULL, `pgId` = NULL, `blockId` = NULL, `isEnvSample` = NULL, `isMixture` = NULL, `spid` = NULL, `solvent` = NULL, `studyName` = NULL, `studyTitle` = NULL, `studySource` = NULL, `minCategoryName` = NULL, `podExt` = NULL, `metricDict` = NULL, ...) {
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
      if (!is.null(`profileSeriesId`)) {
        if (!(is.numeric(`profileSeriesId`) && length(`profileSeriesId`) == 1)) {
          stop(paste("Error! Invalid data for `profileSeriesId`. Must be an integer:", `profileSeriesId`))
        }
        self$`profileSeriesId` <- `profileSeriesId`
      }
      if (!is.null(`profileMetricId`)) {
        if (!(is.numeric(`profileMetricId`) && length(`profileMetricId`) == 1)) {
          stop(paste("Error! Invalid data for `profileMetricId`. Must be an integer:", `profileMetricId`))
        }
        self$`profileMetricId` <- `profileMetricId`
      }
      if (!is.null(`profileStudyId`)) {
        if (!(is.numeric(`profileStudyId`) && length(`profileStudyId`) == 1)) {
          stop(paste("Error! Invalid data for `profileStudyId`. Must be an integer:", `profileStudyId`))
        }
        self$`profileStudyId` <- `profileStudyId`
      }
      if (!is.null(`profileChemSampleId`)) {
        if (!(is.numeric(`profileChemSampleId`) && length(`profileChemSampleId`) == 1)) {
          stop(paste("Error! Invalid data for `profileChemSampleId`. Must be an integer:", `profileChemSampleId`))
        }
        self$`profileChemSampleId` <- `profileChemSampleId`
      }
      if (!is.null(`studyType`)) {
        if (!(is.character(`studyType`) && length(`studyType`) == 1)) {
          stop(paste("Error! Invalid data for `studyType`. Must be a string:", `studyType`))
        }
        self$`studyType` <- `studyType`
      }
      if (!is.null(`species`)) {
        if (!(is.character(`species`) && length(`species`) == 1)) {
          stop(paste("Error! Invalid data for `species`. Must be a string:", `species`))
        }
        self$`species` <- `species`
      }
      if (!is.null(`cellType`)) {
        if (!(is.character(`cellType`) && length(`cellType`) == 1)) {
          stop(paste("Error! Invalid data for `cellType`. Must be a string:", `cellType`))
        }
        self$`cellType` <- `cellType`
      }
      if (!is.null(`isDisplayed`)) {
        if (!(is.logical(`isDisplayed`) && length(`isDisplayed`) == 1)) {
          stop(paste("Error! Invalid data for `isDisplayed`. Must be a boolean:", `isDisplayed`))
        }
        self$`isDisplayed` <- `isDisplayed`
      }
      if (!is.null(`pod`)) {
        self$`pod` <- `pod`
      }
      if (!is.null(`isActive`)) {
        if (!(is.logical(`isActive`) && length(`isActive`) == 1)) {
          stop(paste("Error! Invalid data for `isActive`. Must be a boolean:", `isActive`))
        }
        self$`isActive` <- `isActive`
      }
      if (!is.null(`metricName`)) {
        if (!(is.character(`metricName`) && length(`metricName`) == 1)) {
          stop(paste("Error! Invalid data for `metricName`. Must be a string:", `metricName`))
        }
        self$`metricName` <- `metricName`
      }
      if (!is.null(`metricTitle`)) {
        if (!(is.character(`metricTitle`) && length(`metricTitle`) == 1)) {
          stop(paste("Error! Invalid data for `metricTitle`. Must be a string:", `metricTitle`))
        }
        self$`metricTitle` <- `metricTitle`
      }
      if (!is.null(`seriesName`)) {
        if (!(is.character(`seriesName`) && length(`seriesName`) == 1)) {
          stop(paste("Error! Invalid data for `seriesName`. Must be a string:", `seriesName`))
        }
        self$`seriesName` <- `seriesName`
      }
      if (!is.null(`profileSeriesName`)) {
        if (!(is.character(`profileSeriesName`) && length(`profileSeriesName`) == 1)) {
          stop(paste("Error! Invalid data for `profileSeriesName`. Must be a string:", `profileSeriesName`))
        }
        self$`profileSeriesName` <- `profileSeriesName`
      }
      if (!is.null(`trtCond`)) {
        if (!(is.character(`trtCond`) && length(`trtCond`) == 1)) {
          stop(paste("Error! Invalid data for `trtCond`. Must be a string:", `trtCond`))
        }
        self$`trtCond` <- `trtCond`
      }
      if (!is.null(`expLower`)) {
        self$`expLower` <- `expLower`
      }
      if (!is.null(`expUpper`)) {
        self$`expUpper` <- `expUpper`
      }
      if (!is.null(`expUnit`)) {
        if (!(is.character(`expUnit`) && length(`expUnit`) == 1)) {
          stop(paste("Error! Invalid data for `expUnit`. Must be a string:", `expUnit`))
        }
        self$`expUnit` <- `expUnit`
      }
      if (!is.null(`expN`)) {
        if (!(is.numeric(`expN`) && length(`expN`) == 1)) {
          stop(paste("Error! Invalid data for `expN`. Must be an integer:", `expN`))
        }
        self$`expN` <- `expN`
      }
      if (!is.null(`expAll`)) {
        stopifnot(R6::is.R6(`expAll`))
        self$`expAll` <- `expAll`
      }
      if (!is.null(`ctrlType`)) {
        if (!(is.character(`ctrlType`) && length(`ctrlType`) == 1)) {
          stop(paste("Error! Invalid data for `ctrlType`. Must be a string:", `ctrlType`))
        }
        self$`ctrlType` <- `ctrlType`
      }
      if (!is.null(`isRef`)) {
        if (!(is.logical(`isRef`) && length(`isRef`) == 1)) {
          stop(paste("Error! Invalid data for `isRef`. Must be a boolean:", `isRef`))
        }
        self$`isRef` <- `isRef`
      }
      if (!is.null(`pgId`)) {
        if (!(is.character(`pgId`) && length(`pgId`) == 1)) {
          stop(paste("Error! Invalid data for `pgId`. Must be a string:", `pgId`))
        }
        self$`pgId` <- `pgId`
      }
      if (!is.null(`blockId`)) {
        if (!(is.character(`blockId`) && length(`blockId`) == 1)) {
          stop(paste("Error! Invalid data for `blockId`. Must be a string:", `blockId`))
        }
        self$`blockId` <- `blockId`
      }
      if (!is.null(`isEnvSample`)) {
        if (!(is.logical(`isEnvSample`) && length(`isEnvSample`) == 1)) {
          stop(paste("Error! Invalid data for `isEnvSample`. Must be a boolean:", `isEnvSample`))
        }
        self$`isEnvSample` <- `isEnvSample`
      }
      if (!is.null(`isMixture`)) {
        if (!(is.logical(`isMixture`) && length(`isMixture`) == 1)) {
          stop(paste("Error! Invalid data for `isMixture`. Must be a boolean:", `isMixture`))
        }
        self$`isMixture` <- `isMixture`
      }
      if (!is.null(`spid`)) {
        if (!(is.character(`spid`) && length(`spid`) == 1)) {
          stop(paste("Error! Invalid data for `spid`. Must be a string:", `spid`))
        }
        self$`spid` <- `spid`
      }
      if (!is.null(`solvent`)) {
        if (!(is.character(`solvent`) && length(`solvent`) == 1)) {
          stop(paste("Error! Invalid data for `solvent`. Must be a string:", `solvent`))
        }
        self$`solvent` <- `solvent`
      }
      if (!is.null(`studyName`)) {
        if (!(is.character(`studyName`) && length(`studyName`) == 1)) {
          stop(paste("Error! Invalid data for `studyName`. Must be a string:", `studyName`))
        }
        self$`studyName` <- `studyName`
      }
      if (!is.null(`studyTitle`)) {
        if (!(is.character(`studyTitle`) && length(`studyTitle`) == 1)) {
          stop(paste("Error! Invalid data for `studyTitle`. Must be a string:", `studyTitle`))
        }
        self$`studyTitle` <- `studyTitle`
      }
      if (!is.null(`studySource`)) {
        if (!(is.character(`studySource`) && length(`studySource`) == 1)) {
          stop(paste("Error! Invalid data for `studySource`. Must be a string:", `studySource`))
        }
        self$`studySource` <- `studySource`
      }
      if (!is.null(`minCategoryName`)) {
        if (!(is.character(`minCategoryName`) && length(`minCategoryName`) == 1)) {
          stop(paste("Error! Invalid data for `minCategoryName`. Must be a string:", `minCategoryName`))
        }
        self$`minCategoryName` <- `minCategoryName`
      }
      if (!is.null(`podExt`)) {
        stopifnot(R6::is.R6(`podExt`))
        self$`podExt` <- `podExt`
      }
      if (!is.null(`metricDict`)) {
        stopifnot(R6::is.R6(`metricDict`))
        self$`metricDict` <- `metricDict`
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
    #' @return HtppPodDetailResponse as a base R list.
    #' @examples
    #' # convert array of HtppPodDetailResponse (x) to a data frame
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
    #' Convert HtppPodDetailResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      HtppPodDetailResponseObject <- list()
      if (!is.null(self$`id`)) {
        HtppPodDetailResponseObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`profileSeriesId`)) {
        HtppPodDetailResponseObject[["profileSeriesId"]] <-
          self$`profileSeriesId`
      }
      if (!is.null(self$`profileMetricId`)) {
        HtppPodDetailResponseObject[["profileMetricId"]] <-
          self$`profileMetricId`
      }
      if (!is.null(self$`profileStudyId`)) {
        HtppPodDetailResponseObject[["profileStudyId"]] <-
          self$`profileStudyId`
      }
      if (!is.null(self$`profileChemSampleId`)) {
        HtppPodDetailResponseObject[["profileChemSampleId"]] <-
          self$`profileChemSampleId`
      }
      if (!is.null(self$`cichemId`)) {
        HtppPodDetailResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`studyType`)) {
        HtppPodDetailResponseObject[["studyType"]] <-
          self$`studyType`
      }
      if (!is.null(self$`species`)) {
        HtppPodDetailResponseObject[["species"]] <-
          self$`species`
      }
      if (!is.null(self$`cellType`)) {
        HtppPodDetailResponseObject[["cellType"]] <-
          self$`cellType`
      }
      if (!is.null(self$`isDisplayed`)) {
        HtppPodDetailResponseObject[["isDisplayed"]] <-
          self$`isDisplayed`
      }
      if (!is.null(self$`pod`)) {
        HtppPodDetailResponseObject[["pod"]] <-
          self$`pod`
      }
      if (!is.null(self$`isActive`)) {
        HtppPodDetailResponseObject[["isActive"]] <-
          self$`isActive`
      }
      if (!is.null(self$`metricName`)) {
        HtppPodDetailResponseObject[["metricName"]] <-
          self$`metricName`
      }
      if (!is.null(self$`metricTitle`)) {
        HtppPodDetailResponseObject[["metricTitle"]] <-
          self$`metricTitle`
      }
      if (!is.null(self$`seriesName`)) {
        HtppPodDetailResponseObject[["seriesName"]] <-
          self$`seriesName`
      }
      if (!is.null(self$`profileSeriesName`)) {
        HtppPodDetailResponseObject[["profileSeriesName"]] <-
          self$`profileSeriesName`
      }
      if (!is.null(self$`trtCond`)) {
        HtppPodDetailResponseObject[["trtCond"]] <-
          self$`trtCond`
      }
      if (!is.null(self$`expLower`)) {
        HtppPodDetailResponseObject[["expLower"]] <-
          self$`expLower`
      }
      if (!is.null(self$`expUpper`)) {
        HtppPodDetailResponseObject[["expUpper"]] <-
          self$`expUpper`
      }
      if (!is.null(self$`expUnit`)) {
        HtppPodDetailResponseObject[["expUnit"]] <-
          self$`expUnit`
      }
      if (!is.null(self$`expN`)) {
        HtppPodDetailResponseObject[["expN"]] <-
          self$`expN`
      }
      if (!is.null(self$`expAll`)) {
        HtppPodDetailResponseObject[["expAll"]] <-
          self$extractSimpleType(self$`expAll`)
      }
      if (!is.null(self$`ctrlType`)) {
        HtppPodDetailResponseObject[["ctrlType"]] <-
          self$`ctrlType`
      }
      if (!is.null(self$`isRef`)) {
        HtppPodDetailResponseObject[["isRef"]] <-
          self$`isRef`
      }
      if (!is.null(self$`pgId`)) {
        HtppPodDetailResponseObject[["pgId"]] <-
          self$`pgId`
      }
      if (!is.null(self$`blockId`)) {
        HtppPodDetailResponseObject[["blockId"]] <-
          self$`blockId`
      }
      if (!is.null(self$`isEnvSample`)) {
        HtppPodDetailResponseObject[["isEnvSample"]] <-
          self$`isEnvSample`
      }
      if (!is.null(self$`isMixture`)) {
        HtppPodDetailResponseObject[["isMixture"]] <-
          self$`isMixture`
      }
      if (!is.null(self$`spid`)) {
        HtppPodDetailResponseObject[["spid"]] <-
          self$`spid`
      }
      if (!is.null(self$`solvent`)) {
        HtppPodDetailResponseObject[["solvent"]] <-
          self$`solvent`
      }
      if (!is.null(self$`studyName`)) {
        HtppPodDetailResponseObject[["studyName"]] <-
          self$`studyName`
      }
      if (!is.null(self$`studyTitle`)) {
        HtppPodDetailResponseObject[["studyTitle"]] <-
          self$`studyTitle`
      }
      if (!is.null(self$`studySource`)) {
        HtppPodDetailResponseObject[["studySource"]] <-
          self$`studySource`
      }
      if (!is.null(self$`minCategoryName`)) {
        HtppPodDetailResponseObject[["minCategoryName"]] <-
          self$`minCategoryName`
      }
      if (!is.null(self$`podExt`)) {
        HtppPodDetailResponseObject[["podExt"]] <-
          self$extractSimpleType(self$`podExt`)
      }
      if (!is.null(self$`metricDict`)) {
        HtppPodDetailResponseObject[["metricDict"]] <-
          self$extractSimpleType(self$`metricDict`)
      }
      if (!is.null(self$`exportDate`)) {
        HtppPodDetailResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        HtppPodDetailResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      if (!is.null(self$`projection`)) {
        HtppPodDetailResponseObject[["projection"]] <-
          self$`projection`
      }
      return(HtppPodDetailResponseObject)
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
    #' Deserialize JSON string into an instance of HtppPodDetailResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of HtppPodDetailResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`profileSeriesId`)) {
        self$`profileSeriesId` <- this_object$`profileSeriesId`
      }
      if (!is.null(this_object$`profileMetricId`)) {
        self$`profileMetricId` <- this_object$`profileMetricId`
      }
      if (!is.null(this_object$`profileStudyId`)) {
        self$`profileStudyId` <- this_object$`profileStudyId`
      }
      if (!is.null(this_object$`profileChemSampleId`)) {
        self$`profileChemSampleId` <- this_object$`profileChemSampleId`
      }
      if (!is.null(this_object$`cichemId`)) {
        self$`cichemId` <- this_object$`cichemId`
      }
      if (!is.null(this_object$`studyType`)) {
        self$`studyType` <- this_object$`studyType`
      }
      if (!is.null(this_object$`species`)) {
        self$`species` <- this_object$`species`
      }
      if (!is.null(this_object$`cellType`)) {
        self$`cellType` <- this_object$`cellType`
      }
      if (!is.null(this_object$`isDisplayed`)) {
        self$`isDisplayed` <- this_object$`isDisplayed`
      }
      if (!is.null(this_object$`pod`)) {
        self$`pod` <- this_object$`pod`
      }
      if (!is.null(this_object$`isActive`)) {
        self$`isActive` <- this_object$`isActive`
      }
      if (!is.null(this_object$`metricName`)) {
        self$`metricName` <- this_object$`metricName`
      }
      if (!is.null(this_object$`metricTitle`)) {
        self$`metricTitle` <- this_object$`metricTitle`
      }
      if (!is.null(this_object$`seriesName`)) {
        self$`seriesName` <- this_object$`seriesName`
      }
      if (!is.null(this_object$`profileSeriesName`)) {
        self$`profileSeriesName` <- this_object$`profileSeriesName`
      }
      if (!is.null(this_object$`trtCond`)) {
        self$`trtCond` <- this_object$`trtCond`
      }
      if (!is.null(this_object$`expLower`)) {
        self$`expLower` <- this_object$`expLower`
      }
      if (!is.null(this_object$`expUpper`)) {
        self$`expUpper` <- this_object$`expUpper`
      }
      if (!is.null(this_object$`expUnit`)) {
        self$`expUnit` <- this_object$`expUnit`
      }
      if (!is.null(this_object$`expN`)) {
        self$`expN` <- this_object$`expN`
      }
      if (!is.null(this_object$`expAll`)) {
        `expall_object` <- AnyType$new()
        `expall_object`$fromJSON(jsonlite::toJSON(this_object$`expAll`, auto_unbox = TRUE, digits = NA))
        self$`expAll` <- `expall_object`
      }
      if (!is.null(this_object$`ctrlType`)) {
        self$`ctrlType` <- this_object$`ctrlType`
      }
      if (!is.null(this_object$`isRef`)) {
        self$`isRef` <- this_object$`isRef`
      }
      if (!is.null(this_object$`pgId`)) {
        self$`pgId` <- this_object$`pgId`
      }
      if (!is.null(this_object$`blockId`)) {
        self$`blockId` <- this_object$`blockId`
      }
      if (!is.null(this_object$`isEnvSample`)) {
        self$`isEnvSample` <- this_object$`isEnvSample`
      }
      if (!is.null(this_object$`isMixture`)) {
        self$`isMixture` <- this_object$`isMixture`
      }
      if (!is.null(this_object$`spid`)) {
        self$`spid` <- this_object$`spid`
      }
      if (!is.null(this_object$`solvent`)) {
        self$`solvent` <- this_object$`solvent`
      }
      if (!is.null(this_object$`studyName`)) {
        self$`studyName` <- this_object$`studyName`
      }
      if (!is.null(this_object$`studyTitle`)) {
        self$`studyTitle` <- this_object$`studyTitle`
      }
      if (!is.null(this_object$`studySource`)) {
        self$`studySource` <- this_object$`studySource`
      }
      if (!is.null(this_object$`minCategoryName`)) {
        self$`minCategoryName` <- this_object$`minCategoryName`
      }
      if (!is.null(this_object$`podExt`)) {
        `podext_object` <- AnyType$new()
        `podext_object`$fromJSON(jsonlite::toJSON(this_object$`podExt`, auto_unbox = TRUE, digits = NA))
        self$`podExt` <- `podext_object`
      }
      if (!is.null(this_object$`metricDict`)) {
        `metricdict_object` <- AnyType$new()
        `metricdict_object`$fromJSON(jsonlite::toJSON(this_object$`metricDict`, auto_unbox = TRUE, digits = NA))
        self$`metricDict` <- `metricdict_object`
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
    #' @return HtppPodDetailResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of HtppPodDetailResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of HtppPodDetailResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`profileSeriesId` <- this_object$`profileSeriesId`
      self$`profileMetricId` <- this_object$`profileMetricId`
      self$`profileStudyId` <- this_object$`profileStudyId`
      self$`profileChemSampleId` <- this_object$`profileChemSampleId`
      self$`cichemId` <- this_object$`cichemId`
      self$`studyType` <- this_object$`studyType`
      self$`species` <- this_object$`species`
      self$`cellType` <- this_object$`cellType`
      self$`isDisplayed` <- this_object$`isDisplayed`
      self$`pod` <- this_object$`pod`
      self$`isActive` <- this_object$`isActive`
      self$`metricName` <- this_object$`metricName`
      self$`metricTitle` <- this_object$`metricTitle`
      self$`seriesName` <- this_object$`seriesName`
      self$`profileSeriesName` <- this_object$`profileSeriesName`
      self$`trtCond` <- this_object$`trtCond`
      self$`expLower` <- this_object$`expLower`
      self$`expUpper` <- this_object$`expUpper`
      self$`expUnit` <- this_object$`expUnit`
      self$`expN` <- this_object$`expN`
      self$`expAll` <- AnyType$new()$fromJSON(jsonlite::toJSON(this_object$`expAll`, auto_unbox = TRUE, digits = NA))
      self$`ctrlType` <- this_object$`ctrlType`
      self$`isRef` <- this_object$`isRef`
      self$`pgId` <- this_object$`pgId`
      self$`blockId` <- this_object$`blockId`
      self$`isEnvSample` <- this_object$`isEnvSample`
      self$`isMixture` <- this_object$`isMixture`
      self$`spid` <- this_object$`spid`
      self$`solvent` <- this_object$`solvent`
      self$`studyName` <- this_object$`studyName`
      self$`studyTitle` <- this_object$`studyTitle`
      self$`studySource` <- this_object$`studySource`
      self$`minCategoryName` <- this_object$`minCategoryName`
      self$`podExt` <- AnyType$new()$fromJSON(jsonlite::toJSON(this_object$`podExt`, auto_unbox = TRUE, digits = NA))
      self$`metricDict` <- AnyType$new()$fromJSON(jsonlite::toJSON(this_object$`metricDict`, auto_unbox = TRUE, digits = NA))
      self$`exportDate` <- this_object$`exportDate`
      self$`dataVersion` <- this_object$`dataVersion`
      if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("detail"))) {
        stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"detail\".", sep = ""))
      }
      self$`projection` <- this_object$`projection`
      self
    },

    #' @description
    #' Validate JSON input with respect to HtppPodDetailResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for HtppPodDetailResponse: the required field `id` is missing."))
      }
      # check the required field `cichemId`
      if (!is.null(input_json$`cichemId`)) {
        if (!(is.character(input_json$`cichemId`) && length(input_json$`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", input_json$`cichemId`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for HtppPodDetailResponse: the required field `cichemId` is missing."))
      }
      # check the required field `exportDate`
      if (!is.null(input_json$`exportDate`)) {
        if (!(is.character(input_json$`exportDate`) && length(input_json$`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", input_json$`exportDate`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for HtppPodDetailResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for HtppPodDetailResponse: the required field `dataVersion` is missing."))
      }
      # check the required field `projection`
      if (!is.null(input_json$`projection`)) {
        if (!(is.character(input_json$`projection`) && length(input_json$`projection`) == 1)) {
          stop(paste("Error! Invalid data for `projection`. Must be a string:", input_json$`projection`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for HtppPodDetailResponse: the required field `projection` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of HtppPodDetailResponse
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
# HtppPodDetailResponse$unlock()
#
## Below is an example to define the print function
# HtppPodDetailResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# HtppPodDetailResponse$lock()

