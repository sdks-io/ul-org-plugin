#' Create a new ToxcastArPathwayModelNavigatorResponse
#'
#' @description
#' Cipher projection of ToxCast AR pathway model, combining agonist and antagonist rows (via UNION) into a unified mode/auc shape for UI presentation
#'
#' @docType class
#' @title ToxcastArPathwayModelNavigatorResponse
#' @description ToxcastArPathwayModelNavigatorResponse Class
#' @format An \code{R6Class} generator object
#' @field modelType Type of model used character [optional]
#' @field model Model name or identifier character [optional]
#' @field endpoint Biological endpoint measured character [optional]
#' @field mode Mode of activity: agonist_mode or antagonist_mode depending on the source row character [optional]
#' @field auc Area under the curve for the given mode (agonist or antagonist) numeric [optional]
#' @field aucMin95ci Minimum bound of the 95\% confidence interval for AUC numeric [optional]
#' @field aucMax95ci Maximum bound of the 95\% confidence interval for AUC numeric [optional]
#' @field antConfirmationDataFlag Antagonist confirmation data flag character [optional]
#' @field confScore Confidence score integer [optional]
#' @field doi Digital Object Identifier for reference character [optional]
#' @field pmid PubMed ID for reference integer [optional]
#' @field refName Reference name or citation character [optional]
#' @field avgZcore Average Z-score numeric [optional]
#' @field cytotoxMedianUm Median cytotoxicity in micromolar numeric [optional]
#' @field cytotoxLowerBoundUm Lower bound cytotoxicity in micromolar numeric [optional]
#' @field cytotoxAssaysHit Number of cytotoxicity assays hit integer [optional]
#' @field pseudoAc50Median Median pseudo AC50 value numeric [optional]
#' @field pseudoAc50Min Minimum pseudo AC50 value numeric [optional]
#' @field pseudoAc10Median Median pseudo AC10 value numeric [optional]
#' @field pseudoAc10Min Minimum pseudo AC10 value numeric [optional]
#' @field pseudoAccMedian Median pseudo ACC value numeric [optional]
#' @field pseudoAccMin Minimum pseudo ACC value numeric [optional]
#' @field pseudoAcbMedian Median pseudo ACB value numeric [optional]
#' @field pseudoAcbMin Minimum pseudo ACB value numeric [optional]
#' @field maximumReceptor Maximum receptor type character [optional]
#' @field nAssaysTested Number of assays tested integer [optional]
#' @field nAssaysHit Number of assays hit integer [optional]
#' @field nAssaysHitHiZ Number of assays hit with high Z-score integer [optional]
#' @field nAssaysHitLoZ Number of assays hit with low Z-score integer [optional]
#' @field exportDate Date when data was exported character
#' @field dataVersion Version of the data character
#' @field projection  character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
ToxcastArPathwayModelNavigatorResponse <- R6::R6Class(
  "ToxcastArPathwayModelNavigatorResponse",
  public = list(
    `modelType` = NULL,
    `model` = NULL,
    `endpoint` = NULL,
    `mode` = NULL,
    `auc` = NULL,
    `aucMin95ci` = NULL,
    `aucMax95ci` = NULL,
    `antConfirmationDataFlag` = NULL,
    `confScore` = NULL,
    `doi` = NULL,
    `pmid` = NULL,
    `refName` = NULL,
    `avgZcore` = NULL,
    `cytotoxMedianUm` = NULL,
    `cytotoxLowerBoundUm` = NULL,
    `cytotoxAssaysHit` = NULL,
    `pseudoAc50Median` = NULL,
    `pseudoAc50Min` = NULL,
    `pseudoAc10Median` = NULL,
    `pseudoAc10Min` = NULL,
    `pseudoAccMedian` = NULL,
    `pseudoAccMin` = NULL,
    `pseudoAcbMedian` = NULL,
    `pseudoAcbMin` = NULL,
    `maximumReceptor` = NULL,
    `nAssaysTested` = NULL,
    `nAssaysHit` = NULL,
    `nAssaysHitHiZ` = NULL,
    `nAssaysHitLoZ` = NULL,
    `exportDate` = NULL,
    `dataVersion` = NULL,
    `projection` = NULL,

    #' @description
    #' Initialize a new ToxcastArPathwayModelNavigatorResponse class.
    #'
    #' @param exportDate Date when data was exported
    #' @param dataVersion Version of the data
    #' @param projection projection
    #' @param modelType Type of model used
    #' @param model Model name or identifier
    #' @param endpoint Biological endpoint measured
    #' @param mode Mode of activity: agonist_mode or antagonist_mode depending on the source row
    #' @param auc Area under the curve for the given mode (agonist or antagonist)
    #' @param aucMin95ci Minimum bound of the 95\% confidence interval for AUC
    #' @param aucMax95ci Maximum bound of the 95\% confidence interval for AUC
    #' @param antConfirmationDataFlag Antagonist confirmation data flag
    #' @param confScore Confidence score
    #' @param doi Digital Object Identifier for reference
    #' @param pmid PubMed ID for reference
    #' @param refName Reference name or citation
    #' @param avgZcore Average Z-score
    #' @param cytotoxMedianUm Median cytotoxicity in micromolar
    #' @param cytotoxLowerBoundUm Lower bound cytotoxicity in micromolar
    #' @param cytotoxAssaysHit Number of cytotoxicity assays hit
    #' @param pseudoAc50Median Median pseudo AC50 value
    #' @param pseudoAc50Min Minimum pseudo AC50 value
    #' @param pseudoAc10Median Median pseudo AC10 value
    #' @param pseudoAc10Min Minimum pseudo AC10 value
    #' @param pseudoAccMedian Median pseudo ACC value
    #' @param pseudoAccMin Minimum pseudo ACC value
    #' @param pseudoAcbMedian Median pseudo ACB value
    #' @param pseudoAcbMin Minimum pseudo ACB value
    #' @param maximumReceptor Maximum receptor type
    #' @param nAssaysTested Number of assays tested
    #' @param nAssaysHit Number of assays hit
    #' @param nAssaysHitHiZ Number of assays hit with high Z-score
    #' @param nAssaysHitLoZ Number of assays hit with low Z-score
    #' @param ... Other optional arguments.
    initialize = function(`exportDate`, `dataVersion`, `projection`, `modelType` = NULL, `model` = NULL, `endpoint` = NULL, `mode` = NULL, `auc` = NULL, `aucMin95ci` = NULL, `aucMax95ci` = NULL, `antConfirmationDataFlag` = NULL, `confScore` = NULL, `doi` = NULL, `pmid` = NULL, `refName` = NULL, `avgZcore` = NULL, `cytotoxMedianUm` = NULL, `cytotoxLowerBoundUm` = NULL, `cytotoxAssaysHit` = NULL, `pseudoAc50Median` = NULL, `pseudoAc50Min` = NULL, `pseudoAc10Median` = NULL, `pseudoAc10Min` = NULL, `pseudoAccMedian` = NULL, `pseudoAccMin` = NULL, `pseudoAcbMedian` = NULL, `pseudoAcbMin` = NULL, `maximumReceptor` = NULL, `nAssaysTested` = NULL, `nAssaysHit` = NULL, `nAssaysHitHiZ` = NULL, `nAssaysHitLoZ` = NULL, ...) {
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
        if (!(`projection` %in% c("cipher-toxcast-ar"))) {
          stop(paste("Error! \"", `projection`, "\" cannot be assigned to `projection`. Must be \"cipher-toxcast-ar\".", sep = ""))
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
      if (!is.null(`auc`)) {
        if (!(is.numeric(`auc`) && length(`auc`) == 1)) {
          stop(paste("Error! Invalid data for `auc`. Must be a number:", `auc`))
        }
        self$`auc` <- `auc`
      }
      if (!is.null(`aucMin95ci`)) {
        if (!(is.numeric(`aucMin95ci`) && length(`aucMin95ci`) == 1)) {
          stop(paste("Error! Invalid data for `aucMin95ci`. Must be a number:", `aucMin95ci`))
        }
        self$`aucMin95ci` <- `aucMin95ci`
      }
      if (!is.null(`aucMax95ci`)) {
        if (!(is.numeric(`aucMax95ci`) && length(`aucMax95ci`) == 1)) {
          stop(paste("Error! Invalid data for `aucMax95ci`. Must be a number:", `aucMax95ci`))
        }
        self$`aucMax95ci` <- `aucMax95ci`
      }
      if (!is.null(`antConfirmationDataFlag`)) {
        if (!(is.character(`antConfirmationDataFlag`) && length(`antConfirmationDataFlag`) == 1)) {
          stop(paste("Error! Invalid data for `antConfirmationDataFlag`. Must be a string:", `antConfirmationDataFlag`))
        }
        self$`antConfirmationDataFlag` <- `antConfirmationDataFlag`
      }
      if (!is.null(`confScore`)) {
        if (!(is.numeric(`confScore`) && length(`confScore`) == 1)) {
          stop(paste("Error! Invalid data for `confScore`. Must be an integer:", `confScore`))
        }
        self$`confScore` <- `confScore`
      }
      if (!is.null(`doi`)) {
        if (!(is.character(`doi`) && length(`doi`) == 1)) {
          stop(paste("Error! Invalid data for `doi`. Must be a string:", `doi`))
        }
        self$`doi` <- `doi`
      }
      if (!is.null(`pmid`)) {
        if (!(is.numeric(`pmid`) && length(`pmid`) == 1)) {
          stop(paste("Error! Invalid data for `pmid`. Must be an integer:", `pmid`))
        }
        self$`pmid` <- `pmid`
      }
      if (!is.null(`refName`)) {
        if (!(is.character(`refName`) && length(`refName`) == 1)) {
          stop(paste("Error! Invalid data for `refName`. Must be a string:", `refName`))
        }
        self$`refName` <- `refName`
      }
      if (!is.null(`avgZcore`)) {
        if (!(is.numeric(`avgZcore`) && length(`avgZcore`) == 1)) {
          stop(paste("Error! Invalid data for `avgZcore`. Must be a number:", `avgZcore`))
        }
        self$`avgZcore` <- `avgZcore`
      }
      if (!is.null(`cytotoxMedianUm`)) {
        if (!(is.numeric(`cytotoxMedianUm`) && length(`cytotoxMedianUm`) == 1)) {
          stop(paste("Error! Invalid data for `cytotoxMedianUm`. Must be a number:", `cytotoxMedianUm`))
        }
        self$`cytotoxMedianUm` <- `cytotoxMedianUm`
      }
      if (!is.null(`cytotoxLowerBoundUm`)) {
        if (!(is.numeric(`cytotoxLowerBoundUm`) && length(`cytotoxLowerBoundUm`) == 1)) {
          stop(paste("Error! Invalid data for `cytotoxLowerBoundUm`. Must be a number:", `cytotoxLowerBoundUm`))
        }
        self$`cytotoxLowerBoundUm` <- `cytotoxLowerBoundUm`
      }
      if (!is.null(`cytotoxAssaysHit`)) {
        if (!(is.numeric(`cytotoxAssaysHit`) && length(`cytotoxAssaysHit`) == 1)) {
          stop(paste("Error! Invalid data for `cytotoxAssaysHit`. Must be an integer:", `cytotoxAssaysHit`))
        }
        self$`cytotoxAssaysHit` <- `cytotoxAssaysHit`
      }
      if (!is.null(`pseudoAc50Median`)) {
        if (!(is.numeric(`pseudoAc50Median`) && length(`pseudoAc50Median`) == 1)) {
          stop(paste("Error! Invalid data for `pseudoAc50Median`. Must be a number:", `pseudoAc50Median`))
        }
        self$`pseudoAc50Median` <- `pseudoAc50Median`
      }
      if (!is.null(`pseudoAc50Min`)) {
        if (!(is.numeric(`pseudoAc50Min`) && length(`pseudoAc50Min`) == 1)) {
          stop(paste("Error! Invalid data for `pseudoAc50Min`. Must be a number:", `pseudoAc50Min`))
        }
        self$`pseudoAc50Min` <- `pseudoAc50Min`
      }
      if (!is.null(`pseudoAc10Median`)) {
        if (!(is.numeric(`pseudoAc10Median`) && length(`pseudoAc10Median`) == 1)) {
          stop(paste("Error! Invalid data for `pseudoAc10Median`. Must be a number:", `pseudoAc10Median`))
        }
        self$`pseudoAc10Median` <- `pseudoAc10Median`
      }
      if (!is.null(`pseudoAc10Min`)) {
        if (!(is.numeric(`pseudoAc10Min`) && length(`pseudoAc10Min`) == 1)) {
          stop(paste("Error! Invalid data for `pseudoAc10Min`. Must be a number:", `pseudoAc10Min`))
        }
        self$`pseudoAc10Min` <- `pseudoAc10Min`
      }
      if (!is.null(`pseudoAccMedian`)) {
        if (!(is.numeric(`pseudoAccMedian`) && length(`pseudoAccMedian`) == 1)) {
          stop(paste("Error! Invalid data for `pseudoAccMedian`. Must be a number:", `pseudoAccMedian`))
        }
        self$`pseudoAccMedian` <- `pseudoAccMedian`
      }
      if (!is.null(`pseudoAccMin`)) {
        if (!(is.numeric(`pseudoAccMin`) && length(`pseudoAccMin`) == 1)) {
          stop(paste("Error! Invalid data for `pseudoAccMin`. Must be a number:", `pseudoAccMin`))
        }
        self$`pseudoAccMin` <- `pseudoAccMin`
      }
      if (!is.null(`pseudoAcbMedian`)) {
        if (!(is.numeric(`pseudoAcbMedian`) && length(`pseudoAcbMedian`) == 1)) {
          stop(paste("Error! Invalid data for `pseudoAcbMedian`. Must be a number:", `pseudoAcbMedian`))
        }
        self$`pseudoAcbMedian` <- `pseudoAcbMedian`
      }
      if (!is.null(`pseudoAcbMin`)) {
        if (!(is.numeric(`pseudoAcbMin`) && length(`pseudoAcbMin`) == 1)) {
          stop(paste("Error! Invalid data for `pseudoAcbMin`. Must be a number:", `pseudoAcbMin`))
        }
        self$`pseudoAcbMin` <- `pseudoAcbMin`
      }
      if (!is.null(`maximumReceptor`)) {
        if (!(is.character(`maximumReceptor`) && length(`maximumReceptor`) == 1)) {
          stop(paste("Error! Invalid data for `maximumReceptor`. Must be a string:", `maximumReceptor`))
        }
        self$`maximumReceptor` <- `maximumReceptor`
      }
      if (!is.null(`nAssaysTested`)) {
        if (!(is.numeric(`nAssaysTested`) && length(`nAssaysTested`) == 1)) {
          stop(paste("Error! Invalid data for `nAssaysTested`. Must be an integer:", `nAssaysTested`))
        }
        self$`nAssaysTested` <- `nAssaysTested`
      }
      if (!is.null(`nAssaysHit`)) {
        if (!(is.numeric(`nAssaysHit`) && length(`nAssaysHit`) == 1)) {
          stop(paste("Error! Invalid data for `nAssaysHit`. Must be an integer:", `nAssaysHit`))
        }
        self$`nAssaysHit` <- `nAssaysHit`
      }
      if (!is.null(`nAssaysHitHiZ`)) {
        if (!(is.numeric(`nAssaysHitHiZ`) && length(`nAssaysHitHiZ`) == 1)) {
          stop(paste("Error! Invalid data for `nAssaysHitHiZ`. Must be an integer:", `nAssaysHitHiZ`))
        }
        self$`nAssaysHitHiZ` <- `nAssaysHitHiZ`
      }
      if (!is.null(`nAssaysHitLoZ`)) {
        if (!(is.numeric(`nAssaysHitLoZ`) && length(`nAssaysHitLoZ`) == 1)) {
          stop(paste("Error! Invalid data for `nAssaysHitLoZ`. Must be an integer:", `nAssaysHitLoZ`))
        }
        self$`nAssaysHitLoZ` <- `nAssaysHitLoZ`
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
    #' @return ToxcastArPathwayModelNavigatorResponse as a base R list.
    #' @examples
    #' # convert array of ToxcastArPathwayModelNavigatorResponse (x) to a data frame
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
    #' Convert ToxcastArPathwayModelNavigatorResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      ToxcastArPathwayModelNavigatorResponseObject <- list()
      if (!is.null(self$`modelType`)) {
        ToxcastArPathwayModelNavigatorResponseObject[["modelType"]] <-
          self$`modelType`
      }
      if (!is.null(self$`model`)) {
        ToxcastArPathwayModelNavigatorResponseObject[["model"]] <-
          self$`model`
      }
      if (!is.null(self$`endpoint`)) {
        ToxcastArPathwayModelNavigatorResponseObject[["endpoint"]] <-
          self$`endpoint`
      }
      if (!is.null(self$`mode`)) {
        ToxcastArPathwayModelNavigatorResponseObject[["mode"]] <-
          self$`mode`
      }
      if (!is.null(self$`auc`)) {
        ToxcastArPathwayModelNavigatorResponseObject[["auc"]] <-
          self$`auc`
      }
      if (!is.null(self$`aucMin95ci`)) {
        ToxcastArPathwayModelNavigatorResponseObject[["aucMin95ci"]] <-
          self$`aucMin95ci`
      }
      if (!is.null(self$`aucMax95ci`)) {
        ToxcastArPathwayModelNavigatorResponseObject[["aucMax95ci"]] <-
          self$`aucMax95ci`
      }
      if (!is.null(self$`antConfirmationDataFlag`)) {
        ToxcastArPathwayModelNavigatorResponseObject[["antConfirmationDataFlag"]] <-
          self$`antConfirmationDataFlag`
      }
      if (!is.null(self$`confScore`)) {
        ToxcastArPathwayModelNavigatorResponseObject[["confScore"]] <-
          self$`confScore`
      }
      if (!is.null(self$`doi`)) {
        ToxcastArPathwayModelNavigatorResponseObject[["doi"]] <-
          self$`doi`
      }
      if (!is.null(self$`pmid`)) {
        ToxcastArPathwayModelNavigatorResponseObject[["pmid"]] <-
          self$`pmid`
      }
      if (!is.null(self$`refName`)) {
        ToxcastArPathwayModelNavigatorResponseObject[["refName"]] <-
          self$`refName`
      }
      if (!is.null(self$`avgZcore`)) {
        ToxcastArPathwayModelNavigatorResponseObject[["avgZcore"]] <-
          self$`avgZcore`
      }
      if (!is.null(self$`cytotoxMedianUm`)) {
        ToxcastArPathwayModelNavigatorResponseObject[["cytotoxMedianUm"]] <-
          self$`cytotoxMedianUm`
      }
      if (!is.null(self$`cytotoxLowerBoundUm`)) {
        ToxcastArPathwayModelNavigatorResponseObject[["cytotoxLowerBoundUm"]] <-
          self$`cytotoxLowerBoundUm`
      }
      if (!is.null(self$`cytotoxAssaysHit`)) {
        ToxcastArPathwayModelNavigatorResponseObject[["cytotoxAssaysHit"]] <-
          self$`cytotoxAssaysHit`
      }
      if (!is.null(self$`pseudoAc50Median`)) {
        ToxcastArPathwayModelNavigatorResponseObject[["pseudoAc50Median"]] <-
          self$`pseudoAc50Median`
      }
      if (!is.null(self$`pseudoAc50Min`)) {
        ToxcastArPathwayModelNavigatorResponseObject[["pseudoAc50Min"]] <-
          self$`pseudoAc50Min`
      }
      if (!is.null(self$`pseudoAc10Median`)) {
        ToxcastArPathwayModelNavigatorResponseObject[["pseudoAc10Median"]] <-
          self$`pseudoAc10Median`
      }
      if (!is.null(self$`pseudoAc10Min`)) {
        ToxcastArPathwayModelNavigatorResponseObject[["pseudoAc10Min"]] <-
          self$`pseudoAc10Min`
      }
      if (!is.null(self$`pseudoAccMedian`)) {
        ToxcastArPathwayModelNavigatorResponseObject[["pseudoAccMedian"]] <-
          self$`pseudoAccMedian`
      }
      if (!is.null(self$`pseudoAccMin`)) {
        ToxcastArPathwayModelNavigatorResponseObject[["pseudoAccMin"]] <-
          self$`pseudoAccMin`
      }
      if (!is.null(self$`pseudoAcbMedian`)) {
        ToxcastArPathwayModelNavigatorResponseObject[["pseudoAcbMedian"]] <-
          self$`pseudoAcbMedian`
      }
      if (!is.null(self$`pseudoAcbMin`)) {
        ToxcastArPathwayModelNavigatorResponseObject[["pseudoAcbMin"]] <-
          self$`pseudoAcbMin`
      }
      if (!is.null(self$`maximumReceptor`)) {
        ToxcastArPathwayModelNavigatorResponseObject[["maximumReceptor"]] <-
          self$`maximumReceptor`
      }
      if (!is.null(self$`nAssaysTested`)) {
        ToxcastArPathwayModelNavigatorResponseObject[["nAssaysTested"]] <-
          self$`nAssaysTested`
      }
      if (!is.null(self$`nAssaysHit`)) {
        ToxcastArPathwayModelNavigatorResponseObject[["nAssaysHit"]] <-
          self$`nAssaysHit`
      }
      if (!is.null(self$`nAssaysHitHiZ`)) {
        ToxcastArPathwayModelNavigatorResponseObject[["nAssaysHitHiZ"]] <-
          self$`nAssaysHitHiZ`
      }
      if (!is.null(self$`nAssaysHitLoZ`)) {
        ToxcastArPathwayModelNavigatorResponseObject[["nAssaysHitLoZ"]] <-
          self$`nAssaysHitLoZ`
      }
      if (!is.null(self$`exportDate`)) {
        ToxcastArPathwayModelNavigatorResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        ToxcastArPathwayModelNavigatorResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      if (!is.null(self$`projection`)) {
        ToxcastArPathwayModelNavigatorResponseObject[["projection"]] <-
          self$`projection`
      }
      return(ToxcastArPathwayModelNavigatorResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of ToxcastArPathwayModelNavigatorResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ToxcastArPathwayModelNavigatorResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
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
      if (!is.null(this_object$`auc`)) {
        self$`auc` <- this_object$`auc`
      }
      if (!is.null(this_object$`aucMin95ci`)) {
        self$`aucMin95ci` <- this_object$`aucMin95ci`
      }
      if (!is.null(this_object$`aucMax95ci`)) {
        self$`aucMax95ci` <- this_object$`aucMax95ci`
      }
      if (!is.null(this_object$`antConfirmationDataFlag`)) {
        self$`antConfirmationDataFlag` <- this_object$`antConfirmationDataFlag`
      }
      if (!is.null(this_object$`confScore`)) {
        self$`confScore` <- this_object$`confScore`
      }
      if (!is.null(this_object$`doi`)) {
        self$`doi` <- this_object$`doi`
      }
      if (!is.null(this_object$`pmid`)) {
        self$`pmid` <- this_object$`pmid`
      }
      if (!is.null(this_object$`refName`)) {
        self$`refName` <- this_object$`refName`
      }
      if (!is.null(this_object$`avgZcore`)) {
        self$`avgZcore` <- this_object$`avgZcore`
      }
      if (!is.null(this_object$`cytotoxMedianUm`)) {
        self$`cytotoxMedianUm` <- this_object$`cytotoxMedianUm`
      }
      if (!is.null(this_object$`cytotoxLowerBoundUm`)) {
        self$`cytotoxLowerBoundUm` <- this_object$`cytotoxLowerBoundUm`
      }
      if (!is.null(this_object$`cytotoxAssaysHit`)) {
        self$`cytotoxAssaysHit` <- this_object$`cytotoxAssaysHit`
      }
      if (!is.null(this_object$`pseudoAc50Median`)) {
        self$`pseudoAc50Median` <- this_object$`pseudoAc50Median`
      }
      if (!is.null(this_object$`pseudoAc50Min`)) {
        self$`pseudoAc50Min` <- this_object$`pseudoAc50Min`
      }
      if (!is.null(this_object$`pseudoAc10Median`)) {
        self$`pseudoAc10Median` <- this_object$`pseudoAc10Median`
      }
      if (!is.null(this_object$`pseudoAc10Min`)) {
        self$`pseudoAc10Min` <- this_object$`pseudoAc10Min`
      }
      if (!is.null(this_object$`pseudoAccMedian`)) {
        self$`pseudoAccMedian` <- this_object$`pseudoAccMedian`
      }
      if (!is.null(this_object$`pseudoAccMin`)) {
        self$`pseudoAccMin` <- this_object$`pseudoAccMin`
      }
      if (!is.null(this_object$`pseudoAcbMedian`)) {
        self$`pseudoAcbMedian` <- this_object$`pseudoAcbMedian`
      }
      if (!is.null(this_object$`pseudoAcbMin`)) {
        self$`pseudoAcbMin` <- this_object$`pseudoAcbMin`
      }
      if (!is.null(this_object$`maximumReceptor`)) {
        self$`maximumReceptor` <- this_object$`maximumReceptor`
      }
      if (!is.null(this_object$`nAssaysTested`)) {
        self$`nAssaysTested` <- this_object$`nAssaysTested`
      }
      if (!is.null(this_object$`nAssaysHit`)) {
        self$`nAssaysHit` <- this_object$`nAssaysHit`
      }
      if (!is.null(this_object$`nAssaysHitHiZ`)) {
        self$`nAssaysHitHiZ` <- this_object$`nAssaysHitHiZ`
      }
      if (!is.null(this_object$`nAssaysHitLoZ`)) {
        self$`nAssaysHitLoZ` <- this_object$`nAssaysHitLoZ`
      }
      if (!is.null(this_object$`exportDate`)) {
        self$`exportDate` <- this_object$`exportDate`
      }
      if (!is.null(this_object$`dataVersion`)) {
        self$`dataVersion` <- this_object$`dataVersion`
      }
      if (!is.null(this_object$`projection`)) {
        if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("cipher-toxcast-ar"))) {
          stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"cipher-toxcast-ar\".", sep = ""))
        }
        self$`projection` <- this_object$`projection`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return ToxcastArPathwayModelNavigatorResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of ToxcastArPathwayModelNavigatorResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ToxcastArPathwayModelNavigatorResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`modelType` <- this_object$`modelType`
      self$`model` <- this_object$`model`
      self$`endpoint` <- this_object$`endpoint`
      self$`mode` <- this_object$`mode`
      self$`auc` <- this_object$`auc`
      self$`aucMin95ci` <- this_object$`aucMin95ci`
      self$`aucMax95ci` <- this_object$`aucMax95ci`
      self$`antConfirmationDataFlag` <- this_object$`antConfirmationDataFlag`
      self$`confScore` <- this_object$`confScore`
      self$`doi` <- this_object$`doi`
      self$`pmid` <- this_object$`pmid`
      self$`refName` <- this_object$`refName`
      self$`avgZcore` <- this_object$`avgZcore`
      self$`cytotoxMedianUm` <- this_object$`cytotoxMedianUm`
      self$`cytotoxLowerBoundUm` <- this_object$`cytotoxLowerBoundUm`
      self$`cytotoxAssaysHit` <- this_object$`cytotoxAssaysHit`
      self$`pseudoAc50Median` <- this_object$`pseudoAc50Median`
      self$`pseudoAc50Min` <- this_object$`pseudoAc50Min`
      self$`pseudoAc10Median` <- this_object$`pseudoAc10Median`
      self$`pseudoAc10Min` <- this_object$`pseudoAc10Min`
      self$`pseudoAccMedian` <- this_object$`pseudoAccMedian`
      self$`pseudoAccMin` <- this_object$`pseudoAccMin`
      self$`pseudoAcbMedian` <- this_object$`pseudoAcbMedian`
      self$`pseudoAcbMin` <- this_object$`pseudoAcbMin`
      self$`maximumReceptor` <- this_object$`maximumReceptor`
      self$`nAssaysTested` <- this_object$`nAssaysTested`
      self$`nAssaysHit` <- this_object$`nAssaysHit`
      self$`nAssaysHitHiZ` <- this_object$`nAssaysHitHiZ`
      self$`nAssaysHitLoZ` <- this_object$`nAssaysHitLoZ`
      self$`exportDate` <- this_object$`exportDate`
      self$`dataVersion` <- this_object$`dataVersion`
      if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("cipher-toxcast-ar"))) {
        stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"cipher-toxcast-ar\".", sep = ""))
      }
      self$`projection` <- this_object$`projection`
      self
    },

    #' @description
    #' Validate JSON input with respect to ToxcastArPathwayModelNavigatorResponse and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
      # check the required field `exportDate`
      if (!is.null(input_json$`exportDate`)) {
        if (!(is.character(input_json$`exportDate`) && length(input_json$`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", input_json$`exportDate`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ToxcastArPathwayModelNavigatorResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ToxcastArPathwayModelNavigatorResponse: the required field `dataVersion` is missing."))
      }
      # check the required field `projection`
      if (!is.null(input_json$`projection`)) {
        if (!(is.character(input_json$`projection`) && length(input_json$`projection`) == 1)) {
          stop(paste("Error! Invalid data for `projection`. Must be a string:", input_json$`projection`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ToxcastArPathwayModelNavigatorResponse: the required field `projection` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of ToxcastArPathwayModelNavigatorResponse
    toString = function() {
      self$toJSONString()
    },

    #' @description
    #' Return true if the values in all fields are valid.
    #'
    #' @return true if the values in all fields are valid.
    isValid = function() {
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
# ToxcastArPathwayModelNavigatorResponse$unlock()
#
## Below is an example to define the print function
# ToxcastArPathwayModelNavigatorResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# ToxcastArPathwayModelNavigatorResponse$lock()

