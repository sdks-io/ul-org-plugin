#' Create a new HttrSignatureNavigatorResponse
#'
#' @description
#' HTTR signature navigator response
#'
#' @docType class
#' @title HttrSignatureNavigatorResponse
#' @description HttrSignatureNavigatorResponse Class
#' @format An \code{R6Class} generator object
#' @field id  integer
#' @field httrSignatureId  integer [optional]
#' @field profileSeriesId  integer [optional]
#' @field profileStudyId  integer [optional]
#' @field profileChemSampleId  integer [optional]
#' @field cichemId  character
#' @field spid  character [optional]
#' @field species  character [optional]
#' @field cellType  character [optional]
#' @field isDisplayed  character [optional]
#' @field sigName  character [optional]
#' @field target  character [optional]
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
#' @field sigDesc  character [optional]
#' @field sigSource  character [optional]
#' @field subSource  character [optional]
#' @field isDirected  character [optional]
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
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
HttrSignatureNavigatorResponse <- R6::R6Class(
  "HttrSignatureNavigatorResponse",
  public = list(
    `id` = NULL,
    `httrSignatureId` = NULL,
    `profileSeriesId` = NULL,
    `profileStudyId` = NULL,
    `profileChemSampleId` = NULL,
    `cichemId` = NULL,
    `spid` = NULL,
    `species` = NULL,
    `cellType` = NULL,
    `isDisplayed` = NULL,
    `sigName` = NULL,
    `target` = NULL,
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
    `sigDesc` = NULL,
    `sigSource` = NULL,
    `subSource` = NULL,
    `isDirected` = NULL,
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

    #' @description
    #' Initialize a new HttrSignatureNavigatorResponse class.
    #'
    #' @param id id
    #' @param cichemId cichemId
    #' @param httrSignatureId httrSignatureId
    #' @param profileSeriesId profileSeriesId
    #' @param profileStudyId profileStudyId
    #' @param profileChemSampleId profileChemSampleId
    #' @param spid spid
    #' @param species species
    #' @param cellType cellType
    #' @param isDisplayed isDisplayed
    #' @param sigName sigName
    #' @param target target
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
    #' @param sigDesc sigDesc
    #' @param sigSource sigSource
    #' @param subSource subSource
    #' @param isDirected isDirected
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
    initialize = function(`id`, `cichemId`, `httrSignatureId` = NULL, `profileSeriesId` = NULL, `profileStudyId` = NULL, `profileChemSampleId` = NULL, `spid` = NULL, `species` = NULL, `cellType` = NULL, `isDisplayed` = NULL, `sigName` = NULL, `target` = NULL, `hitcall` = NULL, `fitMethod` = NULL, `topOverCutoff` = NULL, `bmd` = NULL, `bmdl` = NULL, `bmdu` = NULL, `bmr` = NULL, `ac50` = NULL, `seriesName` = NULL, `profileSeriesName` = NULL, `trtCond` = NULL, `expLower` = NULL, `expUpper` = NULL, `expUnit` = NULL, `expN` = NULL, `expAll` = NULL, `ctrlType` = NULL, `sigDesc` = NULL, `sigSource` = NULL, `subSource` = NULL, `isDirected` = NULL, `isRef` = NULL, `pgId` = NULL, `blockId` = NULL, `isEnvSample` = NULL, `isMixture` = NULL, `solvent` = NULL, `studyName` = NULL, `studyTitle` = NULL, `studySource` = NULL, `isInVitro` = NULL, ...) {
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
      if (!is.null(`httrSignatureId`)) {
        if (!(is.numeric(`httrSignatureId`) && length(`httrSignatureId`) == 1)) {
          stop(paste("Error! Invalid data for `httrSignatureId`. Must be an integer:", `httrSignatureId`))
        }
        self$`httrSignatureId` <- `httrSignatureId`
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
      if (!is.null(`sigName`)) {
        if (!(is.character(`sigName`) && length(`sigName`) == 1)) {
          stop(paste("Error! Invalid data for `sigName`. Must be a string:", `sigName`))
        }
        self$`sigName` <- `sigName`
      }
      if (!is.null(`target`)) {
        if (!(is.character(`target`) && length(`target`) == 1)) {
          stop(paste("Error! Invalid data for `target`. Must be a string:", `target`))
        }
        self$`target` <- `target`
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
      if (!is.null(`sigDesc`)) {
        if (!(is.character(`sigDesc`) && length(`sigDesc`) == 1)) {
          stop(paste("Error! Invalid data for `sigDesc`. Must be a string:", `sigDesc`))
        }
        self$`sigDesc` <- `sigDesc`
      }
      if (!is.null(`sigSource`)) {
        if (!(is.character(`sigSource`) && length(`sigSource`) == 1)) {
          stop(paste("Error! Invalid data for `sigSource`. Must be a string:", `sigSource`))
        }
        self$`sigSource` <- `sigSource`
      }
      if (!is.null(`subSource`)) {
        if (!(is.character(`subSource`) && length(`subSource`) == 1)) {
          stop(paste("Error! Invalid data for `subSource`. Must be a string:", `subSource`))
        }
        self$`subSource` <- `subSource`
      }
      if (!is.null(`isDirected`)) {
        if (!(is.logical(`isDirected`) && length(`isDirected`) == 1)) {
          stop(paste("Error! Invalid data for `isDirected`. Must be a boolean:", `isDirected`))
        }
        self$`isDirected` <- `isDirected`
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
    #' @return HttrSignatureNavigatorResponse as a base R list.
    #' @examples
    #' # convert array of HttrSignatureNavigatorResponse (x) to a data frame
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
    #' Convert HttrSignatureNavigatorResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      HttrSignatureNavigatorResponseObject <- list()
      if (!is.null(self$`id`)) {
        HttrSignatureNavigatorResponseObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`httrSignatureId`)) {
        HttrSignatureNavigatorResponseObject[["httrSignatureId"]] <-
          self$`httrSignatureId`
      }
      if (!is.null(self$`profileSeriesId`)) {
        HttrSignatureNavigatorResponseObject[["profileSeriesId"]] <-
          self$`profileSeriesId`
      }
      if (!is.null(self$`profileStudyId`)) {
        HttrSignatureNavigatorResponseObject[["profileStudyId"]] <-
          self$`profileStudyId`
      }
      if (!is.null(self$`profileChemSampleId`)) {
        HttrSignatureNavigatorResponseObject[["profileChemSampleId"]] <-
          self$`profileChemSampleId`
      }
      if (!is.null(self$`cichemId`)) {
        HttrSignatureNavigatorResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`spid`)) {
        HttrSignatureNavigatorResponseObject[["spid"]] <-
          self$`spid`
      }
      if (!is.null(self$`species`)) {
        HttrSignatureNavigatorResponseObject[["species"]] <-
          self$`species`
      }
      if (!is.null(self$`cellType`)) {
        HttrSignatureNavigatorResponseObject[["cellType"]] <-
          self$`cellType`
      }
      if (!is.null(self$`isDisplayed`)) {
        HttrSignatureNavigatorResponseObject[["isDisplayed"]] <-
          self$`isDisplayed`
      }
      if (!is.null(self$`sigName`)) {
        HttrSignatureNavigatorResponseObject[["sigName"]] <-
          self$`sigName`
      }
      if (!is.null(self$`target`)) {
        HttrSignatureNavigatorResponseObject[["target"]] <-
          self$`target`
      }
      if (!is.null(self$`hitcall`)) {
        HttrSignatureNavigatorResponseObject[["hitcall"]] <-
          self$`hitcall`
      }
      if (!is.null(self$`fitMethod`)) {
        HttrSignatureNavigatorResponseObject[["fitMethod"]] <-
          self$`fitMethod`
      }
      if (!is.null(self$`topOverCutoff`)) {
        HttrSignatureNavigatorResponseObject[["topOverCutoff"]] <-
          self$`topOverCutoff`
      }
      if (!is.null(self$`bmd`)) {
        HttrSignatureNavigatorResponseObject[["bmd"]] <-
          self$`bmd`
      }
      if (!is.null(self$`bmdl`)) {
        HttrSignatureNavigatorResponseObject[["bmdl"]] <-
          self$`bmdl`
      }
      if (!is.null(self$`bmdu`)) {
        HttrSignatureNavigatorResponseObject[["bmdu"]] <-
          self$`bmdu`
      }
      if (!is.null(self$`bmr`)) {
        HttrSignatureNavigatorResponseObject[["bmr"]] <-
          self$`bmr`
      }
      if (!is.null(self$`ac50`)) {
        HttrSignatureNavigatorResponseObject[["ac50"]] <-
          self$`ac50`
      }
      if (!is.null(self$`seriesName`)) {
        HttrSignatureNavigatorResponseObject[["seriesName"]] <-
          self$`seriesName`
      }
      if (!is.null(self$`profileSeriesName`)) {
        HttrSignatureNavigatorResponseObject[["profileSeriesName"]] <-
          self$`profileSeriesName`
      }
      if (!is.null(self$`trtCond`)) {
        HttrSignatureNavigatorResponseObject[["trtCond"]] <-
          self$`trtCond`
      }
      if (!is.null(self$`expLower`)) {
        HttrSignatureNavigatorResponseObject[["expLower"]] <-
          self$`expLower`
      }
      if (!is.null(self$`expUpper`)) {
        HttrSignatureNavigatorResponseObject[["expUpper"]] <-
          self$`expUpper`
      }
      if (!is.null(self$`expUnit`)) {
        HttrSignatureNavigatorResponseObject[["expUnit"]] <-
          self$`expUnit`
      }
      if (!is.null(self$`expN`)) {
        HttrSignatureNavigatorResponseObject[["expN"]] <-
          self$`expN`
      }
      if (!is.null(self$`expAll`)) {
        HttrSignatureNavigatorResponseObject[["expAll"]] <-
          self$extractSimpleType(self$`expAll`)
      }
      if (!is.null(self$`ctrlType`)) {
        HttrSignatureNavigatorResponseObject[["ctrlType"]] <-
          self$`ctrlType`
      }
      if (!is.null(self$`sigDesc`)) {
        HttrSignatureNavigatorResponseObject[["sigDesc"]] <-
          self$`sigDesc`
      }
      if (!is.null(self$`sigSource`)) {
        HttrSignatureNavigatorResponseObject[["sigSource"]] <-
          self$`sigSource`
      }
      if (!is.null(self$`subSource`)) {
        HttrSignatureNavigatorResponseObject[["subSource"]] <-
          self$`subSource`
      }
      if (!is.null(self$`isDirected`)) {
        HttrSignatureNavigatorResponseObject[["isDirected"]] <-
          self$`isDirected`
      }
      if (!is.null(self$`isRef`)) {
        HttrSignatureNavigatorResponseObject[["isRef"]] <-
          self$`isRef`
      }
      if (!is.null(self$`pgId`)) {
        HttrSignatureNavigatorResponseObject[["pgId"]] <-
          self$`pgId`
      }
      if (!is.null(self$`blockId`)) {
        HttrSignatureNavigatorResponseObject[["blockId"]] <-
          self$`blockId`
      }
      if (!is.null(self$`isEnvSample`)) {
        HttrSignatureNavigatorResponseObject[["isEnvSample"]] <-
          self$`isEnvSample`
      }
      if (!is.null(self$`isMixture`)) {
        HttrSignatureNavigatorResponseObject[["isMixture"]] <-
          self$`isMixture`
      }
      if (!is.null(self$`solvent`)) {
        HttrSignatureNavigatorResponseObject[["solvent"]] <-
          self$`solvent`
      }
      if (!is.null(self$`studyName`)) {
        HttrSignatureNavigatorResponseObject[["studyName"]] <-
          self$`studyName`
      }
      if (!is.null(self$`studyTitle`)) {
        HttrSignatureNavigatorResponseObject[["studyTitle"]] <-
          self$`studyTitle`
      }
      if (!is.null(self$`studySource`)) {
        HttrSignatureNavigatorResponseObject[["studySource"]] <-
          self$`studySource`
      }
      if (!is.null(self$`isInVitro`)) {
        HttrSignatureNavigatorResponseObject[["isInVitro"]] <-
          self$`isInVitro`
      }
      return(HttrSignatureNavigatorResponseObject)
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
    #' Deserialize JSON string into an instance of HttrSignatureNavigatorResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of HttrSignatureNavigatorResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`httrSignatureId`)) {
        self$`httrSignatureId` <- this_object$`httrSignatureId`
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
      if (!is.null(this_object$`sigName`)) {
        self$`sigName` <- this_object$`sigName`
      }
      if (!is.null(this_object$`target`)) {
        self$`target` <- this_object$`target`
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
      if (!is.null(this_object$`sigDesc`)) {
        self$`sigDesc` <- this_object$`sigDesc`
      }
      if (!is.null(this_object$`sigSource`)) {
        self$`sigSource` <- this_object$`sigSource`
      }
      if (!is.null(this_object$`subSource`)) {
        self$`subSource` <- this_object$`subSource`
      }
      if (!is.null(this_object$`isDirected`)) {
        self$`isDirected` <- this_object$`isDirected`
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
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return HttrSignatureNavigatorResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of HttrSignatureNavigatorResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of HttrSignatureNavigatorResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`httrSignatureId` <- this_object$`httrSignatureId`
      self$`profileSeriesId` <- this_object$`profileSeriesId`
      self$`profileStudyId` <- this_object$`profileStudyId`
      self$`profileChemSampleId` <- this_object$`profileChemSampleId`
      self$`cichemId` <- this_object$`cichemId`
      self$`spid` <- this_object$`spid`
      self$`species` <- this_object$`species`
      self$`cellType` <- this_object$`cellType`
      self$`isDisplayed` <- this_object$`isDisplayed`
      self$`sigName` <- this_object$`sigName`
      self$`target` <- this_object$`target`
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
      self$`sigDesc` <- this_object$`sigDesc`
      self$`sigSource` <- this_object$`sigSource`
      self$`subSource` <- this_object$`subSource`
      self$`isDirected` <- this_object$`isDirected`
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
      self
    },

    #' @description
    #' Validate JSON input with respect to HttrSignatureNavigatorResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for HttrSignatureNavigatorResponse: the required field `id` is missing."))
      }
      # check the required field `cichemId`
      if (!is.null(input_json$`cichemId`)) {
        if (!(is.character(input_json$`cichemId`) && length(input_json$`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", input_json$`cichemId`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for HttrSignatureNavigatorResponse: the required field `cichemId` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of HttrSignatureNavigatorResponse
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
# HttrSignatureNavigatorResponse$unlock()
#
## Below is an example to define the print function
# HttrSignatureNavigatorResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# HttrSignatureNavigatorResponse$lock()

