#' Create a new ToxcastErPathwayModelNavigatorResponse
#'
#' @description
#' Cipher projection of ToxCast ER pathway model, flattened for UI presentation
#'
#' @docType class
#' @title ToxcastErPathwayModelNavigatorResponse
#' @description ToxcastErPathwayModelNavigatorResponse Class
#' @format An \code{R6Class} generator object
#' @field modelType Type of model used character [optional]
#' @field model Model name or identifier character [optional]
#' @field endpoint Biological endpoint measured character [optional]
#' @field mode Mode of action character [optional]
#' @field auc Area under the curve for agonist activity numeric [optional]
#' @field aucMin95ci Minimum bound of the 95\% confidence interval for AUC numeric [optional]
#' @field aucMax95ci Maximum bound of the 95\% confidence interval for AUC numeric [optional]
#' @field doi Digital Object Identifier for reference character [optional]
#' @field pmid PubMed ID for reference integer [optional]
#' @field refName Reference name or citation character [optional]
#' @field exportDate Date when data was exported character
#' @field dataVersion Version of the data character
#' @field projection  character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
ToxcastErPathwayModelNavigatorResponse <- R6::R6Class(
  "ToxcastErPathwayModelNavigatorResponse",
  public = list(
    `modelType` = NULL,
    `model` = NULL,
    `endpoint` = NULL,
    `mode` = NULL,
    `auc` = NULL,
    `aucMin95ci` = NULL,
    `aucMax95ci` = NULL,
    `doi` = NULL,
    `pmid` = NULL,
    `refName` = NULL,
    `exportDate` = NULL,
    `dataVersion` = NULL,
    `projection` = NULL,

    #' @description
    #' Initialize a new ToxcastErPathwayModelNavigatorResponse class.
    #'
    #' @param exportDate Date when data was exported
    #' @param dataVersion Version of the data
    #' @param projection projection
    #' @param modelType Type of model used
    #' @param model Model name or identifier
    #' @param endpoint Biological endpoint measured
    #' @param mode Mode of action
    #' @param auc Area under the curve for agonist activity
    #' @param aucMin95ci Minimum bound of the 95\% confidence interval for AUC
    #' @param aucMax95ci Maximum bound of the 95\% confidence interval for AUC
    #' @param doi Digital Object Identifier for reference
    #' @param pmid PubMed ID for reference
    #' @param refName Reference name or citation
    #' @param ... Other optional arguments.
    initialize = function(`exportDate`, `dataVersion`, `projection`, `modelType` = NULL, `model` = NULL, `endpoint` = NULL, `mode` = NULL, `auc` = NULL, `aucMin95ci` = NULL, `aucMax95ci` = NULL, `doi` = NULL, `pmid` = NULL, `refName` = NULL, ...) {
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
        if (!(`projection` %in% c("cipher-toxcast-er"))) {
          stop(paste("Error! \"", `projection`, "\" cannot be assigned to `projection`. Must be \"cipher-toxcast-er\".", sep = ""))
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
    #' @return ToxcastErPathwayModelNavigatorResponse as a base R list.
    #' @examples
    #' # convert array of ToxcastErPathwayModelNavigatorResponse (x) to a data frame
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
    #' Convert ToxcastErPathwayModelNavigatorResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      ToxcastErPathwayModelNavigatorResponseObject <- list()
      if (!is.null(self$`modelType`)) {
        ToxcastErPathwayModelNavigatorResponseObject[["modelType"]] <-
          self$`modelType`
      }
      if (!is.null(self$`model`)) {
        ToxcastErPathwayModelNavigatorResponseObject[["model"]] <-
          self$`model`
      }
      if (!is.null(self$`endpoint`)) {
        ToxcastErPathwayModelNavigatorResponseObject[["endpoint"]] <-
          self$`endpoint`
      }
      if (!is.null(self$`mode`)) {
        ToxcastErPathwayModelNavigatorResponseObject[["mode"]] <-
          self$`mode`
      }
      if (!is.null(self$`auc`)) {
        ToxcastErPathwayModelNavigatorResponseObject[["auc"]] <-
          self$`auc`
      }
      if (!is.null(self$`aucMin95ci`)) {
        ToxcastErPathwayModelNavigatorResponseObject[["aucMin95ci"]] <-
          self$`aucMin95ci`
      }
      if (!is.null(self$`aucMax95ci`)) {
        ToxcastErPathwayModelNavigatorResponseObject[["aucMax95ci"]] <-
          self$`aucMax95ci`
      }
      if (!is.null(self$`doi`)) {
        ToxcastErPathwayModelNavigatorResponseObject[["doi"]] <-
          self$`doi`
      }
      if (!is.null(self$`pmid`)) {
        ToxcastErPathwayModelNavigatorResponseObject[["pmid"]] <-
          self$`pmid`
      }
      if (!is.null(self$`refName`)) {
        ToxcastErPathwayModelNavigatorResponseObject[["refName"]] <-
          self$`refName`
      }
      if (!is.null(self$`exportDate`)) {
        ToxcastErPathwayModelNavigatorResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        ToxcastErPathwayModelNavigatorResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      if (!is.null(self$`projection`)) {
        ToxcastErPathwayModelNavigatorResponseObject[["projection"]] <-
          self$`projection`
      }
      return(ToxcastErPathwayModelNavigatorResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of ToxcastErPathwayModelNavigatorResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ToxcastErPathwayModelNavigatorResponse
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
        if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("cipher-toxcast-er"))) {
          stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"cipher-toxcast-er\".", sep = ""))
        }
        self$`projection` <- this_object$`projection`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return ToxcastErPathwayModelNavigatorResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of ToxcastErPathwayModelNavigatorResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ToxcastErPathwayModelNavigatorResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`modelType` <- this_object$`modelType`
      self$`model` <- this_object$`model`
      self$`endpoint` <- this_object$`endpoint`
      self$`mode` <- this_object$`mode`
      self$`auc` <- this_object$`auc`
      self$`aucMin95ci` <- this_object$`aucMin95ci`
      self$`aucMax95ci` <- this_object$`aucMax95ci`
      self$`doi` <- this_object$`doi`
      self$`pmid` <- this_object$`pmid`
      self$`refName` <- this_object$`refName`
      self$`exportDate` <- this_object$`exportDate`
      self$`dataVersion` <- this_object$`dataVersion`
      if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("cipher-toxcast-er"))) {
        stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"cipher-toxcast-er\".", sep = ""))
      }
      self$`projection` <- this_object$`projection`
      self
    },

    #' @description
    #' Validate JSON input with respect to ToxcastErPathwayModelNavigatorResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for ToxcastErPathwayModelNavigatorResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ToxcastErPathwayModelNavigatorResponse: the required field `dataVersion` is missing."))
      }
      # check the required field `projection`
      if (!is.null(input_json$`projection`)) {
        if (!(is.character(input_json$`projection`) && length(input_json$`projection`) == 1)) {
          stop(paste("Error! Invalid data for `projection`. Must be a string:", input_json$`projection`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ToxcastErPathwayModelNavigatorResponse: the required field `projection` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of ToxcastErPathwayModelNavigatorResponse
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
# ToxcastErPathwayModelNavigatorResponse$unlock()
#
## Below is an example to define the print function
# ToxcastErPathwayModelNavigatorResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# ToxcastErPathwayModelNavigatorResponse$lock()

