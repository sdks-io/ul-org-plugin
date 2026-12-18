#' Create a new CollectionChemicalFullResponse
#'
#' @description
#' Collection-chemical link from cichem_views.mv_collection_chemicals (full projection). Junction table for collection-chemical relationships from CIIW Chemistry
#'
#' @docType class
#' @title CollectionChemicalFullResponse
#' @description CollectionChemicalFullResponse Class
#' @format An \code{R6Class} generator object
#' @field id Data Platform surrogate key integer
#' @field collectionId Database ID for collection (FK to mv_collections.id) integer [optional]
#' @field chemicalId Database ID for chemical (FK to mv_chemical_compounds.id) integer [optional]
#' @field exportDate Date of export character
#' @field dataVersion Version of the data character
#' @field projection Projection discriminator identifying this response variant character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
CollectionChemicalFullResponse <- R6::R6Class(
  "CollectionChemicalFullResponse",
  public = list(
    `id` = NULL,
    `collectionId` = NULL,
    `chemicalId` = NULL,
    `exportDate` = NULL,
    `dataVersion` = NULL,
    `projection` = NULL,

    #' @description
    #' Initialize a new CollectionChemicalFullResponse class.
    #'
    #' @param id Data Platform surrogate key
    #' @param exportDate Date of export
    #' @param dataVersion Version of the data
    #' @param projection Projection discriminator identifying this response variant
    #' @param collectionId Database ID for collection (FK to mv_collections.id)
    #' @param chemicalId Database ID for chemical (FK to mv_chemical_compounds.id)
    #' @param ... Other optional arguments.
    initialize = function(`id`, `exportDate`, `dataVersion`, `projection`, `collectionId` = NULL, `chemicalId` = NULL, ...) {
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
        if (!(`projection` %in% c("full"))) {
          stop(paste("Error! \"", `projection`, "\" cannot be assigned to `projection`. Must be \"full\".", sep = ""))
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
      if (!is.null(`chemicalId`)) {
        if (!(is.numeric(`chemicalId`) && length(`chemicalId`) == 1)) {
          stop(paste("Error! Invalid data for `chemicalId`. Must be an integer:", `chemicalId`))
        }
        self$`chemicalId` <- `chemicalId`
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
    #' @return CollectionChemicalFullResponse as a base R list.
    #' @examples
    #' # convert array of CollectionChemicalFullResponse (x) to a data frame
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
    #' Convert CollectionChemicalFullResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      CollectionChemicalFullResponseObject <- list()
      if (!is.null(self$`id`)) {
        CollectionChemicalFullResponseObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`collectionId`)) {
        CollectionChemicalFullResponseObject[["collectionId"]] <-
          self$`collectionId`
      }
      if (!is.null(self$`chemicalId`)) {
        CollectionChemicalFullResponseObject[["chemicalId"]] <-
          self$`chemicalId`
      }
      if (!is.null(self$`exportDate`)) {
        CollectionChemicalFullResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        CollectionChemicalFullResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      if (!is.null(self$`projection`)) {
        CollectionChemicalFullResponseObject[["projection"]] <-
          self$`projection`
      }
      return(CollectionChemicalFullResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of CollectionChemicalFullResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of CollectionChemicalFullResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`collectionId`)) {
        self$`collectionId` <- this_object$`collectionId`
      }
      if (!is.null(this_object$`chemicalId`)) {
        self$`chemicalId` <- this_object$`chemicalId`
      }
      if (!is.null(this_object$`exportDate`)) {
        self$`exportDate` <- this_object$`exportDate`
      }
      if (!is.null(this_object$`dataVersion`)) {
        self$`dataVersion` <- this_object$`dataVersion`
      }
      if (!is.null(this_object$`projection`)) {
        if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("full"))) {
          stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"full\".", sep = ""))
        }
        self$`projection` <- this_object$`projection`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return CollectionChemicalFullResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of CollectionChemicalFullResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of CollectionChemicalFullResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`collectionId` <- this_object$`collectionId`
      self$`chemicalId` <- this_object$`chemicalId`
      self$`exportDate` <- this_object$`exportDate`
      self$`dataVersion` <- this_object$`dataVersion`
      if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("full"))) {
        stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"full\".", sep = ""))
      }
      self$`projection` <- this_object$`projection`
      self
    },

    #' @description
    #' Validate JSON input with respect to CollectionChemicalFullResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for CollectionChemicalFullResponse: the required field `id` is missing."))
      }
      # check the required field `exportDate`
      if (!is.null(input_json$`exportDate`)) {
        if (!(is.character(input_json$`exportDate`) && length(input_json$`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", input_json$`exportDate`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for CollectionChemicalFullResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for CollectionChemicalFullResponse: the required field `dataVersion` is missing."))
      }
      # check the required field `projection`
      if (!is.null(input_json$`projection`)) {
        if (!(is.character(input_json$`projection`) && length(input_json$`projection`) == 1)) {
          stop(paste("Error! Invalid data for `projection`. Must be a string:", input_json$`projection`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for CollectionChemicalFullResponse: the required field `projection` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of CollectionChemicalFullResponse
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
# CollectionChemicalFullResponse$unlock()
#
## Below is an example to define the print function
# CollectionChemicalFullResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# CollectionChemicalFullResponse$lock()

