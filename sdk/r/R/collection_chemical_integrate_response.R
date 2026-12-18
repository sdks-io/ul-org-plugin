#' Create a new CollectionChemicalIntegrateResponse
#'
#' @description
#' Chemical summary row for integrating a collection's chemicals, drawn from the chemical details data
#'
#' @docType class
#' @title CollectionChemicalIntegrateResponse
#' @description CollectionChemicalIntegrateResponse Class
#' @format An \code{R6Class} generator object
#' @field chemicalId Database ID for chemical (internal) integer [optional]
#' @field pubchemCid PubChem compound identifier (CID) integer [optional]
#' @field cichemId Formatted checksum string ID for chemical character
#' @field dtxsid DSSTox substance identifier (DTXSID) character
#' @field primaryName Primary name of the chemical character [optional]
#' @field casrn CAS Registry Number of the chemical character
#' @field systematicName Systematic name of the compound (nullable) character [optional]
#' @field inchikey InChIKey of the compound (nullable) character [optional]
#' @field smiles SMILES representation of the compound (nullable) character [optional]
#' @field qcLevelName QC level name for the chemical character [optional]
#' @field qcLevelDescription QC level description for the chemical character [optional]
#' @field exportDate Date of export character
#' @field dataVersion Version of the data character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
CollectionChemicalIntegrateResponse <- R6::R6Class(
  "CollectionChemicalIntegrateResponse",
  public = list(
    `chemicalId` = NULL,
    `pubchemCid` = NULL,
    `cichemId` = NULL,
    `dtxsid` = NULL,
    `primaryName` = NULL,
    `casrn` = NULL,
    `systematicName` = NULL,
    `inchikey` = NULL,
    `smiles` = NULL,
    `qcLevelName` = NULL,
    `qcLevelDescription` = NULL,
    `exportDate` = NULL,
    `dataVersion` = NULL,

    #' @description
    #' Initialize a new CollectionChemicalIntegrateResponse class.
    #'
    #' @param cichemId Formatted checksum string ID for chemical
    #' @param dtxsid DSSTox substance identifier (DTXSID)
    #' @param casrn CAS Registry Number of the chemical
    #' @param exportDate Date of export
    #' @param dataVersion Version of the data
    #' @param chemicalId Database ID for chemical (internal)
    #' @param pubchemCid PubChem compound identifier (CID)
    #' @param primaryName Primary name of the chemical
    #' @param systematicName Systematic name of the compound (nullable)
    #' @param inchikey InChIKey of the compound (nullable)
    #' @param smiles SMILES representation of the compound (nullable)
    #' @param qcLevelName QC level name for the chemical
    #' @param qcLevelDescription QC level description for the chemical
    #' @param ... Other optional arguments.
    initialize = function(`cichemId`, `dtxsid`, `casrn`, `exportDate`, `dataVersion`, `chemicalId` = NULL, `pubchemCid` = NULL, `primaryName` = NULL, `systematicName` = NULL, `inchikey` = NULL, `smiles` = NULL, `qcLevelName` = NULL, `qcLevelDescription` = NULL, ...) {
      if (!missing(`cichemId`)) {
        if (!(is.character(`cichemId`) && length(`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", `cichemId`))
        }
        self$`cichemId` <- `cichemId`
      }
      if (!missing(`dtxsid`)) {
        if (!(is.character(`dtxsid`) && length(`dtxsid`) == 1)) {
          stop(paste("Error! Invalid data for `dtxsid`. Must be a string:", `dtxsid`))
        }
        self$`dtxsid` <- `dtxsid`
      }
      if (!missing(`casrn`)) {
        if (!(is.character(`casrn`) && length(`casrn`) == 1)) {
          stop(paste("Error! Invalid data for `casrn`. Must be a string:", `casrn`))
        }
        self$`casrn` <- `casrn`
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
      if (!is.null(`chemicalId`)) {
        if (!(is.numeric(`chemicalId`) && length(`chemicalId`) == 1)) {
          stop(paste("Error! Invalid data for `chemicalId`. Must be an integer:", `chemicalId`))
        }
        self$`chemicalId` <- `chemicalId`
      }
      if (!is.null(`pubchemCid`)) {
        if (!(is.numeric(`pubchemCid`) && length(`pubchemCid`) == 1)) {
          stop(paste("Error! Invalid data for `pubchemCid`. Must be an integer:", `pubchemCid`))
        }
        self$`pubchemCid` <- `pubchemCid`
      }
      if (!is.null(`primaryName`)) {
        if (!(is.character(`primaryName`) && length(`primaryName`) == 1)) {
          stop(paste("Error! Invalid data for `primaryName`. Must be a string:", `primaryName`))
        }
        self$`primaryName` <- `primaryName`
      }
      if (!is.null(`systematicName`)) {
        if (!(is.character(`systematicName`) && length(`systematicName`) == 1)) {
          stop(paste("Error! Invalid data for `systematicName`. Must be a string:", `systematicName`))
        }
        self$`systematicName` <- `systematicName`
      }
      if (!is.null(`inchikey`)) {
        if (!(is.character(`inchikey`) && length(`inchikey`) == 1)) {
          stop(paste("Error! Invalid data for `inchikey`. Must be a string:", `inchikey`))
        }
        self$`inchikey` <- `inchikey`
      }
      if (!is.null(`smiles`)) {
        if (!(is.character(`smiles`) && length(`smiles`) == 1)) {
          stop(paste("Error! Invalid data for `smiles`. Must be a string:", `smiles`))
        }
        self$`smiles` <- `smiles`
      }
      if (!is.null(`qcLevelName`)) {
        if (!(is.character(`qcLevelName`) && length(`qcLevelName`) == 1)) {
          stop(paste("Error! Invalid data for `qcLevelName`. Must be a string:", `qcLevelName`))
        }
        self$`qcLevelName` <- `qcLevelName`
      }
      if (!is.null(`qcLevelDescription`)) {
        if (!(is.character(`qcLevelDescription`) && length(`qcLevelDescription`) == 1)) {
          stop(paste("Error! Invalid data for `qcLevelDescription`. Must be a string:", `qcLevelDescription`))
        }
        self$`qcLevelDescription` <- `qcLevelDescription`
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
    #' @return CollectionChemicalIntegrateResponse as a base R list.
    #' @examples
    #' # convert array of CollectionChemicalIntegrateResponse (x) to a data frame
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
    #' Convert CollectionChemicalIntegrateResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      CollectionChemicalIntegrateResponseObject <- list()
      if (!is.null(self$`chemicalId`)) {
        CollectionChemicalIntegrateResponseObject[["chemicalId"]] <-
          self$`chemicalId`
      }
      if (!is.null(self$`pubchemCid`)) {
        CollectionChemicalIntegrateResponseObject[["pubchemCid"]] <-
          self$`pubchemCid`
      }
      if (!is.null(self$`cichemId`)) {
        CollectionChemicalIntegrateResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`dtxsid`)) {
        CollectionChemicalIntegrateResponseObject[["dtxsid"]] <-
          self$`dtxsid`
      }
      if (!is.null(self$`primaryName`)) {
        CollectionChemicalIntegrateResponseObject[["primaryName"]] <-
          self$`primaryName`
      }
      if (!is.null(self$`casrn`)) {
        CollectionChemicalIntegrateResponseObject[["casrn"]] <-
          self$`casrn`
      }
      if (!is.null(self$`systematicName`)) {
        CollectionChemicalIntegrateResponseObject[["systematicName"]] <-
          self$`systematicName`
      }
      if (!is.null(self$`inchikey`)) {
        CollectionChemicalIntegrateResponseObject[["inchikey"]] <-
          self$`inchikey`
      }
      if (!is.null(self$`smiles`)) {
        CollectionChemicalIntegrateResponseObject[["smiles"]] <-
          self$`smiles`
      }
      if (!is.null(self$`qcLevelName`)) {
        CollectionChemicalIntegrateResponseObject[["qcLevelName"]] <-
          self$`qcLevelName`
      }
      if (!is.null(self$`qcLevelDescription`)) {
        CollectionChemicalIntegrateResponseObject[["qcLevelDescription"]] <-
          self$`qcLevelDescription`
      }
      if (!is.null(self$`exportDate`)) {
        CollectionChemicalIntegrateResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        CollectionChemicalIntegrateResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      return(CollectionChemicalIntegrateResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of CollectionChemicalIntegrateResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of CollectionChemicalIntegrateResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`chemicalId`)) {
        self$`chemicalId` <- this_object$`chemicalId`
      }
      if (!is.null(this_object$`pubchemCid`)) {
        self$`pubchemCid` <- this_object$`pubchemCid`
      }
      if (!is.null(this_object$`cichemId`)) {
        self$`cichemId` <- this_object$`cichemId`
      }
      if (!is.null(this_object$`dtxsid`)) {
        self$`dtxsid` <- this_object$`dtxsid`
      }
      if (!is.null(this_object$`primaryName`)) {
        self$`primaryName` <- this_object$`primaryName`
      }
      if (!is.null(this_object$`casrn`)) {
        self$`casrn` <- this_object$`casrn`
      }
      if (!is.null(this_object$`systematicName`)) {
        self$`systematicName` <- this_object$`systematicName`
      }
      if (!is.null(this_object$`inchikey`)) {
        self$`inchikey` <- this_object$`inchikey`
      }
      if (!is.null(this_object$`smiles`)) {
        self$`smiles` <- this_object$`smiles`
      }
      if (!is.null(this_object$`qcLevelName`)) {
        self$`qcLevelName` <- this_object$`qcLevelName`
      }
      if (!is.null(this_object$`qcLevelDescription`)) {
        self$`qcLevelDescription` <- this_object$`qcLevelDescription`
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
    #' @return CollectionChemicalIntegrateResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of CollectionChemicalIntegrateResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of CollectionChemicalIntegrateResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`chemicalId` <- this_object$`chemicalId`
      self$`pubchemCid` <- this_object$`pubchemCid`
      self$`cichemId` <- this_object$`cichemId`
      self$`dtxsid` <- this_object$`dtxsid`
      self$`primaryName` <- this_object$`primaryName`
      self$`casrn` <- this_object$`casrn`
      self$`systematicName` <- this_object$`systematicName`
      self$`inchikey` <- this_object$`inchikey`
      self$`smiles` <- this_object$`smiles`
      self$`qcLevelName` <- this_object$`qcLevelName`
      self$`qcLevelDescription` <- this_object$`qcLevelDescription`
      self$`exportDate` <- this_object$`exportDate`
      self$`dataVersion` <- this_object$`dataVersion`
      self
    },

    #' @description
    #' Validate JSON input with respect to CollectionChemicalIntegrateResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for CollectionChemicalIntegrateResponse: the required field `cichemId` is missing."))
      }
      # check the required field `dtxsid`
      if (!is.null(input_json$`dtxsid`)) {
        if (!(is.character(input_json$`dtxsid`) && length(input_json$`dtxsid`) == 1)) {
          stop(paste("Error! Invalid data for `dtxsid`. Must be a string:", input_json$`dtxsid`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for CollectionChemicalIntegrateResponse: the required field `dtxsid` is missing."))
      }
      # check the required field `casrn`
      if (!is.null(input_json$`casrn`)) {
        if (!(is.character(input_json$`casrn`) && length(input_json$`casrn`) == 1)) {
          stop(paste("Error! Invalid data for `casrn`. Must be a string:", input_json$`casrn`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for CollectionChemicalIntegrateResponse: the required field `casrn` is missing."))
      }
      # check the required field `exportDate`
      if (!is.null(input_json$`exportDate`)) {
        if (!(is.character(input_json$`exportDate`) && length(input_json$`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", input_json$`exportDate`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for CollectionChemicalIntegrateResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for CollectionChemicalIntegrateResponse: the required field `dataVersion` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of CollectionChemicalIntegrateResponse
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

      # check if the required `dtxsid` is null
      if (is.null(self$`dtxsid`)) {
        return(FALSE)
      }

      # check if the required `casrn` is null
      if (is.null(self$`casrn`)) {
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
      # check if the required `cichemId` is null
      if (is.null(self$`cichemId`)) {
        invalid_fields["cichemId"] <- "Non-nullable required field `cichemId` cannot be null."
      }

      # check if the required `dtxsid` is null
      if (is.null(self$`dtxsid`)) {
        invalid_fields["dtxsid"] <- "Non-nullable required field `dtxsid` cannot be null."
      }

      # check if the required `casrn` is null
      if (is.null(self$`casrn`)) {
        invalid_fields["casrn"] <- "Non-nullable required field `casrn` cannot be null."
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
# CollectionChemicalIntegrateResponse$unlock()
#
## Below is an example to define the print function
# CollectionChemicalIntegrateResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# CollectionChemicalIntegrateResponse$lock()

