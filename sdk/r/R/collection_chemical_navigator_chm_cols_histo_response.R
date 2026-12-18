#' Create a new CollectionChemicalNavigatorChmColsHistoResponse
#'
#' @description
#' Collection-type histogram bucket for the chemistry navigator (cipher-chm-cols-histo projection): number of the chemical's collections per collection tag (type)
#'
#' @docType class
#' @title CollectionChemicalNavigatorChmColsHistoResponse
#' @description CollectionChemicalNavigatorChmColsHistoResponse Class
#' @format An \code{R6Class} generator object
#' @field collectionType Name of tag (collection type); Unspecified groups collections with no domain tag character [optional]
#' @field collectionTypeDescription Description of tag character [optional]
#' @field weight Weight of the collection tag (higher weight = higher importance); -1 for the Unspecified bucket numeric [optional]
#' @field collectionCount Number of collections with this tag integer [optional]
#' @field projection Projection discriminator identifying this response variant character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
CollectionChemicalNavigatorChmColsHistoResponse <- R6::R6Class(
  "CollectionChemicalNavigatorChmColsHistoResponse",
  public = list(
    `collectionType` = NULL,
    `collectionTypeDescription` = NULL,
    `weight` = NULL,
    `collectionCount` = NULL,
    `projection` = NULL,

    #' @description
    #' Initialize a new CollectionChemicalNavigatorChmColsHistoResponse class.
    #'
    #' @param projection Projection discriminator identifying this response variant
    #' @param collectionType Name of tag (collection type); Unspecified groups collections with no domain tag
    #' @param collectionTypeDescription Description of tag
    #' @param weight Weight of the collection tag (higher weight = higher importance); -1 for the Unspecified bucket
    #' @param collectionCount Number of collections with this tag
    #' @param ... Other optional arguments.
    initialize = function(`projection`, `collectionType` = NULL, `collectionTypeDescription` = NULL, `weight` = NULL, `collectionCount` = NULL, ...) {
      if (!missing(`projection`)) {
        if (!(`projection` %in% c("cipher-chm-cols-histo"))) {
          stop(paste("Error! \"", `projection`, "\" cannot be assigned to `projection`. Must be \"cipher-chm-cols-histo\".", sep = ""))
        }
        if (!(is.character(`projection`) && length(`projection`) == 1)) {
          stop(paste("Error! Invalid data for `projection`. Must be a string:", `projection`))
        }
        self$`projection` <- `projection`
      }
      if (!is.null(`collectionType`)) {
        if (!(is.character(`collectionType`) && length(`collectionType`) == 1)) {
          stop(paste("Error! Invalid data for `collectionType`. Must be a string:", `collectionType`))
        }
        self$`collectionType` <- `collectionType`
      }
      if (!is.null(`collectionTypeDescription`)) {
        if (!(is.character(`collectionTypeDescription`) && length(`collectionTypeDescription`) == 1)) {
          stop(paste("Error! Invalid data for `collectionTypeDescription`. Must be a string:", `collectionTypeDescription`))
        }
        self$`collectionTypeDescription` <- `collectionTypeDescription`
      }
      if (!is.null(`weight`)) {
        if (!(is.numeric(`weight`) && length(`weight`) == 1)) {
          stop(paste("Error! Invalid data for `weight`. Must be a number:", `weight`))
        }
        self$`weight` <- `weight`
      }
      if (!is.null(`collectionCount`)) {
        if (!(is.numeric(`collectionCount`) && length(`collectionCount`) == 1)) {
          stop(paste("Error! Invalid data for `collectionCount`. Must be an integer:", `collectionCount`))
        }
        self$`collectionCount` <- `collectionCount`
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
    #' @return CollectionChemicalNavigatorChmColsHistoResponse as a base R list.
    #' @examples
    #' # convert array of CollectionChemicalNavigatorChmColsHistoResponse (x) to a data frame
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
    #' Convert CollectionChemicalNavigatorChmColsHistoResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      CollectionChemicalNavigatorChmColsHistoResponseObject <- list()
      if (!is.null(self$`collectionType`)) {
        CollectionChemicalNavigatorChmColsHistoResponseObject[["collectionType"]] <-
          self$`collectionType`
      }
      if (!is.null(self$`collectionTypeDescription`)) {
        CollectionChemicalNavigatorChmColsHistoResponseObject[["collectionTypeDescription"]] <-
          self$`collectionTypeDescription`
      }
      if (!is.null(self$`weight`)) {
        CollectionChemicalNavigatorChmColsHistoResponseObject[["weight"]] <-
          self$`weight`
      }
      if (!is.null(self$`collectionCount`)) {
        CollectionChemicalNavigatorChmColsHistoResponseObject[["collectionCount"]] <-
          self$`collectionCount`
      }
      if (!is.null(self$`projection`)) {
        CollectionChemicalNavigatorChmColsHistoResponseObject[["projection"]] <-
          self$`projection`
      }
      return(CollectionChemicalNavigatorChmColsHistoResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of CollectionChemicalNavigatorChmColsHistoResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of CollectionChemicalNavigatorChmColsHistoResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`collectionType`)) {
        self$`collectionType` <- this_object$`collectionType`
      }
      if (!is.null(this_object$`collectionTypeDescription`)) {
        self$`collectionTypeDescription` <- this_object$`collectionTypeDescription`
      }
      if (!is.null(this_object$`weight`)) {
        self$`weight` <- this_object$`weight`
      }
      if (!is.null(this_object$`collectionCount`)) {
        self$`collectionCount` <- this_object$`collectionCount`
      }
      if (!is.null(this_object$`projection`)) {
        if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("cipher-chm-cols-histo"))) {
          stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"cipher-chm-cols-histo\".", sep = ""))
        }
        self$`projection` <- this_object$`projection`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return CollectionChemicalNavigatorChmColsHistoResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of CollectionChemicalNavigatorChmColsHistoResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of CollectionChemicalNavigatorChmColsHistoResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`collectionType` <- this_object$`collectionType`
      self$`collectionTypeDescription` <- this_object$`collectionTypeDescription`
      self$`weight` <- this_object$`weight`
      self$`collectionCount` <- this_object$`collectionCount`
      if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("cipher-chm-cols-histo"))) {
        stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"cipher-chm-cols-histo\".", sep = ""))
      }
      self$`projection` <- this_object$`projection`
      self
    },

    #' @description
    #' Validate JSON input with respect to CollectionChemicalNavigatorChmColsHistoResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for CollectionChemicalNavigatorChmColsHistoResponse: the required field `projection` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of CollectionChemicalNavigatorChmColsHistoResponse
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
# CollectionChemicalNavigatorChmColsHistoResponse$unlock()
#
## Below is an example to define the print function
# CollectionChemicalNavigatorChmColsHistoResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# CollectionChemicalNavigatorChmColsHistoResponse$lock()

