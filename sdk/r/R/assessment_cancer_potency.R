#' Create a new AssessmentCancerPotency
#'
#' @description
#' Cancer potency assessment record with its derived in vivo summary records for the cancer potency projection
#'
#' @docType class
#' @title AssessmentCancerPotency
#' @description AssessmentCancerPotency Class
#' @format An \code{R6Class} generator object
#' @field id Autoincrement unique record identifier column integer
#' @field dataVersion Database version character
#' @field cichemId Chemical Insights Unique Chemical ID character
#' @field dtxsid DSSTox generic substance ID character
#' @field source Originator of source data character [optional]
#' @field subSource Originator subgroup of source data character [optional]
#' @field assessmentValueNameFull Assessment value name full character [optional]
#' @field assessmentValueNameAbbreviated Effect level type character [optional]
#' @field assessmentValueDetails Effect level subtype character [optional]
#' @field assessmentValueNameAdjustment Adjustment applied to the assessment value name character [optional]
#' @field assessmentValueNameCategory Category of the assessment value name character [optional]
#' @field assessmentValueType Assessment value type character [optional]
#' @field assessmentValue Numeric value of the record, corresponding to the toxval_type numeric [optional]
#' @field assessmentUnits Units of the numeric value character [optional]
#' @field studyType Study category based on exposure duration character [optional]
#' @field durationValue Numeric length of exposure duration numeric [optional]
#' @field durationUnits Units of the numeric exposure duration character [optional]
#' @field durationDays Exposure duration expressed in days numeric [optional]
#' @field exposureRoute Exposure route to the test chemical character [optional]
#' @field media Test chemical vehicle character [optional]
#' @field studyGroup A group of records within a source that are from the same study character [optional]
#' @field citation Long form of the reference character [optional]
#' @field reportYear Report year character [optional]
#' @field tamdbId Autoincremented database identifier for the cancer potency assessment record integer [optional]
#' @field sourceUrl URL for the source character [optional]
#' @field subsourceUrl URL for the subsource character [optional]
#' @field storedSourceRecord Clowder document link character [optional]
#' @field population Population character [optional]
#' @field totalUncertaintyFactor Total uncertainty factor character [optional]
#' @field tamdbIdC Related tamdb_id from cancer assessment used to derive in vivo records integer [optional]
#' @field inVivo Derived in vivo summary records. Empty when no related in vivo records exist (tamdb_id_c is null). list(\link{AssessmentCancerPotencyInVivo}) [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
AssessmentCancerPotency <- R6::R6Class(
  "AssessmentCancerPotency",
  public = list(
    `id` = NULL,
    `dataVersion` = NULL,
    `cichemId` = NULL,
    `dtxsid` = NULL,
    `source` = NULL,
    `subSource` = NULL,
    `assessmentValueNameFull` = NULL,
    `assessmentValueNameAbbreviated` = NULL,
    `assessmentValueDetails` = NULL,
    `assessmentValueNameAdjustment` = NULL,
    `assessmentValueNameCategory` = NULL,
    `assessmentValueType` = NULL,
    `assessmentValue` = NULL,
    `assessmentUnits` = NULL,
    `studyType` = NULL,
    `durationValue` = NULL,
    `durationUnits` = NULL,
    `durationDays` = NULL,
    `exposureRoute` = NULL,
    `media` = NULL,
    `studyGroup` = NULL,
    `citation` = NULL,
    `reportYear` = NULL,
    `tamdbId` = NULL,
    `sourceUrl` = NULL,
    `subsourceUrl` = NULL,
    `storedSourceRecord` = NULL,
    `population` = NULL,
    `totalUncertaintyFactor` = NULL,
    `tamdbIdC` = NULL,
    `inVivo` = NULL,

    #' @description
    #' Initialize a new AssessmentCancerPotency class.
    #'
    #' @param id Autoincrement unique record identifier column
    #' @param dataVersion Database version
    #' @param cichemId Chemical Insights Unique Chemical ID
    #' @param dtxsid DSSTox generic substance ID
    #' @param source Originator of source data
    #' @param subSource Originator subgroup of source data
    #' @param assessmentValueNameFull Assessment value name full
    #' @param assessmentValueNameAbbreviated Effect level type
    #' @param assessmentValueDetails Effect level subtype
    #' @param assessmentValueNameAdjustment Adjustment applied to the assessment value name
    #' @param assessmentValueNameCategory Category of the assessment value name
    #' @param assessmentValueType Assessment value type
    #' @param assessmentValue Numeric value of the record, corresponding to the toxval_type
    #' @param assessmentUnits Units of the numeric value
    #' @param studyType Study category based on exposure duration
    #' @param durationValue Numeric length of exposure duration
    #' @param durationUnits Units of the numeric exposure duration
    #' @param durationDays Exposure duration expressed in days
    #' @param exposureRoute Exposure route to the test chemical
    #' @param media Test chemical vehicle
    #' @param studyGroup A group of records within a source that are from the same study
    #' @param citation Long form of the reference
    #' @param reportYear Report year
    #' @param tamdbId Autoincremented database identifier for the cancer potency assessment record
    #' @param sourceUrl URL for the source
    #' @param subsourceUrl URL for the subsource
    #' @param storedSourceRecord Clowder document link
    #' @param population Population
    #' @param totalUncertaintyFactor Total uncertainty factor
    #' @param tamdbIdC Related tamdb_id from cancer assessment used to derive in vivo records
    #' @param inVivo Derived in vivo summary records. Empty when no related in vivo records exist (tamdb_id_c is null).
    #' @param ... Other optional arguments.
    initialize = function(`id`, `dataVersion`, `cichemId`, `dtxsid`, `source` = NULL, `subSource` = NULL, `assessmentValueNameFull` = NULL, `assessmentValueNameAbbreviated` = NULL, `assessmentValueDetails` = NULL, `assessmentValueNameAdjustment` = NULL, `assessmentValueNameCategory` = NULL, `assessmentValueType` = NULL, `assessmentValue` = NULL, `assessmentUnits` = NULL, `studyType` = NULL, `durationValue` = NULL, `durationUnits` = NULL, `durationDays` = NULL, `exposureRoute` = NULL, `media` = NULL, `studyGroup` = NULL, `citation` = NULL, `reportYear` = NULL, `tamdbId` = NULL, `sourceUrl` = NULL, `subsourceUrl` = NULL, `storedSourceRecord` = NULL, `population` = NULL, `totalUncertaintyFactor` = NULL, `tamdbIdC` = NULL, `inVivo` = NULL, ...) {
      if (!missing(`id`)) {
        if (!(is.numeric(`id`) && length(`id`) == 1)) {
          stop(paste("Error! Invalid data for `id`. Must be an integer:", `id`))
        }
        self$`id` <- `id`
      }
      if (!missing(`dataVersion`)) {
        if (!(is.character(`dataVersion`) && length(`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", `dataVersion`))
        }
        self$`dataVersion` <- `dataVersion`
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
      if (!is.null(`source`)) {
        if (!(is.character(`source`) && length(`source`) == 1)) {
          stop(paste("Error! Invalid data for `source`. Must be a string:", `source`))
        }
        self$`source` <- `source`
      }
      if (!is.null(`subSource`)) {
        if (!(is.character(`subSource`) && length(`subSource`) == 1)) {
          stop(paste("Error! Invalid data for `subSource`. Must be a string:", `subSource`))
        }
        self$`subSource` <- `subSource`
      }
      if (!is.null(`assessmentValueNameFull`)) {
        if (!(is.character(`assessmentValueNameFull`) && length(`assessmentValueNameFull`) == 1)) {
          stop(paste("Error! Invalid data for `assessmentValueNameFull`. Must be a string:", `assessmentValueNameFull`))
        }
        self$`assessmentValueNameFull` <- `assessmentValueNameFull`
      }
      if (!is.null(`assessmentValueNameAbbreviated`)) {
        if (!(is.character(`assessmentValueNameAbbreviated`) && length(`assessmentValueNameAbbreviated`) == 1)) {
          stop(paste("Error! Invalid data for `assessmentValueNameAbbreviated`. Must be a string:", `assessmentValueNameAbbreviated`))
        }
        self$`assessmentValueNameAbbreviated` <- `assessmentValueNameAbbreviated`
      }
      if (!is.null(`assessmentValueDetails`)) {
        if (!(is.character(`assessmentValueDetails`) && length(`assessmentValueDetails`) == 1)) {
          stop(paste("Error! Invalid data for `assessmentValueDetails`. Must be a string:", `assessmentValueDetails`))
        }
        self$`assessmentValueDetails` <- `assessmentValueDetails`
      }
      if (!is.null(`assessmentValueNameAdjustment`)) {
        if (!(is.character(`assessmentValueNameAdjustment`) && length(`assessmentValueNameAdjustment`) == 1)) {
          stop(paste("Error! Invalid data for `assessmentValueNameAdjustment`. Must be a string:", `assessmentValueNameAdjustment`))
        }
        self$`assessmentValueNameAdjustment` <- `assessmentValueNameAdjustment`
      }
      if (!is.null(`assessmentValueNameCategory`)) {
        if (!(is.character(`assessmentValueNameCategory`) && length(`assessmentValueNameCategory`) == 1)) {
          stop(paste("Error! Invalid data for `assessmentValueNameCategory`. Must be a string:", `assessmentValueNameCategory`))
        }
        self$`assessmentValueNameCategory` <- `assessmentValueNameCategory`
      }
      if (!is.null(`assessmentValueType`)) {
        if (!(is.character(`assessmentValueType`) && length(`assessmentValueType`) == 1)) {
          stop(paste("Error! Invalid data for `assessmentValueType`. Must be a string:", `assessmentValueType`))
        }
        self$`assessmentValueType` <- `assessmentValueType`
      }
      if (!is.null(`assessmentValue`)) {
        self$`assessmentValue` <- `assessmentValue`
      }
      if (!is.null(`assessmentUnits`)) {
        if (!(is.character(`assessmentUnits`) && length(`assessmentUnits`) == 1)) {
          stop(paste("Error! Invalid data for `assessmentUnits`. Must be a string:", `assessmentUnits`))
        }
        self$`assessmentUnits` <- `assessmentUnits`
      }
      if (!is.null(`studyType`)) {
        if (!(is.character(`studyType`) && length(`studyType`) == 1)) {
          stop(paste("Error! Invalid data for `studyType`. Must be a string:", `studyType`))
        }
        self$`studyType` <- `studyType`
      }
      if (!is.null(`durationValue`)) {
        self$`durationValue` <- `durationValue`
      }
      if (!is.null(`durationUnits`)) {
        if (!(is.character(`durationUnits`) && length(`durationUnits`) == 1)) {
          stop(paste("Error! Invalid data for `durationUnits`. Must be a string:", `durationUnits`))
        }
        self$`durationUnits` <- `durationUnits`
      }
      if (!is.null(`durationDays`)) {
        self$`durationDays` <- `durationDays`
      }
      if (!is.null(`exposureRoute`)) {
        if (!(is.character(`exposureRoute`) && length(`exposureRoute`) == 1)) {
          stop(paste("Error! Invalid data for `exposureRoute`. Must be a string:", `exposureRoute`))
        }
        self$`exposureRoute` <- `exposureRoute`
      }
      if (!is.null(`media`)) {
        if (!(is.character(`media`) && length(`media`) == 1)) {
          stop(paste("Error! Invalid data for `media`. Must be a string:", `media`))
        }
        self$`media` <- `media`
      }
      if (!is.null(`studyGroup`)) {
        if (!(is.character(`studyGroup`) && length(`studyGroup`) == 1)) {
          stop(paste("Error! Invalid data for `studyGroup`. Must be a string:", `studyGroup`))
        }
        self$`studyGroup` <- `studyGroup`
      }
      if (!is.null(`citation`)) {
        if (!(is.character(`citation`) && length(`citation`) == 1)) {
          stop(paste("Error! Invalid data for `citation`. Must be a string:", `citation`))
        }
        self$`citation` <- `citation`
      }
      if (!is.null(`reportYear`)) {
        if (!(is.character(`reportYear`) && length(`reportYear`) == 1)) {
          stop(paste("Error! Invalid data for `reportYear`. Must be a string:", `reportYear`))
        }
        self$`reportYear` <- `reportYear`
      }
      if (!is.null(`tamdbId`)) {
        if (!(is.numeric(`tamdbId`) && length(`tamdbId`) == 1)) {
          stop(paste("Error! Invalid data for `tamdbId`. Must be an integer:", `tamdbId`))
        }
        self$`tamdbId` <- `tamdbId`
      }
      if (!is.null(`sourceUrl`)) {
        if (!(is.character(`sourceUrl`) && length(`sourceUrl`) == 1)) {
          stop(paste("Error! Invalid data for `sourceUrl`. Must be a string:", `sourceUrl`))
        }
        self$`sourceUrl` <- `sourceUrl`
      }
      if (!is.null(`subsourceUrl`)) {
        if (!(is.character(`subsourceUrl`) && length(`subsourceUrl`) == 1)) {
          stop(paste("Error! Invalid data for `subsourceUrl`. Must be a string:", `subsourceUrl`))
        }
        self$`subsourceUrl` <- `subsourceUrl`
      }
      if (!is.null(`storedSourceRecord`)) {
        if (!(is.character(`storedSourceRecord`) && length(`storedSourceRecord`) == 1)) {
          stop(paste("Error! Invalid data for `storedSourceRecord`. Must be a string:", `storedSourceRecord`))
        }
        self$`storedSourceRecord` <- `storedSourceRecord`
      }
      if (!is.null(`population`)) {
        if (!(is.character(`population`) && length(`population`) == 1)) {
          stop(paste("Error! Invalid data for `population`. Must be a string:", `population`))
        }
        self$`population` <- `population`
      }
      if (!is.null(`totalUncertaintyFactor`)) {
        if (!(is.character(`totalUncertaintyFactor`) && length(`totalUncertaintyFactor`) == 1)) {
          stop(paste("Error! Invalid data for `totalUncertaintyFactor`. Must be a string:", `totalUncertaintyFactor`))
        }
        self$`totalUncertaintyFactor` <- `totalUncertaintyFactor`
      }
      if (!is.null(`tamdbIdC`)) {
        if (!(is.numeric(`tamdbIdC`) && length(`tamdbIdC`) == 1)) {
          stop(paste("Error! Invalid data for `tamdbIdC`. Must be an integer:", `tamdbIdC`))
        }
        self$`tamdbIdC` <- `tamdbIdC`
      }
      if (!is.null(`inVivo`)) {
        stopifnot(is.vector(`inVivo`), length(`inVivo`) != 0)
        sapply(`inVivo`, function(x) stopifnot(R6::is.R6(x)))
        self$`inVivo` <- `inVivo`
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
    #' @return AssessmentCancerPotency as a base R list.
    #' @examples
    #' # convert array of AssessmentCancerPotency (x) to a data frame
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
    #' Convert AssessmentCancerPotency to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      AssessmentCancerPotencyObject <- list()
      if (!is.null(self$`id`)) {
        AssessmentCancerPotencyObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`dataVersion`)) {
        AssessmentCancerPotencyObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      if (!is.null(self$`cichemId`)) {
        AssessmentCancerPotencyObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`dtxsid`)) {
        AssessmentCancerPotencyObject[["dtxsid"]] <-
          self$`dtxsid`
      }
      if (!is.null(self$`source`)) {
        AssessmentCancerPotencyObject[["source"]] <-
          self$`source`
      }
      if (!is.null(self$`subSource`)) {
        AssessmentCancerPotencyObject[["subSource"]] <-
          self$`subSource`
      }
      if (!is.null(self$`assessmentValueNameFull`)) {
        AssessmentCancerPotencyObject[["assessmentValueNameFull"]] <-
          self$`assessmentValueNameFull`
      }
      if (!is.null(self$`assessmentValueNameAbbreviated`)) {
        AssessmentCancerPotencyObject[["assessmentValueNameAbbreviated"]] <-
          self$`assessmentValueNameAbbreviated`
      }
      if (!is.null(self$`assessmentValueDetails`)) {
        AssessmentCancerPotencyObject[["assessmentValueDetails"]] <-
          self$`assessmentValueDetails`
      }
      if (!is.null(self$`assessmentValueNameAdjustment`)) {
        AssessmentCancerPotencyObject[["assessmentValueNameAdjustment"]] <-
          self$`assessmentValueNameAdjustment`
      }
      if (!is.null(self$`assessmentValueNameCategory`)) {
        AssessmentCancerPotencyObject[["assessmentValueNameCategory"]] <-
          self$`assessmentValueNameCategory`
      }
      if (!is.null(self$`assessmentValueType`)) {
        AssessmentCancerPotencyObject[["assessmentValueType"]] <-
          self$`assessmentValueType`
      }
      if (!is.null(self$`assessmentValue`)) {
        AssessmentCancerPotencyObject[["assessmentValue"]] <-
          self$`assessmentValue`
      }
      if (!is.null(self$`assessmentUnits`)) {
        AssessmentCancerPotencyObject[["assessmentUnits"]] <-
          self$`assessmentUnits`
      }
      if (!is.null(self$`studyType`)) {
        AssessmentCancerPotencyObject[["studyType"]] <-
          self$`studyType`
      }
      if (!is.null(self$`durationValue`)) {
        AssessmentCancerPotencyObject[["durationValue"]] <-
          self$`durationValue`
      }
      if (!is.null(self$`durationUnits`)) {
        AssessmentCancerPotencyObject[["durationUnits"]] <-
          self$`durationUnits`
      }
      if (!is.null(self$`durationDays`)) {
        AssessmentCancerPotencyObject[["durationDays"]] <-
          self$`durationDays`
      }
      if (!is.null(self$`exposureRoute`)) {
        AssessmentCancerPotencyObject[["exposureRoute"]] <-
          self$`exposureRoute`
      }
      if (!is.null(self$`media`)) {
        AssessmentCancerPotencyObject[["media"]] <-
          self$`media`
      }
      if (!is.null(self$`studyGroup`)) {
        AssessmentCancerPotencyObject[["studyGroup"]] <-
          self$`studyGroup`
      }
      if (!is.null(self$`citation`)) {
        AssessmentCancerPotencyObject[["citation"]] <-
          self$`citation`
      }
      if (!is.null(self$`reportYear`)) {
        AssessmentCancerPotencyObject[["reportYear"]] <-
          self$`reportYear`
      }
      if (!is.null(self$`tamdbId`)) {
        AssessmentCancerPotencyObject[["tamdbId"]] <-
          self$`tamdbId`
      }
      if (!is.null(self$`sourceUrl`)) {
        AssessmentCancerPotencyObject[["sourceUrl"]] <-
          self$`sourceUrl`
      }
      if (!is.null(self$`subsourceUrl`)) {
        AssessmentCancerPotencyObject[["subsourceUrl"]] <-
          self$`subsourceUrl`
      }
      if (!is.null(self$`storedSourceRecord`)) {
        AssessmentCancerPotencyObject[["storedSourceRecord"]] <-
          self$`storedSourceRecord`
      }
      if (!is.null(self$`population`)) {
        AssessmentCancerPotencyObject[["population"]] <-
          self$`population`
      }
      if (!is.null(self$`totalUncertaintyFactor`)) {
        AssessmentCancerPotencyObject[["totalUncertaintyFactor"]] <-
          self$`totalUncertaintyFactor`
      }
      if (!is.null(self$`tamdbIdC`)) {
        AssessmentCancerPotencyObject[["tamdbIdC"]] <-
          self$`tamdbIdC`
      }
      if (!is.null(self$`inVivo`)) {
        AssessmentCancerPotencyObject[["inVivo"]] <-
          self$extractSimpleType(self$`inVivo`)
      }
      return(AssessmentCancerPotencyObject)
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
    #' Deserialize JSON string into an instance of AssessmentCancerPotency
    #'
    #' @param input_json the JSON input
    #' @return the instance of AssessmentCancerPotency
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`dataVersion`)) {
        self$`dataVersion` <- this_object$`dataVersion`
      }
      if (!is.null(this_object$`cichemId`)) {
        self$`cichemId` <- this_object$`cichemId`
      }
      if (!is.null(this_object$`dtxsid`)) {
        self$`dtxsid` <- this_object$`dtxsid`
      }
      if (!is.null(this_object$`source`)) {
        self$`source` <- this_object$`source`
      }
      if (!is.null(this_object$`subSource`)) {
        self$`subSource` <- this_object$`subSource`
      }
      if (!is.null(this_object$`assessmentValueNameFull`)) {
        self$`assessmentValueNameFull` <- this_object$`assessmentValueNameFull`
      }
      if (!is.null(this_object$`assessmentValueNameAbbreviated`)) {
        self$`assessmentValueNameAbbreviated` <- this_object$`assessmentValueNameAbbreviated`
      }
      if (!is.null(this_object$`assessmentValueDetails`)) {
        self$`assessmentValueDetails` <- this_object$`assessmentValueDetails`
      }
      if (!is.null(this_object$`assessmentValueNameAdjustment`)) {
        self$`assessmentValueNameAdjustment` <- this_object$`assessmentValueNameAdjustment`
      }
      if (!is.null(this_object$`assessmentValueNameCategory`)) {
        self$`assessmentValueNameCategory` <- this_object$`assessmentValueNameCategory`
      }
      if (!is.null(this_object$`assessmentValueType`)) {
        self$`assessmentValueType` <- this_object$`assessmentValueType`
      }
      if (!is.null(this_object$`assessmentValue`)) {
        self$`assessmentValue` <- this_object$`assessmentValue`
      }
      if (!is.null(this_object$`assessmentUnits`)) {
        self$`assessmentUnits` <- this_object$`assessmentUnits`
      }
      if (!is.null(this_object$`studyType`)) {
        self$`studyType` <- this_object$`studyType`
      }
      if (!is.null(this_object$`durationValue`)) {
        self$`durationValue` <- this_object$`durationValue`
      }
      if (!is.null(this_object$`durationUnits`)) {
        self$`durationUnits` <- this_object$`durationUnits`
      }
      if (!is.null(this_object$`durationDays`)) {
        self$`durationDays` <- this_object$`durationDays`
      }
      if (!is.null(this_object$`exposureRoute`)) {
        self$`exposureRoute` <- this_object$`exposureRoute`
      }
      if (!is.null(this_object$`media`)) {
        self$`media` <- this_object$`media`
      }
      if (!is.null(this_object$`studyGroup`)) {
        self$`studyGroup` <- this_object$`studyGroup`
      }
      if (!is.null(this_object$`citation`)) {
        self$`citation` <- this_object$`citation`
      }
      if (!is.null(this_object$`reportYear`)) {
        self$`reportYear` <- this_object$`reportYear`
      }
      if (!is.null(this_object$`tamdbId`)) {
        self$`tamdbId` <- this_object$`tamdbId`
      }
      if (!is.null(this_object$`sourceUrl`)) {
        self$`sourceUrl` <- this_object$`sourceUrl`
      }
      if (!is.null(this_object$`subsourceUrl`)) {
        self$`subsourceUrl` <- this_object$`subsourceUrl`
      }
      if (!is.null(this_object$`storedSourceRecord`)) {
        self$`storedSourceRecord` <- this_object$`storedSourceRecord`
      }
      if (!is.null(this_object$`population`)) {
        self$`population` <- this_object$`population`
      }
      if (!is.null(this_object$`totalUncertaintyFactor`)) {
        self$`totalUncertaintyFactor` <- this_object$`totalUncertaintyFactor`
      }
      if (!is.null(this_object$`tamdbIdC`)) {
        self$`tamdbIdC` <- this_object$`tamdbIdC`
      }
      if (!is.null(this_object$`inVivo`)) {
        self$`inVivo` <- ApiClient$new()$deserializeObj(this_object$`inVivo`, "array[AssessmentCancerPotencyInVivo]", loadNamespace("chemicalinsights"))
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return AssessmentCancerPotency in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of AssessmentCancerPotency
    #'
    #' @param input_json the JSON input
    #' @return the instance of AssessmentCancerPotency
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`dataVersion` <- this_object$`dataVersion`
      self$`cichemId` <- this_object$`cichemId`
      self$`dtxsid` <- this_object$`dtxsid`
      self$`source` <- this_object$`source`
      self$`subSource` <- this_object$`subSource`
      self$`assessmentValueNameFull` <- this_object$`assessmentValueNameFull`
      self$`assessmentValueNameAbbreviated` <- this_object$`assessmentValueNameAbbreviated`
      self$`assessmentValueDetails` <- this_object$`assessmentValueDetails`
      self$`assessmentValueNameAdjustment` <- this_object$`assessmentValueNameAdjustment`
      self$`assessmentValueNameCategory` <- this_object$`assessmentValueNameCategory`
      self$`assessmentValueType` <- this_object$`assessmentValueType`
      self$`assessmentValue` <- this_object$`assessmentValue`
      self$`assessmentUnits` <- this_object$`assessmentUnits`
      self$`studyType` <- this_object$`studyType`
      self$`durationValue` <- this_object$`durationValue`
      self$`durationUnits` <- this_object$`durationUnits`
      self$`durationDays` <- this_object$`durationDays`
      self$`exposureRoute` <- this_object$`exposureRoute`
      self$`media` <- this_object$`media`
      self$`studyGroup` <- this_object$`studyGroup`
      self$`citation` <- this_object$`citation`
      self$`reportYear` <- this_object$`reportYear`
      self$`tamdbId` <- this_object$`tamdbId`
      self$`sourceUrl` <- this_object$`sourceUrl`
      self$`subsourceUrl` <- this_object$`subsourceUrl`
      self$`storedSourceRecord` <- this_object$`storedSourceRecord`
      self$`population` <- this_object$`population`
      self$`totalUncertaintyFactor` <- this_object$`totalUncertaintyFactor`
      self$`tamdbIdC` <- this_object$`tamdbIdC`
      self$`inVivo` <- ApiClient$new()$deserializeObj(this_object$`inVivo`, "array[AssessmentCancerPotencyInVivo]", loadNamespace("chemicalinsights"))
      self
    },

    #' @description
    #' Validate JSON input with respect to AssessmentCancerPotency and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for AssessmentCancerPotency: the required field `id` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for AssessmentCancerPotency: the required field `dataVersion` is missing."))
      }
      # check the required field `cichemId`
      if (!is.null(input_json$`cichemId`)) {
        if (!(is.character(input_json$`cichemId`) && length(input_json$`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", input_json$`cichemId`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for AssessmentCancerPotency: the required field `cichemId` is missing."))
      }
      # check the required field `dtxsid`
      if (!is.null(input_json$`dtxsid`)) {
        if (!(is.character(input_json$`dtxsid`) && length(input_json$`dtxsid`) == 1)) {
          stop(paste("Error! Invalid data for `dtxsid`. Must be a string:", input_json$`dtxsid`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for AssessmentCancerPotency: the required field `dtxsid` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of AssessmentCancerPotency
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

      # check if the required `dataVersion` is null
      if (is.null(self$`dataVersion`)) {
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

      # check if the required `dataVersion` is null
      if (is.null(self$`dataVersion`)) {
        invalid_fields["dataVersion"] <- "Non-nullable required field `dataVersion` cannot be null."
      }

      # check if the required `cichemId` is null
      if (is.null(self$`cichemId`)) {
        invalid_fields["cichemId"] <- "Non-nullable required field `cichemId` cannot be null."
      }

      # check if the required `dtxsid` is null
      if (is.null(self$`dtxsid`)) {
        invalid_fields["dtxsid"] <- "Non-nullable required field `dtxsid` cannot be null."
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
# AssessmentCancerPotency$unlock()
#
## Below is an example to define the print function
# AssessmentCancerPotency$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# AssessmentCancerPotency$lock()

