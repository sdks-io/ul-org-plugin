#' Create a new ChemicalCollectionNavigatorChmColsResponse
#'
#' @description
#' Chemistry navigator collection (cipher-chm-cols projection) from cichem_views.mv_collections with its collection tags
#'
#' @docType class
#' @title ChemicalCollectionNavigatorChmColsResponse
#' @description ChemicalCollectionNavigatorChmColsResponse Class
#' @format An \code{R6Class} generator object
#' @field id Database primary key for the collection integer
#' @field collectionId Collection identifier stored in the collection_id column integer [optional]
#' @field name Short name for collection character [optional]
#' @field description Collection description character [optional]
#' @field chemicalCount Number of chemicals in collection integer [optional]
#' @field collectionTypes Semicolon-separated names of the collection's domain tags (types), ordered by tag weight descending then name; null if the collection has none character [optional]
#' @field updatedAt Date of last metadata update character [optional]
#' @field weight Collection display weight (higher weight = higher importance) numeric [optional]
#' @field lastSyncedAt Date of last sync to source (either manual or programmatic) character [optional]
#' @field referenceUrl Collection reference URL character [optional]
#' @field exportDate Date of export character
#' @field dataVersion Version of the data character
#' @field projection Projection discriminator identifying this response variant character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
ChemicalCollectionNavigatorChmColsResponse <- R6::R6Class(
  "ChemicalCollectionNavigatorChmColsResponse",
  public = list(
    `id` = NULL,
    `collectionId` = NULL,
    `name` = NULL,
    `description` = NULL,
    `chemicalCount` = NULL,
    `collectionTypes` = NULL,
    `updatedAt` = NULL,
    `weight` = NULL,
    `lastSyncedAt` = NULL,
    `referenceUrl` = NULL,
    `exportDate` = NULL,
    `dataVersion` = NULL,
    `projection` = NULL,

    #' @description
    #' Initialize a new ChemicalCollectionNavigatorChmColsResponse class.
    #'
    #' @param id Database primary key for the collection
    #' @param exportDate Date of export
    #' @param dataVersion Version of the data
    #' @param projection Projection discriminator identifying this response variant
    #' @param collectionId Collection identifier stored in the collection_id column
    #' @param name Short name for collection
    #' @param description Collection description
    #' @param chemicalCount Number of chemicals in collection
    #' @param collectionTypes Semicolon-separated names of the collection's domain tags (types), ordered by tag weight descending then name; null if the collection has none
    #' @param updatedAt Date of last metadata update
    #' @param weight Collection display weight (higher weight = higher importance)
    #' @param lastSyncedAt Date of last sync to source (either manual or programmatic)
    #' @param referenceUrl Collection reference URL
    #' @param ... Other optional arguments.
    initialize = function(`id`, `exportDate`, `dataVersion`, `projection`, `collectionId` = NULL, `name` = NULL, `description` = NULL, `chemicalCount` = NULL, `collectionTypes` = NULL, `updatedAt` = NULL, `weight` = NULL, `lastSyncedAt` = NULL, `referenceUrl` = NULL, ...) {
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
      if (!missing(`projection`)) {
        if (!(`projection` %in% c("cipher-chm-cols"))) {
          stop(paste("Error! \"", `projection`, "\" cannot be assigned to `projection`. Must be \"cipher-chm-cols\".", sep = ""))
        }
        if (!(is.character(`projection`) && length(`projection`) == 1)) {
          stop(paste("Error! Invalid data for `projection`. Must be a string:", `projection`))
        }
        self$`projection` <- `projection`
      }
      if (!is.null(`collectionId`)) {
        if (!(is.numeric(`collectionId`) && length(`collectionId`) == 1)) {
          stop(paste("Error! Invalid data for `collectionId`. Must be an integer:", `collectionId`))
        }
        self$`collectionId` <- `collectionId`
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
      if (!is.null(`collectionTypes`)) {
        if (!(is.character(`collectionTypes`) && length(`collectionTypes`) == 1)) {
          stop(paste("Error! Invalid data for `collectionTypes`. Must be a string:", `collectionTypes`))
        }
        self$`collectionTypes` <- `collectionTypes`
      }
      if (!is.null(`updatedAt`)) {
        if (!is.character(`updatedAt`)) {
          stop(paste("Error! Invalid data for `updatedAt`. Must be a string:", `updatedAt`))
        }
        self$`updatedAt` <- `updatedAt`
      }
      if (!is.null(`weight`)) {
        if (!(is.numeric(`weight`) && length(`weight`) == 1)) {
          stop(paste("Error! Invalid data for `weight`. Must be a number:", `weight`))
        }
        self$`weight` <- `weight`
      }
      if (!is.null(`lastSyncedAt`)) {
        if (!is.character(`lastSyncedAt`)) {
          stop(paste("Error! Invalid data for `lastSyncedAt`. Must be a string:", `lastSyncedAt`))
        }
        self$`lastSyncedAt` <- `lastSyncedAt`
      }
      if (!is.null(`referenceUrl`)) {
        if (!(is.character(`referenceUrl`) && length(`referenceUrl`) == 1)) {
          stop(paste("Error! Invalid data for `referenceUrl`. Must be a string:", `referenceUrl`))
        }
        self$`referenceUrl` <- `referenceUrl`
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
    #' @return ChemicalCollectionNavigatorChmColsResponse as a base R list.
    #' @examples
    #' # convert array of ChemicalCollectionNavigatorChmColsResponse (x) to a data frame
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
    #' Convert ChemicalCollectionNavigatorChmColsResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      ChemicalCollectionNavigatorChmColsResponseObject <- list()
      if (!is.null(self$`id`)) {
        ChemicalCollectionNavigatorChmColsResponseObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`collectionId`)) {
        ChemicalCollectionNavigatorChmColsResponseObject[["collectionId"]] <-
          self$`collectionId`
      }
      if (!is.null(self$`name`)) {
        ChemicalCollectionNavigatorChmColsResponseObject[["name"]] <-
          self$`name`
      }
      if (!is.null(self$`description`)) {
        ChemicalCollectionNavigatorChmColsResponseObject[["description"]] <-
          self$`description`
      }
      if (!is.null(self$`chemicalCount`)) {
        ChemicalCollectionNavigatorChmColsResponseObject[["chemicalCount"]] <-
          self$`chemicalCount`
      }
      if (!is.null(self$`collectionTypes`)) {
        ChemicalCollectionNavigatorChmColsResponseObject[["collectionTypes"]] <-
          self$`collectionTypes`
      }
      if (!is.null(self$`updatedAt`)) {
        ChemicalCollectionNavigatorChmColsResponseObject[["updatedAt"]] <-
          self$`updatedAt`
      }
      if (!is.null(self$`weight`)) {
        ChemicalCollectionNavigatorChmColsResponseObject[["weight"]] <-
          self$`weight`
      }
      if (!is.null(self$`lastSyncedAt`)) {
        ChemicalCollectionNavigatorChmColsResponseObject[["lastSyncedAt"]] <-
          self$`lastSyncedAt`
      }
      if (!is.null(self$`referenceUrl`)) {
        ChemicalCollectionNavigatorChmColsResponseObject[["referenceUrl"]] <-
          self$`referenceUrl`
      }
      if (!is.null(self$`exportDate`)) {
        ChemicalCollectionNavigatorChmColsResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        ChemicalCollectionNavigatorChmColsResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      if (!is.null(self$`projection`)) {
        ChemicalCollectionNavigatorChmColsResponseObject[["projection"]] <-
          self$`projection`
      }
      return(ChemicalCollectionNavigatorChmColsResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of ChemicalCollectionNavigatorChmColsResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ChemicalCollectionNavigatorChmColsResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`collectionId`)) {
        self$`collectionId` <- this_object$`collectionId`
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
      if (!is.null(this_object$`collectionTypes`)) {
        self$`collectionTypes` <- this_object$`collectionTypes`
      }
      if (!is.null(this_object$`updatedAt`)) {
        self$`updatedAt` <- this_object$`updatedAt`
      }
      if (!is.null(this_object$`weight`)) {
        self$`weight` <- this_object$`weight`
      }
      if (!is.null(this_object$`lastSyncedAt`)) {
        self$`lastSyncedAt` <- this_object$`lastSyncedAt`
      }
      if (!is.null(this_object$`referenceUrl`)) {
        self$`referenceUrl` <- this_object$`referenceUrl`
      }
      if (!is.null(this_object$`exportDate`)) {
        self$`exportDate` <- this_object$`exportDate`
      }
      if (!is.null(this_object$`dataVersion`)) {
        self$`dataVersion` <- this_object$`dataVersion`
      }
      if (!is.null(this_object$`projection`)) {
        if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("cipher-chm-cols"))) {
          stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"cipher-chm-cols\".", sep = ""))
        }
        self$`projection` <- this_object$`projection`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return ChemicalCollectionNavigatorChmColsResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of ChemicalCollectionNavigatorChmColsResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ChemicalCollectionNavigatorChmColsResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`collectionId` <- this_object$`collectionId`
      self$`name` <- this_object$`name`
      self$`description` <- this_object$`description`
      self$`chemicalCount` <- this_object$`chemicalCount`
      self$`collectionTypes` <- this_object$`collectionTypes`
      self$`updatedAt` <- this_object$`updatedAt`
      self$`weight` <- this_object$`weight`
      self$`lastSyncedAt` <- this_object$`lastSyncedAt`
      self$`referenceUrl` <- this_object$`referenceUrl`
      self$`exportDate` <- this_object$`exportDate`
      self$`dataVersion` <- this_object$`dataVersion`
      if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("cipher-chm-cols"))) {
        stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"cipher-chm-cols\".", sep = ""))
      }
      self$`projection` <- this_object$`projection`
      self
    },

    #' @description
    #' Validate JSON input with respect to ChemicalCollectionNavigatorChmColsResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for ChemicalCollectionNavigatorChmColsResponse: the required field `id` is missing."))
      }
      # check the required field `exportDate`
      if (!is.null(input_json$`exportDate`)) {
        if (!(is.character(input_json$`exportDate`) && length(input_json$`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", input_json$`exportDate`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ChemicalCollectionNavigatorChmColsResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ChemicalCollectionNavigatorChmColsResponse: the required field `dataVersion` is missing."))
      }
      # check the required field `projection`
      if (!is.null(input_json$`projection`)) {
        if (!(is.character(input_json$`projection`) && length(input_json$`projection`) == 1)) {
          stop(paste("Error! Invalid data for `projection`. Must be a string:", input_json$`projection`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ChemicalCollectionNavigatorChmColsResponse: the required field `projection` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of ChemicalCollectionNavigatorChmColsResponse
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
# ChemicalCollectionNavigatorChmColsResponse$unlock()
#
## Below is an example to define the print function
# ChemicalCollectionNavigatorChmColsResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# ChemicalCollectionNavigatorChmColsResponse$lock()

