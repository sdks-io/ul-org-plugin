#' Create a new ScSummaryAssayListResponse
#'
#' @description
#' Per-substance x assay-list sc summary: tested/active counts, % active, % screened.
#'
#' @docType class
#' @title ScSummaryAssayListResponse
#' @description ScSummaryAssayListResponse Class
#' @format An \code{R6Class} generator object
#' @field id  integer
#' @field cichemId  character
#' @field dsstoxSubstanceId  character [optional]
#' @field assayListId  integer [optional]
#' @field assayListName  character [optional]
#' @field nAssayEndpointsInList  integer [optional]
#' @field nAssayEndpointsActiveSc  integer [optional]
#' @field nAssayEndpointsTestedSc  integer [optional]
#' @field pctAssayEndpointsActiveSc  numeric [optional]
#' @field pctScreenedSc  numeric [optional]
#' @field exportDate  character
#' @field dataVersion  character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
ScSummaryAssayListResponse <- R6::R6Class(
  "ScSummaryAssayListResponse",
  public = list(
    `id` = NULL,
    `cichemId` = NULL,
    `dsstoxSubstanceId` = NULL,
    `assayListId` = NULL,
    `assayListName` = NULL,
    `nAssayEndpointsInList` = NULL,
    `nAssayEndpointsActiveSc` = NULL,
    `nAssayEndpointsTestedSc` = NULL,
    `pctAssayEndpointsActiveSc` = NULL,
    `pctScreenedSc` = NULL,
    `exportDate` = NULL,
    `dataVersion` = NULL,

    #' @description
    #' Initialize a new ScSummaryAssayListResponse class.
    #'
    #' @param id id
    #' @param cichemId cichemId
    #' @param exportDate exportDate
    #' @param dataVersion dataVersion
    #' @param dsstoxSubstanceId dsstoxSubstanceId
    #' @param assayListId assayListId
    #' @param assayListName assayListName
    #' @param nAssayEndpointsInList nAssayEndpointsInList
    #' @param nAssayEndpointsActiveSc nAssayEndpointsActiveSc
    #' @param nAssayEndpointsTestedSc nAssayEndpointsTestedSc
    #' @param pctAssayEndpointsActiveSc pctAssayEndpointsActiveSc
    #' @param pctScreenedSc pctScreenedSc
    #' @param ... Other optional arguments.
    initialize = function(`id`, `cichemId`, `exportDate`, `dataVersion`, `dsstoxSubstanceId` = NULL, `assayListId` = NULL, `assayListName` = NULL, `nAssayEndpointsInList` = NULL, `nAssayEndpointsActiveSc` = NULL, `nAssayEndpointsTestedSc` = NULL, `pctAssayEndpointsActiveSc` = NULL, `pctScreenedSc` = NULL, ...) {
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
      if (!is.null(`assayListId`)) {
        if (!(is.numeric(`assayListId`) && length(`assayListId`) == 1)) {
          stop(paste("Error! Invalid data for `assayListId`. Must be an integer:", `assayListId`))
        }
        self$`assayListId` <- `assayListId`
      }
      if (!is.null(`assayListName`)) {
        if (!(is.character(`assayListName`) && length(`assayListName`) == 1)) {
          stop(paste("Error! Invalid data for `assayListName`. Must be a string:", `assayListName`))
        }
        self$`assayListName` <- `assayListName`
      }
      if (!is.null(`nAssayEndpointsInList`)) {
        if (!(is.numeric(`nAssayEndpointsInList`) && length(`nAssayEndpointsInList`) == 1)) {
          stop(paste("Error! Invalid data for `nAssayEndpointsInList`. Must be an integer:", `nAssayEndpointsInList`))
        }
        self$`nAssayEndpointsInList` <- `nAssayEndpointsInList`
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
      if (!is.null(`pctScreenedSc`)) {
        self$`pctScreenedSc` <- `pctScreenedSc`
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
    #' @return ScSummaryAssayListResponse as a base R list.
    #' @examples
    #' # convert array of ScSummaryAssayListResponse (x) to a data frame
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
    #' Convert ScSummaryAssayListResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      ScSummaryAssayListResponseObject <- list()
      if (!is.null(self$`id`)) {
        ScSummaryAssayListResponseObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`cichemId`)) {
        ScSummaryAssayListResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`dsstoxSubstanceId`)) {
        ScSummaryAssayListResponseObject[["dsstoxSubstanceId"]] <-
          self$`dsstoxSubstanceId`
      }
      if (!is.null(self$`assayListId`)) {
        ScSummaryAssayListResponseObject[["assayListId"]] <-
          self$`assayListId`
      }
      if (!is.null(self$`assayListName`)) {
        ScSummaryAssayListResponseObject[["assayListName"]] <-
          self$`assayListName`
      }
      if (!is.null(self$`nAssayEndpointsInList`)) {
        ScSummaryAssayListResponseObject[["nAssayEndpointsInList"]] <-
          self$`nAssayEndpointsInList`
      }
      if (!is.null(self$`nAssayEndpointsActiveSc`)) {
        ScSummaryAssayListResponseObject[["nAssayEndpointsActiveSc"]] <-
          self$`nAssayEndpointsActiveSc`
      }
      if (!is.null(self$`nAssayEndpointsTestedSc`)) {
        ScSummaryAssayListResponseObject[["nAssayEndpointsTestedSc"]] <-
          self$`nAssayEndpointsTestedSc`
      }
      if (!is.null(self$`pctAssayEndpointsActiveSc`)) {
        ScSummaryAssayListResponseObject[["pctAssayEndpointsActiveSc"]] <-
          self$`pctAssayEndpointsActiveSc`
      }
      if (!is.null(self$`pctScreenedSc`)) {
        ScSummaryAssayListResponseObject[["pctScreenedSc"]] <-
          self$`pctScreenedSc`
      }
      if (!is.null(self$`exportDate`)) {
        ScSummaryAssayListResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        ScSummaryAssayListResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      return(ScSummaryAssayListResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of ScSummaryAssayListResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ScSummaryAssayListResponse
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
      if (!is.null(this_object$`assayListId`)) {
        self$`assayListId` <- this_object$`assayListId`
      }
      if (!is.null(this_object$`assayListName`)) {
        self$`assayListName` <- this_object$`assayListName`
      }
      if (!is.null(this_object$`nAssayEndpointsInList`)) {
        self$`nAssayEndpointsInList` <- this_object$`nAssayEndpointsInList`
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
      if (!is.null(this_object$`pctScreenedSc`)) {
        self$`pctScreenedSc` <- this_object$`pctScreenedSc`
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
    #' @return ScSummaryAssayListResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of ScSummaryAssayListResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ScSummaryAssayListResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`cichemId` <- this_object$`cichemId`
      self$`dsstoxSubstanceId` <- this_object$`dsstoxSubstanceId`
      self$`assayListId` <- this_object$`assayListId`
      self$`assayListName` <- this_object$`assayListName`
      self$`nAssayEndpointsInList` <- this_object$`nAssayEndpointsInList`
      self$`nAssayEndpointsActiveSc` <- this_object$`nAssayEndpointsActiveSc`
      self$`nAssayEndpointsTestedSc` <- this_object$`nAssayEndpointsTestedSc`
      self$`pctAssayEndpointsActiveSc` <- this_object$`pctAssayEndpointsActiveSc`
      self$`pctScreenedSc` <- this_object$`pctScreenedSc`
      self$`exportDate` <- this_object$`exportDate`
      self$`dataVersion` <- this_object$`dataVersion`
      self
    },

    #' @description
    #' Validate JSON input with respect to ScSummaryAssayListResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for ScSummaryAssayListResponse: the required field `id` is missing."))
      }
      # check the required field `cichemId`
      if (!is.null(input_json$`cichemId`)) {
        if (!(is.character(input_json$`cichemId`) && length(input_json$`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", input_json$`cichemId`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ScSummaryAssayListResponse: the required field `cichemId` is missing."))
      }
      # check the required field `exportDate`
      if (!is.null(input_json$`exportDate`)) {
        if (!(is.character(input_json$`exportDate`) && length(input_json$`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", input_json$`exportDate`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ScSummaryAssayListResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ScSummaryAssayListResponse: the required field `dataVersion` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of ScSummaryAssayListResponse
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
# ScSummaryAssayListResponse$unlock()
#
## Below is an example to define the print function
# ScSummaryAssayListResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# ScSummaryAssayListResponse$lock()

