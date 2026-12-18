#' Create a new ChemicalBatchSearchResponse
#'
#' @description
#' One row of a batch chemical search, one per submitted input value; unmatched inputs carry suggestions and a no-match message
#'
#' @docType class
#' @title ChemicalBatchSearchResponse
#' @description ChemicalBatchSearchResponse Class
#' @format An \code{R6Class} generator object
#' @field id Data Platform surrogate key of the matched search row integer [optional]
#' @field cichemId Formatted checksum string ID for chemical character [optional]
#' @field casrn CAS Registry Number of the chemical character [optional]
#' @field smiles SMILES representation of the compound character [optional]
#' @field preferredName Preferred name of the chemical character [optional]
#' @field searchName Category of the searchable name or identifier the value belongs to; null for unmatched rows character [optional]
#' @field searchValue Searchable name or identifier value that matched the input; null for unmatched rows character [optional]
#' @field isDuplicate Whether this nonblank cichemId was already returned earlier in this batch character [optional]
#' @field searchMsg Existing no-match messages joined by a space; empty for matched rows character [optional]
#' @field suggestions Suggestions for unmatched input; empty for matched rows list(character) [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
ChemicalBatchSearchResponse <- R6::R6Class(
  "ChemicalBatchSearchResponse",
  public = list(
    `id` = NULL,
    `cichemId` = NULL,
    `casrn` = NULL,
    `smiles` = NULL,
    `preferredName` = NULL,
    `searchName` = NULL,
    `searchValue` = NULL,
    `isDuplicate` = NULL,
    `searchMsg` = NULL,
    `suggestions` = NULL,

    #' @description
    #' Initialize a new ChemicalBatchSearchResponse class.
    #'
    #' @param id Data Platform surrogate key of the matched search row
    #' @param cichemId Formatted checksum string ID for chemical
    #' @param casrn CAS Registry Number of the chemical
    #' @param smiles SMILES representation of the compound
    #' @param preferredName Preferred name of the chemical
    #' @param searchName Category of the searchable name or identifier the value belongs to; null for unmatched rows
    #' @param searchValue Searchable name or identifier value that matched the input; null for unmatched rows
    #' @param isDuplicate Whether this nonblank cichemId was already returned earlier in this batch
    #' @param searchMsg Existing no-match messages joined by a space; empty for matched rows
    #' @param suggestions Suggestions for unmatched input; empty for matched rows
    #' @param ... Other optional arguments.
    initialize = function(`id` = NULL, `cichemId` = NULL, `casrn` = NULL, `smiles` = NULL, `preferredName` = NULL, `searchName` = NULL, `searchValue` = NULL, `isDuplicate` = NULL, `searchMsg` = NULL, `suggestions` = NULL, ...) {
      if (!is.null(`id`)) {
        if (!(is.numeric(`id`) && length(`id`) == 1)) {
          stop(paste("Error! Invalid data for `id`. Must be an integer:", `id`))
        }
        self$`id` <- `id`
      }
      if (!is.null(`cichemId`)) {
        if (!(is.character(`cichemId`) && length(`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", `cichemId`))
        }
        self$`cichemId` <- `cichemId`
      }
      if (!is.null(`casrn`)) {
        if (!(is.character(`casrn`) && length(`casrn`) == 1)) {
          stop(paste("Error! Invalid data for `casrn`. Must be a string:", `casrn`))
        }
        self$`casrn` <- `casrn`
      }
      if (!is.null(`smiles`)) {
        if (!(is.character(`smiles`) && length(`smiles`) == 1)) {
          stop(paste("Error! Invalid data for `smiles`. Must be a string:", `smiles`))
        }
        self$`smiles` <- `smiles`
      }
      if (!is.null(`preferredName`)) {
        if (!(is.character(`preferredName`) && length(`preferredName`) == 1)) {
          stop(paste("Error! Invalid data for `preferredName`. Must be a string:", `preferredName`))
        }
        self$`preferredName` <- `preferredName`
      }
      if (!is.null(`searchName`)) {
        if (!(is.character(`searchName`) && length(`searchName`) == 1)) {
          stop(paste("Error! Invalid data for `searchName`. Must be a string:", `searchName`))
        }
        self$`searchName` <- `searchName`
      }
      if (!is.null(`searchValue`)) {
        if (!(is.character(`searchValue`) && length(`searchValue`) == 1)) {
          stop(paste("Error! Invalid data for `searchValue`. Must be a string:", `searchValue`))
        }
        self$`searchValue` <- `searchValue`
      }
      if (!is.null(`isDuplicate`)) {
        if (!(is.logical(`isDuplicate`) && length(`isDuplicate`) == 1)) {
          stop(paste("Error! Invalid data for `isDuplicate`. Must be a boolean:", `isDuplicate`))
        }
        self$`isDuplicate` <- `isDuplicate`
      }
      if (!is.null(`searchMsg`)) {
        if (!(is.character(`searchMsg`) && length(`searchMsg`) == 1)) {
          stop(paste("Error! Invalid data for `searchMsg`. Must be a string:", `searchMsg`))
        }
        self$`searchMsg` <- `searchMsg`
      }
      if (!is.null(`suggestions`)) {
        stopifnot(is.vector(`suggestions`), length(`suggestions`) != 0)
        sapply(`suggestions`, function(x) stopifnot(is.character(x)))
        self$`suggestions` <- `suggestions`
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
    #' @return ChemicalBatchSearchResponse as a base R list.
    #' @examples
    #' # convert array of ChemicalBatchSearchResponse (x) to a data frame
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
    #' Convert ChemicalBatchSearchResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      ChemicalBatchSearchResponseObject <- list()
      if (!is.null(self$`id`)) {
        ChemicalBatchSearchResponseObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`cichemId`)) {
        ChemicalBatchSearchResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`casrn`)) {
        ChemicalBatchSearchResponseObject[["casrn"]] <-
          self$`casrn`
      }
      if (!is.null(self$`smiles`)) {
        ChemicalBatchSearchResponseObject[["smiles"]] <-
          self$`smiles`
      }
      if (!is.null(self$`preferredName`)) {
        ChemicalBatchSearchResponseObject[["preferredName"]] <-
          self$`preferredName`
      }
      if (!is.null(self$`searchName`)) {
        ChemicalBatchSearchResponseObject[["searchName"]] <-
          self$`searchName`
      }
      if (!is.null(self$`searchValue`)) {
        ChemicalBatchSearchResponseObject[["searchValue"]] <-
          self$`searchValue`
      }
      if (!is.null(self$`isDuplicate`)) {
        ChemicalBatchSearchResponseObject[["isDuplicate"]] <-
          self$`isDuplicate`
      }
      if (!is.null(self$`searchMsg`)) {
        ChemicalBatchSearchResponseObject[["searchMsg"]] <-
          self$`searchMsg`
      }
      if (!is.null(self$`suggestions`)) {
        ChemicalBatchSearchResponseObject[["suggestions"]] <-
          as.list(self$`suggestions`) # patched: an array even when it holds one value
      }
      return(ChemicalBatchSearchResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of ChemicalBatchSearchResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ChemicalBatchSearchResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`cichemId`)) {
        self$`cichemId` <- this_object$`cichemId`
      }
      if (!is.null(this_object$`casrn`)) {
        self$`casrn` <- this_object$`casrn`
      }
      if (!is.null(this_object$`smiles`)) {
        self$`smiles` <- this_object$`smiles`
      }
      if (!is.null(this_object$`preferredName`)) {
        self$`preferredName` <- this_object$`preferredName`
      }
      if (!is.null(this_object$`searchName`)) {
        self$`searchName` <- this_object$`searchName`
      }
      if (!is.null(this_object$`searchValue`)) {
        self$`searchValue` <- this_object$`searchValue`
      }
      if (!is.null(this_object$`isDuplicate`)) {
        self$`isDuplicate` <- this_object$`isDuplicate`
      }
      if (!is.null(this_object$`searchMsg`)) {
        self$`searchMsg` <- this_object$`searchMsg`
      }
      if (!is.null(this_object$`suggestions`)) {
        self$`suggestions` <- ApiClient$new()$deserializeObj(this_object$`suggestions`, "array[character]", loadNamespace("chemicalinsights"))
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return ChemicalBatchSearchResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of ChemicalBatchSearchResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ChemicalBatchSearchResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`cichemId` <- this_object$`cichemId`
      self$`casrn` <- this_object$`casrn`
      self$`smiles` <- this_object$`smiles`
      self$`preferredName` <- this_object$`preferredName`
      self$`searchName` <- this_object$`searchName`
      self$`searchValue` <- this_object$`searchValue`
      self$`isDuplicate` <- this_object$`isDuplicate`
      self$`searchMsg` <- this_object$`searchMsg`
      self$`suggestions` <- ApiClient$new()$deserializeObj(this_object$`suggestions`, "array[character]", loadNamespace("chemicalinsights"))
      self
    },

    #' @description
    #' Validate JSON input with respect to ChemicalBatchSearchResponse and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of ChemicalBatchSearchResponse
    toString = function() {
      self$toJSONString()
    },

    #' @description
    #' Return true if the values in all fields are valid.
    #'
    #' @return true if the values in all fields are valid.
    isValid = function() {
      TRUE
    },

    #' @description
    #' Return a list of invalid fields (if any).
    #'
    #' @return A list of invalid fields (if any).
    getInvalidFields = function() {
      invalid_fields <- list()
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
# ChemicalBatchSearchResponse$unlock()
#
## Below is an example to define the print function
# ChemicalBatchSearchResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# ChemicalBatchSearchResponse$lock()

