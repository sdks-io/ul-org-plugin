#' Create a new NavigatorEmissionSummaryResponse
#'
#' @description
#' Cipher emission summary with source, country/region grouping, and record count
#'
#' @docType class
#' @title NavigatorEmissionSummaryResponse
#' @description NavigatorEmissionSummaryResponse Class
#' @format An \code{R6Class} generator object
#' @field source Source identifier character [optional]
#' @field countryRegion Country or region character [optional]
#' @field totalRecords Total number of records integer [optional]
#' @field projection  character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
NavigatorEmissionSummaryResponse <- R6::R6Class(
  "NavigatorEmissionSummaryResponse",
  public = list(
    `source` = NULL,
    `countryRegion` = NULL,
    `totalRecords` = NULL,
    `projection` = NULL,

    #' @description
    #' Initialize a new NavigatorEmissionSummaryResponse class.
    #'
    #' @param projection projection
    #' @param source Source identifier
    #' @param countryRegion Country or region
    #' @param totalRecords Total number of records
    #' @param ... Other optional arguments.
    initialize = function(`projection`, `source` = NULL, `countryRegion` = NULL, `totalRecords` = NULL, ...) {
      if (!missing(`projection`)) {
        if (!(`projection` %in% c("cipher-emission-summary"))) {
          stop(paste("Error! \"", `projection`, "\" cannot be assigned to `projection`. Must be \"cipher-emission-summary\".", sep = ""))
        }
        if (!(is.character(`projection`) && length(`projection`) == 1)) {
          stop(paste("Error! Invalid data for `projection`. Must be a string:", `projection`))
        }
        self$`projection` <- `projection`
      }
      if (!is.null(`source`)) {
        if (!(is.character(`source`) && length(`source`) == 1)) {
          stop(paste("Error! Invalid data for `source`. Must be a string:", `source`))
        }
        self$`source` <- `source`
      }
      if (!is.null(`countryRegion`)) {
        if (!(is.character(`countryRegion`) && length(`countryRegion`) == 1)) {
          stop(paste("Error! Invalid data for `countryRegion`. Must be a string:", `countryRegion`))
        }
        self$`countryRegion` <- `countryRegion`
      }
      if (!is.null(`totalRecords`)) {
        if (!(is.numeric(`totalRecords`) && length(`totalRecords`) == 1)) {
          stop(paste("Error! Invalid data for `totalRecords`. Must be an integer:", `totalRecords`))
        }
        self$`totalRecords` <- `totalRecords`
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
    #' @return NavigatorEmissionSummaryResponse as a base R list.
    #' @examples
    #' # convert array of NavigatorEmissionSummaryResponse (x) to a data frame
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
    #' Convert NavigatorEmissionSummaryResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      NavigatorEmissionSummaryResponseObject <- list()
      if (!is.null(self$`source`)) {
        NavigatorEmissionSummaryResponseObject[["source"]] <-
          self$`source`
      }
      if (!is.null(self$`countryRegion`)) {
        NavigatorEmissionSummaryResponseObject[["countryRegion"]] <-
          self$`countryRegion`
      }
      if (!is.null(self$`totalRecords`)) {
        NavigatorEmissionSummaryResponseObject[["totalRecords"]] <-
          self$`totalRecords`
      }
      if (!is.null(self$`projection`)) {
        NavigatorEmissionSummaryResponseObject[["projection"]] <-
          self$`projection`
      }
      return(NavigatorEmissionSummaryResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of NavigatorEmissionSummaryResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of NavigatorEmissionSummaryResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`source`)) {
        self$`source` <- this_object$`source`
      }
      if (!is.null(this_object$`countryRegion`)) {
        self$`countryRegion` <- this_object$`countryRegion`
      }
      if (!is.null(this_object$`totalRecords`)) {
        self$`totalRecords` <- this_object$`totalRecords`
      }
      if (!is.null(this_object$`projection`)) {
        if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("cipher-emission-summary"))) {
          stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"cipher-emission-summary\".", sep = ""))
        }
        self$`projection` <- this_object$`projection`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return NavigatorEmissionSummaryResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of NavigatorEmissionSummaryResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of NavigatorEmissionSummaryResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`source` <- this_object$`source`
      self$`countryRegion` <- this_object$`countryRegion`
      self$`totalRecords` <- this_object$`totalRecords`
      if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("cipher-emission-summary"))) {
        stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"cipher-emission-summary\".", sep = ""))
      }
      self$`projection` <- this_object$`projection`
      self
    },

    #' @description
    #' Validate JSON input with respect to NavigatorEmissionSummaryResponse and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
      # check the required field `projection`
      if (!is.null(input_json$`projection`)) {
        if (!(is.character(input_json$`projection`) && length(input_json$`projection`) == 1)) {
          stop(paste("Error! Invalid data for `projection`. Must be a string:", input_json$`projection`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for NavigatorEmissionSummaryResponse: the required field `projection` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of NavigatorEmissionSummaryResponse
    toString = function() {
      self$toJSONString()
    },

    #' @description
    #' Return true if the values in all fields are valid.
    #'
    #' @return true if the values in all fields are valid.
    isValid = function() {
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
# NavigatorEmissionSummaryResponse$unlock()
#
## Below is an example to define the print function
# NavigatorEmissionSummaryResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# NavigatorEmissionSummaryResponse$lock()

