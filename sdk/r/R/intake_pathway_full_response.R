#' Create a new IntakePathwayFullResponse
#'
#' @description
#' Predicted exposure pathway probabilities from the SEEM framework for chemicals
#'
#' @docType class
#' @title IntakePathwayFullResponse
#' @description IntakePathwayFullResponse Class
#' @format An \code{R6Class} generator object
#' @field id Table primary key integer
#' @field dtxsid EPA DSSTox Substance Identifier character
#' @field cichemId Chemical Insights Chemical Identifier character
#' @field probabilityDietary Probability of dietary pathway from SEEM framework character [optional]
#' @field probabilityResidential Probability of residential/consumer pathway from SEEM framework character [optional]
#' @field probabilityFfpesticide Probability of far field pesticide pathway from SEEM framework character [optional]
#' @field probabilityIndustrial Probability of industrial pathway from SEEM framework character [optional]
#' @field reference Publication associated with prediction character [optional]
#' @field doi DOI of publication character [optional]
#' @field exportDate Date exported from database character
#' @field dataVersion Database version character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
IntakePathwayFullResponse <- R6::R6Class(
  "IntakePathwayFullResponse",
  public = list(
    `id` = NULL,
    `dtxsid` = NULL,
    `cichemId` = NULL,
    `probabilityDietary` = NULL,
    `probabilityResidential` = NULL,
    `probabilityFfpesticide` = NULL,
    `probabilityIndustrial` = NULL,
    `reference` = NULL,
    `doi` = NULL,
    `exportDate` = NULL,
    `dataVersion` = NULL,

    #' @description
    #' Initialize a new IntakePathwayFullResponse class.
    #'
    #' @param id Table primary key
    #' @param dtxsid EPA DSSTox Substance Identifier
    #' @param cichemId Chemical Insights Chemical Identifier
    #' @param exportDate Date exported from database
    #' @param dataVersion Database version
    #' @param probabilityDietary Probability of dietary pathway from SEEM framework
    #' @param probabilityResidential Probability of residential/consumer pathway from SEEM framework
    #' @param probabilityFfpesticide Probability of far field pesticide pathway from SEEM framework
    #' @param probabilityIndustrial Probability of industrial pathway from SEEM framework
    #' @param reference Publication associated with prediction
    #' @param doi DOI of publication
    #' @param ... Other optional arguments.
    initialize = function(`id`, `dtxsid`, `cichemId`, `exportDate`, `dataVersion`, `probabilityDietary` = NULL, `probabilityResidential` = NULL, `probabilityFfpesticide` = NULL, `probabilityIndustrial` = NULL, `reference` = NULL, `doi` = NULL, ...) {
      if (!missing(`id`)) {
        if (!(is.numeric(`id`) && length(`id`) == 1)) {
          stop(paste("Error! Invalid data for `id`. Must be an integer:", `id`))
        }
        self$`id` <- `id`
      }
      if (!missing(`dtxsid`)) {
        if (!(is.character(`dtxsid`) && length(`dtxsid`) == 1)) {
          stop(paste("Error! Invalid data for `dtxsid`. Must be a string:", `dtxsid`))
        }
        self$`dtxsid` <- `dtxsid`
      }
      if (!missing(`cichemId`)) {
        if (!(is.character(`cichemId`) && length(`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", `cichemId`))
        }
        self$`cichemId` <- `cichemId`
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
      if (!is.null(`probabilityDietary`)) {
        if (!(is.character(`probabilityDietary`) && length(`probabilityDietary`) == 1)) {
          stop(paste("Error! Invalid data for `probabilityDietary`. Must be a string:", `probabilityDietary`))
        }
        self$`probabilityDietary` <- `probabilityDietary`
      }
      if (!is.null(`probabilityResidential`)) {
        if (!(is.character(`probabilityResidential`) && length(`probabilityResidential`) == 1)) {
          stop(paste("Error! Invalid data for `probabilityResidential`. Must be a string:", `probabilityResidential`))
        }
        self$`probabilityResidential` <- `probabilityResidential`
      }
      if (!is.null(`probabilityFfpesticide`)) {
        if (!(is.character(`probabilityFfpesticide`) && length(`probabilityFfpesticide`) == 1)) {
          stop(paste("Error! Invalid data for `probabilityFfpesticide`. Must be a string:", `probabilityFfpesticide`))
        }
        self$`probabilityFfpesticide` <- `probabilityFfpesticide`
      }
      if (!is.null(`probabilityIndustrial`)) {
        if (!(is.character(`probabilityIndustrial`) && length(`probabilityIndustrial`) == 1)) {
          stop(paste("Error! Invalid data for `probabilityIndustrial`. Must be a string:", `probabilityIndustrial`))
        }
        self$`probabilityIndustrial` <- `probabilityIndustrial`
      }
      if (!is.null(`reference`)) {
        if (!(is.character(`reference`) && length(`reference`) == 1)) {
          stop(paste("Error! Invalid data for `reference`. Must be a string:", `reference`))
        }
        self$`reference` <- `reference`
      }
      if (!is.null(`doi`)) {
        if (!(is.character(`doi`) && length(`doi`) == 1)) {
          stop(paste("Error! Invalid data for `doi`. Must be a string:", `doi`))
        }
        self$`doi` <- `doi`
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
    #' @return IntakePathwayFullResponse as a base R list.
    #' @examples
    #' # convert array of IntakePathwayFullResponse (x) to a data frame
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
    #' Convert IntakePathwayFullResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      IntakePathwayFullResponseObject <- list()
      if (!is.null(self$`id`)) {
        IntakePathwayFullResponseObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`dtxsid`)) {
        IntakePathwayFullResponseObject[["dtxsid"]] <-
          self$`dtxsid`
      }
      if (!is.null(self$`cichemId`)) {
        IntakePathwayFullResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`probabilityDietary`)) {
        IntakePathwayFullResponseObject[["probabilityDietary"]] <-
          self$`probabilityDietary`
      }
      if (!is.null(self$`probabilityResidential`)) {
        IntakePathwayFullResponseObject[["probabilityResidential"]] <-
          self$`probabilityResidential`
      }
      if (!is.null(self$`probabilityFfpesticide`)) {
        IntakePathwayFullResponseObject[["probabilityFfpesticide"]] <-
          self$`probabilityFfpesticide`
      }
      if (!is.null(self$`probabilityIndustrial`)) {
        IntakePathwayFullResponseObject[["probabilityIndustrial"]] <-
          self$`probabilityIndustrial`
      }
      if (!is.null(self$`reference`)) {
        IntakePathwayFullResponseObject[["reference"]] <-
          self$`reference`
      }
      if (!is.null(self$`doi`)) {
        IntakePathwayFullResponseObject[["doi"]] <-
          self$`doi`
      }
      if (!is.null(self$`exportDate`)) {
        IntakePathwayFullResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        IntakePathwayFullResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      return(IntakePathwayFullResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of IntakePathwayFullResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of IntakePathwayFullResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`dtxsid`)) {
        self$`dtxsid` <- this_object$`dtxsid`
      }
      if (!is.null(this_object$`cichemId`)) {
        self$`cichemId` <- this_object$`cichemId`
      }
      if (!is.null(this_object$`probabilityDietary`)) {
        self$`probabilityDietary` <- this_object$`probabilityDietary`
      }
      if (!is.null(this_object$`probabilityResidential`)) {
        self$`probabilityResidential` <- this_object$`probabilityResidential`
      }
      if (!is.null(this_object$`probabilityFfpesticide`)) {
        self$`probabilityFfpesticide` <- this_object$`probabilityFfpesticide`
      }
      if (!is.null(this_object$`probabilityIndustrial`)) {
        self$`probabilityIndustrial` <- this_object$`probabilityIndustrial`
      }
      if (!is.null(this_object$`reference`)) {
        self$`reference` <- this_object$`reference`
      }
      if (!is.null(this_object$`doi`)) {
        self$`doi` <- this_object$`doi`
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
    #' @return IntakePathwayFullResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of IntakePathwayFullResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of IntakePathwayFullResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`dtxsid` <- this_object$`dtxsid`
      self$`cichemId` <- this_object$`cichemId`
      self$`probabilityDietary` <- this_object$`probabilityDietary`
      self$`probabilityResidential` <- this_object$`probabilityResidential`
      self$`probabilityFfpesticide` <- this_object$`probabilityFfpesticide`
      self$`probabilityIndustrial` <- this_object$`probabilityIndustrial`
      self$`reference` <- this_object$`reference`
      self$`doi` <- this_object$`doi`
      self$`exportDate` <- this_object$`exportDate`
      self$`dataVersion` <- this_object$`dataVersion`
      self
    },

    #' @description
    #' Validate JSON input with respect to IntakePathwayFullResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for IntakePathwayFullResponse: the required field `id` is missing."))
      }
      # check the required field `dtxsid`
      if (!is.null(input_json$`dtxsid`)) {
        if (!(is.character(input_json$`dtxsid`) && length(input_json$`dtxsid`) == 1)) {
          stop(paste("Error! Invalid data for `dtxsid`. Must be a string:", input_json$`dtxsid`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for IntakePathwayFullResponse: the required field `dtxsid` is missing."))
      }
      # check the required field `cichemId`
      if (!is.null(input_json$`cichemId`)) {
        if (!(is.character(input_json$`cichemId`) && length(input_json$`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", input_json$`cichemId`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for IntakePathwayFullResponse: the required field `cichemId` is missing."))
      }
      # check the required field `exportDate`
      if (!is.null(input_json$`exportDate`)) {
        if (!(is.character(input_json$`exportDate`) && length(input_json$`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", input_json$`exportDate`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for IntakePathwayFullResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for IntakePathwayFullResponse: the required field `dataVersion` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of IntakePathwayFullResponse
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

      # check if the required `dtxsid` is null
      if (is.null(self$`dtxsid`)) {
        return(FALSE)
      }

      # check if the required `cichemId` is null
      if (is.null(self$`cichemId`)) {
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

      # check if the required `dtxsid` is null
      if (is.null(self$`dtxsid`)) {
        invalid_fields["dtxsid"] <- "Non-nullable required field `dtxsid` cannot be null."
      }

      # check if the required `cichemId` is null
      if (is.null(self$`cichemId`)) {
        invalid_fields["cichemId"] <- "Non-nullable required field `cichemId` cannot be null."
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
# IntakePathwayFullResponse$unlock()
#
## Below is an example to define the print function
# IntakePathwayFullResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# IntakePathwayFullResponse$lock()

