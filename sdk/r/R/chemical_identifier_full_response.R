#' Create a new ChemicalIdentifierFullResponse
#'
#' @description
#' Extended chemical identifier data from CIIW chemistry (cichem_views.mv_chemical_identifiers)
#'
#' @docType class
#' @title ChemicalIdentifierFullResponse
#' @description ChemicalIdentifierFullResponse Class
#' @format An \code{R6Class} generator object
#' @field id Data Platform surrogate key integer
#' @field chemicalId Database ID for chemical (internal, FK to mv_chemical_compounds.id) integer [optional]
#' @field typeName Name of identifier type (e.g., DTXSID, DTXCID, PubChem CID) character [optional]
#' @field typeDescription Description of identifier type character [optional]
#' @field typeSortOrder Sort order of identifier type (ascending, lower first) integer [optional]
#' @field displayInHeaderLinks Display value in header links character [optional]
#' @field displayInSynonymsList Display value in synonyms list character [optional]
#' @field displayAsIndividual Display value as an individual entry in the identifiers widget character [optional]
#' @field value Chemical identifier value character [optional]
#' @field url The substituted URL for this identifier character [optional]
#' @field exportDate Date of export character
#' @field dataVersion Version of the data character
#' @field projection Projection discriminator identifying this response variant character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
ChemicalIdentifierFullResponse <- R6::R6Class(
  "ChemicalIdentifierFullResponse",
  public = list(
    `id` = NULL,
    `chemicalId` = NULL,
    `typeName` = NULL,
    `typeDescription` = NULL,
    `typeSortOrder` = NULL,
    `displayInHeaderLinks` = NULL,
    `displayInSynonymsList` = NULL,
    `displayAsIndividual` = NULL,
    `value` = NULL,
    `url` = NULL,
    `exportDate` = NULL,
    `dataVersion` = NULL,
    `projection` = NULL,

    #' @description
    #' Initialize a new ChemicalIdentifierFullResponse class.
    #'
    #' @param id Data Platform surrogate key
    #' @param exportDate Date of export
    #' @param dataVersion Version of the data
    #' @param projection Projection discriminator identifying this response variant
    #' @param chemicalId Database ID for chemical (internal, FK to mv_chemical_compounds.id)
    #' @param typeName Name of identifier type (e.g., DTXSID, DTXCID, PubChem CID)
    #' @param typeDescription Description of identifier type
    #' @param typeSortOrder Sort order of identifier type (ascending, lower first)
    #' @param displayInHeaderLinks Display value in header links
    #' @param displayInSynonymsList Display value in synonyms list
    #' @param displayAsIndividual Display value as an individual entry in the identifiers widget
    #' @param value Chemical identifier value
    #' @param url The substituted URL for this identifier
    #' @param ... Other optional arguments.
    initialize = function(`id`, `exportDate`, `dataVersion`, `projection`, `chemicalId` = NULL, `typeName` = NULL, `typeDescription` = NULL, `typeSortOrder` = NULL, `displayInHeaderLinks` = NULL, `displayInSynonymsList` = NULL, `displayAsIndividual` = NULL, `value` = NULL, `url` = NULL, ...) {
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
      if (!is.null(`chemicalId`)) {
        if (!(is.numeric(`chemicalId`) && length(`chemicalId`) == 1)) {
          stop(paste("Error! Invalid data for `chemicalId`. Must be an integer:", `chemicalId`))
        }
        self$`chemicalId` <- `chemicalId`
      }
      if (!is.null(`typeName`)) {
        if (!(is.character(`typeName`) && length(`typeName`) == 1)) {
          stop(paste("Error! Invalid data for `typeName`. Must be a string:", `typeName`))
        }
        self$`typeName` <- `typeName`
      }
      if (!is.null(`typeDescription`)) {
        if (!(is.character(`typeDescription`) && length(`typeDescription`) == 1)) {
          stop(paste("Error! Invalid data for `typeDescription`. Must be a string:", `typeDescription`))
        }
        self$`typeDescription` <- `typeDescription`
      }
      if (!is.null(`typeSortOrder`)) {
        if (!(is.numeric(`typeSortOrder`) && length(`typeSortOrder`) == 1)) {
          stop(paste("Error! Invalid data for `typeSortOrder`. Must be an integer:", `typeSortOrder`))
        }
        self$`typeSortOrder` <- `typeSortOrder`
      }
      if (!is.null(`displayInHeaderLinks`)) {
        if (!(is.logical(`displayInHeaderLinks`) && length(`displayInHeaderLinks`) == 1)) {
          stop(paste("Error! Invalid data for `displayInHeaderLinks`. Must be a boolean:", `displayInHeaderLinks`))
        }
        self$`displayInHeaderLinks` <- `displayInHeaderLinks`
      }
      if (!is.null(`displayInSynonymsList`)) {
        if (!(is.logical(`displayInSynonymsList`) && length(`displayInSynonymsList`) == 1)) {
          stop(paste("Error! Invalid data for `displayInSynonymsList`. Must be a boolean:", `displayInSynonymsList`))
        }
        self$`displayInSynonymsList` <- `displayInSynonymsList`
      }
      if (!is.null(`displayAsIndividual`)) {
        if (!(is.logical(`displayAsIndividual`) && length(`displayAsIndividual`) == 1)) {
          stop(paste("Error! Invalid data for `displayAsIndividual`. Must be a boolean:", `displayAsIndividual`))
        }
        self$`displayAsIndividual` <- `displayAsIndividual`
      }
      if (!is.null(`value`)) {
        if (!(is.character(`value`) && length(`value`) == 1)) {
          stop(paste("Error! Invalid data for `value`. Must be a string:", `value`))
        }
        self$`value` <- `value`
      }
      if (!is.null(`url`)) {
        if (!(is.character(`url`) && length(`url`) == 1)) {
          stop(paste("Error! Invalid data for `url`. Must be a string:", `url`))
        }
        self$`url` <- `url`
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
    #' @return ChemicalIdentifierFullResponse as a base R list.
    #' @examples
    #' # convert array of ChemicalIdentifierFullResponse (x) to a data frame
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
    #' Convert ChemicalIdentifierFullResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      ChemicalIdentifierFullResponseObject <- list()
      if (!is.null(self$`id`)) {
        ChemicalIdentifierFullResponseObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`chemicalId`)) {
        ChemicalIdentifierFullResponseObject[["chemicalId"]] <-
          self$`chemicalId`
      }
      if (!is.null(self$`typeName`)) {
        ChemicalIdentifierFullResponseObject[["typeName"]] <-
          self$`typeName`
      }
      if (!is.null(self$`typeDescription`)) {
        ChemicalIdentifierFullResponseObject[["typeDescription"]] <-
          self$`typeDescription`
      }
      if (!is.null(self$`typeSortOrder`)) {
        ChemicalIdentifierFullResponseObject[["typeSortOrder"]] <-
          self$`typeSortOrder`
      }
      if (!is.null(self$`displayInHeaderLinks`)) {
        ChemicalIdentifierFullResponseObject[["displayInHeaderLinks"]] <-
          self$`displayInHeaderLinks`
      }
      if (!is.null(self$`displayInSynonymsList`)) {
        ChemicalIdentifierFullResponseObject[["displayInSynonymsList"]] <-
          self$`displayInSynonymsList`
      }
      if (!is.null(self$`displayAsIndividual`)) {
        ChemicalIdentifierFullResponseObject[["displayAsIndividual"]] <-
          self$`displayAsIndividual`
      }
      if (!is.null(self$`value`)) {
        ChemicalIdentifierFullResponseObject[["value"]] <-
          self$`value`
      }
      if (!is.null(self$`url`)) {
        ChemicalIdentifierFullResponseObject[["url"]] <-
          self$`url`
      }
      if (!is.null(self$`exportDate`)) {
        ChemicalIdentifierFullResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        ChemicalIdentifierFullResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      if (!is.null(self$`projection`)) {
        ChemicalIdentifierFullResponseObject[["projection"]] <-
          self$`projection`
      }
      return(ChemicalIdentifierFullResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of ChemicalIdentifierFullResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ChemicalIdentifierFullResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`chemicalId`)) {
        self$`chemicalId` <- this_object$`chemicalId`
      }
      if (!is.null(this_object$`typeName`)) {
        self$`typeName` <- this_object$`typeName`
      }
      if (!is.null(this_object$`typeDescription`)) {
        self$`typeDescription` <- this_object$`typeDescription`
      }
      if (!is.null(this_object$`typeSortOrder`)) {
        self$`typeSortOrder` <- this_object$`typeSortOrder`
      }
      if (!is.null(this_object$`displayInHeaderLinks`)) {
        self$`displayInHeaderLinks` <- this_object$`displayInHeaderLinks`
      }
      if (!is.null(this_object$`displayInSynonymsList`)) {
        self$`displayInSynonymsList` <- this_object$`displayInSynonymsList`
      }
      if (!is.null(this_object$`displayAsIndividual`)) {
        self$`displayAsIndividual` <- this_object$`displayAsIndividual`
      }
      if (!is.null(this_object$`value`)) {
        self$`value` <- this_object$`value`
      }
      if (!is.null(this_object$`url`)) {
        self$`url` <- this_object$`url`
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
    #' @return ChemicalIdentifierFullResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of ChemicalIdentifierFullResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ChemicalIdentifierFullResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`chemicalId` <- this_object$`chemicalId`
      self$`typeName` <- this_object$`typeName`
      self$`typeDescription` <- this_object$`typeDescription`
      self$`typeSortOrder` <- this_object$`typeSortOrder`
      self$`displayInHeaderLinks` <- this_object$`displayInHeaderLinks`
      self$`displayInSynonymsList` <- this_object$`displayInSynonymsList`
      self$`displayAsIndividual` <- this_object$`displayAsIndividual`
      self$`value` <- this_object$`value`
      self$`url` <- this_object$`url`
      self$`exportDate` <- this_object$`exportDate`
      self$`dataVersion` <- this_object$`dataVersion`
      if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("full"))) {
        stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"full\".", sep = ""))
      }
      self$`projection` <- this_object$`projection`
      self
    },

    #' @description
    #' Validate JSON input with respect to ChemicalIdentifierFullResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for ChemicalIdentifierFullResponse: the required field `id` is missing."))
      }
      # check the required field `exportDate`
      if (!is.null(input_json$`exportDate`)) {
        if (!(is.character(input_json$`exportDate`) && length(input_json$`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", input_json$`exportDate`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ChemicalIdentifierFullResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ChemicalIdentifierFullResponse: the required field `dataVersion` is missing."))
      }
      # check the required field `projection`
      if (!is.null(input_json$`projection`)) {
        if (!(is.character(input_json$`projection`) && length(input_json$`projection`) == 1)) {
          stop(paste("Error! Invalid data for `projection`. Must be a string:", input_json$`projection`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ChemicalIdentifierFullResponse: the required field `projection` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of ChemicalIdentifierFullResponse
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
# ChemicalIdentifierFullResponse$unlock()
#
## Below is an example to define the print function
# ChemicalIdentifierFullResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# ChemicalIdentifierFullResponse$lock()

