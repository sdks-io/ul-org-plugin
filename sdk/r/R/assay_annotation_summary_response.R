#' Create a new AssayAnnotationSummaryResponse
#'
#' @description
#' Per-endpoint (aeid) assay-design annotations: assay/source/target/gene metadata.
#'
#' @docType class
#' @title AssayAnnotationSummaryResponse
#' @description AssayAnnotationSummaryResponse Class
#' @format An \code{R6Class} generator object
#' @field id Surrogate bigint row key for this materialized view (ROW_NUMBER) integer
#' @field aeid invitrodb assay endpoint id (aeid) integer [optional]
#' @field assayComponentEndpointName Name of the assay component endpoint (aeid) character [optional]
#' @field intendedTargetFamily Intended target family of the assay (e.g. nuclear receptor) character [optional]
#' @field assayName Human-readable assay name character [optional]
#' @field assayDesc Assay description text character [optional]
#' @field timepointHr Assay readout timepoint in hours numeric [optional]
#' @field ncbiTaxonId NCBI taxonomy id of the assay organism integer [optional]
#' @field organism Source organism of the assay biological system character [optional]
#' @field tissue Tissue of origin for the assay system character [optional]
#' @field cellFormat Cell format of the assay (e.g. cell line, primary cells, cell-free) character [optional]
#' @field cellShortName Short name of the cell line or cell type used character [optional]
#' @field assaySourceName Assay source or vendor name (e.g. ATG, NVS, BSK) character [optional]
#' @field assayListNames Assay collections (lists) containing this endpoint (semicolon list) character [optional]
#' @field officialSymbolCollapsed Official gene symbols for the assay targets (semicolon list) character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
AssayAnnotationSummaryResponse <- R6::R6Class(
  "AssayAnnotationSummaryResponse",
  public = list(
    `id` = NULL,
    `aeid` = NULL,
    `assayComponentEndpointName` = NULL,
    `intendedTargetFamily` = NULL,
    `assayName` = NULL,
    `assayDesc` = NULL,
    `timepointHr` = NULL,
    `ncbiTaxonId` = NULL,
    `organism` = NULL,
    `tissue` = NULL,
    `cellFormat` = NULL,
    `cellShortName` = NULL,
    `assaySourceName` = NULL,
    `assayListNames` = NULL,
    `officialSymbolCollapsed` = NULL,

    #' @description
    #' Initialize a new AssayAnnotationSummaryResponse class.
    #'
    #' @param id Surrogate bigint row key for this materialized view (ROW_NUMBER)
    #' @param aeid invitrodb assay endpoint id (aeid)
    #' @param assayComponentEndpointName Name of the assay component endpoint (aeid)
    #' @param intendedTargetFamily Intended target family of the assay (e.g. nuclear receptor)
    #' @param assayName Human-readable assay name
    #' @param assayDesc Assay description text
    #' @param timepointHr Assay readout timepoint in hours
    #' @param ncbiTaxonId NCBI taxonomy id of the assay organism
    #' @param organism Source organism of the assay biological system
    #' @param tissue Tissue of origin for the assay system
    #' @param cellFormat Cell format of the assay (e.g. cell line, primary cells, cell-free)
    #' @param cellShortName Short name of the cell line or cell type used
    #' @param assaySourceName Assay source or vendor name (e.g. ATG, NVS, BSK)
    #' @param assayListNames Assay collections (lists) containing this endpoint (semicolon list)
    #' @param officialSymbolCollapsed Official gene symbols for the assay targets (semicolon list)
    #' @param ... Other optional arguments.
    initialize = function(`id`, `aeid` = NULL, `assayComponentEndpointName` = NULL, `intendedTargetFamily` = NULL, `assayName` = NULL, `assayDesc` = NULL, `timepointHr` = NULL, `ncbiTaxonId` = NULL, `organism` = NULL, `tissue` = NULL, `cellFormat` = NULL, `cellShortName` = NULL, `assaySourceName` = NULL, `assayListNames` = NULL, `officialSymbolCollapsed` = NULL, ...) {
      if (!missing(`id`)) {
        if (!(is.numeric(`id`) && length(`id`) == 1)) {
          stop(paste("Error! Invalid data for `id`. Must be an integer:", `id`))
        }
        self$`id` <- `id`
      }
      if (!is.null(`aeid`)) {
        if (!(is.numeric(`aeid`) && length(`aeid`) == 1)) {
          stop(paste("Error! Invalid data for `aeid`. Must be an integer:", `aeid`))
        }
        self$`aeid` <- `aeid`
      }
      if (!is.null(`assayComponentEndpointName`)) {
        if (!(is.character(`assayComponentEndpointName`) && length(`assayComponentEndpointName`) == 1)) {
          stop(paste("Error! Invalid data for `assayComponentEndpointName`. Must be a string:", `assayComponentEndpointName`))
        }
        self$`assayComponentEndpointName` <- `assayComponentEndpointName`
      }
      if (!is.null(`intendedTargetFamily`)) {
        if (!(is.character(`intendedTargetFamily`) && length(`intendedTargetFamily`) == 1)) {
          stop(paste("Error! Invalid data for `intendedTargetFamily`. Must be a string:", `intendedTargetFamily`))
        }
        self$`intendedTargetFamily` <- `intendedTargetFamily`
      }
      if (!is.null(`assayName`)) {
        if (!(is.character(`assayName`) && length(`assayName`) == 1)) {
          stop(paste("Error! Invalid data for `assayName`. Must be a string:", `assayName`))
        }
        self$`assayName` <- `assayName`
      }
      if (!is.null(`assayDesc`)) {
        if (!(is.character(`assayDesc`) && length(`assayDesc`) == 1)) {
          stop(paste("Error! Invalid data for `assayDesc`. Must be a string:", `assayDesc`))
        }
        self$`assayDesc` <- `assayDesc`
      }
      if (!is.null(`timepointHr`)) {
        self$`timepointHr` <- `timepointHr`
      }
      if (!is.null(`ncbiTaxonId`)) {
        if (!(is.numeric(`ncbiTaxonId`) && length(`ncbiTaxonId`) == 1)) {
          stop(paste("Error! Invalid data for `ncbiTaxonId`. Must be an integer:", `ncbiTaxonId`))
        }
        self$`ncbiTaxonId` <- `ncbiTaxonId`
      }
      if (!is.null(`organism`)) {
        if (!(is.character(`organism`) && length(`organism`) == 1)) {
          stop(paste("Error! Invalid data for `organism`. Must be a string:", `organism`))
        }
        self$`organism` <- `organism`
      }
      if (!is.null(`tissue`)) {
        if (!(is.character(`tissue`) && length(`tissue`) == 1)) {
          stop(paste("Error! Invalid data for `tissue`. Must be a string:", `tissue`))
        }
        self$`tissue` <- `tissue`
      }
      if (!is.null(`cellFormat`)) {
        if (!(is.character(`cellFormat`) && length(`cellFormat`) == 1)) {
          stop(paste("Error! Invalid data for `cellFormat`. Must be a string:", `cellFormat`))
        }
        self$`cellFormat` <- `cellFormat`
      }
      if (!is.null(`cellShortName`)) {
        if (!(is.character(`cellShortName`) && length(`cellShortName`) == 1)) {
          stop(paste("Error! Invalid data for `cellShortName`. Must be a string:", `cellShortName`))
        }
        self$`cellShortName` <- `cellShortName`
      }
      if (!is.null(`assaySourceName`)) {
        if (!(is.character(`assaySourceName`) && length(`assaySourceName`) == 1)) {
          stop(paste("Error! Invalid data for `assaySourceName`. Must be a string:", `assaySourceName`))
        }
        self$`assaySourceName` <- `assaySourceName`
      }
      if (!is.null(`assayListNames`)) {
        if (!(is.character(`assayListNames`) && length(`assayListNames`) == 1)) {
          stop(paste("Error! Invalid data for `assayListNames`. Must be a string:", `assayListNames`))
        }
        self$`assayListNames` <- `assayListNames`
      }
      if (!is.null(`officialSymbolCollapsed`)) {
        if (!(is.character(`officialSymbolCollapsed`) && length(`officialSymbolCollapsed`) == 1)) {
          stop(paste("Error! Invalid data for `officialSymbolCollapsed`. Must be a string:", `officialSymbolCollapsed`))
        }
        self$`officialSymbolCollapsed` <- `officialSymbolCollapsed`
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
    #' @return AssayAnnotationSummaryResponse as a base R list.
    #' @examples
    #' # convert array of AssayAnnotationSummaryResponse (x) to a data frame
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
    #' Convert AssayAnnotationSummaryResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      AssayAnnotationSummaryResponseObject <- list()
      if (!is.null(self$`id`)) {
        AssayAnnotationSummaryResponseObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`aeid`)) {
        AssayAnnotationSummaryResponseObject[["aeid"]] <-
          self$`aeid`
      }
      if (!is.null(self$`assayComponentEndpointName`)) {
        AssayAnnotationSummaryResponseObject[["assayComponentEndpointName"]] <-
          self$`assayComponentEndpointName`
      }
      if (!is.null(self$`intendedTargetFamily`)) {
        AssayAnnotationSummaryResponseObject[["intendedTargetFamily"]] <-
          self$`intendedTargetFamily`
      }
      if (!is.null(self$`assayName`)) {
        AssayAnnotationSummaryResponseObject[["assayName"]] <-
          self$`assayName`
      }
      if (!is.null(self$`assayDesc`)) {
        AssayAnnotationSummaryResponseObject[["assayDesc"]] <-
          self$`assayDesc`
      }
      if (!is.null(self$`timepointHr`)) {
        AssayAnnotationSummaryResponseObject[["timepointHr"]] <-
          self$`timepointHr`
      }
      if (!is.null(self$`ncbiTaxonId`)) {
        AssayAnnotationSummaryResponseObject[["ncbiTaxonId"]] <-
          self$`ncbiTaxonId`
      }
      if (!is.null(self$`organism`)) {
        AssayAnnotationSummaryResponseObject[["organism"]] <-
          self$`organism`
      }
      if (!is.null(self$`tissue`)) {
        AssayAnnotationSummaryResponseObject[["tissue"]] <-
          self$`tissue`
      }
      if (!is.null(self$`cellFormat`)) {
        AssayAnnotationSummaryResponseObject[["cellFormat"]] <-
          self$`cellFormat`
      }
      if (!is.null(self$`cellShortName`)) {
        AssayAnnotationSummaryResponseObject[["cellShortName"]] <-
          self$`cellShortName`
      }
      if (!is.null(self$`assaySourceName`)) {
        AssayAnnotationSummaryResponseObject[["assaySourceName"]] <-
          self$`assaySourceName`
      }
      if (!is.null(self$`assayListNames`)) {
        AssayAnnotationSummaryResponseObject[["assayListNames"]] <-
          self$`assayListNames`
      }
      if (!is.null(self$`officialSymbolCollapsed`)) {
        AssayAnnotationSummaryResponseObject[["officialSymbolCollapsed"]] <-
          self$`officialSymbolCollapsed`
      }
      return(AssayAnnotationSummaryResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of AssayAnnotationSummaryResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of AssayAnnotationSummaryResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`aeid`)) {
        self$`aeid` <- this_object$`aeid`
      }
      if (!is.null(this_object$`assayComponentEndpointName`)) {
        self$`assayComponentEndpointName` <- this_object$`assayComponentEndpointName`
      }
      if (!is.null(this_object$`intendedTargetFamily`)) {
        self$`intendedTargetFamily` <- this_object$`intendedTargetFamily`
      }
      if (!is.null(this_object$`assayName`)) {
        self$`assayName` <- this_object$`assayName`
      }
      if (!is.null(this_object$`assayDesc`)) {
        self$`assayDesc` <- this_object$`assayDesc`
      }
      if (!is.null(this_object$`timepointHr`)) {
        self$`timepointHr` <- this_object$`timepointHr`
      }
      if (!is.null(this_object$`ncbiTaxonId`)) {
        self$`ncbiTaxonId` <- this_object$`ncbiTaxonId`
      }
      if (!is.null(this_object$`organism`)) {
        self$`organism` <- this_object$`organism`
      }
      if (!is.null(this_object$`tissue`)) {
        self$`tissue` <- this_object$`tissue`
      }
      if (!is.null(this_object$`cellFormat`)) {
        self$`cellFormat` <- this_object$`cellFormat`
      }
      if (!is.null(this_object$`cellShortName`)) {
        self$`cellShortName` <- this_object$`cellShortName`
      }
      if (!is.null(this_object$`assaySourceName`)) {
        self$`assaySourceName` <- this_object$`assaySourceName`
      }
      if (!is.null(this_object$`assayListNames`)) {
        self$`assayListNames` <- this_object$`assayListNames`
      }
      if (!is.null(this_object$`officialSymbolCollapsed`)) {
        self$`officialSymbolCollapsed` <- this_object$`officialSymbolCollapsed`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return AssayAnnotationSummaryResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of AssayAnnotationSummaryResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of AssayAnnotationSummaryResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`aeid` <- this_object$`aeid`
      self$`assayComponentEndpointName` <- this_object$`assayComponentEndpointName`
      self$`intendedTargetFamily` <- this_object$`intendedTargetFamily`
      self$`assayName` <- this_object$`assayName`
      self$`assayDesc` <- this_object$`assayDesc`
      self$`timepointHr` <- this_object$`timepointHr`
      self$`ncbiTaxonId` <- this_object$`ncbiTaxonId`
      self$`organism` <- this_object$`organism`
      self$`tissue` <- this_object$`tissue`
      self$`cellFormat` <- this_object$`cellFormat`
      self$`cellShortName` <- this_object$`cellShortName`
      self$`assaySourceName` <- this_object$`assaySourceName`
      self$`assayListNames` <- this_object$`assayListNames`
      self$`officialSymbolCollapsed` <- this_object$`officialSymbolCollapsed`
      self
    },

    #' @description
    #' Validate JSON input with respect to AssayAnnotationSummaryResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for AssayAnnotationSummaryResponse: the required field `id` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of AssayAnnotationSummaryResponse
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
# AssayAnnotationSummaryResponse$unlock()
#
## Below is an example to define the print function
# AssayAnnotationSummaryResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# AssayAnnotationSummaryResponse$lock()

