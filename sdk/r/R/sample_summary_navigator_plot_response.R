#' Create a new SampleSummaryNavigatorPlotResponse
#'
#' @description
#' Sample summary aggregated data for Navigator plot visualization
#'
#' @docType class
#' @title SampleSummaryNavigatorPlotResponse
#' @description SampleSummaryNavigatorPlotResponse Class
#' @format An \code{R6Class} generator object
#' @field cichemId Chemical identifier character
#' @field shortSourceName Short source name for grouping character [optional]
#' @field harmonizedMedium Harmonized medium classification character [optional]
#' @field countType Type of count: n_samples or n_detections character [optional]
#' @field countTypeLabel Human-readable count type label: Samples or Detections character [optional]
#' @field countPlot Count value for plotting (minimum 0.0001 for log scale) numeric [optional]
#' @field projection  character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
SampleSummaryNavigatorPlotResponse <- R6::R6Class(
  "SampleSummaryNavigatorPlotResponse",
  public = list(
    `cichemId` = NULL,
    `shortSourceName` = NULL,
    `harmonizedMedium` = NULL,
    `countType` = NULL,
    `countTypeLabel` = NULL,
    `countPlot` = NULL,
    `projection` = NULL,

    #' @description
    #' Initialize a new SampleSummaryNavigatorPlotResponse class.
    #'
    #' @param cichemId Chemical identifier
    #' @param projection projection
    #' @param shortSourceName Short source name for grouping
    #' @param harmonizedMedium Harmonized medium classification
    #' @param countType Type of count: n_samples or n_detections
    #' @param countTypeLabel Human-readable count type label: Samples or Detections
    #' @param countPlot Count value for plotting (minimum 0.0001 for log scale)
    #' @param ... Other optional arguments.
    initialize = function(`cichemId`, `projection`, `shortSourceName` = NULL, `harmonizedMedium` = NULL, `countType` = NULL, `countTypeLabel` = NULL, `countPlot` = NULL, ...) {
      if (!missing(`cichemId`)) {
        if (!(is.character(`cichemId`) && length(`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", `cichemId`))
        }
        self$`cichemId` <- `cichemId`
      }
      if (!missing(`projection`)) {
        if (!(`projection` %in% c("cipher-smpl-smry-plot"))) {
          stop(paste("Error! \"", `projection`, "\" cannot be assigned to `projection`. Must be \"cipher-smpl-smry-plot\".", sep = ""))
        }
        if (!(is.character(`projection`) && length(`projection`) == 1)) {
          stop(paste("Error! Invalid data for `projection`. Must be a string:", `projection`))
        }
        self$`projection` <- `projection`
      }
      if (!is.null(`shortSourceName`)) {
        if (!(is.character(`shortSourceName`) && length(`shortSourceName`) == 1)) {
          stop(paste("Error! Invalid data for `shortSourceName`. Must be a string:", `shortSourceName`))
        }
        self$`shortSourceName` <- `shortSourceName`
      }
      if (!is.null(`harmonizedMedium`)) {
        if (!(is.character(`harmonizedMedium`) && length(`harmonizedMedium`) == 1)) {
          stop(paste("Error! Invalid data for `harmonizedMedium`. Must be a string:", `harmonizedMedium`))
        }
        self$`harmonizedMedium` <- `harmonizedMedium`
      }
      if (!is.null(`countType`)) {
        if (!(is.character(`countType`) && length(`countType`) == 1)) {
          stop(paste("Error! Invalid data for `countType`. Must be a string:", `countType`))
        }
        self$`countType` <- `countType`
      }
      if (!is.null(`countTypeLabel`)) {
        if (!(is.character(`countTypeLabel`) && length(`countTypeLabel`) == 1)) {
          stop(paste("Error! Invalid data for `countTypeLabel`. Must be a string:", `countTypeLabel`))
        }
        self$`countTypeLabel` <- `countTypeLabel`
      }
      if (!is.null(`countPlot`)) {
        if (!(is.numeric(`countPlot`) && length(`countPlot`) == 1)) {
          stop(paste("Error! Invalid data for `countPlot`. Must be a number:", `countPlot`))
        }
        self$`countPlot` <- `countPlot`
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
    #' @return SampleSummaryNavigatorPlotResponse as a base R list.
    #' @examples
    #' # convert array of SampleSummaryNavigatorPlotResponse (x) to a data frame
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
    #' Convert SampleSummaryNavigatorPlotResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      SampleSummaryNavigatorPlotResponseObject <- list()
      if (!is.null(self$`cichemId`)) {
        SampleSummaryNavigatorPlotResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`shortSourceName`)) {
        SampleSummaryNavigatorPlotResponseObject[["shortSourceName"]] <-
          self$`shortSourceName`
      }
      if (!is.null(self$`harmonizedMedium`)) {
        SampleSummaryNavigatorPlotResponseObject[["harmonizedMedium"]] <-
          self$`harmonizedMedium`
      }
      if (!is.null(self$`countType`)) {
        SampleSummaryNavigatorPlotResponseObject[["countType"]] <-
          self$`countType`
      }
      if (!is.null(self$`countTypeLabel`)) {
        SampleSummaryNavigatorPlotResponseObject[["countTypeLabel"]] <-
          self$`countTypeLabel`
      }
      if (!is.null(self$`countPlot`)) {
        SampleSummaryNavigatorPlotResponseObject[["countPlot"]] <-
          self$`countPlot`
      }
      if (!is.null(self$`projection`)) {
        SampleSummaryNavigatorPlotResponseObject[["projection"]] <-
          self$`projection`
      }
      return(SampleSummaryNavigatorPlotResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of SampleSummaryNavigatorPlotResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of SampleSummaryNavigatorPlotResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`cichemId`)) {
        self$`cichemId` <- this_object$`cichemId`
      }
      if (!is.null(this_object$`shortSourceName`)) {
        self$`shortSourceName` <- this_object$`shortSourceName`
      }
      if (!is.null(this_object$`harmonizedMedium`)) {
        self$`harmonizedMedium` <- this_object$`harmonizedMedium`
      }
      if (!is.null(this_object$`countType`)) {
        self$`countType` <- this_object$`countType`
      }
      if (!is.null(this_object$`countTypeLabel`)) {
        self$`countTypeLabel` <- this_object$`countTypeLabel`
      }
      if (!is.null(this_object$`countPlot`)) {
        self$`countPlot` <- this_object$`countPlot`
      }
      if (!is.null(this_object$`projection`)) {
        if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("cipher-smpl-smry-plot"))) {
          stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"cipher-smpl-smry-plot\".", sep = ""))
        }
        self$`projection` <- this_object$`projection`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return SampleSummaryNavigatorPlotResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of SampleSummaryNavigatorPlotResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of SampleSummaryNavigatorPlotResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`cichemId` <- this_object$`cichemId`
      self$`shortSourceName` <- this_object$`shortSourceName`
      self$`harmonizedMedium` <- this_object$`harmonizedMedium`
      self$`countType` <- this_object$`countType`
      self$`countTypeLabel` <- this_object$`countTypeLabel`
      self$`countPlot` <- this_object$`countPlot`
      if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("cipher-smpl-smry-plot"))) {
        stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"cipher-smpl-smry-plot\".", sep = ""))
      }
      self$`projection` <- this_object$`projection`
      self
    },

    #' @description
    #' Validate JSON input with respect to SampleSummaryNavigatorPlotResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for SampleSummaryNavigatorPlotResponse: the required field `cichemId` is missing."))
      }
      # check the required field `projection`
      if (!is.null(input_json$`projection`)) {
        if (!(is.character(input_json$`projection`) && length(input_json$`projection`) == 1)) {
          stop(paste("Error! Invalid data for `projection`. Must be a string:", input_json$`projection`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for SampleSummaryNavigatorPlotResponse: the required field `projection` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of SampleSummaryNavigatorPlotResponse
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
# SampleSummaryNavigatorPlotResponse$unlock()
#
## Below is an example to define the print function
# SampleSummaryNavigatorPlotResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# SampleSummaryNavigatorPlotResponse$lock()

