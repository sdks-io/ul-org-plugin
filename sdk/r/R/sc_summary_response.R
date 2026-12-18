#' Create a new ScSummaryResponse
#'
#' @description
#' Per-substance sc summary: tested/active endpoint counts and % active.
#'
#' @docType class
#' @title ScSummaryResponse
#' @description ScSummaryResponse Class
#' @format An \code{R6Class} generator object
#' @field id  integer
#' @field cichemId  character
#' @field dsstoxSubstanceId  character [optional]
#' @field nAssayEndpointsActiveSc  integer [optional]
#' @field nAssayEndpointsTestedSc  integer [optional]
#' @field pctAssayEndpointsActiveSc  numeric [optional]
#' @field exportDate  character
#' @field dataVersion  character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
ScSummaryResponse <- R6::R6Class(
  "ScSummaryResponse",
  public = list(
    `id` = NULL,
    `cichemId` = NULL,
    `dsstoxSubstanceId` = NULL,
    `nAssayEndpointsActiveSc` = NULL,
    `nAssayEndpointsTestedSc` = NULL,
    `pctAssayEndpointsActiveSc` = NULL,
    `exportDate` = NULL,
    `dataVersion` = NULL,

    #' @description
    #' Initialize a new ScSummaryResponse class.
    #'
    #' @param id id
    #' @param cichemId cichemId
    #' @param exportDate exportDate
    #' @param dataVersion dataVersion
    #' @param dsstoxSubstanceId dsstoxSubstanceId
    #' @param nAssayEndpointsActiveSc nAssayEndpointsActiveSc
    #' @param nAssayEndpointsTestedSc nAssayEndpointsTestedSc
    #' @param pctAssayEndpointsActiveSc pctAssayEndpointsActiveSc
    #' @param ... Other optional arguments.
    initialize = function(`id`, `cichemId`, `exportDate`, `dataVersion`, `dsstoxSubstanceId` = NULL, `nAssayEndpointsActiveSc` = NULL, `nAssayEndpointsTestedSc` = NULL, `pctAssayEndpointsActiveSc` = NULL, ...) {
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
      if (!is.null(`nAssayEndpointsActiveSc`)) {
        if (!(is.numeric(`nAssayEndpointsActiveSc`) && length(`nAssayEndpointsActiveSc`) == 1)) {
          stop(paste("Error! Invalid data for `nAssayEndpointsActiveSc`. Must be an integer:", `nAssayEndpointsActiveSc`))
        }
        self$`nAssayEndpointsActiveSc` <- `nAssayEndpointsActiveSc`
      }
      if (!is.null(`nAssayEndpointsTestedSc`)) {
        if (!(is.numeric(`nAssayEndpointsTestedSc`) && length(`nAssayEndpointsTestedSc`) == 1)) {
          stop(paste("Error! Invalid data for `nAssayEndpointsTestedSc`. Must be an integer:", `nAssayEndpointsTestedSc`))
        }
        self$`nAssayEndpointsTestedSc` <- `nAssayEndpointsTestedSc`
      }
      if (!is.null(`pctAssayEndpointsActiveSc`)) {
        self$`pctAssayEndpointsActiveSc` <- `pctAssayEndpointsActiveSc`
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
    #' @return ScSummaryResponse as a base R list.
    #' @examples
    #' # convert array of ScSummaryResponse (x) to a data frame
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
    #' Convert ScSummaryResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      ScSummaryResponseObject <- list()
      if (!is.null(self$`id`)) {
        ScSummaryResponseObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`cichemId`)) {
        ScSummaryResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`dsstoxSubstanceId`)) {
        ScSummaryResponseObject[["dsstoxSubstanceId"]] <-
          self$`dsstoxSubstanceId`
      }
      if (!is.null(self$`nAssayEndpointsActiveSc`)) {
        ScSummaryResponseObject[["nAssayEndpointsActiveSc"]] <-
          self$`nAssayEndpointsActiveSc`
      }
      if (!is.null(self$`nAssayEndpointsTestedSc`)) {
        ScSummaryResponseObject[["nAssayEndpointsTestedSc"]] <-
          self$`nAssayEndpointsTestedSc`
      }
      if (!is.null(self$`pctAssayEndpointsActiveSc`)) {
        ScSummaryResponseObject[["pctAssayEndpointsActiveSc"]] <-
          self$`pctAssayEndpointsActiveSc`
      }
      if (!is.null(self$`exportDate`)) {
        ScSummaryResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        ScSummaryResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      return(ScSummaryResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of ScSummaryResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ScSummaryResponse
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
      if (!is.null(this_object$`nAssayEndpointsActiveSc`)) {
        self$`nAssayEndpointsActiveSc` <- this_object$`nAssayEndpointsActiveSc`
      }
      if (!is.null(this_object$`nAssayEndpointsTestedSc`)) {
        self$`nAssayEndpointsTestedSc` <- this_object$`nAssayEndpointsTestedSc`
      }
      if (!is.null(this_object$`pctAssayEndpointsActiveSc`)) {
        self$`pctAssayEndpointsActiveSc` <- this_object$`pctAssayEndpointsActiveSc`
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
    #' @return ScSummaryResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of ScSummaryResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ScSummaryResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`cichemId` <- this_object$`cichemId`
      self$`dsstoxSubstanceId` <- this_object$`dsstoxSubstanceId`
      self$`nAssayEndpointsActiveSc` <- this_object$`nAssayEndpointsActiveSc`
      self$`nAssayEndpointsTestedSc` <- this_object$`nAssayEndpointsTestedSc`
      self$`pctAssayEndpointsActiveSc` <- this_object$`pctAssayEndpointsActiveSc`
      self$`exportDate` <- this_object$`exportDate`
      self$`dataVersion` <- this_object$`dataVersion`
      self
    },

    #' @description
    #' Validate JSON input with respect to ScSummaryResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for ScSummaryResponse: the required field `id` is missing."))
      }
      # check the required field `cichemId`
      if (!is.null(input_json$`cichemId`)) {
        if (!(is.character(input_json$`cichemId`) && length(input_json$`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", input_json$`cichemId`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ScSummaryResponse: the required field `cichemId` is missing."))
      }
      # check the required field `exportDate`
      if (!is.null(input_json$`exportDate`)) {
        if (!(is.character(input_json$`exportDate`) && length(input_json$`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", input_json$`exportDate`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ScSummaryResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ScSummaryResponse: the required field `dataVersion` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of ScSummaryResponse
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
# ScSummaryResponse$unlock()
#
## Below is an example to define the print function
# ScSummaryResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# ScSummaryResponse$lock()

