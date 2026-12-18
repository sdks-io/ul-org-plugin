#' Create a new McRepresentativeSampleResponse
#'
#' @description
#' Representative mc sample per (aeid, substance): consensus active/inactive, single row.
#'
#' @docType class
#' @title McRepresentativeSampleResponse
#' @description McRepresentativeSampleResponse Class
#' @format An \code{R6Class} generator object
#' @field id  integer
#' @field cichemId  character
#' @field dsstoxSubstanceId  character [optional]
#' @field aeid  integer [optional]
#' @field assayComponentEndpointName  character [optional]
#' @field modl  character [optional]
#' @field hitc  numeric [optional]
#' @field actc  character [optional]
#' @field fitc  integer [optional]
#' @field fitcOrdr  integer [optional]
#' @field coff  numeric [optional]
#' @field actp  numeric [optional]
#' @field modelType  integer [optional]
#' @field bmad  numeric [optional]
#' @field maxMed  numeric [optional]
#' @field scaledTop  numeric [optional]
#' @field highConfActive  character [optional]
#' @field a  numeric [optional]
#' @field ac10  numeric [optional]
#' @field ac1sd  numeric [optional]
#' @field ac20  numeric [optional]
#' @field ac5  numeric [optional]
#' @field ac50  numeric [optional]
#' @field ac50Loss  numeric [optional]
#' @field acc  numeric [optional]
#' @field b  numeric [optional]
#' @field bmd  numeric [optional]
#' @field bmdl  numeric [optional]
#' @field bmdu  numeric [optional]
#' @field bmr  numeric [optional]
#' @field caikwt  numeric [optional]
#' @field er  numeric [optional]
#' @field ga  numeric [optional]
#' @field hitcall  numeric [optional]
#' @field la  numeric [optional]
#' @field loec  numeric [optional]
#' @field mll  numeric [optional]
#' @field p  numeric [optional]
#' @field q  numeric [optional]
#' @field rmse  numeric [optional]
#' @field top  numeric [optional]
#' @field topOverCutoff  numeric [optional]
#' @field tp  numeric [optional]
#' @field flag  character [optional]
#' @field nflg  integer [optional]
#' @field cytotoxMedianUm  numeric [optional]
#' @field cytotoxLowerBoundUm  numeric [optional]
#' @field aedAc50Sumcl50  numeric [optional]
#' @field aedAc50Sumcl95  numeric [optional]
#' @field aedAccSumcl50  numeric [optional]
#' @field aedAccSumcl95  numeric [optional]
#' @field aedBmdSumcl50  numeric [optional]
#' @field aedBmdSumcl95  numeric [optional]
#' @field aedValUnit  character [optional]
#' @field httkModel  character [optional]
#' @field invitrodbVersion  character [optional]
#' @field httkVersion  character [optional]
#' @field cytotoxLowerCss50  numeric [optional]
#' @field cytotoxMedianCss50  numeric [optional]
#' @field cytotoxLowerCss95  numeric [optional]
#' @field cytotoxMedianCss95  numeric [optional]
#' @field cytotoxMedianRaw  numeric [optional]
#' @field cytotoxMad  numeric [optional]
#' @field globalMad  numeric [optional]
#' @field cytotoxMedianLog  numeric [optional]
#' @field cytotoxNtested  numeric [optional]
#' @field cytotoxNhit  numeric [optional]
#' @field cytotoxLowerBoundLog  numeric [optional]
#' @field chid  integer [optional]
#' @field spid  character [optional]
#' @field m5id  integer [optional]
#' @field m4id  integer [optional]
#' @field exportDate  character
#' @field dataVersion  character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
McRepresentativeSampleResponse <- R6::R6Class(
  "McRepresentativeSampleResponse",
  public = list(
    `id` = NULL,
    `cichemId` = NULL,
    `dsstoxSubstanceId` = NULL,
    `aeid` = NULL,
    `assayComponentEndpointName` = NULL,
    `modl` = NULL,
    `hitc` = NULL,
    `actc` = NULL,
    `fitc` = NULL,
    `fitcOrdr` = NULL,
    `coff` = NULL,
    `actp` = NULL,
    `modelType` = NULL,
    `bmad` = NULL,
    `maxMed` = NULL,
    `scaledTop` = NULL,
    `highConfActive` = NULL,
    `a` = NULL,
    `ac10` = NULL,
    `ac1sd` = NULL,
    `ac20` = NULL,
    `ac5` = NULL,
    `ac50` = NULL,
    `ac50Loss` = NULL,
    `acc` = NULL,
    `b` = NULL,
    `bmd` = NULL,
    `bmdl` = NULL,
    `bmdu` = NULL,
    `bmr` = NULL,
    `caikwt` = NULL,
    `er` = NULL,
    `ga` = NULL,
    `hitcall` = NULL,
    `la` = NULL,
    `loec` = NULL,
    `mll` = NULL,
    `p` = NULL,
    `q` = NULL,
    `rmse` = NULL,
    `top` = NULL,
    `topOverCutoff` = NULL,
    `tp` = NULL,
    `flag` = NULL,
    `nflg` = NULL,
    `cytotoxMedianUm` = NULL,
    `cytotoxLowerBoundUm` = NULL,
    `aedAc50Sumcl50` = NULL,
    `aedAc50Sumcl95` = NULL,
    `aedAccSumcl50` = NULL,
    `aedAccSumcl95` = NULL,
    `aedBmdSumcl50` = NULL,
    `aedBmdSumcl95` = NULL,
    `aedValUnit` = NULL,
    `httkModel` = NULL,
    `invitrodbVersion` = NULL,
    `httkVersion` = NULL,
    `cytotoxLowerCss50` = NULL,
    `cytotoxMedianCss50` = NULL,
    `cytotoxLowerCss95` = NULL,
    `cytotoxMedianCss95` = NULL,
    `cytotoxMedianRaw` = NULL,
    `cytotoxMad` = NULL,
    `globalMad` = NULL,
    `cytotoxMedianLog` = NULL,
    `cytotoxNtested` = NULL,
    `cytotoxNhit` = NULL,
    `cytotoxLowerBoundLog` = NULL,
    `chid` = NULL,
    `spid` = NULL,
    `m5id` = NULL,
    `m4id` = NULL,
    `exportDate` = NULL,
    `dataVersion` = NULL,

    #' @description
    #' Initialize a new McRepresentativeSampleResponse class.
    #'
    #' @param id id
    #' @param cichemId cichemId
    #' @param exportDate exportDate
    #' @param dataVersion dataVersion
    #' @param dsstoxSubstanceId dsstoxSubstanceId
    #' @param aeid aeid
    #' @param assayComponentEndpointName assayComponentEndpointName
    #' @param modl modl
    #' @param hitc hitc
    #' @param actc actc
    #' @param fitc fitc
    #' @param fitcOrdr fitcOrdr
    #' @param coff coff
    #' @param actp actp
    #' @param modelType modelType
    #' @param bmad bmad
    #' @param maxMed maxMed
    #' @param scaledTop scaledTop
    #' @param highConfActive highConfActive
    #' @param a a
    #' @param ac10 ac10
    #' @param ac1sd ac1sd
    #' @param ac20 ac20
    #' @param ac5 ac5
    #' @param ac50 ac50
    #' @param ac50Loss ac50Loss
    #' @param acc acc
    #' @param b b
    #' @param bmd bmd
    #' @param bmdl bmdl
    #' @param bmdu bmdu
    #' @param bmr bmr
    #' @param caikwt caikwt
    #' @param er er
    #' @param ga ga
    #' @param hitcall hitcall
    #' @param la la
    #' @param loec loec
    #' @param mll mll
    #' @param p p
    #' @param q q
    #' @param rmse rmse
    #' @param top top
    #' @param topOverCutoff topOverCutoff
    #' @param tp tp
    #' @param flag flag
    #' @param nflg nflg
    #' @param cytotoxMedianUm cytotoxMedianUm
    #' @param cytotoxLowerBoundUm cytotoxLowerBoundUm
    #' @param aedAc50Sumcl50 aedAc50Sumcl50
    #' @param aedAc50Sumcl95 aedAc50Sumcl95
    #' @param aedAccSumcl50 aedAccSumcl50
    #' @param aedAccSumcl95 aedAccSumcl95
    #' @param aedBmdSumcl50 aedBmdSumcl50
    #' @param aedBmdSumcl95 aedBmdSumcl95
    #' @param aedValUnit aedValUnit
    #' @param httkModel httkModel
    #' @param invitrodbVersion invitrodbVersion
    #' @param httkVersion httkVersion
    #' @param cytotoxLowerCss50 cytotoxLowerCss50
    #' @param cytotoxMedianCss50 cytotoxMedianCss50
    #' @param cytotoxLowerCss95 cytotoxLowerCss95
    #' @param cytotoxMedianCss95 cytotoxMedianCss95
    #' @param cytotoxMedianRaw cytotoxMedianRaw
    #' @param cytotoxMad cytotoxMad
    #' @param globalMad globalMad
    #' @param cytotoxMedianLog cytotoxMedianLog
    #' @param cytotoxNtested cytotoxNtested
    #' @param cytotoxNhit cytotoxNhit
    #' @param cytotoxLowerBoundLog cytotoxLowerBoundLog
    #' @param chid chid
    #' @param spid spid
    #' @param m5id m5id
    #' @param m4id m4id
    #' @param ... Other optional arguments.
    initialize = function(`id`, `cichemId`, `exportDate`, `dataVersion`, `dsstoxSubstanceId` = NULL, `aeid` = NULL, `assayComponentEndpointName` = NULL, `modl` = NULL, `hitc` = NULL, `actc` = NULL, `fitc` = NULL, `fitcOrdr` = NULL, `coff` = NULL, `actp` = NULL, `modelType` = NULL, `bmad` = NULL, `maxMed` = NULL, `scaledTop` = NULL, `highConfActive` = NULL, `a` = NULL, `ac10` = NULL, `ac1sd` = NULL, `ac20` = NULL, `ac5` = NULL, `ac50` = NULL, `ac50Loss` = NULL, `acc` = NULL, `b` = NULL, `bmd` = NULL, `bmdl` = NULL, `bmdu` = NULL, `bmr` = NULL, `caikwt` = NULL, `er` = NULL, `ga` = NULL, `hitcall` = NULL, `la` = NULL, `loec` = NULL, `mll` = NULL, `p` = NULL, `q` = NULL, `rmse` = NULL, `top` = NULL, `topOverCutoff` = NULL, `tp` = NULL, `flag` = NULL, `nflg` = NULL, `cytotoxMedianUm` = NULL, `cytotoxLowerBoundUm` = NULL, `aedAc50Sumcl50` = NULL, `aedAc50Sumcl95` = NULL, `aedAccSumcl50` = NULL, `aedAccSumcl95` = NULL, `aedBmdSumcl50` = NULL, `aedBmdSumcl95` = NULL, `aedValUnit` = NULL, `httkModel` = NULL, `invitrodbVersion` = NULL, `httkVersion` = NULL, `cytotoxLowerCss50` = NULL, `cytotoxMedianCss50` = NULL, `cytotoxLowerCss95` = NULL, `cytotoxMedianCss95` = NULL, `cytotoxMedianRaw` = NULL, `cytotoxMad` = NULL, `globalMad` = NULL, `cytotoxMedianLog` = NULL, `cytotoxNtested` = NULL, `cytotoxNhit` = NULL, `cytotoxLowerBoundLog` = NULL, `chid` = NULL, `spid` = NULL, `m5id` = NULL, `m4id` = NULL, ...) {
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
      if (!is.null(`aeid`)) {
        if (!(is.numeric(`aeid`) && length(`aeid`) == 1)) {
          stop(paste("Error! Invalid data for `aeid`. Must be an integer:", `aeid`))
        }
        self$`aeid` <- `aeid`
      }
      if (!is.null(`assayComponentEndpointName`)) {
        if (!(is.character(`assayComponentEndpointName`) && length(`assayComponentEndpointName`) == 1)) {
          stop(paste("Error! Invalid data for `assayComponentEndpointName`. Must be a string:", `assayComponentEndpointName`))
        }
        self$`assayComponentEndpointName` <- `assayComponentEndpointName`
      }
      if (!is.null(`modl`)) {
        if (!(is.character(`modl`) && length(`modl`) == 1)) {
          stop(paste("Error! Invalid data for `modl`. Must be a string:", `modl`))
        }
        self$`modl` <- `modl`
      }
      if (!is.null(`hitc`)) {
        self$`hitc` <- `hitc`
      }
      if (!is.null(`actc`)) {
        if (!(is.logical(`actc`) && length(`actc`) == 1)) {
          stop(paste("Error! Invalid data for `actc`. Must be a boolean:", `actc`))
        }
        self$`actc` <- `actc`
      }
      if (!is.null(`fitc`)) {
        if (!(is.numeric(`fitc`) && length(`fitc`) == 1)) {
          stop(paste("Error! Invalid data for `fitc`. Must be an integer:", `fitc`))
        }
        self$`fitc` <- `fitc`
      }
      if (!is.null(`fitcOrdr`)) {
        if (!(is.numeric(`fitcOrdr`) && length(`fitcOrdr`) == 1)) {
          stop(paste("Error! Invalid data for `fitcOrdr`. Must be an integer:", `fitcOrdr`))
        }
        self$`fitcOrdr` <- `fitcOrdr`
      }
      if (!is.null(`coff`)) {
        self$`coff` <- `coff`
      }
      if (!is.null(`actp`)) {
        self$`actp` <- `actp`
      }
      if (!is.null(`modelType`)) {
        if (!(is.numeric(`modelType`) && length(`modelType`) == 1)) {
          stop(paste("Error! Invalid data for `modelType`. Must be an integer:", `modelType`))
        }
        self$`modelType` <- `modelType`
      }
      if (!is.null(`bmad`)) {
        self$`bmad` <- `bmad`
      }
      if (!is.null(`maxMed`)) {
        self$`maxMed` <- `maxMed`
      }
      if (!is.null(`scaledTop`)) {
        self$`scaledTop` <- `scaledTop`
      }
      if (!is.null(`highConfActive`)) {
        if (!(is.logical(`highConfActive`) && length(`highConfActive`) == 1)) {
          stop(paste("Error! Invalid data for `highConfActive`. Must be a boolean:", `highConfActive`))
        }
        self$`highConfActive` <- `highConfActive`
      }
      if (!is.null(`a`)) {
        self$`a` <- `a`
      }
      if (!is.null(`ac10`)) {
        self$`ac10` <- `ac10`
      }
      if (!is.null(`ac1sd`)) {
        self$`ac1sd` <- `ac1sd`
      }
      if (!is.null(`ac20`)) {
        self$`ac20` <- `ac20`
      }
      if (!is.null(`ac5`)) {
        self$`ac5` <- `ac5`
      }
      if (!is.null(`ac50`)) {
        self$`ac50` <- `ac50`
      }
      if (!is.null(`ac50Loss`)) {
        self$`ac50Loss` <- `ac50Loss`
      }
      if (!is.null(`acc`)) {
        self$`acc` <- `acc`
      }
      if (!is.null(`b`)) {
        self$`b` <- `b`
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
      if (!is.null(`caikwt`)) {
        self$`caikwt` <- `caikwt`
      }
      if (!is.null(`er`)) {
        self$`er` <- `er`
      }
      if (!is.null(`ga`)) {
        self$`ga` <- `ga`
      }
      if (!is.null(`hitcall`)) {
        self$`hitcall` <- `hitcall`
      }
      if (!is.null(`la`)) {
        self$`la` <- `la`
      }
      if (!is.null(`loec`)) {
        self$`loec` <- `loec`
      }
      if (!is.null(`mll`)) {
        self$`mll` <- `mll`
      }
      if (!is.null(`p`)) {
        self$`p` <- `p`
      }
      if (!is.null(`q`)) {
        self$`q` <- `q`
      }
      if (!is.null(`rmse`)) {
        self$`rmse` <- `rmse`
      }
      if (!is.null(`top`)) {
        self$`top` <- `top`
      }
      if (!is.null(`topOverCutoff`)) {
        self$`topOverCutoff` <- `topOverCutoff`
      }
      if (!is.null(`tp`)) {
        self$`tp` <- `tp`
      }
      if (!is.null(`flag`)) {
        if (!(is.character(`flag`) && length(`flag`) == 1)) {
          stop(paste("Error! Invalid data for `flag`. Must be a string:", `flag`))
        }
        self$`flag` <- `flag`
      }
      if (!is.null(`nflg`)) {
        if (!(is.numeric(`nflg`) && length(`nflg`) == 1)) {
          stop(paste("Error! Invalid data for `nflg`. Must be an integer:", `nflg`))
        }
        self$`nflg` <- `nflg`
      }
      if (!is.null(`cytotoxMedianUm`)) {
        self$`cytotoxMedianUm` <- `cytotoxMedianUm`
      }
      if (!is.null(`cytotoxLowerBoundUm`)) {
        self$`cytotoxLowerBoundUm` <- `cytotoxLowerBoundUm`
      }
      if (!is.null(`aedAc50Sumcl50`)) {
        self$`aedAc50Sumcl50` <- `aedAc50Sumcl50`
      }
      if (!is.null(`aedAc50Sumcl95`)) {
        self$`aedAc50Sumcl95` <- `aedAc50Sumcl95`
      }
      if (!is.null(`aedAccSumcl50`)) {
        self$`aedAccSumcl50` <- `aedAccSumcl50`
      }
      if (!is.null(`aedAccSumcl95`)) {
        self$`aedAccSumcl95` <- `aedAccSumcl95`
      }
      if (!is.null(`aedBmdSumcl50`)) {
        self$`aedBmdSumcl50` <- `aedBmdSumcl50`
      }
      if (!is.null(`aedBmdSumcl95`)) {
        self$`aedBmdSumcl95` <- `aedBmdSumcl95`
      }
      if (!is.null(`aedValUnit`)) {
        if (!(is.character(`aedValUnit`) && length(`aedValUnit`) == 1)) {
          stop(paste("Error! Invalid data for `aedValUnit`. Must be a string:", `aedValUnit`))
        }
        self$`aedValUnit` <- `aedValUnit`
      }
      if (!is.null(`httkModel`)) {
        if (!(is.character(`httkModel`) && length(`httkModel`) == 1)) {
          stop(paste("Error! Invalid data for `httkModel`. Must be a string:", `httkModel`))
        }
        self$`httkModel` <- `httkModel`
      }
      if (!is.null(`invitrodbVersion`)) {
        if (!(is.character(`invitrodbVersion`) && length(`invitrodbVersion`) == 1)) {
          stop(paste("Error! Invalid data for `invitrodbVersion`. Must be a string:", `invitrodbVersion`))
        }
        self$`invitrodbVersion` <- `invitrodbVersion`
      }
      if (!is.null(`httkVersion`)) {
        if (!(is.character(`httkVersion`) && length(`httkVersion`) == 1)) {
          stop(paste("Error! Invalid data for `httkVersion`. Must be a string:", `httkVersion`))
        }
        self$`httkVersion` <- `httkVersion`
      }
      if (!is.null(`cytotoxLowerCss50`)) {
        self$`cytotoxLowerCss50` <- `cytotoxLowerCss50`
      }
      if (!is.null(`cytotoxMedianCss50`)) {
        self$`cytotoxMedianCss50` <- `cytotoxMedianCss50`
      }
      if (!is.null(`cytotoxLowerCss95`)) {
        self$`cytotoxLowerCss95` <- `cytotoxLowerCss95`
      }
      if (!is.null(`cytotoxMedianCss95`)) {
        self$`cytotoxMedianCss95` <- `cytotoxMedianCss95`
      }
      if (!is.null(`cytotoxMedianRaw`)) {
        self$`cytotoxMedianRaw` <- `cytotoxMedianRaw`
      }
      if (!is.null(`cytotoxMad`)) {
        self$`cytotoxMad` <- `cytotoxMad`
      }
      if (!is.null(`globalMad`)) {
        self$`globalMad` <- `globalMad`
      }
      if (!is.null(`cytotoxMedianLog`)) {
        self$`cytotoxMedianLog` <- `cytotoxMedianLog`
      }
      if (!is.null(`cytotoxNtested`)) {
        self$`cytotoxNtested` <- `cytotoxNtested`
      }
      if (!is.null(`cytotoxNhit`)) {
        self$`cytotoxNhit` <- `cytotoxNhit`
      }
      if (!is.null(`cytotoxLowerBoundLog`)) {
        self$`cytotoxLowerBoundLog` <- `cytotoxLowerBoundLog`
      }
      if (!is.null(`chid`)) {
        if (!(is.numeric(`chid`) && length(`chid`) == 1)) {
          stop(paste("Error! Invalid data for `chid`. Must be an integer:", `chid`))
        }
        self$`chid` <- `chid`
      }
      if (!is.null(`spid`)) {
        if (!(is.character(`spid`) && length(`spid`) == 1)) {
          stop(paste("Error! Invalid data for `spid`. Must be a string:", `spid`))
        }
        self$`spid` <- `spid`
      }
      if (!is.null(`m5id`)) {
        if (!(is.numeric(`m5id`) && length(`m5id`) == 1)) {
          stop(paste("Error! Invalid data for `m5id`. Must be an integer:", `m5id`))
        }
        self$`m5id` <- `m5id`
      }
      if (!is.null(`m4id`)) {
        if (!(is.numeric(`m4id`) && length(`m4id`) == 1)) {
          stop(paste("Error! Invalid data for `m4id`. Must be an integer:", `m4id`))
        }
        self$`m4id` <- `m4id`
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
    #' @return McRepresentativeSampleResponse as a base R list.
    #' @examples
    #' # convert array of McRepresentativeSampleResponse (x) to a data frame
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
    #' Convert McRepresentativeSampleResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      McRepresentativeSampleResponseObject <- list()
      if (!is.null(self$`id`)) {
        McRepresentativeSampleResponseObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`cichemId`)) {
        McRepresentativeSampleResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`dsstoxSubstanceId`)) {
        McRepresentativeSampleResponseObject[["dsstoxSubstanceId"]] <-
          self$`dsstoxSubstanceId`
      }
      if (!is.null(self$`aeid`)) {
        McRepresentativeSampleResponseObject[["aeid"]] <-
          self$`aeid`
      }
      if (!is.null(self$`assayComponentEndpointName`)) {
        McRepresentativeSampleResponseObject[["assayComponentEndpointName"]] <-
          self$`assayComponentEndpointName`
      }
      if (!is.null(self$`modl`)) {
        McRepresentativeSampleResponseObject[["modl"]] <-
          self$`modl`
      }
      if (!is.null(self$`hitc`)) {
        McRepresentativeSampleResponseObject[["hitc"]] <-
          self$`hitc`
      }
      if (!is.null(self$`actc`)) {
        McRepresentativeSampleResponseObject[["actc"]] <-
          self$`actc`
      }
      if (!is.null(self$`fitc`)) {
        McRepresentativeSampleResponseObject[["fitc"]] <-
          self$`fitc`
      }
      if (!is.null(self$`fitcOrdr`)) {
        McRepresentativeSampleResponseObject[["fitcOrdr"]] <-
          self$`fitcOrdr`
      }
      if (!is.null(self$`coff`)) {
        McRepresentativeSampleResponseObject[["coff"]] <-
          self$`coff`
      }
      if (!is.null(self$`actp`)) {
        McRepresentativeSampleResponseObject[["actp"]] <-
          self$`actp`
      }
      if (!is.null(self$`modelType`)) {
        McRepresentativeSampleResponseObject[["modelType"]] <-
          self$`modelType`
      }
      if (!is.null(self$`bmad`)) {
        McRepresentativeSampleResponseObject[["bmad"]] <-
          self$`bmad`
      }
      if (!is.null(self$`maxMed`)) {
        McRepresentativeSampleResponseObject[["maxMed"]] <-
          self$`maxMed`
      }
      if (!is.null(self$`scaledTop`)) {
        McRepresentativeSampleResponseObject[["scaledTop"]] <-
          self$`scaledTop`
      }
      if (!is.null(self$`highConfActive`)) {
        McRepresentativeSampleResponseObject[["highConfActive"]] <-
          self$`highConfActive`
      }
      if (!is.null(self$`a`)) {
        McRepresentativeSampleResponseObject[["a"]] <-
          self$`a`
      }
      if (!is.null(self$`ac10`)) {
        McRepresentativeSampleResponseObject[["ac10"]] <-
          self$`ac10`
      }
      if (!is.null(self$`ac1sd`)) {
        McRepresentativeSampleResponseObject[["ac1sd"]] <-
          self$`ac1sd`
      }
      if (!is.null(self$`ac20`)) {
        McRepresentativeSampleResponseObject[["ac20"]] <-
          self$`ac20`
      }
      if (!is.null(self$`ac5`)) {
        McRepresentativeSampleResponseObject[["ac5"]] <-
          self$`ac5`
      }
      if (!is.null(self$`ac50`)) {
        McRepresentativeSampleResponseObject[["ac50"]] <-
          self$`ac50`
      }
      if (!is.null(self$`ac50Loss`)) {
        McRepresentativeSampleResponseObject[["ac50Loss"]] <-
          self$`ac50Loss`
      }
      if (!is.null(self$`acc`)) {
        McRepresentativeSampleResponseObject[["acc"]] <-
          self$`acc`
      }
      if (!is.null(self$`b`)) {
        McRepresentativeSampleResponseObject[["b"]] <-
          self$`b`
      }
      if (!is.null(self$`bmd`)) {
        McRepresentativeSampleResponseObject[["bmd"]] <-
          self$`bmd`
      }
      if (!is.null(self$`bmdl`)) {
        McRepresentativeSampleResponseObject[["bmdl"]] <-
          self$`bmdl`
      }
      if (!is.null(self$`bmdu`)) {
        McRepresentativeSampleResponseObject[["bmdu"]] <-
          self$`bmdu`
      }
      if (!is.null(self$`bmr`)) {
        McRepresentativeSampleResponseObject[["bmr"]] <-
          self$`bmr`
      }
      if (!is.null(self$`caikwt`)) {
        McRepresentativeSampleResponseObject[["caikwt"]] <-
          self$`caikwt`
      }
      if (!is.null(self$`er`)) {
        McRepresentativeSampleResponseObject[["er"]] <-
          self$`er`
      }
      if (!is.null(self$`ga`)) {
        McRepresentativeSampleResponseObject[["ga"]] <-
          self$`ga`
      }
      if (!is.null(self$`hitcall`)) {
        McRepresentativeSampleResponseObject[["hitcall"]] <-
          self$`hitcall`
      }
      if (!is.null(self$`la`)) {
        McRepresentativeSampleResponseObject[["la"]] <-
          self$`la`
      }
      if (!is.null(self$`loec`)) {
        McRepresentativeSampleResponseObject[["loec"]] <-
          self$`loec`
      }
      if (!is.null(self$`mll`)) {
        McRepresentativeSampleResponseObject[["mll"]] <-
          self$`mll`
      }
      if (!is.null(self$`p`)) {
        McRepresentativeSampleResponseObject[["p"]] <-
          self$`p`
      }
      if (!is.null(self$`q`)) {
        McRepresentativeSampleResponseObject[["q"]] <-
          self$`q`
      }
      if (!is.null(self$`rmse`)) {
        McRepresentativeSampleResponseObject[["rmse"]] <-
          self$`rmse`
      }
      if (!is.null(self$`top`)) {
        McRepresentativeSampleResponseObject[["top"]] <-
          self$`top`
      }
      if (!is.null(self$`topOverCutoff`)) {
        McRepresentativeSampleResponseObject[["topOverCutoff"]] <-
          self$`topOverCutoff`
      }
      if (!is.null(self$`tp`)) {
        McRepresentativeSampleResponseObject[["tp"]] <-
          self$`tp`
      }
      if (!is.null(self$`flag`)) {
        McRepresentativeSampleResponseObject[["flag"]] <-
          self$`flag`
      }
      if (!is.null(self$`nflg`)) {
        McRepresentativeSampleResponseObject[["nflg"]] <-
          self$`nflg`
      }
      if (!is.null(self$`cytotoxMedianUm`)) {
        McRepresentativeSampleResponseObject[["cytotoxMedianUm"]] <-
          self$`cytotoxMedianUm`
      }
      if (!is.null(self$`cytotoxLowerBoundUm`)) {
        McRepresentativeSampleResponseObject[["cytotoxLowerBoundUm"]] <-
          self$`cytotoxLowerBoundUm`
      }
      if (!is.null(self$`aedAc50Sumcl50`)) {
        McRepresentativeSampleResponseObject[["aedAc50Sumcl50"]] <-
          self$`aedAc50Sumcl50`
      }
      if (!is.null(self$`aedAc50Sumcl95`)) {
        McRepresentativeSampleResponseObject[["aedAc50Sumcl95"]] <-
          self$`aedAc50Sumcl95`
      }
      if (!is.null(self$`aedAccSumcl50`)) {
        McRepresentativeSampleResponseObject[["aedAccSumcl50"]] <-
          self$`aedAccSumcl50`
      }
      if (!is.null(self$`aedAccSumcl95`)) {
        McRepresentativeSampleResponseObject[["aedAccSumcl95"]] <-
          self$`aedAccSumcl95`
      }
      if (!is.null(self$`aedBmdSumcl50`)) {
        McRepresentativeSampleResponseObject[["aedBmdSumcl50"]] <-
          self$`aedBmdSumcl50`
      }
      if (!is.null(self$`aedBmdSumcl95`)) {
        McRepresentativeSampleResponseObject[["aedBmdSumcl95"]] <-
          self$`aedBmdSumcl95`
      }
      if (!is.null(self$`aedValUnit`)) {
        McRepresentativeSampleResponseObject[["aedValUnit"]] <-
          self$`aedValUnit`
      }
      if (!is.null(self$`httkModel`)) {
        McRepresentativeSampleResponseObject[["httkModel"]] <-
          self$`httkModel`
      }
      if (!is.null(self$`invitrodbVersion`)) {
        McRepresentativeSampleResponseObject[["invitrodbVersion"]] <-
          self$`invitrodbVersion`
      }
      if (!is.null(self$`httkVersion`)) {
        McRepresentativeSampleResponseObject[["httkVersion"]] <-
          self$`httkVersion`
      }
      if (!is.null(self$`cytotoxLowerCss50`)) {
        McRepresentativeSampleResponseObject[["cytotoxLowerCss50"]] <-
          self$`cytotoxLowerCss50`
      }
      if (!is.null(self$`cytotoxMedianCss50`)) {
        McRepresentativeSampleResponseObject[["cytotoxMedianCss50"]] <-
          self$`cytotoxMedianCss50`
      }
      if (!is.null(self$`cytotoxLowerCss95`)) {
        McRepresentativeSampleResponseObject[["cytotoxLowerCss95"]] <-
          self$`cytotoxLowerCss95`
      }
      if (!is.null(self$`cytotoxMedianCss95`)) {
        McRepresentativeSampleResponseObject[["cytotoxMedianCss95"]] <-
          self$`cytotoxMedianCss95`
      }
      if (!is.null(self$`cytotoxMedianRaw`)) {
        McRepresentativeSampleResponseObject[["cytotoxMedianRaw"]] <-
          self$`cytotoxMedianRaw`
      }
      if (!is.null(self$`cytotoxMad`)) {
        McRepresentativeSampleResponseObject[["cytotoxMad"]] <-
          self$`cytotoxMad`
      }
      if (!is.null(self$`globalMad`)) {
        McRepresentativeSampleResponseObject[["globalMad"]] <-
          self$`globalMad`
      }
      if (!is.null(self$`cytotoxMedianLog`)) {
        McRepresentativeSampleResponseObject[["cytotoxMedianLog"]] <-
          self$`cytotoxMedianLog`
      }
      if (!is.null(self$`cytotoxNtested`)) {
        McRepresentativeSampleResponseObject[["cytotoxNtested"]] <-
          self$`cytotoxNtested`
      }
      if (!is.null(self$`cytotoxNhit`)) {
        McRepresentativeSampleResponseObject[["cytotoxNhit"]] <-
          self$`cytotoxNhit`
      }
      if (!is.null(self$`cytotoxLowerBoundLog`)) {
        McRepresentativeSampleResponseObject[["cytotoxLowerBoundLog"]] <-
          self$`cytotoxLowerBoundLog`
      }
      if (!is.null(self$`chid`)) {
        McRepresentativeSampleResponseObject[["chid"]] <-
          self$`chid`
      }
      if (!is.null(self$`spid`)) {
        McRepresentativeSampleResponseObject[["spid"]] <-
          self$`spid`
      }
      if (!is.null(self$`m5id`)) {
        McRepresentativeSampleResponseObject[["m5id"]] <-
          self$`m5id`
      }
      if (!is.null(self$`m4id`)) {
        McRepresentativeSampleResponseObject[["m4id"]] <-
          self$`m4id`
      }
      if (!is.null(self$`exportDate`)) {
        McRepresentativeSampleResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        McRepresentativeSampleResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      return(McRepresentativeSampleResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of McRepresentativeSampleResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of McRepresentativeSampleResponse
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
      if (!is.null(this_object$`aeid`)) {
        self$`aeid` <- this_object$`aeid`
      }
      if (!is.null(this_object$`assayComponentEndpointName`)) {
        self$`assayComponentEndpointName` <- this_object$`assayComponentEndpointName`
      }
      if (!is.null(this_object$`modl`)) {
        self$`modl` <- this_object$`modl`
      }
      if (!is.null(this_object$`hitc`)) {
        self$`hitc` <- this_object$`hitc`
      }
      if (!is.null(this_object$`actc`)) {
        self$`actc` <- this_object$`actc`
      }
      if (!is.null(this_object$`fitc`)) {
        self$`fitc` <- this_object$`fitc`
      }
      if (!is.null(this_object$`fitcOrdr`)) {
        self$`fitcOrdr` <- this_object$`fitcOrdr`
      }
      if (!is.null(this_object$`coff`)) {
        self$`coff` <- this_object$`coff`
      }
      if (!is.null(this_object$`actp`)) {
        self$`actp` <- this_object$`actp`
      }
      if (!is.null(this_object$`modelType`)) {
        self$`modelType` <- this_object$`modelType`
      }
      if (!is.null(this_object$`bmad`)) {
        self$`bmad` <- this_object$`bmad`
      }
      if (!is.null(this_object$`maxMed`)) {
        self$`maxMed` <- this_object$`maxMed`
      }
      if (!is.null(this_object$`scaledTop`)) {
        self$`scaledTop` <- this_object$`scaledTop`
      }
      if (!is.null(this_object$`highConfActive`)) {
        self$`highConfActive` <- this_object$`highConfActive`
      }
      if (!is.null(this_object$`a`)) {
        self$`a` <- this_object$`a`
      }
      if (!is.null(this_object$`ac10`)) {
        self$`ac10` <- this_object$`ac10`
      }
      if (!is.null(this_object$`ac1sd`)) {
        self$`ac1sd` <- this_object$`ac1sd`
      }
      if (!is.null(this_object$`ac20`)) {
        self$`ac20` <- this_object$`ac20`
      }
      if (!is.null(this_object$`ac5`)) {
        self$`ac5` <- this_object$`ac5`
      }
      if (!is.null(this_object$`ac50`)) {
        self$`ac50` <- this_object$`ac50`
      }
      if (!is.null(this_object$`ac50Loss`)) {
        self$`ac50Loss` <- this_object$`ac50Loss`
      }
      if (!is.null(this_object$`acc`)) {
        self$`acc` <- this_object$`acc`
      }
      if (!is.null(this_object$`b`)) {
        self$`b` <- this_object$`b`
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
      if (!is.null(this_object$`caikwt`)) {
        self$`caikwt` <- this_object$`caikwt`
      }
      if (!is.null(this_object$`er`)) {
        self$`er` <- this_object$`er`
      }
      if (!is.null(this_object$`ga`)) {
        self$`ga` <- this_object$`ga`
      }
      if (!is.null(this_object$`hitcall`)) {
        self$`hitcall` <- this_object$`hitcall`
      }
      if (!is.null(this_object$`la`)) {
        self$`la` <- this_object$`la`
      }
      if (!is.null(this_object$`loec`)) {
        self$`loec` <- this_object$`loec`
      }
      if (!is.null(this_object$`mll`)) {
        self$`mll` <- this_object$`mll`
      }
      if (!is.null(this_object$`p`)) {
        self$`p` <- this_object$`p`
      }
      if (!is.null(this_object$`q`)) {
        self$`q` <- this_object$`q`
      }
      if (!is.null(this_object$`rmse`)) {
        self$`rmse` <- this_object$`rmse`
      }
      if (!is.null(this_object$`top`)) {
        self$`top` <- this_object$`top`
      }
      if (!is.null(this_object$`topOverCutoff`)) {
        self$`topOverCutoff` <- this_object$`topOverCutoff`
      }
      if (!is.null(this_object$`tp`)) {
        self$`tp` <- this_object$`tp`
      }
      if (!is.null(this_object$`flag`)) {
        self$`flag` <- this_object$`flag`
      }
      if (!is.null(this_object$`nflg`)) {
        self$`nflg` <- this_object$`nflg`
      }
      if (!is.null(this_object$`cytotoxMedianUm`)) {
        self$`cytotoxMedianUm` <- this_object$`cytotoxMedianUm`
      }
      if (!is.null(this_object$`cytotoxLowerBoundUm`)) {
        self$`cytotoxLowerBoundUm` <- this_object$`cytotoxLowerBoundUm`
      }
      if (!is.null(this_object$`aedAc50Sumcl50`)) {
        self$`aedAc50Sumcl50` <- this_object$`aedAc50Sumcl50`
      }
      if (!is.null(this_object$`aedAc50Sumcl95`)) {
        self$`aedAc50Sumcl95` <- this_object$`aedAc50Sumcl95`
      }
      if (!is.null(this_object$`aedAccSumcl50`)) {
        self$`aedAccSumcl50` <- this_object$`aedAccSumcl50`
      }
      if (!is.null(this_object$`aedAccSumcl95`)) {
        self$`aedAccSumcl95` <- this_object$`aedAccSumcl95`
      }
      if (!is.null(this_object$`aedBmdSumcl50`)) {
        self$`aedBmdSumcl50` <- this_object$`aedBmdSumcl50`
      }
      if (!is.null(this_object$`aedBmdSumcl95`)) {
        self$`aedBmdSumcl95` <- this_object$`aedBmdSumcl95`
      }
      if (!is.null(this_object$`aedValUnit`)) {
        self$`aedValUnit` <- this_object$`aedValUnit`
      }
      if (!is.null(this_object$`httkModel`)) {
        self$`httkModel` <- this_object$`httkModel`
      }
      if (!is.null(this_object$`invitrodbVersion`)) {
        self$`invitrodbVersion` <- this_object$`invitrodbVersion`
      }
      if (!is.null(this_object$`httkVersion`)) {
        self$`httkVersion` <- this_object$`httkVersion`
      }
      if (!is.null(this_object$`cytotoxLowerCss50`)) {
        self$`cytotoxLowerCss50` <- this_object$`cytotoxLowerCss50`
      }
      if (!is.null(this_object$`cytotoxMedianCss50`)) {
        self$`cytotoxMedianCss50` <- this_object$`cytotoxMedianCss50`
      }
      if (!is.null(this_object$`cytotoxLowerCss95`)) {
        self$`cytotoxLowerCss95` <- this_object$`cytotoxLowerCss95`
      }
      if (!is.null(this_object$`cytotoxMedianCss95`)) {
        self$`cytotoxMedianCss95` <- this_object$`cytotoxMedianCss95`
      }
      if (!is.null(this_object$`cytotoxMedianRaw`)) {
        self$`cytotoxMedianRaw` <- this_object$`cytotoxMedianRaw`
      }
      if (!is.null(this_object$`cytotoxMad`)) {
        self$`cytotoxMad` <- this_object$`cytotoxMad`
      }
      if (!is.null(this_object$`globalMad`)) {
        self$`globalMad` <- this_object$`globalMad`
      }
      if (!is.null(this_object$`cytotoxMedianLog`)) {
        self$`cytotoxMedianLog` <- this_object$`cytotoxMedianLog`
      }
      if (!is.null(this_object$`cytotoxNtested`)) {
        self$`cytotoxNtested` <- this_object$`cytotoxNtested`
      }
      if (!is.null(this_object$`cytotoxNhit`)) {
        self$`cytotoxNhit` <- this_object$`cytotoxNhit`
      }
      if (!is.null(this_object$`cytotoxLowerBoundLog`)) {
        self$`cytotoxLowerBoundLog` <- this_object$`cytotoxLowerBoundLog`
      }
      if (!is.null(this_object$`chid`)) {
        self$`chid` <- this_object$`chid`
      }
      if (!is.null(this_object$`spid`)) {
        self$`spid` <- this_object$`spid`
      }
      if (!is.null(this_object$`m5id`)) {
        self$`m5id` <- this_object$`m5id`
      }
      if (!is.null(this_object$`m4id`)) {
        self$`m4id` <- this_object$`m4id`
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
    #' @return McRepresentativeSampleResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of McRepresentativeSampleResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of McRepresentativeSampleResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`cichemId` <- this_object$`cichemId`
      self$`dsstoxSubstanceId` <- this_object$`dsstoxSubstanceId`
      self$`aeid` <- this_object$`aeid`
      self$`assayComponentEndpointName` <- this_object$`assayComponentEndpointName`
      self$`modl` <- this_object$`modl`
      self$`hitc` <- this_object$`hitc`
      self$`actc` <- this_object$`actc`
      self$`fitc` <- this_object$`fitc`
      self$`fitcOrdr` <- this_object$`fitcOrdr`
      self$`coff` <- this_object$`coff`
      self$`actp` <- this_object$`actp`
      self$`modelType` <- this_object$`modelType`
      self$`bmad` <- this_object$`bmad`
      self$`maxMed` <- this_object$`maxMed`
      self$`scaledTop` <- this_object$`scaledTop`
      self$`highConfActive` <- this_object$`highConfActive`
      self$`a` <- this_object$`a`
      self$`ac10` <- this_object$`ac10`
      self$`ac1sd` <- this_object$`ac1sd`
      self$`ac20` <- this_object$`ac20`
      self$`ac5` <- this_object$`ac5`
      self$`ac50` <- this_object$`ac50`
      self$`ac50Loss` <- this_object$`ac50Loss`
      self$`acc` <- this_object$`acc`
      self$`b` <- this_object$`b`
      self$`bmd` <- this_object$`bmd`
      self$`bmdl` <- this_object$`bmdl`
      self$`bmdu` <- this_object$`bmdu`
      self$`bmr` <- this_object$`bmr`
      self$`caikwt` <- this_object$`caikwt`
      self$`er` <- this_object$`er`
      self$`ga` <- this_object$`ga`
      self$`hitcall` <- this_object$`hitcall`
      self$`la` <- this_object$`la`
      self$`loec` <- this_object$`loec`
      self$`mll` <- this_object$`mll`
      self$`p` <- this_object$`p`
      self$`q` <- this_object$`q`
      self$`rmse` <- this_object$`rmse`
      self$`top` <- this_object$`top`
      self$`topOverCutoff` <- this_object$`topOverCutoff`
      self$`tp` <- this_object$`tp`
      self$`flag` <- this_object$`flag`
      self$`nflg` <- this_object$`nflg`
      self$`cytotoxMedianUm` <- this_object$`cytotoxMedianUm`
      self$`cytotoxLowerBoundUm` <- this_object$`cytotoxLowerBoundUm`
      self$`aedAc50Sumcl50` <- this_object$`aedAc50Sumcl50`
      self$`aedAc50Sumcl95` <- this_object$`aedAc50Sumcl95`
      self$`aedAccSumcl50` <- this_object$`aedAccSumcl50`
      self$`aedAccSumcl95` <- this_object$`aedAccSumcl95`
      self$`aedBmdSumcl50` <- this_object$`aedBmdSumcl50`
      self$`aedBmdSumcl95` <- this_object$`aedBmdSumcl95`
      self$`aedValUnit` <- this_object$`aedValUnit`
      self$`httkModel` <- this_object$`httkModel`
      self$`invitrodbVersion` <- this_object$`invitrodbVersion`
      self$`httkVersion` <- this_object$`httkVersion`
      self$`cytotoxLowerCss50` <- this_object$`cytotoxLowerCss50`
      self$`cytotoxMedianCss50` <- this_object$`cytotoxMedianCss50`
      self$`cytotoxLowerCss95` <- this_object$`cytotoxLowerCss95`
      self$`cytotoxMedianCss95` <- this_object$`cytotoxMedianCss95`
      self$`cytotoxMedianRaw` <- this_object$`cytotoxMedianRaw`
      self$`cytotoxMad` <- this_object$`cytotoxMad`
      self$`globalMad` <- this_object$`globalMad`
      self$`cytotoxMedianLog` <- this_object$`cytotoxMedianLog`
      self$`cytotoxNtested` <- this_object$`cytotoxNtested`
      self$`cytotoxNhit` <- this_object$`cytotoxNhit`
      self$`cytotoxLowerBoundLog` <- this_object$`cytotoxLowerBoundLog`
      self$`chid` <- this_object$`chid`
      self$`spid` <- this_object$`spid`
      self$`m5id` <- this_object$`m5id`
      self$`m4id` <- this_object$`m4id`
      self$`exportDate` <- this_object$`exportDate`
      self$`dataVersion` <- this_object$`dataVersion`
      self
    },

    #' @description
    #' Validate JSON input with respect to McRepresentativeSampleResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for McRepresentativeSampleResponse: the required field `id` is missing."))
      }
      # check the required field `cichemId`
      if (!is.null(input_json$`cichemId`)) {
        if (!(is.character(input_json$`cichemId`) && length(input_json$`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", input_json$`cichemId`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for McRepresentativeSampleResponse: the required field `cichemId` is missing."))
      }
      # check the required field `exportDate`
      if (!is.null(input_json$`exportDate`)) {
        if (!(is.character(input_json$`exportDate`) && length(input_json$`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", input_json$`exportDate`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for McRepresentativeSampleResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for McRepresentativeSampleResponse: the required field `dataVersion` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of McRepresentativeSampleResponse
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
# McRepresentativeSampleResponse$unlock()
#
## Below is an example to define the print function
# McRepresentativeSampleResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# McRepresentativeSampleResponse$lock()

