#' Create a new IntakePredictionSeem3ConsensusHistoResponse
#'
#' @description
#' IntakePredictionSeem3ConsensusHistoResponse Class
#'
#' @docType class
#' @title IntakePredictionSeem3ConsensusHistoResponse
#' @description IntakePredictionSeem3ConsensusHistoResponse Class
#' @format An \code{R6Class} generator object
#' @field cichemId Chemical Insights Chemical Identifier character
#' @field p50 Median exposure prediction numeric [optional]
#' @field projection  character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
IntakePredictionSeem3ConsensusHistoResponse <- R6::R6Class(
  "IntakePredictionSeem3ConsensusHistoResponse",
  public = list(
    `cichemId` = NULL,
    `p50` = NULL,
    `projection` = NULL,

    #' @description
    #' Initialize a new IntakePredictionSeem3ConsensusHistoResponse class.
    #'
    #' @param cichemId Chemical Insights Chemical Identifier
    #' @param projection projection
    #' @param p50 Median exposure prediction
    #' @param ... Other optional arguments.
    initialize = function(`cichemId`, `projection`, `p50` = NULL, ...) {
      if (!missing(`cichemId`)) {
        if (!(is.character(`cichemId`) && length(`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", `cichemId`))
        }
        self$`cichemId` <- `cichemId`
      }
      if (!missing(`projection`)) {
        if (!(`projection` %in% c("seem3-consensus-histo"))) {
          stop(paste("Error! \"", `projection`, "\" cannot be assigned to `projection`. Must be \"seem3-consensus-histo\".", sep = ""))
        }
        if (!(is.character(`projection`) && length(`projection`) == 1)) {
          stop(paste("Error! Invalid data for `projection`. Must be a string:", `projection`))
        }
        self$`projection` <- `projection`
      }
      if (!is.null(`p50`)) {
        if (!(is.numeric(`p50`) && length(`p50`) == 1)) {
          stop(paste("Error! Invalid data for `p50`. Must be a number:", `p50`))
        }
        self$`p50` <- `p50`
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
    #' @return IntakePredictionSeem3ConsensusHistoResponse as a base R list.
    #' @examples
    #' # convert array of IntakePredictionSeem3ConsensusHistoResponse (x) to a data frame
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
    #' Convert IntakePredictionSeem3ConsensusHistoResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      IntakePredictionSeem3ConsensusHistoResponseObject <- list()
      if (!is.null(self$`cichemId`)) {
        IntakePredictionSeem3ConsensusHistoResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`p50`)) {
        IntakePredictionSeem3ConsensusHistoResponseObject[["p50"]] <-
          self$`p50`
      }
      if (!is.null(self$`projection`)) {
        IntakePredictionSeem3ConsensusHistoResponseObject[["projection"]] <-
          self$`projection`
      }
      return(IntakePredictionSeem3ConsensusHistoResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of IntakePredictionSeem3ConsensusHistoResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of IntakePredictionSeem3ConsensusHistoResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`cichemId`)) {
        self$`cichemId` <- this_object$`cichemId`
      }
      if (!is.null(this_object$`p50`)) {
        self$`p50` <- this_object$`p50`
      }
      if (!is.null(this_object$`projection`)) {
        if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("seem3-consensus-histo"))) {
          stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"seem3-consensus-histo\".", sep = ""))
        }
        self$`projection` <- this_object$`projection`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return IntakePredictionSeem3ConsensusHistoResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of IntakePredictionSeem3ConsensusHistoResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of IntakePredictionSeem3ConsensusHistoResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`cichemId` <- this_object$`cichemId`
      self$`p50` <- this_object$`p50`
      if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("seem3-consensus-histo"))) {
        stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"seem3-consensus-histo\".", sep = ""))
      }
      self$`projection` <- this_object$`projection`
      self
    },

    #' @description
    #' Validate JSON input with respect to IntakePredictionSeem3ConsensusHistoResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for IntakePredictionSeem3ConsensusHistoResponse: the required field `cichemId` is missing."))
      }
      # check the required field `projection`
      if (!is.null(input_json$`projection`)) {
        if (!(is.character(input_json$`projection`) && length(input_json$`projection`) == 1)) {
          stop(paste("Error! Invalid data for `projection`. Must be a string:", input_json$`projection`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for IntakePredictionSeem3ConsensusHistoResponse: the required field `projection` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of IntakePredictionSeem3ConsensusHistoResponse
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
# IntakePredictionSeem3ConsensusHistoResponse$unlock()
#
## Below is an example to define the print function
# IntakePredictionSeem3ConsensusHistoResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# IntakePredictionSeem3ConsensusHistoResponse$lock()

