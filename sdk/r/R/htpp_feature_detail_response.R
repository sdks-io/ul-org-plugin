#' Create a new HtppFeatureDetailResponse
#'
#' @description
#' HTPP feature detail response
#'
#' @docType class
#' @title HtppFeatureDetailResponse
#' @description HtppFeatureDetailResponse Class
#' @format An \code{R6Class} generator object
#' @field id  integer
#' @field htppFeatureId  integer [optional]
#' @field profileSeriesId  integer [optional]
#' @field profileStudyId  integer [optional]
#' @field profileChemSampleId  integer [optional]
#' @field cichemId  character
#' @field spid  character [optional]
#' @field species  character [optional]
#' @field cellType  character [optional]
#' @field isDisplayed  character [optional]
#' @field featureTitle  character [optional]
#' @field catName  character [optional]
#' @field htppChannel  character [optional]
#' @field htppModule  character [optional]
#' @field htppCompartment  character [optional]
#' @field hitcall  numeric [optional]
#' @field fitMethod  character [optional]
#' @field topOverCutoff  numeric [optional]
#' @field bmd  numeric [optional]
#' @field bmdl  numeric [optional]
#' @field bmdu  numeric [optional]
#' @field bmr  numeric [optional]
#' @field ac50  numeric [optional]
#' @field seriesName  character [optional]
#' @field profileSeriesName  character [optional]
#' @field trtCond  character [optional]
#' @field expLower  numeric [optional]
#' @field expUpper  numeric [optional]
#' @field expUnit  character [optional]
#' @field expN  integer [optional]
#' @field expAll Exposure values as JSON; structure varies by source \link{AnyType} [optional]
#' @field ctrlType  character [optional]
#' @field featureName  character [optional]
#' @field featureIdnum  integer [optional]
#' @field catDesc  character [optional]
#' @field channelTitle  character [optional]
#' @field channelColor  character [optional]
#' @field moduleTitle  character [optional]
#' @field compartmentDesc  character [optional]
#' @field isRef  character [optional]
#' @field pgId  character [optional]
#' @field blockId  character [optional]
#' @field isEnvSample  character [optional]
#' @field isMixture  character [optional]
#' @field solvent  character [optional]
#' @field studyName  character [optional]
#' @field studyTitle  character [optional]
#' @field studySource  character [optional]
#' @field isInVitro  character [optional]
#' @field exportDate  character
#' @field dataVersion  character
#' @field projection  character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
HtppFeatureDetailResponse <- R6::R6Class(
  "HtppFeatureDetailResponse",
  public = list(
    `id` = NULL,
    `htppFeatureId` = NULL,
    `profileSeriesId` = NULL,
    `profileStudyId` = NULL,
    `profileChemSampleId` = NULL,
    `cichemId` = NULL,
    `spid` = NULL,
    `species` = NULL,
    `cellType` = NULL,
    `isDisplayed` = NULL,
    `featureTitle` = NULL,
    `catName` = NULL,
    `htppChannel` = NULL,
    `htppModule` = NULL,
    `htppCompartment` = NULL,
    `hitcall` = NULL,
    `fitMethod` = NULL,
    `topOverCutoff` = NULL,
    `bmd` = NULL,
    `bmdl` = NULL,
    `bmdu` = NULL,
    `bmr` = NULL,
    `ac50` = NULL,
    `seriesName` = NULL,
    `profileSeriesName` = NULL,
    `trtCond` = NULL,
    `expLower` = NULL,
    `expUpper` = NULL,
    `expUnit` = NULL,
    `expN` = NULL,
    `expAll` = NULL,
    `ctrlType` = NULL,
    `featureName` = NULL,
    `featureIdnum` = NULL,
    `catDesc` = NULL,
    `channelTitle` = NULL,
    `channelColor` = NULL,
    `moduleTitle` = NULL,
    `compartmentDesc` = NULL,
    `isRef` = NULL,
    `pgId` = NULL,
    `blockId` = NULL,
    `isEnvSample` = NULL,
    `isMixture` = NULL,
    `solvent` = NULL,
    `studyName` = NULL,
    `studyTitle` = NULL,
    `studySource` = NULL,
    `isInVitro` = NULL,
    `exportDate` = NULL,
    `dataVersion` = NULL,
    `projection` = NULL,

    #' @description
    #' Initialize a new HtppFeatureDetailResponse class.
    #'
    #' @param id id
    #' @param cichemId cichemId
    #' @param exportDate exportDate
    #' @param dataVersion dataVersion
    #' @param projection projection
    #' @param htppFeatureId htppFeatureId
    #' @param profileSeriesId profileSeriesId
    #' @param profileStudyId profileStudyId
    #' @param profileChemSampleId profileChemSampleId
    #' @param spid spid
    #' @param species species
    #' @param cellType cellType
    #' @param isDisplayed isDisplayed
    #' @param featureTitle featureTitle
    #' @param catName catName
    #' @param htppChannel htppChannel
    #' @param htppModule htppModule
    #' @param htppCompartment htppCompartment
    #' @param hitcall hitcall
    #' @param fitMethod fitMethod
    #' @param topOverCutoff topOverCutoff
    #' @param bmd bmd
    #' @param bmdl bmdl
    #' @param bmdu bmdu
    #' @param bmr bmr
    #' @param ac50 ac50
    #' @param seriesName seriesName
    #' @param profileSeriesName profileSeriesName
    #' @param trtCond trtCond
    #' @param expLower expLower
    #' @param expUpper expUpper
    #' @param expUnit expUnit
    #' @param expN expN
    #' @param expAll Exposure values as JSON; structure varies by source
    #' @param ctrlType ctrlType
    #' @param featureName featureName
    #' @param featureIdnum featureIdnum
    #' @param catDesc catDesc
    #' @param channelTitle channelTitle
    #' @param channelColor channelColor
    #' @param moduleTitle moduleTitle
    #' @param compartmentDesc compartmentDesc
    #' @param isRef isRef
    #' @param pgId pgId
    #' @param blockId blockId
    #' @param isEnvSample isEnvSample
    #' @param isMixture isMixture
    #' @param solvent solvent
    #' @param studyName studyName
    #' @param studyTitle studyTitle
    #' @param studySource studySource
    #' @param isInVitro isInVitro
    #' @param ... Other optional arguments.
    initialize = function(`id`, `cichemId`, `exportDate`, `dataVersion`, `projection`, `htppFeatureId` = NULL, `profileSeriesId` = NULL, `profileStudyId` = NULL, `profileChemSampleId` = NULL, `spid` = NULL, `species` = NULL, `cellType` = NULL, `isDisplayed` = NULL, `featureTitle` = NULL, `catName` = NULL, `htppChannel` = NULL, `htppModule` = NULL, `htppCompartment` = NULL, `hitcall` = NULL, `fitMethod` = NULL, `topOverCutoff` = NULL, `bmd` = NULL, `bmdl` = NULL, `bmdu` = NULL, `bmr` = NULL, `ac50` = NULL, `seriesName` = NULL, `profileSeriesName` = NULL, `trtCond` = NULL, `expLower` = NULL, `expUpper` = NULL, `expUnit` = NULL, `expN` = NULL, `expAll` = NULL, `ctrlType` = NULL, `featureName` = NULL, `featureIdnum` = NULL, `catDesc` = NULL, `channelTitle` = NULL, `channelColor` = NULL, `moduleTitle` = NULL, `compartmentDesc` = NULL, `isRef` = NULL, `pgId` = NULL, `blockId` = NULL, `isEnvSample` = NULL, `isMixture` = NULL, `solvent` = NULL, `studyName` = NULL, `studyTitle` = NULL, `studySource` = NULL, `isInVitro` = NULL, ...) {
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
      if (!is.null(`htppFeatureId`)) {
        if (!(is.numeric(`htppFeatureId`) && length(`htppFeatureId`) == 1)) {
          stop(paste("Error! Invalid data for `htppFeatureId`. Must be an integer:", `htppFeatureId`))
        }
        self$`htppFeatureId` <- `htppFeatureId`
      }
      if (!is.null(`profileSeriesId`)) {
        if (!(is.numeric(`profileSeriesId`) && length(`profileSeriesId`) == 1)) {
          stop(paste("Error! Invalid data for `profileSeriesId`. Must be an integer:", `profileSeriesId`))
        }
        self$`profileSeriesId` <- `profileSeriesId`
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
      if (!is.null(`spid`)) {
        if (!(is.character(`spid`) && length(`spid`) == 1)) {
          stop(paste("Error! Invalid data for `spid`. Must be a string:", `spid`))
        }
        self$`spid` <- `spid`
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
      if (!is.null(`featureTitle`)) {
        if (!(is.character(`featureTitle`) && length(`featureTitle`) == 1)) {
          stop(paste("Error! Invalid data for `featureTitle`. Must be a string:", `featureTitle`))
        }
        self$`featureTitle` <- `featureTitle`
      }
      if (!is.null(`catName`)) {
        if (!(is.character(`catName`) && length(`catName`) == 1)) {
          stop(paste("Error! Invalid data for `catName`. Must be a string:", `catName`))
        }
        self$`catName` <- `catName`
      }
      if (!is.null(`htppChannel`)) {
        if (!(is.character(`htppChannel`) && length(`htppChannel`) == 1)) {
          stop(paste("Error! Invalid data for `htppChannel`. Must be a string:", `htppChannel`))
        }
        self$`htppChannel` <- `htppChannel`
      }
      if (!is.null(`htppModule`)) {
        if (!(is.character(`htppModule`) && length(`htppModule`) == 1)) {
          stop(paste("Error! Invalid data for `htppModule`. Must be a string:", `htppModule`))
        }
        self$`htppModule` <- `htppModule`
      }
      if (!is.null(`htppCompartment`)) {
        if (!(is.character(`htppCompartment`) && length(`htppCompartment`) == 1)) {
          stop(paste("Error! Invalid data for `htppCompartment`. Must be a string:", `htppCompartment`))
        }
        self$`htppCompartment` <- `htppCompartment`
      }
      if (!is.null(`hitcall`)) {
        self$`hitcall` <- `hitcall`
      }
      if (!is.null(`fitMethod`)) {
        if (!(is.character(`fitMethod`) && length(`fitMethod`) == 1)) {
          stop(paste("Error! Invalid data for `fitMethod`. Must be a string:", `fitMethod`))
        }
        self$`fitMethod` <- `fitMethod`
      }
      if (!is.null(`topOverCutoff`)) {
        self$`topOverCutoff` <- `topOverCutoff`
      }
      if (!is.null(`bmd`)) {
        self$`bmd` <- `bmd`
      }
      if (!is.null(`bmdl`)) {
        self$`bmdl` <- `bmdl`
      }
      if (!is.null(`bmdu`)) {
        self$`bmdu` <- `bmdu`
      }
      if (!is.null(`bmr`)) {
        self$`bmr` <- `bmr`
      }
      if (!is.null(`ac50`)) {
        self$`ac50` <- `ac50`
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
      if (!is.null(`featureName`)) {
        if (!(is.character(`featureName`) && length(`featureName`) == 1)) {
          stop(paste("Error! Invalid data for `featureName`. Must be a string:", `featureName`))
        }
        self$`featureName` <- `featureName`
      }
      if (!is.null(`featureIdnum`)) {
        if (!(is.numeric(`featureIdnum`) && length(`featureIdnum`) == 1)) {
          stop(paste("Error! Invalid data for `featureIdnum`. Must be an integer:", `featureIdnum`))
        }
        self$`featureIdnum` <- `featureIdnum`
      }
      if (!is.null(`catDesc`)) {
        if (!(is.character(`catDesc`) && length(`catDesc`) == 1)) {
          stop(paste("Error! Invalid data for `catDesc`. Must be a string:", `catDesc`))
        }
        self$`catDesc` <- `catDesc`
      }
      if (!is.null(`channelTitle`)) {
        if (!(is.character(`channelTitle`) && length(`channelTitle`) == 1)) {
          stop(paste("Error! Invalid data for `channelTitle`. Must be a string:", `channelTitle`))
        }
        self$`channelTitle` <- `channelTitle`
      }
      if (!is.null(`channelColor`)) {
        if (!(is.character(`channelColor`) && length(`channelColor`) == 1)) {
          stop(paste("Error! Invalid data for `channelColor`. Must be a string:", `channelColor`))
        }
        self$`channelColor` <- `channelColor`
      }
      if (!is.null(`moduleTitle`)) {
        if (!(is.character(`moduleTitle`) && length(`moduleTitle`) == 1)) {
          stop(paste("Error! Invalid data for `moduleTitle`. Must be a string:", `moduleTitle`))
        }
        self$`moduleTitle` <- `moduleTitle`
      }
      if (!is.null(`compartmentDesc`)) {
        if (!(is.character(`compartmentDesc`) && length(`compartmentDesc`) == 1)) {
          stop(paste("Error! Invalid data for `compartmentDesc`. Must be a string:", `compartmentDesc`))
        }
        self$`compartmentDesc` <- `compartmentDesc`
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
      if (!is.null(`isInVitro`)) {
        if (!(is.logical(`isInVitro`) && length(`isInVitro`) == 1)) {
          stop(paste("Error! Invalid data for `isInVitro`. Must be a boolean:", `isInVitro`))
        }
        self$`isInVitro` <- `isInVitro`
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
    #' @return HtppFeatureDetailResponse as a base R list.
    #' @examples
    #' # convert array of HtppFeatureDetailResponse (x) to a data frame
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
    #' Convert HtppFeatureDetailResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      HtppFeatureDetailResponseObject <- list()
      if (!is.null(self$`id`)) {
        HtppFeatureDetailResponseObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`htppFeatureId`)) {
        HtppFeatureDetailResponseObject[["htppFeatureId"]] <-
          self$`htppFeatureId`
      }
      if (!is.null(self$`profileSeriesId`)) {
        HtppFeatureDetailResponseObject[["profileSeriesId"]] <-
          self$`profileSeriesId`
      }
      if (!is.null(self$`profileStudyId`)) {
        HtppFeatureDetailResponseObject[["profileStudyId"]] <-
          self$`profileStudyId`
      }
      if (!is.null(self$`profileChemSampleId`)) {
        HtppFeatureDetailResponseObject[["profileChemSampleId"]] <-
          self$`profileChemSampleId`
      }
      if (!is.null(self$`cichemId`)) {
        HtppFeatureDetailResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`spid`)) {
        HtppFeatureDetailResponseObject[["spid"]] <-
          self$`spid`
      }
      if (!is.null(self$`species`)) {
        HtppFeatureDetailResponseObject[["species"]] <-
          self$`species`
      }
      if (!is.null(self$`cellType`)) {
        HtppFeatureDetailResponseObject[["cellType"]] <-
          self$`cellType`
      }
      if (!is.null(self$`isDisplayed`)) {
        HtppFeatureDetailResponseObject[["isDisplayed"]] <-
          self$`isDisplayed`
      }
      if (!is.null(self$`featureTitle`)) {
        HtppFeatureDetailResponseObject[["featureTitle"]] <-
          self$`featureTitle`
      }
      if (!is.null(self$`catName`)) {
        HtppFeatureDetailResponseObject[["catName"]] <-
          self$`catName`
      }
      if (!is.null(self$`htppChannel`)) {
        HtppFeatureDetailResponseObject[["htppChannel"]] <-
          self$`htppChannel`
      }
      if (!is.null(self$`htppModule`)) {
        HtppFeatureDetailResponseObject[["htppModule"]] <-
          self$`htppModule`
      }
      if (!is.null(self$`htppCompartment`)) {
        HtppFeatureDetailResponseObject[["htppCompartment"]] <-
          self$`htppCompartment`
      }
      if (!is.null(self$`hitcall`)) {
        HtppFeatureDetailResponseObject[["hitcall"]] <-
          self$`hitcall`
      }
      if (!is.null(self$`fitMethod`)) {
        HtppFeatureDetailResponseObject[["fitMethod"]] <-
          self$`fitMethod`
      }
      if (!is.null(self$`topOverCutoff`)) {
        HtppFeatureDetailResponseObject[["topOverCutoff"]] <-
          self$`topOverCutoff`
      }
      if (!is.null(self$`bmd`)) {
        HtppFeatureDetailResponseObject[["bmd"]] <-
          self$`bmd`
      }
      if (!is.null(self$`bmdl`)) {
        HtppFeatureDetailResponseObject[["bmdl"]] <-
          self$`bmdl`
      }
      if (!is.null(self$`bmdu`)) {
        HtppFeatureDetailResponseObject[["bmdu"]] <-
          self$`bmdu`
      }
      if (!is.null(self$`bmr`)) {
        HtppFeatureDetailResponseObject[["bmr"]] <-
          self$`bmr`
      }
      if (!is.null(self$`ac50`)) {
        HtppFeatureDetailResponseObject[["ac50"]] <-
          self$`ac50`
      }
      if (!is.null(self$`seriesName`)) {
        HtppFeatureDetailResponseObject[["seriesName"]] <-
          self$`seriesName`
      }
      if (!is.null(self$`profileSeriesName`)) {
        HtppFeatureDetailResponseObject[["profileSeriesName"]] <-
          self$`profileSeriesName`
      }
      if (!is.null(self$`trtCond`)) {
        HtppFeatureDetailResponseObject[["trtCond"]] <-
          self$`trtCond`
      }
      if (!is.null(self$`expLower`)) {
        HtppFeatureDetailResponseObject[["expLower"]] <-
          self$`expLower`
      }
      if (!is.null(self$`expUpper`)) {
        HtppFeatureDetailResponseObject[["expUpper"]] <-
          self$`expUpper`
      }
      if (!is.null(self$`expUnit`)) {
        HtppFeatureDetailResponseObject[["expUnit"]] <-
          self$`expUnit`
      }
      if (!is.null(self$`expN`)) {
        HtppFeatureDetailResponseObject[["expN"]] <-
          self$`expN`
      }
      if (!is.null(self$`expAll`)) {
        HtppFeatureDetailResponseObject[["expAll"]] <-
          self$extractSimpleType(self$`expAll`)
      }
      if (!is.null(self$`ctrlType`)) {
        HtppFeatureDetailResponseObject[["ctrlType"]] <-
          self$`ctrlType`
      }
      if (!is.null(self$`featureName`)) {
        HtppFeatureDetailResponseObject[["featureName"]] <-
          self$`featureName`
      }
      if (!is.null(self$`featureIdnum`)) {
        HtppFeatureDetailResponseObject[["featureIdnum"]] <-
          self$`featureIdnum`
      }
      if (!is.null(self$`catDesc`)) {
        HtppFeatureDetailResponseObject[["catDesc"]] <-
          self$`catDesc`
      }
      if (!is.null(self$`channelTitle`)) {
        HtppFeatureDetailResponseObject[["channelTitle"]] <-
          self$`channelTitle`
      }
      if (!is.null(self$`channelColor`)) {
        HtppFeatureDetailResponseObject[["channelColor"]] <-
          self$`channelColor`
      }
      if (!is.null(self$`moduleTitle`)) {
        HtppFeatureDetailResponseObject[["moduleTitle"]] <-
          self$`moduleTitle`
      }
      if (!is.null(self$`compartmentDesc`)) {
        HtppFeatureDetailResponseObject[["compartmentDesc"]] <-
          self$`compartmentDesc`
      }
      if (!is.null(self$`isRef`)) {
        HtppFeatureDetailResponseObject[["isRef"]] <-
          self$`isRef`
      }
      if (!is.null(self$`pgId`)) {
        HtppFeatureDetailResponseObject[["pgId"]] <-
          self$`pgId`
      }
      if (!is.null(self$`blockId`)) {
        HtppFeatureDetailResponseObject[["blockId"]] <-
          self$`blockId`
      }
      if (!is.null(self$`isEnvSample`)) {
        HtppFeatureDetailResponseObject[["isEnvSample"]] <-
          self$`isEnvSample`
      }
      if (!is.null(self$`isMixture`)) {
        HtppFeatureDetailResponseObject[["isMixture"]] <-
          self$`isMixture`
      }
      if (!is.null(self$`solvent`)) {
        HtppFeatureDetailResponseObject[["solvent"]] <-
          self$`solvent`
      }
      if (!is.null(self$`studyName`)) {
        HtppFeatureDetailResponseObject[["studyName"]] <-
          self$`studyName`
      }
      if (!is.null(self$`studyTitle`)) {
        HtppFeatureDetailResponseObject[["studyTitle"]] <-
          self$`studyTitle`
      }
      if (!is.null(self$`studySource`)) {
        HtppFeatureDetailResponseObject[["studySource"]] <-
          self$`studySource`
      }
      if (!is.null(self$`isInVitro`)) {
        HtppFeatureDetailResponseObject[["isInVitro"]] <-
          self$`isInVitro`
      }
      if (!is.null(self$`exportDate`)) {
        HtppFeatureDetailResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        HtppFeatureDetailResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      if (!is.null(self$`projection`)) {
        HtppFeatureDetailResponseObject[["projection"]] <-
          self$`projection`
      }
      return(HtppFeatureDetailResponseObject)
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
    #' Deserialize JSON string into an instance of HtppFeatureDetailResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of HtppFeatureDetailResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`htppFeatureId`)) {
        self$`htppFeatureId` <- this_object$`htppFeatureId`
      }
      if (!is.null(this_object$`profileSeriesId`)) {
        self$`profileSeriesId` <- this_object$`profileSeriesId`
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
      if (!is.null(this_object$`spid`)) {
        self$`spid` <- this_object$`spid`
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
      if (!is.null(this_object$`featureTitle`)) {
        self$`featureTitle` <- this_object$`featureTitle`
      }
      if (!is.null(this_object$`catName`)) {
        self$`catName` <- this_object$`catName`
      }
      if (!is.null(this_object$`htppChannel`)) {
        self$`htppChannel` <- this_object$`htppChannel`
      }
      if (!is.null(this_object$`htppModule`)) {
        self$`htppModule` <- this_object$`htppModule`
      }
      if (!is.null(this_object$`htppCompartment`)) {
        self$`htppCompartment` <- this_object$`htppCompartment`
      }
      if (!is.null(this_object$`hitcall`)) {
        self$`hitcall` <- this_object$`hitcall`
      }
      if (!is.null(this_object$`fitMethod`)) {
        self$`fitMethod` <- this_object$`fitMethod`
      }
      if (!is.null(this_object$`topOverCutoff`)) {
        self$`topOverCutoff` <- this_object$`topOverCutoff`
      }
      if (!is.null(this_object$`bmd`)) {
        self$`bmd` <- this_object$`bmd`
      }
      if (!is.null(this_object$`bmdl`)) {
        self$`bmdl` <- this_object$`bmdl`
      }
      if (!is.null(this_object$`bmdu`)) {
        self$`bmdu` <- this_object$`bmdu`
      }
      if (!is.null(this_object$`bmr`)) {
        self$`bmr` <- this_object$`bmr`
      }
      if (!is.null(this_object$`ac50`)) {
        self$`ac50` <- this_object$`ac50`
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
      if (!is.null(this_object$`featureName`)) {
        self$`featureName` <- this_object$`featureName`
      }
      if (!is.null(this_object$`featureIdnum`)) {
        self$`featureIdnum` <- this_object$`featureIdnum`
      }
      if (!is.null(this_object$`catDesc`)) {
        self$`catDesc` <- this_object$`catDesc`
      }
      if (!is.null(this_object$`channelTitle`)) {
        self$`channelTitle` <- this_object$`channelTitle`
      }
      if (!is.null(this_object$`channelColor`)) {
        self$`channelColor` <- this_object$`channelColor`
      }
      if (!is.null(this_object$`moduleTitle`)) {
        self$`moduleTitle` <- this_object$`moduleTitle`
      }
      if (!is.null(this_object$`compartmentDesc`)) {
        self$`compartmentDesc` <- this_object$`compartmentDesc`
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
      if (!is.null(this_object$`isInVitro`)) {
        self$`isInVitro` <- this_object$`isInVitro`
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
    #' @return HtppFeatureDetailResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of HtppFeatureDetailResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of HtppFeatureDetailResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`htppFeatureId` <- this_object$`htppFeatureId`
      self$`profileSeriesId` <- this_object$`profileSeriesId`
      self$`profileStudyId` <- this_object$`profileStudyId`
      self$`profileChemSampleId` <- this_object$`profileChemSampleId`
      self$`cichemId` <- this_object$`cichemId`
      self$`spid` <- this_object$`spid`
      self$`species` <- this_object$`species`
      self$`cellType` <- this_object$`cellType`
      self$`isDisplayed` <- this_object$`isDisplayed`
      self$`featureTitle` <- this_object$`featureTitle`
      self$`catName` <- this_object$`catName`
      self$`htppChannel` <- this_object$`htppChannel`
      self$`htppModule` <- this_object$`htppModule`
      self$`htppCompartment` <- this_object$`htppCompartment`
      self$`hitcall` <- this_object$`hitcall`
      self$`fitMethod` <- this_object$`fitMethod`
      self$`topOverCutoff` <- this_object$`topOverCutoff`
      self$`bmd` <- this_object$`bmd`
      self$`bmdl` <- this_object$`bmdl`
      self$`bmdu` <- this_object$`bmdu`
      self$`bmr` <- this_object$`bmr`
      self$`ac50` <- this_object$`ac50`
      self$`seriesName` <- this_object$`seriesName`
      self$`profileSeriesName` <- this_object$`profileSeriesName`
      self$`trtCond` <- this_object$`trtCond`
      self$`expLower` <- this_object$`expLower`
      self$`expUpper` <- this_object$`expUpper`
      self$`expUnit` <- this_object$`expUnit`
      self$`expN` <- this_object$`expN`
      self$`expAll` <- AnyType$new()$fromJSON(jsonlite::toJSON(this_object$`expAll`, auto_unbox = TRUE, digits = NA))
      self$`ctrlType` <- this_object$`ctrlType`
      self$`featureName` <- this_object$`featureName`
      self$`featureIdnum` <- this_object$`featureIdnum`
      self$`catDesc` <- this_object$`catDesc`
      self$`channelTitle` <- this_object$`channelTitle`
      self$`channelColor` <- this_object$`channelColor`
      self$`moduleTitle` <- this_object$`moduleTitle`
      self$`compartmentDesc` <- this_object$`compartmentDesc`
      self$`isRef` <- this_object$`isRef`
      self$`pgId` <- this_object$`pgId`
      self$`blockId` <- this_object$`blockId`
      self$`isEnvSample` <- this_object$`isEnvSample`
      self$`isMixture` <- this_object$`isMixture`
      self$`solvent` <- this_object$`solvent`
      self$`studyName` <- this_object$`studyName`
      self$`studyTitle` <- this_object$`studyTitle`
      self$`studySource` <- this_object$`studySource`
      self$`isInVitro` <- this_object$`isInVitro`
      self$`exportDate` <- this_object$`exportDate`
      self$`dataVersion` <- this_object$`dataVersion`
      if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("detail"))) {
        stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"detail\".", sep = ""))
      }
      self$`projection` <- this_object$`projection`
      self
    },

    #' @description
    #' Validate JSON input with respect to HtppFeatureDetailResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for HtppFeatureDetailResponse: the required field `id` is missing."))
      }
      # check the required field `cichemId`
      if (!is.null(input_json$`cichemId`)) {
        if (!(is.character(input_json$`cichemId`) && length(input_json$`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", input_json$`cichemId`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for HtppFeatureDetailResponse: the required field `cichemId` is missing."))
      }
      # check the required field `exportDate`
      if (!is.null(input_json$`exportDate`)) {
        if (!(is.character(input_json$`exportDate`) && length(input_json$`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", input_json$`exportDate`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for HtppFeatureDetailResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for HtppFeatureDetailResponse: the required field `dataVersion` is missing."))
      }
      # check the required field `projection`
      if (!is.null(input_json$`projection`)) {
        if (!(is.character(input_json$`projection`) && length(input_json$`projection`) == 1)) {
          stop(paste("Error! Invalid data for `projection`. Must be a string:", input_json$`projection`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for HtppFeatureDetailResponse: the required field `projection` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of HtppFeatureDetailResponse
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
# HtppFeatureDetailResponse$unlock()
#
## Below is an example to define the print function
# HtppFeatureDetailResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# HtppFeatureDetailResponse$lock()

