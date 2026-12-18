#' Create a new OperaCerappComparaEndpointNavigatorResponse
#'
#' @description
#' Cipher projection of OPERA CERAPP/CoMPARA endpoint predictions (optimized for Navigator UI)
#'
#' @docType class
#' @title OperaCerappComparaEndpointNavigatorResponse
#' @description OperaCerappComparaEndpointNavigatorResponse Class
#' @format An \code{R6Class} generator object
#' @field modelType Model type character [optional]
#' @field model Model name character [optional]
#' @field endpoint Endpoint name character [optional]
#' @field mode Mode character [optional]
#' @field prediction Prediction value integer [optional]
#' @field predictionType Prediction type character [optional]
#' @field adReliability Applicability domain reliability character [optional]
#' @field adFlag Applicability domain flag character [optional]
#' @field adIndex Applicability domain index numeric [optional]
#' @field confIndex Confidence index numeric [optional]
#' @field operaVersion OPERA version character [optional]
#' @field casNeighbors Array of CAS neighbor identifiers list(character) [optional]
#' @field inchiKeyNeighbors Array of InChI key neighbor identifiers list(character) [optional]
#' @field dtxsidNeighbors Array of DTXSID neighbor identifiers list(character) [optional]
#' @field expNeighbors Array of experimental neighbor values list(character) [optional]
#' @field predNeighbors Array of prediction neighbor values list(character) [optional]
#' @field exportDate Data export date (ISO-8601 timestamp) character
#' @field dataVersion Data version character
#' @field projection  character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
OperaCerappComparaEndpointNavigatorResponse <- R6::R6Class(
  "OperaCerappComparaEndpointNavigatorResponse",
  public = list(
    `modelType` = NULL,
    `model` = NULL,
    `endpoint` = NULL,
    `mode` = NULL,
    `prediction` = NULL,
    `predictionType` = NULL,
    `adReliability` = NULL,
    `adFlag` = NULL,
    `adIndex` = NULL,
    `confIndex` = NULL,
    `operaVersion` = NULL,
    `casNeighbors` = NULL,
    `inchiKeyNeighbors` = NULL,
    `dtxsidNeighbors` = NULL,
    `expNeighbors` = NULL,
    `predNeighbors` = NULL,
    `exportDate` = NULL,
    `dataVersion` = NULL,
    `projection` = NULL,

    #' @description
    #' Initialize a new OperaCerappComparaEndpointNavigatorResponse class.
    #'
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
    #' @param adFlag Applicability domain flag
    #' @param adIndex Applicability domain index
    #' @param confIndex Confidence index
    #' @param operaVersion OPERA version
    #' @param casNeighbors Array of CAS neighbor identifiers
    #' @param inchiKeyNeighbors Array of InChI key neighbor identifiers
    #' @param dtxsidNeighbors Array of DTXSID neighbor identifiers
    #' @param expNeighbors Array of experimental neighbor values
    #' @param predNeighbors Array of prediction neighbor values
    #' @param ... Other optional arguments.
    initialize = function(`exportDate`, `dataVersion`, `projection`, `modelType` = NULL, `model` = NULL, `endpoint` = NULL, `mode` = NULL, `prediction` = NULL, `predictionType` = NULL, `adReliability` = NULL, `adFlag` = NULL, `adIndex` = NULL, `confIndex` = NULL, `operaVersion` = NULL, `casNeighbors` = NULL, `inchiKeyNeighbors` = NULL, `dtxsidNeighbors` = NULL, `expNeighbors` = NULL, `predNeighbors` = NULL, ...) {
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
        if (!(`projection` %in% c("cipher-compara"))) {
          stop(paste("Error! \"", `projection`, "\" cannot be assigned to `projection`. Must be \"cipher-compara\".", sep = ""))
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
          stop(paste("Error! Invalid data for `prediction`. Must be an integer:", `prediction`))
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
    #' @return OperaCerappComparaEndpointNavigatorResponse as a base R list.
    #' @examples
    #' # convert array of OperaCerappComparaEndpointNavigatorResponse (x) to a data frame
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
    #' Convert OperaCerappComparaEndpointNavigatorResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      OperaCerappComparaEndpointNavigatorResponseObject <- list()
      if (!is.null(self$`modelType`)) {
        OperaCerappComparaEndpointNavigatorResponseObject[["modelType"]] <-
          self$`modelType`
      }
      if (!is.null(self$`model`)) {
        OperaCerappComparaEndpointNavigatorResponseObject[["model"]] <-
          self$`model`
      }
      if (!is.null(self$`endpoint`)) {
        OperaCerappComparaEndpointNavigatorResponseObject[["endpoint"]] <-
          self$`endpoint`
      }
      if (!is.null(self$`mode`)) {
        OperaCerappComparaEndpointNavigatorResponseObject[["mode"]] <-
          self$`mode`
      }
      if (!is.null(self$`prediction`)) {
        OperaCerappComparaEndpointNavigatorResponseObject[["prediction"]] <-
          self$`prediction`
      }
      if (!is.null(self$`predictionType`)) {
        OperaCerappComparaEndpointNavigatorResponseObject[["predictionType"]] <-
          self$`predictionType`
      }
      if (!is.null(self$`adReliability`)) {
        OperaCerappComparaEndpointNavigatorResponseObject[["adReliability"]] <-
          self$`adReliability`
      }
      if (!is.null(self$`adFlag`)) {
        OperaCerappComparaEndpointNavigatorResponseObject[["adFlag"]] <-
          self$`adFlag`
      }
      if (!is.null(self$`adIndex`)) {
        OperaCerappComparaEndpointNavigatorResponseObject[["adIndex"]] <-
          self$`adIndex`
      }
      if (!is.null(self$`confIndex`)) {
        OperaCerappComparaEndpointNavigatorResponseObject[["confIndex"]] <-
          self$`confIndex`
      }
      if (!is.null(self$`operaVersion`)) {
        OperaCerappComparaEndpointNavigatorResponseObject[["operaVersion"]] <-
          self$`operaVersion`
      }
      if (!is.null(self$`casNeighbors`)) {
        OperaCerappComparaEndpointNavigatorResponseObject[["casNeighbors"]] <-
          as.list(self$`casNeighbors`) # patched: an array even when it holds one value
      }
      if (!is.null(self$`inchiKeyNeighbors`)) {
        OperaCerappComparaEndpointNavigatorResponseObject[["inchiKeyNeighbors"]] <-
          as.list(self$`inchiKeyNeighbors`) # patched: an array even when it holds one value
      }
      if (!is.null(self$`dtxsidNeighbors`)) {
        OperaCerappComparaEndpointNavigatorResponseObject[["dtxsidNeighbors"]] <-
          as.list(self$`dtxsidNeighbors`) # patched: an array even when it holds one value
      }
      if (!is.null(self$`expNeighbors`)) {
        OperaCerappComparaEndpointNavigatorResponseObject[["expNeighbors"]] <-
          as.list(self$`expNeighbors`) # patched: an array even when it holds one value
      }
      if (!is.null(self$`predNeighbors`)) {
        OperaCerappComparaEndpointNavigatorResponseObject[["predNeighbors"]] <-
          as.list(self$`predNeighbors`) # patched: an array even when it holds one value
      }
      if (!is.null(self$`exportDate`)) {
        OperaCerappComparaEndpointNavigatorResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        OperaCerappComparaEndpointNavigatorResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      if (!is.null(self$`projection`)) {
        OperaCerappComparaEndpointNavigatorResponseObject[["projection"]] <-
          self$`projection`
      }
      return(OperaCerappComparaEndpointNavigatorResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of OperaCerappComparaEndpointNavigatorResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of OperaCerappComparaEndpointNavigatorResponse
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
      if (!is.null(this_object$`prediction`)) {
        self$`prediction` <- this_object$`prediction`
      }
      if (!is.null(this_object$`predictionType`)) {
        self$`predictionType` <- this_object$`predictionType`
      }
      if (!is.null(this_object$`adReliability`)) {
        self$`adReliability` <- this_object$`adReliability`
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
        self$`predNeighbors` <- ApiClient$new()$deserializeObj(this_object$`predNeighbors`, "array[character]", loadNamespace("chemicalinsights"))
      }
      if (!is.null(this_object$`exportDate`)) {
        self$`exportDate` <- this_object$`exportDate`
      }
      if (!is.null(this_object$`dataVersion`)) {
        self$`dataVersion` <- this_object$`dataVersion`
      }
      if (!is.null(this_object$`projection`)) {
        if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("cipher-compara"))) {
          stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"cipher-compara\".", sep = ""))
        }
        self$`projection` <- this_object$`projection`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return OperaCerappComparaEndpointNavigatorResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of OperaCerappComparaEndpointNavigatorResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of OperaCerappComparaEndpointNavigatorResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`modelType` <- this_object$`modelType`
      self$`model` <- this_object$`model`
      self$`endpoint` <- this_object$`endpoint`
      self$`mode` <- this_object$`mode`
      self$`prediction` <- this_object$`prediction`
      self$`predictionType` <- this_object$`predictionType`
      self$`adReliability` <- this_object$`adReliability`
      self$`adFlag` <- this_object$`adFlag`
      self$`adIndex` <- this_object$`adIndex`
      self$`confIndex` <- this_object$`confIndex`
      self$`operaVersion` <- this_object$`operaVersion`
      self$`casNeighbors` <- ApiClient$new()$deserializeObj(this_object$`casNeighbors`, "array[character]", loadNamespace("chemicalinsights"))
      self$`inchiKeyNeighbors` <- ApiClient$new()$deserializeObj(this_object$`inchiKeyNeighbors`, "array[character]", loadNamespace("chemicalinsights"))
      self$`dtxsidNeighbors` <- ApiClient$new()$deserializeObj(this_object$`dtxsidNeighbors`, "array[character]", loadNamespace("chemicalinsights"))
      self$`expNeighbors` <- ApiClient$new()$deserializeObj(this_object$`expNeighbors`, "array[character]", loadNamespace("chemicalinsights"))
      self$`predNeighbors` <- ApiClient$new()$deserializeObj(this_object$`predNeighbors`, "array[character]", loadNamespace("chemicalinsights"))
      self$`exportDate` <- this_object$`exportDate`
      self$`dataVersion` <- this_object$`dataVersion`
      if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("cipher-compara"))) {
        stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"cipher-compara\".", sep = ""))
      }
      self$`projection` <- this_object$`projection`
      self
    },

    #' @description
    #' Validate JSON input with respect to OperaCerappComparaEndpointNavigatorResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for OperaCerappComparaEndpointNavigatorResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for OperaCerappComparaEndpointNavigatorResponse: the required field `dataVersion` is missing."))
      }
      # check the required field `projection`
      if (!is.null(input_json$`projection`)) {
        if (!(is.character(input_json$`projection`) && length(input_json$`projection`) == 1)) {
          stop(paste("Error! Invalid data for `projection`. Must be a string:", input_json$`projection`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for OperaCerappComparaEndpointNavigatorResponse: the required field `projection` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of OperaCerappComparaEndpointNavigatorResponse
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
# OperaCerappComparaEndpointNavigatorResponse$unlock()
#
## Below is an example to define the print function
# OperaCerappComparaEndpointNavigatorResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# OperaCerappComparaEndpointNavigatorResponse$lock()

