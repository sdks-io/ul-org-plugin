#' Create a new ChemicalDetailFullResponse
#'
#' @description
#' Core chemical and compound data from CIIW chemistry (dp.dp_chemical_details)
#'
#' @docType class
#' @title ChemicalDetailFullResponse
#' @description ChemicalDetailFullResponse Class
#' @format An \code{R6Class} generator object
#' @field id Data Platform surrogate key integer
#' @field chemicalId Database ID for chemical (internal) integer [optional]
#' @field pubchemCid PubChem compound identifier (CID) integer [optional]
#' @field cichemId Formatted checksum string ID for chemical character
#' @field cicompId Formatted checksum string ID for compound (nullable) character [optional]
#' @field casrn CAS Registry Number of the chemical character
#' @field dtxcid DSSTox compound identifier (DTXCID) character [optional]
#' @field dtxsid DSSTox substance identifier (DTXSID) character
#' @field chemblId ChEMBL identifier character [optional]
#' @field primaryName Primary name of the chemical character [optional]
#' @field systematicName Systematic name of the compound (nullable) character [optional]
#' @field molFormula Molecular formula of the compound (nullable) character [optional]
#' @field monoisotopicMass Monoisotopic mass of the compound (nullable) numeric [optional]
#' @field averageMass Average mass of the compound (nullable) numeric [optional]
#' @field smiles SMILES representation of the compound (nullable) character [optional]
#' @field inchikey InChIKey of the compound (nullable) character [optional]
#' @field inchi InChI string of the compound (nullable) character [optional]
#' @field molfile Molfile (V3000) of the compound (nullable) character [optional]
#' @field qcLevelName QC level name for the chemical character [optional]
#' @field qcLevelDescription QC level description for the chemical character [optional]
#' @field qcLevelWeight QC level weight for the chemical numeric [optional]
#' @field exportDate Date of export character
#' @field dataVersion Version of the data character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
ChemicalDetailFullResponse <- R6::R6Class(
  "ChemicalDetailFullResponse",
  public = list(
    `id` = NULL,
    `chemicalId` = NULL,
    `pubchemCid` = NULL,
    `cichemId` = NULL,
    `cicompId` = NULL,
    `casrn` = NULL,
    `dtxcid` = NULL,
    `dtxsid` = NULL,
    `chemblId` = NULL,
    `primaryName` = NULL,
    `systematicName` = NULL,
    `molFormula` = NULL,
    `monoisotopicMass` = NULL,
    `averageMass` = NULL,
    `smiles` = NULL,
    `inchikey` = NULL,
    `inchi` = NULL,
    `molfile` = NULL,
    `qcLevelName` = NULL,
    `qcLevelDescription` = NULL,
    `qcLevelWeight` = NULL,
    `exportDate` = NULL,
    `dataVersion` = NULL,

    #' @description
    #' Initialize a new ChemicalDetailFullResponse class.
    #'
    #' @param id Data Platform surrogate key
    #' @param cichemId Formatted checksum string ID for chemical
    #' @param casrn CAS Registry Number of the chemical
    #' @param dtxsid DSSTox substance identifier (DTXSID)
    #' @param exportDate Date of export
    #' @param dataVersion Version of the data
    #' @param chemicalId Database ID for chemical (internal)
    #' @param pubchemCid PubChem compound identifier (CID)
    #' @param cicompId Formatted checksum string ID for compound (nullable)
    #' @param dtxcid DSSTox compound identifier (DTXCID)
    #' @param chemblId ChEMBL identifier
    #' @param primaryName Primary name of the chemical
    #' @param systematicName Systematic name of the compound (nullable)
    #' @param molFormula Molecular formula of the compound (nullable)
    #' @param monoisotopicMass Monoisotopic mass of the compound (nullable)
    #' @param averageMass Average mass of the compound (nullable)
    #' @param smiles SMILES representation of the compound (nullable)
    #' @param inchikey InChIKey of the compound (nullable)
    #' @param inchi InChI string of the compound (nullable)
    #' @param molfile Molfile (V3000) of the compound (nullable)
    #' @param qcLevelName QC level name for the chemical
    #' @param qcLevelDescription QC level description for the chemical
    #' @param qcLevelWeight QC level weight for the chemical
    #' @param ... Other optional arguments.
    initialize = function(`id`, `cichemId`, `casrn`, `dtxsid`, `exportDate`, `dataVersion`, `chemicalId` = NULL, `pubchemCid` = NULL, `cicompId` = NULL, `dtxcid` = NULL, `chemblId` = NULL, `primaryName` = NULL, `systematicName` = NULL, `molFormula` = NULL, `monoisotopicMass` = NULL, `averageMass` = NULL, `smiles` = NULL, `inchikey` = NULL, `inchi` = NULL, `molfile` = NULL, `qcLevelName` = NULL, `qcLevelDescription` = NULL, `qcLevelWeight` = NULL, ...) {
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
      if (!missing(`dtxsid`)) {
        if (!(is.character(`dtxsid`) && length(`dtxsid`) == 1)) {
          stop(paste("Error! Invalid data for `dtxsid`. Must be a string:", `dtxsid`))
        }
        self$`dtxsid` <- `dtxsid`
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
      if (!is.null(`cicompId`)) {
        if (!(is.character(`cicompId`) && length(`cicompId`) == 1)) {
          stop(paste("Error! Invalid data for `cicompId`. Must be a string:", `cicompId`))
        }
        self$`cicompId` <- `cicompId`
      }
      if (!is.null(`dtxcid`)) {
        if (!(is.character(`dtxcid`) && length(`dtxcid`) == 1)) {
          stop(paste("Error! Invalid data for `dtxcid`. Must be a string:", `dtxcid`))
        }
        self$`dtxcid` <- `dtxcid`
      }
      if (!is.null(`chemblId`)) {
        if (!(is.character(`chemblId`) && length(`chemblId`) == 1)) {
          stop(paste("Error! Invalid data for `chemblId`. Must be a string:", `chemblId`))
        }
        self$`chemblId` <- `chemblId`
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
      if (!is.null(`molFormula`)) {
        if (!(is.character(`molFormula`) && length(`molFormula`) == 1)) {
          stop(paste("Error! Invalid data for `molFormula`. Must be a string:", `molFormula`))
        }
        self$`molFormula` <- `molFormula`
      }
      if (!is.null(`monoisotopicMass`)) {
        self$`monoisotopicMass` <- `monoisotopicMass`
      }
      if (!is.null(`averageMass`)) {
        self$`averageMass` <- `averageMass`
      }
      if (!is.null(`smiles`)) {
        if (!(is.character(`smiles`) && length(`smiles`) == 1)) {
          stop(paste("Error! Invalid data for `smiles`. Must be a string:", `smiles`))
        }
        self$`smiles` <- `smiles`
      }
      if (!is.null(`inchikey`)) {
        if (!(is.character(`inchikey`) && length(`inchikey`) == 1)) {
          stop(paste("Error! Invalid data for `inchikey`. Must be a string:", `inchikey`))
        }
        self$`inchikey` <- `inchikey`
      }
      if (!is.null(`inchi`)) {
        if (!(is.character(`inchi`) && length(`inchi`) == 1)) {
          stop(paste("Error! Invalid data for `inchi`. Must be a string:", `inchi`))
        }
        self$`inchi` <- `inchi`
      }
      if (!is.null(`molfile`)) {
        if (!(is.character(`molfile`) && length(`molfile`) == 1)) {
          stop(paste("Error! Invalid data for `molfile`. Must be a string:", `molfile`))
        }
        self$`molfile` <- `molfile`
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
      if (!is.null(`qcLevelWeight`)) {
        self$`qcLevelWeight` <- `qcLevelWeight`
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
    #' @return ChemicalDetailFullResponse as a base R list.
    #' @examples
    #' # convert array of ChemicalDetailFullResponse (x) to a data frame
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
    #' Convert ChemicalDetailFullResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      ChemicalDetailFullResponseObject <- list()
      if (!is.null(self$`id`)) {
        ChemicalDetailFullResponseObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`chemicalId`)) {
        ChemicalDetailFullResponseObject[["chemicalId"]] <-
          self$`chemicalId`
      }
      if (!is.null(self$`pubchemCid`)) {
        ChemicalDetailFullResponseObject[["pubchemCid"]] <-
          self$`pubchemCid`
      }
      if (!is.null(self$`cichemId`)) {
        ChemicalDetailFullResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`cicompId`)) {
        ChemicalDetailFullResponseObject[["cicompId"]] <-
          self$`cicompId`
      }
      if (!is.null(self$`casrn`)) {
        ChemicalDetailFullResponseObject[["casrn"]] <-
          self$`casrn`
      }
      if (!is.null(self$`dtxcid`)) {
        ChemicalDetailFullResponseObject[["dtxcid"]] <-
          self$`dtxcid`
      }
      if (!is.null(self$`dtxsid`)) {
        ChemicalDetailFullResponseObject[["dtxsid"]] <-
          self$`dtxsid`
      }
      if (!is.null(self$`chemblId`)) {
        ChemicalDetailFullResponseObject[["chemblId"]] <-
          self$`chemblId`
      }
      if (!is.null(self$`primaryName`)) {
        ChemicalDetailFullResponseObject[["primaryName"]] <-
          self$`primaryName`
      }
      if (!is.null(self$`systematicName`)) {
        ChemicalDetailFullResponseObject[["systematicName"]] <-
          self$`systematicName`
      }
      if (!is.null(self$`molFormula`)) {
        ChemicalDetailFullResponseObject[["molFormula"]] <-
          self$`molFormula`
      }
      if (!is.null(self$`monoisotopicMass`)) {
        ChemicalDetailFullResponseObject[["monoisotopicMass"]] <-
          self$`monoisotopicMass`
      }
      if (!is.null(self$`averageMass`)) {
        ChemicalDetailFullResponseObject[["averageMass"]] <-
          self$`averageMass`
      }
      if (!is.null(self$`smiles`)) {
        ChemicalDetailFullResponseObject[["smiles"]] <-
          self$`smiles`
      }
      if (!is.null(self$`inchikey`)) {
        ChemicalDetailFullResponseObject[["inchikey"]] <-
          self$`inchikey`
      }
      if (!is.null(self$`inchi`)) {
        ChemicalDetailFullResponseObject[["inchi"]] <-
          self$`inchi`
      }
      if (!is.null(self$`molfile`)) {
        ChemicalDetailFullResponseObject[["molfile"]] <-
          self$`molfile`
      }
      if (!is.null(self$`qcLevelName`)) {
        ChemicalDetailFullResponseObject[["qcLevelName"]] <-
          self$`qcLevelName`
      }
      if (!is.null(self$`qcLevelDescription`)) {
        ChemicalDetailFullResponseObject[["qcLevelDescription"]] <-
          self$`qcLevelDescription`
      }
      if (!is.null(self$`qcLevelWeight`)) {
        ChemicalDetailFullResponseObject[["qcLevelWeight"]] <-
          self$`qcLevelWeight`
      }
      if (!is.null(self$`exportDate`)) {
        ChemicalDetailFullResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        ChemicalDetailFullResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      return(ChemicalDetailFullResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of ChemicalDetailFullResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ChemicalDetailFullResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`chemicalId`)) {
        self$`chemicalId` <- this_object$`chemicalId`
      }
      if (!is.null(this_object$`pubchemCid`)) {
        self$`pubchemCid` <- this_object$`pubchemCid`
      }
      if (!is.null(this_object$`cichemId`)) {
        self$`cichemId` <- this_object$`cichemId`
      }
      if (!is.null(this_object$`cicompId`)) {
        self$`cicompId` <- this_object$`cicompId`
      }
      if (!is.null(this_object$`casrn`)) {
        self$`casrn` <- this_object$`casrn`
      }
      if (!is.null(this_object$`dtxcid`)) {
        self$`dtxcid` <- this_object$`dtxcid`
      }
      if (!is.null(this_object$`dtxsid`)) {
        self$`dtxsid` <- this_object$`dtxsid`
      }
      if (!is.null(this_object$`chemblId`)) {
        self$`chemblId` <- this_object$`chemblId`
      }
      if (!is.null(this_object$`primaryName`)) {
        self$`primaryName` <- this_object$`primaryName`
      }
      if (!is.null(this_object$`systematicName`)) {
        self$`systematicName` <- this_object$`systematicName`
      }
      if (!is.null(this_object$`molFormula`)) {
        self$`molFormula` <- this_object$`molFormula`
      }
      if (!is.null(this_object$`monoisotopicMass`)) {
        self$`monoisotopicMass` <- this_object$`monoisotopicMass`
      }
      if (!is.null(this_object$`averageMass`)) {
        self$`averageMass` <- this_object$`averageMass`
      }
      if (!is.null(this_object$`smiles`)) {
        self$`smiles` <- this_object$`smiles`
      }
      if (!is.null(this_object$`inchikey`)) {
        self$`inchikey` <- this_object$`inchikey`
      }
      if (!is.null(this_object$`inchi`)) {
        self$`inchi` <- this_object$`inchi`
      }
      if (!is.null(this_object$`molfile`)) {
        self$`molfile` <- this_object$`molfile`
      }
      if (!is.null(this_object$`qcLevelName`)) {
        self$`qcLevelName` <- this_object$`qcLevelName`
      }
      if (!is.null(this_object$`qcLevelDescription`)) {
        self$`qcLevelDescription` <- this_object$`qcLevelDescription`
      }
      if (!is.null(this_object$`qcLevelWeight`)) {
        self$`qcLevelWeight` <- this_object$`qcLevelWeight`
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
    #' @return ChemicalDetailFullResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of ChemicalDetailFullResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ChemicalDetailFullResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`chemicalId` <- this_object$`chemicalId`
      self$`pubchemCid` <- this_object$`pubchemCid`
      self$`cichemId` <- this_object$`cichemId`
      self$`cicompId` <- this_object$`cicompId`
      self$`casrn` <- this_object$`casrn`
      self$`dtxcid` <- this_object$`dtxcid`
      self$`dtxsid` <- this_object$`dtxsid`
      self$`chemblId` <- this_object$`chemblId`
      self$`primaryName` <- this_object$`primaryName`
      self$`systematicName` <- this_object$`systematicName`
      self$`molFormula` <- this_object$`molFormula`
      self$`monoisotopicMass` <- this_object$`monoisotopicMass`
      self$`averageMass` <- this_object$`averageMass`
      self$`smiles` <- this_object$`smiles`
      self$`inchikey` <- this_object$`inchikey`
      self$`inchi` <- this_object$`inchi`
      self$`molfile` <- this_object$`molfile`
      self$`qcLevelName` <- this_object$`qcLevelName`
      self$`qcLevelDescription` <- this_object$`qcLevelDescription`
      self$`qcLevelWeight` <- this_object$`qcLevelWeight`
      self$`exportDate` <- this_object$`exportDate`
      self$`dataVersion` <- this_object$`dataVersion`
      self
    },

    #' @description
    #' Validate JSON input with respect to ChemicalDetailFullResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for ChemicalDetailFullResponse: the required field `id` is missing."))
      }
      # check the required field `cichemId`
      if (!is.null(input_json$`cichemId`)) {
        if (!(is.character(input_json$`cichemId`) && length(input_json$`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", input_json$`cichemId`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ChemicalDetailFullResponse: the required field `cichemId` is missing."))
      }
      # check the required field `casrn`
      if (!is.null(input_json$`casrn`)) {
        if (!(is.character(input_json$`casrn`) && length(input_json$`casrn`) == 1)) {
          stop(paste("Error! Invalid data for `casrn`. Must be a string:", input_json$`casrn`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ChemicalDetailFullResponse: the required field `casrn` is missing."))
      }
      # check the required field `dtxsid`
      if (!is.null(input_json$`dtxsid`)) {
        if (!(is.character(input_json$`dtxsid`) && length(input_json$`dtxsid`) == 1)) {
          stop(paste("Error! Invalid data for `dtxsid`. Must be a string:", input_json$`dtxsid`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ChemicalDetailFullResponse: the required field `dtxsid` is missing."))
      }
      # check the required field `exportDate`
      if (!is.null(input_json$`exportDate`)) {
        if (!(is.character(input_json$`exportDate`) && length(input_json$`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", input_json$`exportDate`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ChemicalDetailFullResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ChemicalDetailFullResponse: the required field `dataVersion` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of ChemicalDetailFullResponse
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

      # check if the required `dtxsid` is null
      if (is.null(self$`dtxsid`)) {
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

      # check if the required `cichemId` is null
      if (is.null(self$`cichemId`)) {
        invalid_fields["cichemId"] <- "Non-nullable required field `cichemId` cannot be null."
      }

      # check if the required `casrn` is null
      if (is.null(self$`casrn`)) {
        invalid_fields["casrn"] <- "Non-nullable required field `casrn` cannot be null."
      }

      # check if the required `dtxsid` is null
      if (is.null(self$`dtxsid`)) {
        invalid_fields["dtxsid"] <- "Non-nullable required field `dtxsid` cannot be null."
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
# ChemicalDetailFullResponse$unlock()
#
## Below is an example to define the print function
# ChemicalDetailFullResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# ChemicalDetailFullResponse$lock()

