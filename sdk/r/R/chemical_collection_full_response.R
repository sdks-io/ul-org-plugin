#' Create a new ChemicalCollectionFullResponse
#'
#' @description
#' Chemical collections data from CIIW Chemistry (cichem_views.mv_collections)
#'
#' @docType class
#' @title ChemicalCollectionFullResponse
#' @description ChemicalCollectionFullResponse Class
#' @format An \code{R6Class} generator object
#' @field id Database primary key for the collection integer
#' @field name Short name for collection character [optional]
#' @field description Collection description character [optional]
#' @field chemicalCount Number of chemicals in collection integer [optional]
#' @field exportDate Date of export character
#' @field dataVersion Version of the data character
#' @field referenceUrl Collection reference URL character [optional]
#' @field updatedAt Date of last metadata update character [optional]
#' @field createdAt Date of creation character [optional]
#' @field weight Collection display weight (higher weight = higher importance) numeric [optional]
#' @field collectionId Collection identifier stored in the collection_id column integer [optional]
#' @field isGenerated Were chemicals assigned to this collection programmatically? character [optional]
#' @field lastSyncedAt Date of last sync to source (either manual or programmatic) character [optional]
#' @field displayCipherChemistry Display collection in the chemistry module of the CIPHER app character [optional]
#' @field displayCipherExposure Display collection in the exposure module of the CIPHER app character [optional]
#' @field displayCipherHazard Display collection in the hazard module of the CIPHER app character [optional]
#' @field displayCipherTk Display collection in the toxicokinetics module of the CIPHER app character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
ChemicalCollectionFullResponse <- R6::R6Class(
  "ChemicalCollectionFullResponse",
  public = list(
    `id` = NULL,
    `name` = NULL,
    `description` = NULL,
    `chemicalCount` = NULL,
    `exportDate` = NULL,
    `dataVersion` = NULL,
    `referenceUrl` = NULL,
    `updatedAt` = NULL,
    `createdAt` = NULL,
    `weight` = NULL,
    `collectionId` = NULL,
    `isGenerated` = NULL,
    `lastSyncedAt` = NULL,
    `displayCipherChemistry` = NULL,
    `displayCipherExposure` = NULL,
    `displayCipherHazard` = NULL,
    `displayCipherTk` = NULL,

    #' @description
    #' Initialize a new ChemicalCollectionFullResponse class.
    #'
    #' @param id Database primary key for the collection
    #' @param exportDate Date of export
    #' @param dataVersion Version of the data
    #' @param name Short name for collection
    #' @param description Collection description
    #' @param chemicalCount Number of chemicals in collection
    #' @param referenceUrl Collection reference URL
    #' @param updatedAt Date of last metadata update
    #' @param createdAt Date of creation
    #' @param weight Collection display weight (higher weight = higher importance)
    #' @param collectionId Collection identifier stored in the collection_id column
    #' @param isGenerated Were chemicals assigned to this collection programmatically?
    #' @param lastSyncedAt Date of last sync to source (either manual or programmatic)
    #' @param displayCipherChemistry Display collection in the chemistry module of the CIPHER app
    #' @param displayCipherExposure Display collection in the exposure module of the CIPHER app
    #' @param displayCipherHazard Display collection in the hazard module of the CIPHER app
    #' @param displayCipherTk Display collection in the toxicokinetics module of the CIPHER app
    #' @param ... Other optional arguments.
    initialize = function(`id`, `exportDate`, `dataVersion`, `name` = NULL, `description` = NULL, `chemicalCount` = NULL, `referenceUrl` = NULL, `updatedAt` = NULL, `createdAt` = NULL, `weight` = NULL, `collectionId` = NULL, `isGenerated` = NULL, `lastSyncedAt` = NULL, `displayCipherChemistry` = NULL, `displayCipherExposure` = NULL, `displayCipherHazard` = NULL, `displayCipherTk` = NULL, ...) {
      if (!missing(`id`)) {
        if (!(is.numeric(`id`) && length(`id`) == 1)) {
          stop(paste("Error! Invalid data for `id`. Must be an integer:", `id`))
        }
        self$`id` <- `id`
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
      if (!is.null(`name`)) {
        if (!(is.character(`name`) && length(`name`) == 1)) {
          stop(paste("Error! Invalid data for `name`. Must be a string:", `name`))
        }
        self$`name` <- `name`
      }
      if (!is.null(`description`)) {
        if (!(is.character(`description`) && length(`description`) == 1)) {
          stop(paste("Error! Invalid data for `description`. Must be a string:", `description`))
        }
        self$`description` <- `description`
      }
      if (!is.null(`chemicalCount`)) {
        if (!(is.numeric(`chemicalCount`) && length(`chemicalCount`) == 1)) {
          stop(paste("Error! Invalid data for `chemicalCount`. Must be an integer:", `chemicalCount`))
        }
        self$`chemicalCount` <- `chemicalCount`
      }
      if (!is.null(`referenceUrl`)) {
        if (!(is.character(`referenceUrl`) && length(`referenceUrl`) == 1)) {
          stop(paste("Error! Invalid data for `referenceUrl`. Must be a string:", `referenceUrl`))
        }
        self$`referenceUrl` <- `referenceUrl`
      }
      if (!is.null(`updatedAt`)) {
        if (!is.character(`updatedAt`)) {
          stop(paste("Error! Invalid data for `updatedAt`. Must be a string:", `updatedAt`))
        }
        self$`updatedAt` <- `updatedAt`
      }
      if (!is.null(`createdAt`)) {
        if (!is.character(`createdAt`)) {
          stop(paste("Error! Invalid data for `createdAt`. Must be a string:", `createdAt`))
        }
        self$`createdAt` <- `createdAt`
      }
      if (!is.null(`weight`)) {
        if (!(is.numeric(`weight`) && length(`weight`) == 1)) {
          stop(paste("Error! Invalid data for `weight`. Must be a number:", `weight`))
        }
        self$`weight` <- `weight`
      }
      if (!is.null(`collectionId`)) {
        if (!(is.numeric(`collectionId`) && length(`collectionId`) == 1)) {
          stop(paste("Error! Invalid data for `collectionId`. Must be an integer:", `collectionId`))
        }
        self$`collectionId` <- `collectionId`
      }
      if (!is.null(`isGenerated`)) {
        if (!(is.logical(`isGenerated`) && length(`isGenerated`) == 1)) {
          stop(paste("Error! Invalid data for `isGenerated`. Must be a boolean:", `isGenerated`))
        }
        self$`isGenerated` <- `isGenerated`
      }
      if (!is.null(`lastSyncedAt`)) {
        if (!is.character(`lastSyncedAt`)) {
          stop(paste("Error! Invalid data for `lastSyncedAt`. Must be a string:", `lastSyncedAt`))
        }
        self$`lastSyncedAt` <- `lastSyncedAt`
      }
      if (!is.null(`displayCipherChemistry`)) {
        if (!(is.logical(`displayCipherChemistry`) && length(`displayCipherChemistry`) == 1)) {
          stop(paste("Error! Invalid data for `displayCipherChemistry`. Must be a boolean:", `displayCipherChemistry`))
        }
        self$`displayCipherChemistry` <- `displayCipherChemistry`
      }
      if (!is.null(`displayCipherExposure`)) {
        if (!(is.logical(`displayCipherExposure`) && length(`displayCipherExposure`) == 1)) {
          stop(paste("Error! Invalid data for `displayCipherExposure`. Must be a boolean:", `displayCipherExposure`))
        }
        self$`displayCipherExposure` <- `displayCipherExposure`
      }
      if (!is.null(`displayCipherHazard`)) {
        if (!(is.logical(`displayCipherHazard`) && length(`displayCipherHazard`) == 1)) {
          stop(paste("Error! Invalid data for `displayCipherHazard`. Must be a boolean:", `displayCipherHazard`))
        }
        self$`displayCipherHazard` <- `displayCipherHazard`
      }
      if (!is.null(`displayCipherTk`)) {
        if (!(is.logical(`displayCipherTk`) && length(`displayCipherTk`) == 1)) {
          stop(paste("Error! Invalid data for `displayCipherTk`. Must be a boolean:", `displayCipherTk`))
        }
        self$`displayCipherTk` <- `displayCipherTk`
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
    #' @return ChemicalCollectionFullResponse as a base R list.
    #' @examples
    #' # convert array of ChemicalCollectionFullResponse (x) to a data frame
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
    #' Convert ChemicalCollectionFullResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      ChemicalCollectionFullResponseObject <- list()
      if (!is.null(self$`id`)) {
        ChemicalCollectionFullResponseObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`name`)) {
        ChemicalCollectionFullResponseObject[["name"]] <-
          self$`name`
      }
      if (!is.null(self$`description`)) {
        ChemicalCollectionFullResponseObject[["description"]] <-
          self$`description`
      }
      if (!is.null(self$`chemicalCount`)) {
        ChemicalCollectionFullResponseObject[["chemicalCount"]] <-
          self$`chemicalCount`
      }
      if (!is.null(self$`exportDate`)) {
        ChemicalCollectionFullResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        ChemicalCollectionFullResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      if (!is.null(self$`referenceUrl`)) {
        ChemicalCollectionFullResponseObject[["referenceUrl"]] <-
          self$`referenceUrl`
      }
      if (!is.null(self$`updatedAt`)) {
        ChemicalCollectionFullResponseObject[["updatedAt"]] <-
          self$`updatedAt`
      }
      if (!is.null(self$`createdAt`)) {
        ChemicalCollectionFullResponseObject[["createdAt"]] <-
          self$`createdAt`
      }
      if (!is.null(self$`weight`)) {
        ChemicalCollectionFullResponseObject[["weight"]] <-
          self$`weight`
      }
      if (!is.null(self$`collectionId`)) {
        ChemicalCollectionFullResponseObject[["collectionId"]] <-
          self$`collectionId`
      }
      if (!is.null(self$`isGenerated`)) {
        ChemicalCollectionFullResponseObject[["isGenerated"]] <-
          self$`isGenerated`
      }
      if (!is.null(self$`lastSyncedAt`)) {
        ChemicalCollectionFullResponseObject[["lastSyncedAt"]] <-
          self$`lastSyncedAt`
      }
      if (!is.null(self$`displayCipherChemistry`)) {
        ChemicalCollectionFullResponseObject[["displayCipherChemistry"]] <-
          self$`displayCipherChemistry`
      }
      if (!is.null(self$`displayCipherExposure`)) {
        ChemicalCollectionFullResponseObject[["displayCipherExposure"]] <-
          self$`displayCipherExposure`
      }
      if (!is.null(self$`displayCipherHazard`)) {
        ChemicalCollectionFullResponseObject[["displayCipherHazard"]] <-
          self$`displayCipherHazard`
      }
      if (!is.null(self$`displayCipherTk`)) {
        ChemicalCollectionFullResponseObject[["displayCipherTk"]] <-
          self$`displayCipherTk`
      }
      return(ChemicalCollectionFullResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of ChemicalCollectionFullResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ChemicalCollectionFullResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`name`)) {
        self$`name` <- this_object$`name`
      }
      if (!is.null(this_object$`description`)) {
        self$`description` <- this_object$`description`
      }
      if (!is.null(this_object$`chemicalCount`)) {
        self$`chemicalCount` <- this_object$`chemicalCount`
      }
      if (!is.null(this_object$`exportDate`)) {
        self$`exportDate` <- this_object$`exportDate`
      }
      if (!is.null(this_object$`dataVersion`)) {
        self$`dataVersion` <- this_object$`dataVersion`
      }
      if (!is.null(this_object$`referenceUrl`)) {
        self$`referenceUrl` <- this_object$`referenceUrl`
      }
      if (!is.null(this_object$`updatedAt`)) {
        self$`updatedAt` <- this_object$`updatedAt`
      }
      if (!is.null(this_object$`createdAt`)) {
        self$`createdAt` <- this_object$`createdAt`
      }
      if (!is.null(this_object$`weight`)) {
        self$`weight` <- this_object$`weight`
      }
      if (!is.null(this_object$`collectionId`)) {
        self$`collectionId` <- this_object$`collectionId`
      }
      if (!is.null(this_object$`isGenerated`)) {
        self$`isGenerated` <- this_object$`isGenerated`
      }
      if (!is.null(this_object$`lastSyncedAt`)) {
        self$`lastSyncedAt` <- this_object$`lastSyncedAt`
      }
      if (!is.null(this_object$`displayCipherChemistry`)) {
        self$`displayCipherChemistry` <- this_object$`displayCipherChemistry`
      }
      if (!is.null(this_object$`displayCipherExposure`)) {
        self$`displayCipherExposure` <- this_object$`displayCipherExposure`
      }
      if (!is.null(this_object$`displayCipherHazard`)) {
        self$`displayCipherHazard` <- this_object$`displayCipherHazard`
      }
      if (!is.null(this_object$`displayCipherTk`)) {
        self$`displayCipherTk` <- this_object$`displayCipherTk`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return ChemicalCollectionFullResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of ChemicalCollectionFullResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ChemicalCollectionFullResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`name` <- this_object$`name`
      self$`description` <- this_object$`description`
      self$`chemicalCount` <- this_object$`chemicalCount`
      self$`exportDate` <- this_object$`exportDate`
      self$`dataVersion` <- this_object$`dataVersion`
      self$`referenceUrl` <- this_object$`referenceUrl`
      self$`updatedAt` <- this_object$`updatedAt`
      self$`createdAt` <- this_object$`createdAt`
      self$`weight` <- this_object$`weight`
      self$`collectionId` <- this_object$`collectionId`
      self$`isGenerated` <- this_object$`isGenerated`
      self$`lastSyncedAt` <- this_object$`lastSyncedAt`
      self$`displayCipherChemistry` <- this_object$`displayCipherChemistry`
      self$`displayCipherExposure` <- this_object$`displayCipherExposure`
      self$`displayCipherHazard` <- this_object$`displayCipherHazard`
      self$`displayCipherTk` <- this_object$`displayCipherTk`
      self
    },

    #' @description
    #' Validate JSON input with respect to ChemicalCollectionFullResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for ChemicalCollectionFullResponse: the required field `id` is missing."))
      }
      # check the required field `exportDate`
      if (!is.null(input_json$`exportDate`)) {
        if (!(is.character(input_json$`exportDate`) && length(input_json$`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", input_json$`exportDate`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ChemicalCollectionFullResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ChemicalCollectionFullResponse: the required field `dataVersion` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of ChemicalCollectionFullResponse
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
# ChemicalCollectionFullResponse$unlock()
#
## Below is an example to define the print function
# ChemicalCollectionFullResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# ChemicalCollectionFullResponse$lock()

