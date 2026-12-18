#' Create a new IntakePredictionSeem3ConsensusPathTilesResponse
#'
#' @description
#' IntakePredictionSeem3ConsensusPathTilesResponse Class
#'
#' @docType class
#' @title IntakePredictionSeem3ConsensusPathTilesResponse
#' @description IntakePredictionSeem3ConsensusPathTilesResponse Class
#' @format An \code{R6Class} generator object
#' @field cichemId Chemical Insights Chemical Identifier character
#' @field probabilityDietary Probability of dietary pathway from SEEM framework, rounded to two decimal places numeric [optional]
#' @field probabilityResidential Probability of residential/consumer pathway from SEEM framework, rounded to two decimal places numeric [optional]
#' @field probabilityFfpesticide Probability of far field pesticide pathway from SEEM framework, rounded to two decimal places numeric [optional]
#' @field probabilityIndustrial Probability of industrial pathway from SEEM framework, rounded to two decimal places numeric [optional]
#' @field inSeemAd Chemical within SEEM domain; null when no matching SEEM3-Consensus prediction exists character [optional]
#' @field projection  character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
IntakePredictionSeem3ConsensusPathTilesResponse <- R6::R6Class(
  "IntakePredictionSeem3ConsensusPathTilesResponse",
  public = list(
    `cichemId` = NULL,
    `probabilityDietary` = NULL,
    `probabilityResidential` = NULL,
    `probabilityFfpesticide` = NULL,
    `probabilityIndustrial` = NULL,
    `inSeemAd` = NULL,
    `projection` = NULL,

    #' @description
    #' Initialize a new IntakePredictionSeem3ConsensusPathTilesResponse class.
    #'
    #' @param cichemId Chemical Insights Chemical Identifier
    #' @param projection projection
    #' @param probabilityDietary Probability of dietary pathway from SEEM framework, rounded to two decimal places
    #' @param probabilityResidential Probability of residential/consumer pathway from SEEM framework, rounded to two decimal places
    #' @param probabilityFfpesticide Probability of far field pesticide pathway from SEEM framework, rounded to two decimal places
    #' @param probabilityIndustrial Probability of industrial pathway from SEEM framework, rounded to two decimal places
    #' @param inSeemAd Chemical within SEEM domain; null when no matching SEEM3-Consensus prediction exists
    #' @param ... Other optional arguments.
    initialize = function(`cichemId`, `projection`, `probabilityDietary` = NULL, `probabilityResidential` = NULL, `probabilityFfpesticide` = NULL, `probabilityIndustrial` = NULL, `inSeemAd` = NULL, ...) {
      if (!missing(`cichemId`)) {
        if (!(is.character(`cichemId`) && length(`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", `cichemId`))
        }
        self$`cichemId` <- `cichemId`
      }
      if (!missing(`projection`)) {
        if (!(`projection` %in% c("seem3-consensus-path-tiles"))) {
          stop(paste("Error! \"", `projection`, "\" cannot be assigned to `projection`. Must be \"seem3-consensus-path-tiles\".", sep = ""))
        }
        if (!(is.character(`projection`) && length(`projection`) == 1)) {
          stop(paste("Error! Invalid data for `projection`. Must be a string:", `projection`))
        }
        self$`projection` <- `projection`
      }
      if (!is.null(`probabilityDietary`)) {
        self$`probabilityDietary` <- `probabilityDietary`
      }
      if (!is.null(`probabilityResidential`)) {
        self$`probabilityResidential` <- `probabilityResidential`
      }
      if (!is.null(`probabilityFfpesticide`)) {
        self$`probabilityFfpesticide` <- `probabilityFfpesticide`
      }
      if (!is.null(`probabilityIndustrial`)) {
        self$`probabilityIndustrial` <- `probabilityIndustrial`
      }
      if (!is.null(`inSeemAd`)) {
        if (!(is.logical(`inSeemAd`) && length(`inSeemAd`) == 1)) {
          stop(paste("Error! Invalid data for `inSeemAd`. Must be a boolean:", `inSeemAd`))
        }
        self$`inSeemAd` <- `inSeemAd`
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
    #' @return IntakePredictionSeem3ConsensusPathTilesResponse as a base R list.
    #' @examples
    #' # convert array of IntakePredictionSeem3ConsensusPathTilesResponse (x) to a data frame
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
    #' Convert IntakePredictionSeem3ConsensusPathTilesResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      IntakePredictionSeem3ConsensusPathTilesResponseObject <- list()
      if (!is.null(self$`cichemId`)) {
        IntakePredictionSeem3ConsensusPathTilesResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`probabilityDietary`)) {
        IntakePredictionSeem3ConsensusPathTilesResponseObject[["probabilityDietary"]] <-
          self$`probabilityDietary`
      }
      if (!is.null(self$`probabilityResidential`)) {
        IntakePredictionSeem3ConsensusPathTilesResponseObject[["probabilityResidential"]] <-
          self$`probabilityResidential`
      }
      if (!is.null(self$`probabilityFfpesticide`)) {
        IntakePredictionSeem3ConsensusPathTilesResponseObject[["probabilityFfpesticide"]] <-
          self$`probabilityFfpesticide`
      }
      if (!is.null(self$`probabilityIndustrial`)) {
        IntakePredictionSeem3ConsensusPathTilesResponseObject[["probabilityIndustrial"]] <-
          self$`probabilityIndustrial`
      }
      if (!is.null(self$`inSeemAd`)) {
        IntakePredictionSeem3ConsensusPathTilesResponseObject[["inSeemAd"]] <-
          self$`inSeemAd`
      }
      if (!is.null(self$`projection`)) {
        IntakePredictionSeem3ConsensusPathTilesResponseObject[["projection"]] <-
          self$`projection`
      }
      return(IntakePredictionSeem3ConsensusPathTilesResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of IntakePredictionSeem3ConsensusPathTilesResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of IntakePredictionSeem3ConsensusPathTilesResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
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
      if (!is.null(this_object$`inSeemAd`)) {
        self$`inSeemAd` <- this_object$`inSeemAd`
      }
      if (!is.null(this_object$`projection`)) {
        if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("seem3-consensus-path-tiles"))) {
          stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"seem3-consensus-path-tiles\".", sep = ""))
        }
        self$`projection` <- this_object$`projection`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return IntakePredictionSeem3ConsensusPathTilesResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of IntakePredictionSeem3ConsensusPathTilesResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of IntakePredictionSeem3ConsensusPathTilesResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`cichemId` <- this_object$`cichemId`
      self$`probabilityDietary` <- this_object$`probabilityDietary`
      self$`probabilityResidential` <- this_object$`probabilityResidential`
      self$`probabilityFfpesticide` <- this_object$`probabilityFfpesticide`
      self$`probabilityIndustrial` <- this_object$`probabilityIndustrial`
      self$`inSeemAd` <- this_object$`inSeemAd`
      if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("seem3-consensus-path-tiles"))) {
        stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"seem3-consensus-path-tiles\".", sep = ""))
      }
      self$`projection` <- this_object$`projection`
      self
    },

    #' @description
    #' Validate JSON input with respect to IntakePredictionSeem3ConsensusPathTilesResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for IntakePredictionSeem3ConsensusPathTilesResponse: the required field `cichemId` is missing."))
      }
      # check the required field `projection`
      if (!is.null(input_json$`projection`)) {
        if (!(is.character(input_json$`projection`) && length(input_json$`projection`) == 1)) {
          stop(paste("Error! Invalid data for `projection`. Must be a string:", input_json$`projection`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for IntakePredictionSeem3ConsensusPathTilesResponse: the required field `projection` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of IntakePredictionSeem3ConsensusPathTilesResponse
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
# IntakePredictionSeem3ConsensusPathTilesResponse$unlock()
#
## Below is an example to define the print function
# IntakePredictionSeem3ConsensusPathTilesResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# IntakePredictionSeem3ConsensusPathTilesResponse$lock()

