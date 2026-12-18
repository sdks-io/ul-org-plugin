#' Create a new OperaCatmosEndpointDetailResponse
#'
#' @description
#' Detail projection of OPERA CatMOS endpoint predictions (all fields including array columns)
#'
#' @docType class
#' @title OperaCatmosEndpointDetailResponse
#' @description OperaCatmosEndpointDetailResponse Class
#' @format An \code{R6Class} generator object
#' @field id Internal record identifier integer
#' @field cichemId Chemical identifier (cichem_id) character
#' @field modelType Model type character [optional]
#' @field model Model name character [optional]
#' @field endpoint Endpoint name character [optional]
#' @field mode Mode character [optional]
#' @field prediction Prediction value numeric [optional]
#' @field predictionType Prediction type character [optional]
#' @field adReliability Applicability domain reliability character [optional]
#' @field ld50Range LD50 range character [optional]
#' @field ld50Lower LD50 lower bound numeric [optional]
#' @field ld50Upper LD50 upper bound numeric [optional]
#' @field adFlag Applicability domain flag character [optional]
#' @field adIndex Applicability domain index numeric [optional]
#' @field confIndex Confidence index numeric [optional]
#' @field operaVersion OPERA version character [optional]
#' @field vtPred VT prediction integer [optional]
#' @field ntPred NT prediction integer [optional]
#' @field epaPred EPA prediction integer [optional]
#' @field ghsPred GHS prediction integer [optional]
#' @field casNeighbors CAS neighbors array list(character) [optional]
#' @field inchiKeyNeighbors InChI key neighbors array list(character) [optional]
#' @field dtxsidNeighbors DTXSID neighbors array list(character) [optional]
#' @field expNeighbors Experimental neighbors array list(character) [optional]
#' @field predNeighbors Prediction neighbors array list(numeric) [optional]
#' @field moleculeId Molecule identifier integer [optional]
#' @field inchikey InChI key character [optional]
#' @field originalSmiles Original SMILES character [optional]
#' @field numConnectedComponents Number of connected components integer [optional]
#' @field canonicalQsarr Canonical QSAR-ready structure character [optional]
#' @field inchiCodeQsarr InChI code QSAR-ready character [optional]
#' @field inchiKeyQsarr InChI key QSAR-ready character [optional]
#' @field saltSolvent Salt or solvent character [optional]
#' @field saltSolventId Salt or solvent identifier integer [optional]
#' @field isQsarReady QSAR-ready flag character [optional]
#' @field discardError Discard error message character [optional]
#' @field monoisotopicMass Monoisotopic mass numeric [optional]
#' @field averageMass Average mass numeric [optional]
#' @field exportDate Data export date (ISO-8601 timestamp) character
#' @field dataVersion Data version character
#' @field projection  character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
OperaCatmosEndpointDetailResponse <- R6::R6Class(
  "OperaCatmosEndpointDetailResponse",
  public = list(
    `id` = NULL,
    `cichemId` = NULL,
    `modelType` = NULL,
    `model` = NULL,
    `endpoint` = NULL,
    `mode` = NULL,
    `prediction` = NULL,
    `predictionType` = NULL,
    `adReliability` = NULL,
    `ld50Range` = NULL,
    `ld50Lower` = NULL,
    `ld50Upper` = NULL,
    `adFlag` = NULL,
    `adIndex` = NULL,
    `confIndex` = NULL,
    `operaVersion` = NULL,
    `vtPred` = NULL,
    `ntPred` = NULL,
    `epaPred` = NULL,
    `ghsPred` = NULL,
    `casNeighbors` = NULL,
    `inchiKeyNeighbors` = NULL,
    `dtxsidNeighbors` = NULL,
    `expNeighbors` = NULL,
    `predNeighbors` = NULL,
    `moleculeId` = NULL,
    `inchikey` = NULL,
    `originalSmiles` = NULL,
    `numConnectedComponents` = NULL,
    `canonicalQsarr` = NULL,
    `inchiCodeQsarr` = NULL,
    `inchiKeyQsarr` = NULL,
    `saltSolvent` = NULL,
    `saltSolventId` = NULL,
    `isQsarReady` = NULL,
    `discardError` = NULL,
    `monoisotopicMass` = NULL,
    `averageMass` = NULL,
    `exportDate` = NULL,
    `dataVersion` = NULL,
    `projection` = NULL,

    #' @description
    #' Initialize a new OperaCatmosEndpointDetailResponse class.
    #'
    #' @param id Internal record identifier
    #' @param cichemId Chemical identifier (cichem_id)
    #' @param exportDate Data export date (ISO-8601 timestamp)
    #' @param dataVersion Data version
    #' @param projection projection
    #' @param modelType Model type
    #' @param model Model name
    #' @param endpoint Endpoint name
    #' @param mode Mode
    #' @param prediction Prediction value
    #' @param predictionType Prediction type
    #' @param adReliability Applicability domain reliability
    #' @param ld50Range LD50 range
    #' @param ld50Lower LD50 lower bound
    #' @param ld50Upper LD50 upper bound
    #' @param adFlag Applicability domain flag
    #' @param adIndex Applicability domain index
    #' @param confIndex Confidence index
    #' @param operaVersion OPERA version
    #' @param vtPred VT prediction
    #' @param ntPred NT prediction
    #' @param epaPred EPA prediction
    #' @param ghsPred GHS prediction
    #' @param casNeighbors CAS neighbors array
    #' @param inchiKeyNeighbors InChI key neighbors array
    #' @param dtxsidNeighbors DTXSID neighbors array
    #' @param expNeighbors Experimental neighbors array
    #' @param predNeighbors Prediction neighbors array
    #' @param moleculeId Molecule identifier
    #' @param inchikey InChI key
    #' @param originalSmiles Original SMILES
    #' @param numConnectedComponents Number of connected components
    #' @param canonicalQsarr Canonical QSAR-ready structure
    #' @param inchiCodeQsarr InChI code QSAR-ready
    #' @param inchiKeyQsarr InChI key QSAR-ready
    #' @param saltSolvent Salt or solvent
    #' @param saltSolventId Salt or solvent identifier
    #' @param isQsarReady QSAR-ready flag
    #' @param discardError Discard error message
    #' @param monoisotopicMass Monoisotopic mass
    #' @param averageMass Average mass
    #' @param ... Other optional arguments.
    initialize = function(`id`, `cichemId`, `exportDate`, `dataVersion`, `projection`, `modelType` = NULL, `model` = NULL, `endpoint` = NULL, `mode` = NULL, `prediction` = NULL, `predictionType` = NULL, `adReliability` = NULL, `ld50Range` = NULL, `ld50Lower` = NULL, `ld50Upper` = NULL, `adFlag` = NULL, `adIndex` = NULL, `confIndex` = NULL, `operaVersion` = NULL, `vtPred` = NULL, `ntPred` = NULL, `epaPred` = NULL, `ghsPred` = NULL, `casNeighbors` = NULL, `inchiKeyNeighbors` = NULL, `dtxsidNeighbors` = NULL, `expNeighbors` = NULL, `predNeighbors` = NULL, `moleculeId` = NULL, `inchikey` = NULL, `originalSmiles` = NULL, `numConnectedComponents` = NULL, `canonicalQsarr` = NULL, `inchiCodeQsarr` = NULL, `inchiKeyQsarr` = NULL, `saltSolvent` = NULL, `saltSolventId` = NULL, `isQsarReady` = NULL, `discardError` = NULL, `monoisotopicMass` = NULL, `averageMass` = NULL, ...) {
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
      if (!is.null(`modelType`)) {
        if (!(is.character(`modelType`) && length(`modelType`) == 1)) {
          stop(paste("Error! Invalid data for `modelType`. Must be a string:", `modelType`))
        }
        self$`modelType` <- `modelType`
      }
      if (!is.null(`model`)) {
        if (!(is.character(`model`) && length(`model`) == 1)) {
          stop(paste("Error! Invalid data for `model`. Must be a string:", `model`))
        }
        self$`model` <- `model`
      }
      if (!is.null(`endpoint`)) {
        if (!(is.character(`endpoint`) && length(`endpoint`) == 1)) {
          stop(paste("Error! Invalid data for `endpoint`. Must be a string:", `endpoint`))
        }
        self$`endpoint` <- `endpoint`
      }
      if (!is.null(`mode`)) {
        if (!(is.character(`mode`) && length(`mode`) == 1)) {
          stop(paste("Error! Invalid data for `mode`. Must be a string:", `mode`))
        }
        self$`mode` <- `mode`
      }
      if (!is.null(`prediction`)) {
        if (!(is.numeric(`prediction`) && length(`prediction`) == 1)) {
          stop(paste("Error! Invalid data for `prediction`. Must be a number:", `prediction`))
        }
        self$`prediction` <- `prediction`
      }
      if (!is.null(`predictionType`)) {
        if (!(is.character(`predictionType`) && length(`predictionType`) == 1)) {
          stop(paste("Error! Invalid data for `predictionType`. Must be a string:", `predictionType`))
        }
        self$`predictionType` <- `predictionType`
      }
      if (!is.null(`adReliability`)) {
        if (!(is.character(`adReliability`) && length(`adReliability`) == 1)) {
          stop(paste("Error! Invalid data for `adReliability`. Must be a string:", `adReliability`))
        }
        self$`adReliability` <- `adReliability`
      }
      if (!is.null(`ld50Range`)) {
        if (!(is.character(`ld50Range`) && length(`ld50Range`) == 1)) {
          stop(paste("Error! Invalid data for `ld50Range`. Must be a string:", `ld50Range`))
        }
        self$`ld50Range` <- `ld50Range`
      }
      if (!is.null(`ld50Lower`)) {
        if (!(is.numeric(`ld50Lower`) && length(`ld50Lower`) == 1)) {
          stop(paste("Error! Invalid data for `ld50Lower`. Must be a number:", `ld50Lower`))
        }
        self$`ld50Lower` <- `ld50Lower`
      }
      if (!is.null(`ld50Upper`)) {
        if (!(is.numeric(`ld50Upper`) && length(`ld50Upper`) == 1)) {
          stop(paste("Error! Invalid data for `ld50Upper`. Must be a number:", `ld50Upper`))
        }
        self$`ld50Upper` <- `ld50Upper`
      }
      if (!is.null(`adFlag`)) {
        if (!(is.logical(`adFlag`) && length(`adFlag`) == 1)) {
          stop(paste("Error! Invalid data for `adFlag`. Must be a boolean:", `adFlag`))
        }
        self$`adFlag` <- `adFlag`
      }
      if (!is.null(`adIndex`)) {
        if (!(is.numeric(`adIndex`) && length(`adIndex`) == 1)) {
          stop(paste("Error! Invalid data for `adIndex`. Must be a number:", `adIndex`))
        }
        self$`adIndex` <- `adIndex`
      }
      if (!is.null(`confIndex`)) {
        if (!(is.numeric(`confIndex`) && length(`confIndex`) == 1)) {
          stop(paste("Error! Invalid data for `confIndex`. Must be a number:", `confIndex`))
        }
        self$`confIndex` <- `confIndex`
      }
      if (!is.null(`operaVersion`)) {
        if (!(is.character(`operaVersion`) && length(`operaVersion`) == 1)) {
          stop(paste("Error! Invalid data for `operaVersion`. Must be a string:", `operaVersion`))
        }
        self$`operaVersion` <- `operaVersion`
      }
      if (!is.null(`vtPred`)) {
        if (!(is.numeric(`vtPred`) && length(`vtPred`) == 1)) {
          stop(paste("Error! Invalid data for `vtPred`. Must be an integer:", `vtPred`))
        }
        self$`vtPred` <- `vtPred`
      }
      if (!is.null(`ntPred`)) {
        if (!(is.numeric(`ntPred`) && length(`ntPred`) == 1)) {
          stop(paste("Error! Invalid data for `ntPred`. Must be an integer:", `ntPred`))
        }
        self$`ntPred` <- `ntPred`
      }
      if (!is.null(`epaPred`)) {
        if (!(is.numeric(`epaPred`) && length(`epaPred`) == 1)) {
          stop(paste("Error! Invalid data for `epaPred`. Must be an integer:", `epaPred`))
        }
        self$`epaPred` <- `epaPred`
      }
      if (!is.null(`ghsPred`)) {
        if (!(is.numeric(`ghsPred`) && length(`ghsPred`) == 1)) {
          stop(paste("Error! Invalid data for `ghsPred`. Must be an integer:", `ghsPred`))
        }
        self$`ghsPred` <- `ghsPred`
      }
      if (!is.null(`casNeighbors`)) {
        stopifnot(is.vector(`casNeighbors`), length(`casNeighbors`) != 0)
        sapply(`casNeighbors`, function(x) stopifnot(is.character(x)))
        self$`casNeighbors` <- `casNeighbors`
      }
      if (!is.null(`inchiKeyNeighbors`)) {
        stopifnot(is.vector(`inchiKeyNeighbors`), length(`inchiKeyNeighbors`) != 0)
        sapply(`inchiKeyNeighbors`, function(x) stopifnot(is.character(x)))
        self$`inchiKeyNeighbors` <- `inchiKeyNeighbors`
      }
      if (!is.null(`dtxsidNeighbors`)) {
        stopifnot(is.vector(`dtxsidNeighbors`), length(`dtxsidNeighbors`) != 0)
        sapply(`dtxsidNeighbors`, function(x) stopifnot(is.character(x)))
        self$`dtxsidNeighbors` <- `dtxsidNeighbors`
      }
      if (!is.null(`expNeighbors`)) {
        stopifnot(is.vector(`expNeighbors`), length(`expNeighbors`) != 0)
        sapply(`expNeighbors`, function(x) stopifnot(is.character(x)))
        self$`expNeighbors` <- `expNeighbors`
      }
      if (!is.null(`predNeighbors`)) {
        stopifnot(is.vector(`predNeighbors`), length(`predNeighbors`) != 0)
        sapply(`predNeighbors`, function(x) stopifnot(is.character(x)))
        self$`predNeighbors` <- `predNeighbors`
      }
      if (!is.null(`moleculeId`)) {
        if (!(is.numeric(`moleculeId`) && length(`moleculeId`) == 1)) {
          stop(paste("Error! Invalid data for `moleculeId`. Must be an integer:", `moleculeId`))
        }
        self$`moleculeId` <- `moleculeId`
      }
      if (!is.null(`inchikey`)) {
        if (!(is.character(`inchikey`) && length(`inchikey`) == 1)) {
          stop(paste("Error! Invalid data for `inchikey`. Must be a string:", `inchikey`))
        }
        self$`inchikey` <- `inchikey`
      }
      if (!is.null(`originalSmiles`)) {
        if (!(is.character(`originalSmiles`) && length(`originalSmiles`) == 1)) {
          stop(paste("Error! Invalid data for `originalSmiles`. Must be a string:", `originalSmiles`))
        }
        self$`originalSmiles` <- `originalSmiles`
      }
      if (!is.null(`numConnectedComponents`)) {
        if (!(is.numeric(`numConnectedComponents`) && length(`numConnectedComponents`) == 1)) {
          stop(paste("Error! Invalid data for `numConnectedComponents`. Must be an integer:", `numConnectedComponents`))
        }
        self$`numConnectedComponents` <- `numConnectedComponents`
      }
      if (!is.null(`canonicalQsarr`)) {
        if (!(is.character(`canonicalQsarr`) && length(`canonicalQsarr`) == 1)) {
          stop(paste("Error! Invalid data for `canonicalQsarr`. Must be a string:", `canonicalQsarr`))
        }
        self$`canonicalQsarr` <- `canonicalQsarr`
      }
      if (!is.null(`inchiCodeQsarr`)) {
        if (!(is.character(`inchiCodeQsarr`) && length(`inchiCodeQsarr`) == 1)) {
          stop(paste("Error! Invalid data for `inchiCodeQsarr`. Must be a string:", `inchiCodeQsarr`))
        }
        self$`inchiCodeQsarr` <- `inchiCodeQsarr`
      }
      if (!is.null(`inchiKeyQsarr`)) {
        if (!(is.character(`inchiKeyQsarr`) && length(`inchiKeyQsarr`) == 1)) {
          stop(paste("Error! Invalid data for `inchiKeyQsarr`. Must be a string:", `inchiKeyQsarr`))
        }
        self$`inchiKeyQsarr` <- `inchiKeyQsarr`
      }
      if (!is.null(`saltSolvent`)) {
        if (!(is.character(`saltSolvent`) && length(`saltSolvent`) == 1)) {
          stop(paste("Error! Invalid data for `saltSolvent`. Must be a string:", `saltSolvent`))
        }
        self$`saltSolvent` <- `saltSolvent`
      }
      if (!is.null(`saltSolventId`)) {
        if (!(is.numeric(`saltSolventId`) && length(`saltSolventId`) == 1)) {
          stop(paste("Error! Invalid data for `saltSolventId`. Must be an integer:", `saltSolventId`))
        }
        self$`saltSolventId` <- `saltSolventId`
      }
      if (!is.null(`isQsarReady`)) {
        if (!(is.logical(`isQsarReady`) && length(`isQsarReady`) == 1)) {
          stop(paste("Error! Invalid data for `isQsarReady`. Must be a boolean:", `isQsarReady`))
        }
        self$`isQsarReady` <- `isQsarReady`
      }
      if (!is.null(`discardError`)) {
        if (!(is.character(`discardError`) && length(`discardError`) == 1)) {
          stop(paste("Error! Invalid data for `discardError`. Must be a string:", `discardError`))
        }
        self$`discardError` <- `discardError`
      }
      if (!is.null(`monoisotopicMass`)) {
        if (!(is.numeric(`monoisotopicMass`) && length(`monoisotopicMass`) == 1)) {
          stop(paste("Error! Invalid data for `monoisotopicMass`. Must be a number:", `monoisotopicMass`))
        }
        self$`monoisotopicMass` <- `monoisotopicMass`
      }
      if (!is.null(`averageMass`)) {
        if (!(is.numeric(`averageMass`) && length(`averageMass`) == 1)) {
          stop(paste("Error! Invalid data for `averageMass`. Must be a number:", `averageMass`))
        }
        self$`averageMass` <- `averageMass`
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
    #' @return OperaCatmosEndpointDetailResponse as a base R list.
    #' @examples
    #' # convert array of OperaCatmosEndpointDetailResponse (x) to a data frame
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
    #' Convert OperaCatmosEndpointDetailResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      OperaCatmosEndpointDetailResponseObject <- list()
      if (!is.null(self$`id`)) {
        OperaCatmosEndpointDetailResponseObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`cichemId`)) {
        OperaCatmosEndpointDetailResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`modelType`)) {
        OperaCatmosEndpointDetailResponseObject[["modelType"]] <-
          self$`modelType`
      }
      if (!is.null(self$`model`)) {
        OperaCatmosEndpointDetailResponseObject[["model"]] <-
          self$`model`
      }
      if (!is.null(self$`endpoint`)) {
        OperaCatmosEndpointDetailResponseObject[["endpoint"]] <-
          self$`endpoint`
      }
      if (!is.null(self$`mode`)) {
        OperaCatmosEndpointDetailResponseObject[["mode"]] <-
          self$`mode`
      }
      if (!is.null(self$`prediction`)) {
        OperaCatmosEndpointDetailResponseObject[["prediction"]] <-
          self$`prediction`
      }
      if (!is.null(self$`predictionType`)) {
        OperaCatmosEndpointDetailResponseObject[["predictionType"]] <-
          self$`predictionType`
      }
      if (!is.null(self$`adReliability`)) {
        OperaCatmosEndpointDetailResponseObject[["adReliability"]] <-
          self$`adReliability`
      }
      if (!is.null(self$`ld50Range`)) {
        OperaCatmosEndpointDetailResponseObject[["ld50Range"]] <-
          self$`ld50Range`
      }
      if (!is.null(self$`ld50Lower`)) {
        OperaCatmosEndpointDetailResponseObject[["ld50Lower"]] <-
          self$`ld50Lower`
      }
      if (!is.null(self$`ld50Upper`)) {
        OperaCatmosEndpointDetailResponseObject[["ld50Upper"]] <-
          self$`ld50Upper`
      }
      if (!is.null(self$`adFlag`)) {
        OperaCatmosEndpointDetailResponseObject[["adFlag"]] <-
          self$`adFlag`
      }
      if (!is.null(self$`adIndex`)) {
        OperaCatmosEndpointDetailResponseObject[["adIndex"]] <-
          self$`adIndex`
      }
      if (!is.null(self$`confIndex`)) {
        OperaCatmosEndpointDetailResponseObject[["confIndex"]] <-
          self$`confIndex`
      }
      if (!is.null(self$`operaVersion`)) {
        OperaCatmosEndpointDetailResponseObject[["operaVersion"]] <-
          self$`operaVersion`
      }
      if (!is.null(self$`vtPred`)) {
        OperaCatmosEndpointDetailResponseObject[["vtPred"]] <-
          self$`vtPred`
      }
      if (!is.null(self$`ntPred`)) {
        OperaCatmosEndpointDetailResponseObject[["ntPred"]] <-
          self$`ntPred`
      }
      if (!is.null(self$`epaPred`)) {
        OperaCatmosEndpointDetailResponseObject[["epaPred"]] <-
          self$`epaPred`
      }
      if (!is.null(self$`ghsPred`)) {
        OperaCatmosEndpointDetailResponseObject[["ghsPred"]] <-
          self$`ghsPred`
      }
      if (!is.null(self$`casNeighbors`)) {
        OperaCatmosEndpointDetailResponseObject[["casNeighbors"]] <-
          as.list(self$`casNeighbors`) # patched: an array even when it holds one value
      }
      if (!is.null(self$`inchiKeyNeighbors`)) {
        OperaCatmosEndpointDetailResponseObject[["inchiKeyNeighbors"]] <-
          as.list(self$`inchiKeyNeighbors`) # patched: an array even when it holds one value
      }
      if (!is.null(self$`dtxsidNeighbors`)) {
        OperaCatmosEndpointDetailResponseObject[["dtxsidNeighbors"]] <-
          as.list(self$`dtxsidNeighbors`) # patched: an array even when it holds one value
      }
      if (!is.null(self$`expNeighbors`)) {
        OperaCatmosEndpointDetailResponseObject[["expNeighbors"]] <-
          as.list(self$`expNeighbors`) # patched: an array even when it holds one value
      }
      if (!is.null(self$`predNeighbors`)) {
        OperaCatmosEndpointDetailResponseObject[["predNeighbors"]] <-
          as.list(self$`predNeighbors`) # patched: an array even when it holds one value
      }
      if (!is.null(self$`moleculeId`)) {
        OperaCatmosEndpointDetailResponseObject[["moleculeId"]] <-
          self$`moleculeId`
      }
      if (!is.null(self$`inchikey`)) {
        OperaCatmosEndpointDetailResponseObject[["inchikey"]] <-
          self$`inchikey`
      }
      if (!is.null(self$`originalSmiles`)) {
        OperaCatmosEndpointDetailResponseObject[["originalSmiles"]] <-
          self$`originalSmiles`
      }
      if (!is.null(self$`numConnectedComponents`)) {
        OperaCatmosEndpointDetailResponseObject[["numConnectedComponents"]] <-
          self$`numConnectedComponents`
      }
      if (!is.null(self$`canonicalQsarr`)) {
        OperaCatmosEndpointDetailResponseObject[["canonicalQsarr"]] <-
          self$`canonicalQsarr`
      }
      if (!is.null(self$`inchiCodeQsarr`)) {
        OperaCatmosEndpointDetailResponseObject[["inchiCodeQsarr"]] <-
          self$`inchiCodeQsarr`
      }
      if (!is.null(self$`inchiKeyQsarr`)) {
        OperaCatmosEndpointDetailResponseObject[["inchiKeyQsarr"]] <-
          self$`inchiKeyQsarr`
      }
      if (!is.null(self$`saltSolvent`)) {
        OperaCatmosEndpointDetailResponseObject[["saltSolvent"]] <-
          self$`saltSolvent`
      }
      if (!is.null(self$`saltSolventId`)) {
        OperaCatmosEndpointDetailResponseObject[["saltSolventId"]] <-
          self$`saltSolventId`
      }
      if (!is.null(self$`isQsarReady`)) {
        OperaCatmosEndpointDetailResponseObject[["isQsarReady"]] <-
          self$`isQsarReady`
      }
      if (!is.null(self$`discardError`)) {
        OperaCatmosEndpointDetailResponseObject[["discardError"]] <-
          self$`discardError`
      }
      if (!is.null(self$`monoisotopicMass`)) {
        OperaCatmosEndpointDetailResponseObject[["monoisotopicMass"]] <-
          self$`monoisotopicMass`
      }
      if (!is.null(self$`averageMass`)) {
        OperaCatmosEndpointDetailResponseObject[["averageMass"]] <-
          self$`averageMass`
      }
      if (!is.null(self$`exportDate`)) {
        OperaCatmosEndpointDetailResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        OperaCatmosEndpointDetailResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      if (!is.null(self$`projection`)) {
        OperaCatmosEndpointDetailResponseObject[["projection"]] <-
          self$`projection`
      }
      return(OperaCatmosEndpointDetailResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of OperaCatmosEndpointDetailResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of OperaCatmosEndpointDetailResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`cichemId`)) {
        self$`cichemId` <- this_object$`cichemId`
      }
      if (!is.null(this_object$`modelType`)) {
        self$`modelType` <- this_object$`modelType`
      }
      if (!is.null(this_object$`model`)) {
        self$`model` <- this_object$`model`
      }
      if (!is.null(this_object$`endpoint`)) {
        self$`endpoint` <- this_object$`endpoint`
      }
      if (!is.null(this_object$`mode`)) {
        self$`mode` <- this_object$`mode`
      }
      if (!is.null(this_object$`prediction`)) {
        self$`prediction` <- this_object$`prediction`
      }
      if (!is.null(this_object$`predictionType`)) {
        self$`predictionType` <- this_object$`predictionType`
      }
      if (!is.null(this_object$`adReliability`)) {
        self$`adReliability` <- this_object$`adReliability`
      }
      if (!is.null(this_object$`ld50Range`)) {
        self$`ld50Range` <- this_object$`ld50Range`
      }
      if (!is.null(this_object$`ld50Lower`)) {
        self$`ld50Lower` <- this_object$`ld50Lower`
      }
      if (!is.null(this_object$`ld50Upper`)) {
        self$`ld50Upper` <- this_object$`ld50Upper`
      }
      if (!is.null(this_object$`adFlag`)) {
        self$`adFlag` <- this_object$`adFlag`
      }
      if (!is.null(this_object$`adIndex`)) {
        self$`adIndex` <- this_object$`adIndex`
      }
      if (!is.null(this_object$`confIndex`)) {
        self$`confIndex` <- this_object$`confIndex`
      }
      if (!is.null(this_object$`operaVersion`)) {
        self$`operaVersion` <- this_object$`operaVersion`
      }
      if (!is.null(this_object$`vtPred`)) {
        self$`vtPred` <- this_object$`vtPred`
      }
      if (!is.null(this_object$`ntPred`)) {
        self$`ntPred` <- this_object$`ntPred`
      }
      if (!is.null(this_object$`epaPred`)) {
        self$`epaPred` <- this_object$`epaPred`
      }
      if (!is.null(this_object$`ghsPred`)) {
        self$`ghsPred` <- this_object$`ghsPred`
      }
      if (!is.null(this_object$`casNeighbors`)) {
        self$`casNeighbors` <- ApiClient$new()$deserializeObj(this_object$`casNeighbors`, "array[character]", loadNamespace("chemicalinsights"))
      }
      if (!is.null(this_object$`inchiKeyNeighbors`)) {
        self$`inchiKeyNeighbors` <- ApiClient$new()$deserializeObj(this_object$`inchiKeyNeighbors`, "array[character]", loadNamespace("chemicalinsights"))
      }
      if (!is.null(this_object$`dtxsidNeighbors`)) {
        self$`dtxsidNeighbors` <- ApiClient$new()$deserializeObj(this_object$`dtxsidNeighbors`, "array[character]", loadNamespace("chemicalinsights"))
      }
      if (!is.null(this_object$`expNeighbors`)) {
        self$`expNeighbors` <- ApiClient$new()$deserializeObj(this_object$`expNeighbors`, "array[character]", loadNamespace("chemicalinsights"))
      }
      if (!is.null(this_object$`predNeighbors`)) {
        self$`predNeighbors` <- ApiClient$new()$deserializeObj(this_object$`predNeighbors`, "array[numeric]", loadNamespace("chemicalinsights"))
      }
      if (!is.null(this_object$`moleculeId`)) {
        self$`moleculeId` <- this_object$`moleculeId`
      }
      if (!is.null(this_object$`inchikey`)) {
        self$`inchikey` <- this_object$`inchikey`
      }
      if (!is.null(this_object$`originalSmiles`)) {
        self$`originalSmiles` <- this_object$`originalSmiles`
      }
      if (!is.null(this_object$`numConnectedComponents`)) {
        self$`numConnectedComponents` <- this_object$`numConnectedComponents`
      }
      if (!is.null(this_object$`canonicalQsarr`)) {
        self$`canonicalQsarr` <- this_object$`canonicalQsarr`
      }
      if (!is.null(this_object$`inchiCodeQsarr`)) {
        self$`inchiCodeQsarr` <- this_object$`inchiCodeQsarr`
      }
      if (!is.null(this_object$`inchiKeyQsarr`)) {
        self$`inchiKeyQsarr` <- this_object$`inchiKeyQsarr`
      }
      if (!is.null(this_object$`saltSolvent`)) {
        self$`saltSolvent` <- this_object$`saltSolvent`
      }
      if (!is.null(this_object$`saltSolventId`)) {
        self$`saltSolventId` <- this_object$`saltSolventId`
      }
      if (!is.null(this_object$`isQsarReady`)) {
        self$`isQsarReady` <- this_object$`isQsarReady`
      }
      if (!is.null(this_object$`discardError`)) {
        self$`discardError` <- this_object$`discardError`
      }
      if (!is.null(this_object$`monoisotopicMass`)) {
        self$`monoisotopicMass` <- this_object$`monoisotopicMass`
      }
      if (!is.null(this_object$`averageMass`)) {
        self$`averageMass` <- this_object$`averageMass`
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
    #' @return OperaCatmosEndpointDetailResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of OperaCatmosEndpointDetailResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of OperaCatmosEndpointDetailResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`cichemId` <- this_object$`cichemId`
      self$`modelType` <- this_object$`modelType`
      self$`model` <- this_object$`model`
      self$`endpoint` <- this_object$`endpoint`
      self$`mode` <- this_object$`mode`
      self$`prediction` <- this_object$`prediction`
      self$`predictionType` <- this_object$`predictionType`
      self$`adReliability` <- this_object$`adReliability`
      self$`ld50Range` <- this_object$`ld50Range`
      self$`ld50Lower` <- this_object$`ld50Lower`
      self$`ld50Upper` <- this_object$`ld50Upper`
      self$`adFlag` <- this_object$`adFlag`
      self$`adIndex` <- this_object$`adIndex`
      self$`confIndex` <- this_object$`confIndex`
      self$`operaVersion` <- this_object$`operaVersion`
      self$`vtPred` <- this_object$`vtPred`
      self$`ntPred` <- this_object$`ntPred`
      self$`epaPred` <- this_object$`epaPred`
      self$`ghsPred` <- this_object$`ghsPred`
      self$`casNeighbors` <- ApiClient$new()$deserializeObj(this_object$`casNeighbors`, "array[character]", loadNamespace("chemicalinsights"))
      self$`inchiKeyNeighbors` <- ApiClient$new()$deserializeObj(this_object$`inchiKeyNeighbors`, "array[character]", loadNamespace("chemicalinsights"))
      self$`dtxsidNeighbors` <- ApiClient$new()$deserializeObj(this_object$`dtxsidNeighbors`, "array[character]", loadNamespace("chemicalinsights"))
      self$`expNeighbors` <- ApiClient$new()$deserializeObj(this_object$`expNeighbors`, "array[character]", loadNamespace("chemicalinsights"))
      self$`predNeighbors` <- ApiClient$new()$deserializeObj(this_object$`predNeighbors`, "array[numeric]", loadNamespace("chemicalinsights"))
      self$`moleculeId` <- this_object$`moleculeId`
      self$`inchikey` <- this_object$`inchikey`
      self$`originalSmiles` <- this_object$`originalSmiles`
      self$`numConnectedComponents` <- this_object$`numConnectedComponents`
      self$`canonicalQsarr` <- this_object$`canonicalQsarr`
      self$`inchiCodeQsarr` <- this_object$`inchiCodeQsarr`
      self$`inchiKeyQsarr` <- this_object$`inchiKeyQsarr`
      self$`saltSolvent` <- this_object$`saltSolvent`
      self$`saltSolventId` <- this_object$`saltSolventId`
      self$`isQsarReady` <- this_object$`isQsarReady`
      self$`discardError` <- this_object$`discardError`
      self$`monoisotopicMass` <- this_object$`monoisotopicMass`
      self$`averageMass` <- this_object$`averageMass`
      self$`exportDate` <- this_object$`exportDate`
      self$`dataVersion` <- this_object$`dataVersion`
      if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("detail"))) {
        stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"detail\".", sep = ""))
      }
      self$`projection` <- this_object$`projection`
      self
    },

    #' @description
    #' Validate JSON input with respect to OperaCatmosEndpointDetailResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for OperaCatmosEndpointDetailResponse: the required field `id` is missing."))
      }
      # check the required field `cichemId`
      if (!is.null(input_json$`cichemId`)) {
        if (!(is.character(input_json$`cichemId`) && length(input_json$`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", input_json$`cichemId`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for OperaCatmosEndpointDetailResponse: the required field `cichemId` is missing."))
      }
      # check the required field `exportDate`
      if (!is.null(input_json$`exportDate`)) {
        if (!(is.character(input_json$`exportDate`) && length(input_json$`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", input_json$`exportDate`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for OperaCatmosEndpointDetailResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for OperaCatmosEndpointDetailResponse: the required field `dataVersion` is missing."))
      }
      # check the required field `projection`
      if (!is.null(input_json$`projection`)) {
        if (!(is.character(input_json$`projection`) && length(input_json$`projection`) == 1)) {
          stop(paste("Error! Invalid data for `projection`. Must be a string:", input_json$`projection`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for OperaCatmosEndpointDetailResponse: the required field `projection` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of OperaCatmosEndpointDetailResponse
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
# OperaCatmosEndpointDetailResponse$unlock()
#
## Below is an example to define the print function
# OperaCatmosEndpointDetailResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# OperaCatmosEndpointDetailResponse$lock()

