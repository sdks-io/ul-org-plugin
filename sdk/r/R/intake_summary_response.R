#' Create a new IntakeSummaryResponse
#'
#' @description
#' IntakeSummaryResponse Class
#'
#' @docType class
#' @title IntakeSummaryResponse
#' @description IntakeSummaryResponse Class
#' @format An \code{R6Class} generator object
#' @field percentileInference Demographic percentile for inference data numeric [optional]
#' @field rankInference Demographic rank for inference data numeric [optional]
#' @field totalChemsInferences Total number of chemicals in inferences data with Total demographic integer [optional]
#' @field exposureInference 50th percentile exposure value (p50) from inference data numeric [optional]
#' @field percentilePrediction Method demographic percentile for prediction data numeric [optional]
#' @field rankPrediction Method demographic rank for prediction data numeric [optional]
#' @field totalChemsPredictions Total number of chemicals in predictions data with Total demographic and SEEM3-Consensus method integer [optional]
#' @field exposurePrediction 50th percentile exposure value (p50) from prediction data numeric [optional]
#' @field cichemId Chemical Insights Registry of Chemicals Identifier character
#' @field method Exposure prediction method character [optional]
#' @field demographic Demographic group character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
IntakeSummaryResponse <- R6::R6Class(
  "IntakeSummaryResponse",
  public = list(
    `percentileInference` = NULL,
    `rankInference` = NULL,
    `totalChemsInferences` = NULL,
    `exposureInference` = NULL,
    `percentilePrediction` = NULL,
    `rankPrediction` = NULL,
    `totalChemsPredictions` = NULL,
    `exposurePrediction` = NULL,
    `cichemId` = NULL,
    `method` = NULL,
    `demographic` = NULL,

    #' @description
    #' Initialize a new IntakeSummaryResponse class.
    #'
    #' @param cichemId Chemical Insights Registry of Chemicals Identifier
    #' @param percentileInference Demographic percentile for inference data
    #' @param rankInference Demographic rank for inference data
    #' @param totalChemsInferences Total number of chemicals in inferences data with Total demographic
    #' @param exposureInference 50th percentile exposure value (p50) from inference data
    #' @param percentilePrediction Method demographic percentile for prediction data
    #' @param rankPrediction Method demographic rank for prediction data
    #' @param totalChemsPredictions Total number of chemicals in predictions data with Total demographic and SEEM3-Consensus method
    #' @param exposurePrediction 50th percentile exposure value (p50) from prediction data
    #' @param method Exposure prediction method
    #' @param demographic Demographic group
    #' @param ... Other optional arguments.
    initialize = function(`cichemId`, `percentileInference` = NULL, `rankInference` = NULL, `totalChemsInferences` = NULL, `exposureInference` = NULL, `percentilePrediction` = NULL, `rankPrediction` = NULL, `totalChemsPredictions` = NULL, `exposurePrediction` = NULL, `method` = NULL, `demographic` = NULL, ...) {
      if (!missing(`cichemId`)) {
        if (!(is.character(`cichemId`) && length(`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", `cichemId`))
        }
        self$`cichemId` <- `cichemId`
      }
      if (!is.null(`percentileInference`)) {
        if (!(is.numeric(`percentileInference`) && length(`percentileInference`) == 1)) {
          stop(paste("Error! Invalid data for `percentileInference`. Must be a number:", `percentileInference`))
        }
        self$`percentileInference` <- `percentileInference`
      }
      if (!is.null(`rankInference`)) {
        if (!(is.numeric(`rankInference`) && length(`rankInference`) == 1)) {
          stop(paste("Error! Invalid data for `rankInference`. Must be a number:", `rankInference`))
        }
        self$`rankInference` <- `rankInference`
      }
      if (!is.null(`totalChemsInferences`)) {
        if (!(is.numeric(`totalChemsInferences`) && length(`totalChemsInferences`) == 1)) {
          stop(paste("Error! Invalid data for `totalChemsInferences`. Must be an integer:", `totalChemsInferences`))
        }
        self$`totalChemsInferences` <- `totalChemsInferences`
      }
      if (!is.null(`exposureInference`)) {
        if (!(is.numeric(`exposureInference`) && length(`exposureInference`) == 1)) {
          stop(paste("Error! Invalid data for `exposureInference`. Must be a number:", `exposureInference`))
        }
        self$`exposureInference` <- `exposureInference`
      }
      if (!is.null(`percentilePrediction`)) {
        if (!(is.numeric(`percentilePrediction`) && length(`percentilePrediction`) == 1)) {
          stop(paste("Error! Invalid data for `percentilePrediction`. Must be a number:", `percentilePrediction`))
        }
        self$`percentilePrediction` <- `percentilePrediction`
      }
      if (!is.null(`rankPrediction`)) {
        if (!(is.numeric(`rankPrediction`) && length(`rankPrediction`) == 1)) {
          stop(paste("Error! Invalid data for `rankPrediction`. Must be a number:", `rankPrediction`))
        }
        self$`rankPrediction` <- `rankPrediction`
      }
      if (!is.null(`totalChemsPredictions`)) {
        if (!(is.numeric(`totalChemsPredictions`) && length(`totalChemsPredictions`) == 1)) {
          stop(paste("Error! Invalid data for `totalChemsPredictions`. Must be an integer:", `totalChemsPredictions`))
        }
        self$`totalChemsPredictions` <- `totalChemsPredictions`
      }
      if (!is.null(`exposurePrediction`)) {
        if (!(is.numeric(`exposurePrediction`) && length(`exposurePrediction`) == 1)) {
          stop(paste("Error! Invalid data for `exposurePrediction`. Must be a number:", `exposurePrediction`))
        }
        self$`exposurePrediction` <- `exposurePrediction`
      }
      if (!is.null(`method`)) {
        if (!(is.character(`method`) && length(`method`) == 1)) {
          stop(paste("Error! Invalid data for `method`. Must be a string:", `method`))
        }
        self$`method` <- `method`
      }
      if (!is.null(`demographic`)) {
        if (!(is.character(`demographic`) && length(`demographic`) == 1)) {
          stop(paste("Error! Invalid data for `demographic`. Must be a string:", `demographic`))
        }
        self$`demographic` <- `demographic`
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
    #' @return IntakeSummaryResponse as a base R list.
    #' @examples
    #' # convert array of IntakeSummaryResponse (x) to a data frame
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
    #' Convert IntakeSummaryResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      IntakeSummaryResponseObject <- list()
      if (!is.null(self$`percentileInference`)) {
        IntakeSummaryResponseObject[["percentileInference"]] <-
          self$`percentileInference`
      }
      if (!is.null(self$`rankInference`)) {
        IntakeSummaryResponseObject[["rankInference"]] <-
          self$`rankInference`
      }
      if (!is.null(self$`totalChemsInferences`)) {
        IntakeSummaryResponseObject[["totalChemsInferences"]] <-
          self$`totalChemsInferences`
      }
      if (!is.null(self$`exposureInference`)) {
        IntakeSummaryResponseObject[["exposureInference"]] <-
          self$`exposureInference`
      }
      if (!is.null(self$`percentilePrediction`)) {
        IntakeSummaryResponseObject[["percentilePrediction"]] <-
          self$`percentilePrediction`
      }
      if (!is.null(self$`rankPrediction`)) {
        IntakeSummaryResponseObject[["rankPrediction"]] <-
          self$`rankPrediction`
      }
      if (!is.null(self$`totalChemsPredictions`)) {
        IntakeSummaryResponseObject[["totalChemsPredictions"]] <-
          self$`totalChemsPredictions`
      }
      if (!is.null(self$`exposurePrediction`)) {
        IntakeSummaryResponseObject[["exposurePrediction"]] <-
          self$`exposurePrediction`
      }
      if (!is.null(self$`cichemId`)) {
        IntakeSummaryResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`method`)) {
        IntakeSummaryResponseObject[["method"]] <-
          self$`method`
      }
      if (!is.null(self$`demographic`)) {
        IntakeSummaryResponseObject[["demographic"]] <-
          self$`demographic`
      }
      return(IntakeSummaryResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of IntakeSummaryResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of IntakeSummaryResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`percentileInference`)) {
        self$`percentileInference` <- this_object$`percentileInference`
      }
      if (!is.null(this_object$`rankInference`)) {
        self$`rankInference` <- this_object$`rankInference`
      }
      if (!is.null(this_object$`totalChemsInferences`)) {
        self$`totalChemsInferences` <- this_object$`totalChemsInferences`
      }
      if (!is.null(this_object$`exposureInference`)) {
        self$`exposureInference` <- this_object$`exposureInference`
      }
      if (!is.null(this_object$`percentilePrediction`)) {
        self$`percentilePrediction` <- this_object$`percentilePrediction`
      }
      if (!is.null(this_object$`rankPrediction`)) {
        self$`rankPrediction` <- this_object$`rankPrediction`
      }
      if (!is.null(this_object$`totalChemsPredictions`)) {
        self$`totalChemsPredictions` <- this_object$`totalChemsPredictions`
      }
      if (!is.null(this_object$`exposurePrediction`)) {
        self$`exposurePrediction` <- this_object$`exposurePrediction`
      }
      if (!is.null(this_object$`cichemId`)) {
        self$`cichemId` <- this_object$`cichemId`
      }
      if (!is.null(this_object$`method`)) {
        self$`method` <- this_object$`method`
      }
      if (!is.null(this_object$`demographic`)) {
        self$`demographic` <- this_object$`demographic`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return IntakeSummaryResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of IntakeSummaryResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of IntakeSummaryResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`percentileInference` <- this_object$`percentileInference`
      self$`rankInference` <- this_object$`rankInference`
      self$`totalChemsInferences` <- this_object$`totalChemsInferences`
      self$`exposureInference` <- this_object$`exposureInference`
      self$`percentilePrediction` <- this_object$`percentilePrediction`
      self$`rankPrediction` <- this_object$`rankPrediction`
      self$`totalChemsPredictions` <- this_object$`totalChemsPredictions`
      self$`exposurePrediction` <- this_object$`exposurePrediction`
      self$`cichemId` <- this_object$`cichemId`
      self$`method` <- this_object$`method`
      self$`demographic` <- this_object$`demographic`
      self
    },

    #' @description
    #' Validate JSON input with respect to IntakeSummaryResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for IntakeSummaryResponse: the required field `cichemId` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of IntakeSummaryResponse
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
# IntakeSummaryResponse$unlock()
#
## Below is an example to define the print function
# IntakeSummaryResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# IntakeSummaryResponse$lock()

