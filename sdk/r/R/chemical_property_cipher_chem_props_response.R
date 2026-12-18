#' Create a new ChemicalPropertyCipherChemPropsResponse
#'
#' @description
#' Aggregated chemical property values by property name for a cichem_id
#'
#' @docType class
#' @title ChemicalPropertyCipherChemPropsResponse
#' @description ChemicalPropertyCipherChemPropsResponse Class
#' @format An \code{R6Class} generator object
#' @field cichemId Chemical identifier (cichem_id) character
#' @field propertyName Property name character [optional]
#' @field propertyValue Median property value for the property set numeric [optional]
#' @field unitsStd Units for the aggregated property value character [optional]
#' @field numRecords Total number of matching records in the grouped set integer [optional]
#' @field description Property description character [optional]
#' @field propertyType Whether the source values are empirical or predicted character [optional]
#' @field originalRecords Original source records aggregated into one property bucket as a JSON array \link{AnyType} [optional]
#' @field projection Projection discriminator identifying this response variant character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
ChemicalPropertyCipherChemPropsResponse <- R6::R6Class(
  "ChemicalPropertyCipherChemPropsResponse",
  public = list(
    `cichemId` = NULL,
    `propertyName` = NULL,
    `propertyValue` = NULL,
    `unitsStd` = NULL,
    `numRecords` = NULL,
    `description` = NULL,
    `propertyType` = NULL,
    `originalRecords` = NULL,
    `projection` = NULL,

    #' @description
    #' Initialize a new ChemicalPropertyCipherChemPropsResponse class.
    #'
    #' @param cichemId Chemical identifier (cichem_id)
    #' @param projection Projection discriminator identifying this response variant
    #' @param propertyName Property name
    #' @param propertyValue Median property value for the property set
    #' @param unitsStd Units for the aggregated property value
    #' @param numRecords Total number of matching records in the grouped set
    #' @param description Property description
    #' @param propertyType Whether the source values are empirical or predicted
    #' @param originalRecords Original source records aggregated into one property bucket as a JSON array
    #' @param ... Other optional arguments.
    initialize = function(`cichemId`, `projection`, `propertyName` = NULL, `propertyValue` = NULL, `unitsStd` = NULL, `numRecords` = NULL, `description` = NULL, `propertyType` = NULL, `originalRecords` = NULL, ...) {
      if (!missing(`cichemId`)) {
        if (!(is.character(`cichemId`) && length(`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", `cichemId`))
        }
        self$`cichemId` <- `cichemId`
      }
      if (!missing(`projection`)) {
        if (!(`projection` %in% c("cipher-chem-props"))) {
          stop(paste("Error! \"", `projection`, "\" cannot be assigned to `projection`. Must be \"cipher-chem-props\".", sep = ""))
        }
        if (!(is.character(`projection`) && length(`projection`) == 1)) {
          stop(paste("Error! Invalid data for `projection`. Must be a string:", `projection`))
        }
        self$`projection` <- `projection`
      }
      if (!is.null(`propertyName`)) {
        if (!(is.character(`propertyName`) && length(`propertyName`) == 1)) {
          stop(paste("Error! Invalid data for `propertyName`. Must be a string:", `propertyName`))
        }
        self$`propertyName` <- `propertyName`
      }
      if (!is.null(`propertyValue`)) {
        self$`propertyValue` <- `propertyValue`
      }
      if (!is.null(`unitsStd`)) {
        if (!(is.character(`unitsStd`) && length(`unitsStd`) == 1)) {
          stop(paste("Error! Invalid data for `unitsStd`. Must be a string:", `unitsStd`))
        }
        self$`unitsStd` <- `unitsStd`
      }
      if (!is.null(`numRecords`)) {
        if (!(is.numeric(`numRecords`) && length(`numRecords`) == 1)) {
          stop(paste("Error! Invalid data for `numRecords`. Must be an integer:", `numRecords`))
        }
        self$`numRecords` <- `numRecords`
      }
      if (!is.null(`description`)) {
        if (!(is.character(`description`) && length(`description`) == 1)) {
          stop(paste("Error! Invalid data for `description`. Must be a string:", `description`))
        }
        self$`description` <- `description`
      }
      if (!is.null(`propertyType`)) {
        if (!(is.character(`propertyType`) && length(`propertyType`) == 1)) {
          stop(paste("Error! Invalid data for `propertyType`. Must be a string:", `propertyType`))
        }
        self$`propertyType` <- `propertyType`
      }
      if (!is.null(`originalRecords`)) {
        stopifnot(R6::is.R6(`originalRecords`))
        self$`originalRecords` <- `originalRecords`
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
    #' @return ChemicalPropertyCipherChemPropsResponse as a base R list.
    #' @examples
    #' # convert array of ChemicalPropertyCipherChemPropsResponse (x) to a data frame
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
    #' Convert ChemicalPropertyCipherChemPropsResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      ChemicalPropertyCipherChemPropsResponseObject <- list()
      if (!is.null(self$`cichemId`)) {
        ChemicalPropertyCipherChemPropsResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`propertyName`)) {
        ChemicalPropertyCipherChemPropsResponseObject[["propertyName"]] <-
          self$`propertyName`
      }
      if (!is.null(self$`propertyValue`)) {
        ChemicalPropertyCipherChemPropsResponseObject[["propertyValue"]] <-
          self$`propertyValue`
      }
      if (!is.null(self$`unitsStd`)) {
        ChemicalPropertyCipherChemPropsResponseObject[["unitsStd"]] <-
          self$`unitsStd`
      }
      if (!is.null(self$`numRecords`)) {
        ChemicalPropertyCipherChemPropsResponseObject[["numRecords"]] <-
          self$`numRecords`
      }
      if (!is.null(self$`description`)) {
        ChemicalPropertyCipherChemPropsResponseObject[["description"]] <-
          self$`description`
      }
      if (!is.null(self$`propertyType`)) {
        ChemicalPropertyCipherChemPropsResponseObject[["propertyType"]] <-
          self$`propertyType`
      }
      if (!is.null(self$`originalRecords`)) {
        ChemicalPropertyCipherChemPropsResponseObject[["originalRecords"]] <-
          self$extractSimpleType(self$`originalRecords`)
      }
      if (!is.null(self$`projection`)) {
        ChemicalPropertyCipherChemPropsResponseObject[["projection"]] <-
          self$`projection`
      }
      return(ChemicalPropertyCipherChemPropsResponseObject)
    },

    extractSimpleType = function(x) {
      if (R6::is.R6(x)) {
        return(x$toSimpleType())
      } else if (!self$hasNestedR6(x)) {
        return(x)
      }
      lapply(x, self$extractSimpleType)
    },

    hasNestedR6 = function(x) {
      if (R6::is.R6(x)) {
        return(TRUE)
      }
      if (is.list(x)) {
        for (item in x) {
          if (self$hasNestedR6(item)) {
            return(TRUE)
          }
        }
      }
      FALSE
    },

    #' @description
    #' Deserialize JSON string into an instance of ChemicalPropertyCipherChemPropsResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ChemicalPropertyCipherChemPropsResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`cichemId`)) {
        self$`cichemId` <- this_object$`cichemId`
      }
      if (!is.null(this_object$`propertyName`)) {
        self$`propertyName` <- this_object$`propertyName`
      }
      if (!is.null(this_object$`propertyValue`)) {
        self$`propertyValue` <- this_object$`propertyValue`
      }
      if (!is.null(this_object$`unitsStd`)) {
        self$`unitsStd` <- this_object$`unitsStd`
      }
      if (!is.null(this_object$`numRecords`)) {
        self$`numRecords` <- this_object$`numRecords`
      }
      if (!is.null(this_object$`description`)) {
        self$`description` <- this_object$`description`
      }
      if (!is.null(this_object$`propertyType`)) {
        self$`propertyType` <- this_object$`propertyType`
      }
      if (!is.null(this_object$`originalRecords`)) {
        `originalrecords_object` <- AnyType$new()
        `originalrecords_object`$fromJSON(jsonlite::toJSON(this_object$`originalRecords`, auto_unbox = TRUE, digits = NA))
        self$`originalRecords` <- `originalrecords_object`
      }
      if (!is.null(this_object$`projection`)) {
        if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("cipher-chem-props"))) {
          stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"cipher-chem-props\".", sep = ""))
        }
        self$`projection` <- this_object$`projection`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return ChemicalPropertyCipherChemPropsResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of ChemicalPropertyCipherChemPropsResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ChemicalPropertyCipherChemPropsResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`cichemId` <- this_object$`cichemId`
      self$`propertyName` <- this_object$`propertyName`
      self$`propertyValue` <- this_object$`propertyValue`
      self$`unitsStd` <- this_object$`unitsStd`
      self$`numRecords` <- this_object$`numRecords`
      self$`description` <- this_object$`description`
      self$`propertyType` <- this_object$`propertyType`
      self$`originalRecords` <- AnyType$new()$fromJSON(jsonlite::toJSON(this_object$`originalRecords`, auto_unbox = TRUE, digits = NA))
      if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("cipher-chem-props"))) {
        stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"cipher-chem-props\".", sep = ""))
      }
      self$`projection` <- this_object$`projection`
      self
    },

    #' @description
    #' Validate JSON input with respect to ChemicalPropertyCipherChemPropsResponse and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
      # check the required field `cichemId`
      if (!is.null(input_json$`cichemId`)) {
        if (!(is.character(input_json$`cichemId`) && length(input_json$`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", input_json$`cichemId`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ChemicalPropertyCipherChemPropsResponse: the required field `cichemId` is missing."))
      }
      # check the required field `projection`
      if (!is.null(input_json$`projection`)) {
        if (!(is.character(input_json$`projection`) && length(input_json$`projection`) == 1)) {
          stop(paste("Error! Invalid data for `projection`. Must be a string:", input_json$`projection`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ChemicalPropertyCipherChemPropsResponse: the required field `projection` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of ChemicalPropertyCipherChemPropsResponse
    toString = function() {
      self$toJSONString()
    },

    #' @description
    #' Return true if the values in all fields are valid.
    #'
    #' @return true if the values in all fields are valid.
    isValid = function() {
      # check if the required `cichemId` is null
      if (is.null(self$`cichemId`)) {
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
      # check if the required `cichemId` is null
      if (is.null(self$`cichemId`)) {
        invalid_fields["cichemId"] <- "Non-nullable required field `cichemId` cannot be null."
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
# ChemicalPropertyCipherChemPropsResponse$unlock()
#
## Below is an example to define the print function
# ChemicalPropertyCipherChemPropsResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# ChemicalPropertyCipherChemPropsResponse$lock()

