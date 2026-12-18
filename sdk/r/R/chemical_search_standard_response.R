#' Create a new ChemicalSearchStandardResponse
#'
#' @description
#' Chemical search row from dp.dp_chemical_search (standard projection)
#'
#' @docType class
#' @title ChemicalSearchStandardResponse
#' @description ChemicalSearchStandardResponse Class
#' @format An \code{R6Class} generator object
#' @field id Data Platform surrogate key integer
#' @field cichemId Formatted checksum string ID for chemical character
#' @field casrn CAS Registry Number of the chemical character
#' @field smiles SMILES representation of the compound (nullable) character [optional]
#' @field preferredName Preferred name of the chemical character
#' @field searchName Category of the searchable name or identifier the value belongs to (search_name) character [optional]
#' @field searchValue Searchable name or identifier value (search_value) that matched the input character [optional]
#' @field rank Match ranking of the search value (lower ranks first) integer [optional]
#' @field hasStructureImage Whether a structure image is available for the chemical character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
ChemicalSearchStandardResponse <- R6::R6Class(
  "ChemicalSearchStandardResponse",
  public = list(
    `id` = NULL,
    `cichemId` = NULL,
    `casrn` = NULL,
    `smiles` = NULL,
    `preferredName` = NULL,
    `searchName` = NULL,
    `searchValue` = NULL,
    `rank` = NULL,
    `hasStructureImage` = NULL,

    #' @description
    #' Initialize a new ChemicalSearchStandardResponse class.
    #'
    #' @param id Data Platform surrogate key
    #' @param cichemId Formatted checksum string ID for chemical
    #' @param casrn CAS Registry Number of the chemical
    #' @param preferredName Preferred name of the chemical
    #' @param smiles SMILES representation of the compound (nullable)
    #' @param searchName Category of the searchable name or identifier the value belongs to (search_name)
    #' @param searchValue Searchable name or identifier value (search_value) that matched the input
    #' @param rank Match ranking of the search value (lower ranks first)
    #' @param hasStructureImage Whether a structure image is available for the chemical
    #' @param ... Other optional arguments.
    initialize = function(`id`, `cichemId`, `casrn`, `preferredName`, `smiles` = NULL, `searchName` = NULL, `searchValue` = NULL, `rank` = NULL, `hasStructureImage` = NULL, ...) {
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
      if (!missing(`casrn`)) {
        if (!(is.character(`casrn`) && length(`casrn`) == 1)) {
          stop(paste("Error! Invalid data for `casrn`. Must be a string:", `casrn`))
        }
        self$`casrn` <- `casrn`
      }
      if (!missing(`preferredName`)) {
        if (!(is.character(`preferredName`) && length(`preferredName`) == 1)) {
          stop(paste("Error! Invalid data for `preferredName`. Must be a string:", `preferredName`))
        }
        self$`preferredName` <- `preferredName`
      }
      if (!is.null(`smiles`)) {
        if (!(is.character(`smiles`) && length(`smiles`) == 1)) {
          stop(paste("Error! Invalid data for `smiles`. Must be a string:", `smiles`))
        }
        self$`smiles` <- `smiles`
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
      if (!is.null(`rank`)) {
        if (!(is.numeric(`rank`) && length(`rank`) == 1)) {
          stop(paste("Error! Invalid data for `rank`. Must be an integer:", `rank`))
        }
        self$`rank` <- `rank`
      }
      if (!is.null(`hasStructureImage`)) {
        if (!(is.logical(`hasStructureImage`) && length(`hasStructureImage`) == 1)) {
          stop(paste("Error! Invalid data for `hasStructureImage`. Must be a boolean:", `hasStructureImage`))
        }
        self$`hasStructureImage` <- `hasStructureImage`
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
    #' @return ChemicalSearchStandardResponse as a base R list.
    #' @examples
    #' # convert array of ChemicalSearchStandardResponse (x) to a data frame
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
    #' Convert ChemicalSearchStandardResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      ChemicalSearchStandardResponseObject <- list()
      if (!is.null(self$`id`)) {
        ChemicalSearchStandardResponseObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`cichemId`)) {
        ChemicalSearchStandardResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`casrn`)) {
        ChemicalSearchStandardResponseObject[["casrn"]] <-
          self$`casrn`
      }
      if (!is.null(self$`smiles`)) {
        ChemicalSearchStandardResponseObject[["smiles"]] <-
          self$`smiles`
      }
      if (!is.null(self$`preferredName`)) {
        ChemicalSearchStandardResponseObject[["preferredName"]] <-
          self$`preferredName`
      }
      if (!is.null(self$`searchName`)) {
        ChemicalSearchStandardResponseObject[["searchName"]] <-
          self$`searchName`
      }
      if (!is.null(self$`searchValue`)) {
        ChemicalSearchStandardResponseObject[["searchValue"]] <-
          self$`searchValue`
      }
      if (!is.null(self$`rank`)) {
        ChemicalSearchStandardResponseObject[["rank"]] <-
          self$`rank`
      }
      if (!is.null(self$`hasStructureImage`)) {
        ChemicalSearchStandardResponseObject[["hasStructureImage"]] <-
          self$`hasStructureImage`
      }
      return(ChemicalSearchStandardResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of ChemicalSearchStandardResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ChemicalSearchStandardResponse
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
      if (!is.null(this_object$`rank`)) {
        self$`rank` <- this_object$`rank`
      }
      if (!is.null(this_object$`hasStructureImage`)) {
        self$`hasStructureImage` <- this_object$`hasStructureImage`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return ChemicalSearchStandardResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of ChemicalSearchStandardResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ChemicalSearchStandardResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`cichemId` <- this_object$`cichemId`
      self$`casrn` <- this_object$`casrn`
      self$`smiles` <- this_object$`smiles`
      self$`preferredName` <- this_object$`preferredName`
      self$`searchName` <- this_object$`searchName`
      self$`searchValue` <- this_object$`searchValue`
      self$`rank` <- this_object$`rank`
      self$`hasStructureImage` <- this_object$`hasStructureImage`
      self
    },

    #' @description
    #' Validate JSON input with respect to ChemicalSearchStandardResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for ChemicalSearchStandardResponse: the required field `id` is missing."))
      }
      # check the required field `cichemId`
      if (!is.null(input_json$`cichemId`)) {
        if (!(is.character(input_json$`cichemId`) && length(input_json$`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", input_json$`cichemId`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ChemicalSearchStandardResponse: the required field `cichemId` is missing."))
      }
      # check the required field `casrn`
      if (!is.null(input_json$`casrn`)) {
        if (!(is.character(input_json$`casrn`) && length(input_json$`casrn`) == 1)) {
          stop(paste("Error! Invalid data for `casrn`. Must be a string:", input_json$`casrn`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ChemicalSearchStandardResponse: the required field `casrn` is missing."))
      }
      # check the required field `preferredName`
      if (!is.null(input_json$`preferredName`)) {
        if (!(is.character(input_json$`preferredName`) && length(input_json$`preferredName`) == 1)) {
          stop(paste("Error! Invalid data for `preferredName`. Must be a string:", input_json$`preferredName`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ChemicalSearchStandardResponse: the required field `preferredName` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of ChemicalSearchStandardResponse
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

      # check if the required `casrn` is null
      if (is.null(self$`casrn`)) {
        return(FALSE)
      }

      # check if the required `preferredName` is null
      if (is.null(self$`preferredName`)) {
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

      # check if the required `casrn` is null
      if (is.null(self$`casrn`)) {
        invalid_fields["casrn"] <- "Non-nullable required field `casrn` cannot be null."
      }

      # check if the required `preferredName` is null
      if (is.null(self$`preferredName`)) {
        invalid_fields["preferredName"] <- "Non-nullable required field `preferredName` cannot be null."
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
# ChemicalSearchStandardResponse$unlock()
#
## Below is an example to define the print function
# ChemicalSearchStandardResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# ChemicalSearchStandardResponse$lock()

