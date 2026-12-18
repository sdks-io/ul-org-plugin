#' Create a new ChemicalIdentifierSynonymsResponse
#'
#' @description
#' Chemical identifier synonym row (synonyms projection)
#'
#' @docType class
#' @title ChemicalIdentifierSynonymsResponse
#' @description ChemicalIdentifierSynonymsResponse Class
#' @format An \code{R6Class} generator object
#' @field typeName Name of identifier type (e.g., DTXSID, DTXCID, PubChem CID) character [optional]
#' @field typeDescription Description of identifier type character [optional]
#' @field value Chemical identifier value character [optional]
#' @field url The substituted URL for this identifier character [optional]
#' @field projection Projection discriminator identifying this response variant character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
ChemicalIdentifierSynonymsResponse <- R6::R6Class(
  "ChemicalIdentifierSynonymsResponse",
  public = list(
    `typeName` = NULL,
    `typeDescription` = NULL,
    `value` = NULL,
    `url` = NULL,
    `projection` = NULL,

    #' @description
    #' Initialize a new ChemicalIdentifierSynonymsResponse class.
    #'
    #' @param projection Projection discriminator identifying this response variant
    #' @param typeName Name of identifier type (e.g., DTXSID, DTXCID, PubChem CID)
    #' @param typeDescription Description of identifier type
    #' @param value Chemical identifier value
    #' @param url The substituted URL for this identifier
    #' @param ... Other optional arguments.
    initialize = function(`projection`, `typeName` = NULL, `typeDescription` = NULL, `value` = NULL, `url` = NULL, ...) {
      if (!missing(`projection`)) {
        if (!(`projection` %in% c("synonyms"))) {
          stop(paste("Error! \"", `projection`, "\" cannot be assigned to `projection`. Must be \"synonyms\".", sep = ""))
        }
        if (!(is.character(`projection`) && length(`projection`) == 1)) {
          stop(paste("Error! Invalid data for `projection`. Must be a string:", `projection`))
        }
        self$`projection` <- `projection`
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
    #' @return ChemicalIdentifierSynonymsResponse as a base R list.
    #' @examples
    #' # convert array of ChemicalIdentifierSynonymsResponse (x) to a data frame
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
    #' Convert ChemicalIdentifierSynonymsResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      ChemicalIdentifierSynonymsResponseObject <- list()
      if (!is.null(self$`typeName`)) {
        ChemicalIdentifierSynonymsResponseObject[["typeName"]] <-
          self$`typeName`
      }
      if (!is.null(self$`typeDescription`)) {
        ChemicalIdentifierSynonymsResponseObject[["typeDescription"]] <-
          self$`typeDescription`
      }
      if (!is.null(self$`value`)) {
        ChemicalIdentifierSynonymsResponseObject[["value"]] <-
          self$`value`
      }
      if (!is.null(self$`url`)) {
        ChemicalIdentifierSynonymsResponseObject[["url"]] <-
          self$`url`
      }
      if (!is.null(self$`projection`)) {
        ChemicalIdentifierSynonymsResponseObject[["projection"]] <-
          self$`projection`
      }
      return(ChemicalIdentifierSynonymsResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of ChemicalIdentifierSynonymsResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ChemicalIdentifierSynonymsResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`typeName`)) {
        self$`typeName` <- this_object$`typeName`
      }
      if (!is.null(this_object$`typeDescription`)) {
        self$`typeDescription` <- this_object$`typeDescription`
      }
      if (!is.null(this_object$`value`)) {
        self$`value` <- this_object$`value`
      }
      if (!is.null(this_object$`url`)) {
        self$`url` <- this_object$`url`
      }
      if (!is.null(this_object$`projection`)) {
        if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("synonyms"))) {
          stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"synonyms\".", sep = ""))
        }
        self$`projection` <- this_object$`projection`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return ChemicalIdentifierSynonymsResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of ChemicalIdentifierSynonymsResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ChemicalIdentifierSynonymsResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`typeName` <- this_object$`typeName`
      self$`typeDescription` <- this_object$`typeDescription`
      self$`value` <- this_object$`value`
      self$`url` <- this_object$`url`
      if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("synonyms"))) {
        stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"synonyms\".", sep = ""))
      }
      self$`projection` <- this_object$`projection`
      self
    },

    #' @description
    #' Validate JSON input with respect to ChemicalIdentifierSynonymsResponse and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
      # check the required field `projection`
      if (!is.null(input_json$`projection`)) {
        if (!(is.character(input_json$`projection`) && length(input_json$`projection`) == 1)) {
          stop(paste("Error! Invalid data for `projection`. Must be a string:", input_json$`projection`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ChemicalIdentifierSynonymsResponse: the required field `projection` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of ChemicalIdentifierSynonymsResponse
    toString = function() {
      self$toJSONString()
    },

    #' @description
    #' Return true if the values in all fields are valid.
    #'
    #' @return true if the values in all fields are valid.
    isValid = function() {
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
# ChemicalIdentifierSynonymsResponse$unlock()
#
## Below is an example to define the print function
# ChemicalIdentifierSynonymsResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# ChemicalIdentifierSynonymsResponse$lock()

