#' Create a new BioactivityAssayListNavigatorPotencyTissueResponse
#'
#' @description
#' Compact potency-by-tissue navigator view: representative-sample, high-confidence active hits (hitc >= 0.9) with AC50/cytotoxicity potency and their log10 values.
#'
#' @docType class
#' @title BioactivityAssayListNavigatorPotencyTissueResponse
#' @description BioactivityAssayListNavigatorPotencyTissueResponse Class
#' @format An \code{R6Class} generator object
#' @field cichemId CIChem checksum chemical identifier used to join to CIRI chemical records character
#' @field tissue Tissue of origin for the assay system character [optional]
#' @field assayComponentEndpointName Name of the assay component endpoint (aeid) character [optional]
#' @field ac50 Half-maximal activity concentration, AC50 (uM) numeric [optional]
#' @field log10Ac50 Log10 of the AC50 concentration numeric [optional]
#' @field cytotoxMedianUm Cytotoxicity burst median concentration (uM) numeric [optional]
#' @field log10CytotoxMedianUm Log10 of the median cytotoxicity burst concentration numeric [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
BioactivityAssayListNavigatorPotencyTissueResponse <- R6::R6Class(
  "BioactivityAssayListNavigatorPotencyTissueResponse",
  public = list(
    `cichemId` = NULL,
    `tissue` = NULL,
    `assayComponentEndpointName` = NULL,
    `ac50` = NULL,
    `log10Ac50` = NULL,
    `cytotoxMedianUm` = NULL,
    `log10CytotoxMedianUm` = NULL,

    #' @description
    #' Initialize a new BioactivityAssayListNavigatorPotencyTissueResponse class.
    #'
    #' @param cichemId CIChem checksum chemical identifier used to join to CIRI chemical records
    #' @param tissue Tissue of origin for the assay system
    #' @param assayComponentEndpointName Name of the assay component endpoint (aeid)
    #' @param ac50 Half-maximal activity concentration, AC50 (uM)
    #' @param log10Ac50 Log10 of the AC50 concentration
    #' @param cytotoxMedianUm Cytotoxicity burst median concentration (uM)
    #' @param log10CytotoxMedianUm Log10 of the median cytotoxicity burst concentration
    #' @param ... Other optional arguments.
    initialize = function(`cichemId`, `tissue` = NULL, `assayComponentEndpointName` = NULL, `ac50` = NULL, `log10Ac50` = NULL, `cytotoxMedianUm` = NULL, `log10CytotoxMedianUm` = NULL, ...) {
      if (!missing(`cichemId`)) {
        if (!(is.character(`cichemId`) && length(`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", `cichemId`))
        }
        self$`cichemId` <- `cichemId`
      }
      if (!is.null(`tissue`)) {
        if (!(is.character(`tissue`) && length(`tissue`) == 1)) {
          stop(paste("Error! Invalid data for `tissue`. Must be a string:", `tissue`))
        }
        self$`tissue` <- `tissue`
      }
      if (!is.null(`assayComponentEndpointName`)) {
        if (!(is.character(`assayComponentEndpointName`) && length(`assayComponentEndpointName`) == 1)) {
          stop(paste("Error! Invalid data for `assayComponentEndpointName`. Must be a string:", `assayComponentEndpointName`))
        }
        self$`assayComponentEndpointName` <- `assayComponentEndpointName`
      }
      if (!is.null(`ac50`)) {
        self$`ac50` <- `ac50`
      }
      if (!is.null(`log10Ac50`)) {
        self$`log10Ac50` <- `log10Ac50`
      }
      if (!is.null(`cytotoxMedianUm`)) {
        self$`cytotoxMedianUm` <- `cytotoxMedianUm`
      }
      if (!is.null(`log10CytotoxMedianUm`)) {
        self$`log10CytotoxMedianUm` <- `log10CytotoxMedianUm`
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
    #' @return BioactivityAssayListNavigatorPotencyTissueResponse as a base R list.
    #' @examples
    #' # convert array of BioactivityAssayListNavigatorPotencyTissueResponse (x) to a data frame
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
    #' Convert BioactivityAssayListNavigatorPotencyTissueResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      BioactivityAssayListNavigatorPotencyTissueResponseObject <- list()
      if (!is.null(self$`cichemId`)) {
        BioactivityAssayListNavigatorPotencyTissueResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`tissue`)) {
        BioactivityAssayListNavigatorPotencyTissueResponseObject[["tissue"]] <-
          self$`tissue`
      }
      if (!is.null(self$`assayComponentEndpointName`)) {
        BioactivityAssayListNavigatorPotencyTissueResponseObject[["assayComponentEndpointName"]] <-
          self$`assayComponentEndpointName`
      }
      if (!is.null(self$`ac50`)) {
        BioactivityAssayListNavigatorPotencyTissueResponseObject[["ac50"]] <-
          self$`ac50`
      }
      if (!is.null(self$`log10Ac50`)) {
        BioactivityAssayListNavigatorPotencyTissueResponseObject[["log10Ac50"]] <-
          self$`log10Ac50`
      }
      if (!is.null(self$`cytotoxMedianUm`)) {
        BioactivityAssayListNavigatorPotencyTissueResponseObject[["cytotoxMedianUm"]] <-
          self$`cytotoxMedianUm`
      }
      if (!is.null(self$`log10CytotoxMedianUm`)) {
        BioactivityAssayListNavigatorPotencyTissueResponseObject[["log10CytotoxMedianUm"]] <-
          self$`log10CytotoxMedianUm`
      }
      return(BioactivityAssayListNavigatorPotencyTissueResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of BioactivityAssayListNavigatorPotencyTissueResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of BioactivityAssayListNavigatorPotencyTissueResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`cichemId`)) {
        self$`cichemId` <- this_object$`cichemId`
      }
      if (!is.null(this_object$`tissue`)) {
        self$`tissue` <- this_object$`tissue`
      }
      if (!is.null(this_object$`assayComponentEndpointName`)) {
        self$`assayComponentEndpointName` <- this_object$`assayComponentEndpointName`
      }
      if (!is.null(this_object$`ac50`)) {
        self$`ac50` <- this_object$`ac50`
      }
      if (!is.null(this_object$`log10Ac50`)) {
        self$`log10Ac50` <- this_object$`log10Ac50`
      }
      if (!is.null(this_object$`cytotoxMedianUm`)) {
        self$`cytotoxMedianUm` <- this_object$`cytotoxMedianUm`
      }
      if (!is.null(this_object$`log10CytotoxMedianUm`)) {
        self$`log10CytotoxMedianUm` <- this_object$`log10CytotoxMedianUm`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return BioactivityAssayListNavigatorPotencyTissueResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of BioactivityAssayListNavigatorPotencyTissueResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of BioactivityAssayListNavigatorPotencyTissueResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`cichemId` <- this_object$`cichemId`
      self$`tissue` <- this_object$`tissue`
      self$`assayComponentEndpointName` <- this_object$`assayComponentEndpointName`
      self$`ac50` <- this_object$`ac50`
      self$`log10Ac50` <- this_object$`log10Ac50`
      self$`cytotoxMedianUm` <- this_object$`cytotoxMedianUm`
      self$`log10CytotoxMedianUm` <- this_object$`log10CytotoxMedianUm`
      self
    },

    #' @description
    #' Validate JSON input with respect to BioactivityAssayListNavigatorPotencyTissueResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for BioactivityAssayListNavigatorPotencyTissueResponse: the required field `cichemId` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of BioactivityAssayListNavigatorPotencyTissueResponse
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
# BioactivityAssayListNavigatorPotencyTissueResponse$unlock()
#
## Below is an example to define the print function
# BioactivityAssayListNavigatorPotencyTissueResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# BioactivityAssayListNavigatorPotencyTissueResponse$lock()

