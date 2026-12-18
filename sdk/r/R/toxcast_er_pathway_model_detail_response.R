#' Create a new ToxcastErPathwayModelDetailResponse
#'
#' @description
#' Detail projection of ToxCast ER pathway model (all fields including threshold values and references)
#'
#' @docType class
#' @title ToxcastErPathwayModelDetailResponse
#' @description ToxcastErPathwayModelDetailResponse Class
#' @format An \code{R6Class} generator object
#' @field id Unique identifier for the model record integer
#' @field cichemId CIChem chemical identifier character
#' @field modelType Type of model used character [optional]
#' @field model Model name or identifier character [optional]
#' @field endpoint Biological endpoint measured character [optional]
#' @field mode Mode of action character [optional]
#' @field aucAgonist Area under the curve for agonist activity numeric [optional]
#' @field minbar Minimum bar threshold numeric [optional]
#' @field maxbar Maximum bar threshold numeric [optional]
#' @field doi Digital Object Identifier for reference character [optional]
#' @field pmid PubMed ID for reference integer [optional]
#' @field refName Reference name or citation character [optional]
#' @field exportDate Date when data was exported character
#' @field dataVersion Version of the data character
#' @field projection  character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
ToxcastErPathwayModelDetailResponse <- R6::R6Class(
  "ToxcastErPathwayModelDetailResponse",
  public = list(
    `id` = NULL,
    `cichemId` = NULL,
    `modelType` = NULL,
    `model` = NULL,
    `endpoint` = NULL,
    `mode` = NULL,
    `aucAgonist` = NULL,
    `minbar` = NULL,
    `maxbar` = NULL,
    `doi` = NULL,
    `pmid` = NULL,
    `refName` = NULL,
    `exportDate` = NULL,
    `dataVersion` = NULL,
    `projection` = NULL,

    #' @description
    #' Initialize a new ToxcastErPathwayModelDetailResponse class.
    #'
    #' @param id Unique identifier for the model record
    #' @param cichemId CIChem chemical identifier
    #' @param exportDate Date when data was exported
    #' @param dataVersion Version of the data
    #' @param projection projection
    #' @param modelType Type of model used
    #' @param model Model name or identifier
    #' @param endpoint Biological endpoint measured
    #' @param mode Mode of action
    #' @param aucAgonist Area under the curve for agonist activity
    #' @param minbar Minimum bar threshold
    #' @param maxbar Maximum bar threshold
    #' @param doi Digital Object Identifier for reference
    #' @param pmid PubMed ID for reference
    #' @param refName Reference name or citation
    #' @param ... Other optional arguments.
    initialize = function(`id`, `cichemId`, `exportDate`, `dataVersion`, `projection`, `modelType` = NULL, `model` = NULL, `endpoint` = NULL, `mode` = NULL, `aucAgonist` = NULL, `minbar` = NULL, `maxbar` = NULL, `doi` = NULL, `pmid` = NULL, `refName` = NULL, ...) {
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
      if (!is.null(`aucAgonist`)) {
        if (!(is.numeric(`aucAgonist`) && length(`aucAgonist`) == 1)) {
          stop(paste("Error! Invalid data for `aucAgonist`. Must be a number:", `aucAgonist`))
        }
        self$`aucAgonist` <- `aucAgonist`
      }
      if (!is.null(`minbar`)) {
        if (!(is.numeric(`minbar`) && length(`minbar`) == 1)) {
          stop(paste("Error! Invalid data for `minbar`. Must be a number:", `minbar`))
        }
        self$`minbar` <- `minbar`
      }
      if (!is.null(`maxbar`)) {
        if (!(is.numeric(`maxbar`) && length(`maxbar`) == 1)) {
          stop(paste("Error! Invalid data for `maxbar`. Must be a number:", `maxbar`))
        }
        self$`maxbar` <- `maxbar`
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
    #' @return ToxcastErPathwayModelDetailResponse as a base R list.
    #' @examples
    #' # convert array of ToxcastErPathwayModelDetailResponse (x) to a data frame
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
    #' Convert ToxcastErPathwayModelDetailResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      ToxcastErPathwayModelDetailResponseObject <- list()
      if (!is.null(self$`id`)) {
        ToxcastErPathwayModelDetailResponseObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`cichemId`)) {
        ToxcastErPathwayModelDetailResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`modelType`)) {
        ToxcastErPathwayModelDetailResponseObject[["modelType"]] <-
          self$`modelType`
      }
      if (!is.null(self$`model`)) {
        ToxcastErPathwayModelDetailResponseObject[["model"]] <-
          self$`model`
      }
      if (!is.null(self$`endpoint`)) {
        ToxcastErPathwayModelDetailResponseObject[["endpoint"]] <-
          self$`endpoint`
      }
      if (!is.null(self$`mode`)) {
        ToxcastErPathwayModelDetailResponseObject[["mode"]] <-
          self$`mode`
      }
      if (!is.null(self$`aucAgonist`)) {
        ToxcastErPathwayModelDetailResponseObject[["aucAgonist"]] <-
          self$`aucAgonist`
      }
      if (!is.null(self$`minbar`)) {
        ToxcastErPathwayModelDetailResponseObject[["minbar"]] <-
          self$`minbar`
      }
      if (!is.null(self$`maxbar`)) {
        ToxcastErPathwayModelDetailResponseObject[["maxbar"]] <-
          self$`maxbar`
      }
      if (!is.null(self$`doi`)) {
        ToxcastErPathwayModelDetailResponseObject[["doi"]] <-
          self$`doi`
      }
      if (!is.null(self$`pmid`)) {
        ToxcastErPathwayModelDetailResponseObject[["pmid"]] <-
          self$`pmid`
      }
      if (!is.null(self$`refName`)) {
        ToxcastErPathwayModelDetailResponseObject[["refName"]] <-
          self$`refName`
      }
      if (!is.null(self$`exportDate`)) {
        ToxcastErPathwayModelDetailResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        ToxcastErPathwayModelDetailResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      if (!is.null(self$`projection`)) {
        ToxcastErPathwayModelDetailResponseObject[["projection"]] <-
          self$`projection`
      }
      return(ToxcastErPathwayModelDetailResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of ToxcastErPathwayModelDetailResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ToxcastErPathwayModelDetailResponse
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
      if (!is.null(this_object$`aucAgonist`)) {
        self$`aucAgonist` <- this_object$`aucAgonist`
      }
      if (!is.null(this_object$`minbar`)) {
        self$`minbar` <- this_object$`minbar`
      }
      if (!is.null(this_object$`maxbar`)) {
        self$`maxbar` <- this_object$`maxbar`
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
    #' @return ToxcastErPathwayModelDetailResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of ToxcastErPathwayModelDetailResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ToxcastErPathwayModelDetailResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`cichemId` <- this_object$`cichemId`
      self$`modelType` <- this_object$`modelType`
      self$`model` <- this_object$`model`
      self$`endpoint` <- this_object$`endpoint`
      self$`mode` <- this_object$`mode`
      self$`aucAgonist` <- this_object$`aucAgonist`
      self$`minbar` <- this_object$`minbar`
      self$`maxbar` <- this_object$`maxbar`
      self$`doi` <- this_object$`doi`
      self$`pmid` <- this_object$`pmid`
      self$`refName` <- this_object$`refName`
      self$`exportDate` <- this_object$`exportDate`
      self$`dataVersion` <- this_object$`dataVersion`
      if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("detail"))) {
        stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"detail\".", sep = ""))
      }
      self$`projection` <- this_object$`projection`
      self
    },

    #' @description
    #' Validate JSON input with respect to ToxcastErPathwayModelDetailResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for ToxcastErPathwayModelDetailResponse: the required field `id` is missing."))
      }
      # check the required field `cichemId`
      if (!is.null(input_json$`cichemId`)) {
        if (!(is.character(input_json$`cichemId`) && length(input_json$`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", input_json$`cichemId`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ToxcastErPathwayModelDetailResponse: the required field `cichemId` is missing."))
      }
      # check the required field `exportDate`
      if (!is.null(input_json$`exportDate`)) {
        if (!(is.character(input_json$`exportDate`) && length(input_json$`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", input_json$`exportDate`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ToxcastErPathwayModelDetailResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ToxcastErPathwayModelDetailResponse: the required field `dataVersion` is missing."))
      }
      # check the required field `projection`
      if (!is.null(input_json$`projection`)) {
        if (!(is.character(input_json$`projection`) && length(input_json$`projection`) == 1)) {
          stop(paste("Error! Invalid data for `projection`. Must be a string:", input_json$`projection`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ToxcastErPathwayModelDetailResponse: the required field `projection` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of ToxcastErPathwayModelDetailResponse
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
# ToxcastErPathwayModelDetailResponse$unlock()
#
## Below is an example to define the print function
# ToxcastErPathwayModelDetailResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# ToxcastErPathwayModelDetailResponse$lock()

