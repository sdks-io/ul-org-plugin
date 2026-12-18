#' Create a new NavigatorProdVolResponse
#'
#' @description
#' Cipher production volume response with formatted display fields
#'
#' @docType class
#' @title NavigatorProdVolResponse
#' @description NavigatorProdVolResponse Class
#' @format An \code{R6Class} generator object
#' @field cichemId Chemical identifier character
#' @field reportedChemicalId Reported chemical identifier character [optional]
#' @field countryRegionType Country/region type with formatted line breaks character [optional]
#' @field year Year as integer integer [optional]
#' @field kgCentral Central amount normalized to kilograms numeric [optional]
#' @field kgMin Minimum amount normalized to kilograms numeric [optional]
#' @field kgMax Maximum amount normalized to kilograms numeric [optional]
#' @field hoverText Formatted hover text with region, year, and volume details character [optional]
#' @field projection  character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
NavigatorProdVolResponse <- R6::R6Class(
  "NavigatorProdVolResponse",
  public = list(
    `cichemId` = NULL,
    `reportedChemicalId` = NULL,
    `countryRegionType` = NULL,
    `year` = NULL,
    `kgCentral` = NULL,
    `kgMin` = NULL,
    `kgMax` = NULL,
    `hoverText` = NULL,
    `projection` = NULL,

    #' @description
    #' Initialize a new NavigatorProdVolResponse class.
    #'
    #' @param cichemId Chemical identifier
    #' @param projection projection
    #' @param reportedChemicalId Reported chemical identifier
    #' @param countryRegionType Country/region type with formatted line breaks
    #' @param year Year as integer
    #' @param kgCentral Central amount normalized to kilograms
    #' @param kgMin Minimum amount normalized to kilograms
    #' @param kgMax Maximum amount normalized to kilograms
    #' @param hoverText Formatted hover text with region, year, and volume details
    #' @param ... Other optional arguments.
    initialize = function(`cichemId`, `projection`, `reportedChemicalId` = NULL, `countryRegionType` = NULL, `year` = NULL, `kgCentral` = NULL, `kgMin` = NULL, `kgMax` = NULL, `hoverText` = NULL, ...) {
      if (!missing(`cichemId`)) {
        if (!(is.character(`cichemId`) && length(`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", `cichemId`))
        }
        self$`cichemId` <- `cichemId`
      }
      if (!missing(`projection`)) {
        if (!(`projection` %in% c("cipher-prod-vol"))) {
          stop(paste("Error! \"", `projection`, "\" cannot be assigned to `projection`. Must be \"cipher-prod-vol\".", sep = ""))
        }
        if (!(is.character(`projection`) && length(`projection`) == 1)) {
          stop(paste("Error! Invalid data for `projection`. Must be a string:", `projection`))
        }
        self$`projection` <- `projection`
      }
      if (!is.null(`reportedChemicalId`)) {
        if (!(is.character(`reportedChemicalId`) && length(`reportedChemicalId`) == 1)) {
          stop(paste("Error! Invalid data for `reportedChemicalId`. Must be a string:", `reportedChemicalId`))
        }
        self$`reportedChemicalId` <- `reportedChemicalId`
      }
      if (!is.null(`countryRegionType`)) {
        if (!(is.character(`countryRegionType`) && length(`countryRegionType`) == 1)) {
          stop(paste("Error! Invalid data for `countryRegionType`. Must be a string:", `countryRegionType`))
        }
        self$`countryRegionType` <- `countryRegionType`
      }
      if (!is.null(`year`)) {
        if (!(is.numeric(`year`) && length(`year`) == 1)) {
          stop(paste("Error! Invalid data for `year`. Must be an integer:", `year`))
        }
        self$`year` <- `year`
      }
      if (!is.null(`kgCentral`)) {
        self$`kgCentral` <- `kgCentral`
      }
      if (!is.null(`kgMin`)) {
        self$`kgMin` <- `kgMin`
      }
      if (!is.null(`kgMax`)) {
        self$`kgMax` <- `kgMax`
      }
      if (!is.null(`hoverText`)) {
        if (!(is.character(`hoverText`) && length(`hoverText`) == 1)) {
          stop(paste("Error! Invalid data for `hoverText`. Must be a string:", `hoverText`))
        }
        self$`hoverText` <- `hoverText`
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
    #' @return NavigatorProdVolResponse as a base R list.
    #' @examples
    #' # convert array of NavigatorProdVolResponse (x) to a data frame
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
    #' Convert NavigatorProdVolResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      NavigatorProdVolResponseObject <- list()
      if (!is.null(self$`cichemId`)) {
        NavigatorProdVolResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`reportedChemicalId`)) {
        NavigatorProdVolResponseObject[["reportedChemicalId"]] <-
          self$`reportedChemicalId`
      }
      if (!is.null(self$`countryRegionType`)) {
        NavigatorProdVolResponseObject[["countryRegionType"]] <-
          self$`countryRegionType`
      }
      if (!is.null(self$`year`)) {
        NavigatorProdVolResponseObject[["year"]] <-
          self$`year`
      }
      if (!is.null(self$`kgCentral`)) {
        NavigatorProdVolResponseObject[["kgCentral"]] <-
          self$`kgCentral`
      }
      if (!is.null(self$`kgMin`)) {
        NavigatorProdVolResponseObject[["kgMin"]] <-
          self$`kgMin`
      }
      if (!is.null(self$`kgMax`)) {
        NavigatorProdVolResponseObject[["kgMax"]] <-
          self$`kgMax`
      }
      if (!is.null(self$`hoverText`)) {
        NavigatorProdVolResponseObject[["hoverText"]] <-
          self$`hoverText`
      }
      if (!is.null(self$`projection`)) {
        NavigatorProdVolResponseObject[["projection"]] <-
          self$`projection`
      }
      return(NavigatorProdVolResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of NavigatorProdVolResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of NavigatorProdVolResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`cichemId`)) {
        self$`cichemId` <- this_object$`cichemId`
      }
      if (!is.null(this_object$`reportedChemicalId`)) {
        self$`reportedChemicalId` <- this_object$`reportedChemicalId`
      }
      if (!is.null(this_object$`countryRegionType`)) {
        self$`countryRegionType` <- this_object$`countryRegionType`
      }
      if (!is.null(this_object$`year`)) {
        self$`year` <- this_object$`year`
      }
      if (!is.null(this_object$`kgCentral`)) {
        self$`kgCentral` <- this_object$`kgCentral`
      }
      if (!is.null(this_object$`kgMin`)) {
        self$`kgMin` <- this_object$`kgMin`
      }
      if (!is.null(this_object$`kgMax`)) {
        self$`kgMax` <- this_object$`kgMax`
      }
      if (!is.null(this_object$`hoverText`)) {
        self$`hoverText` <- this_object$`hoverText`
      }
      if (!is.null(this_object$`projection`)) {
        if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("cipher-prod-vol"))) {
          stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"cipher-prod-vol\".", sep = ""))
        }
        self$`projection` <- this_object$`projection`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return NavigatorProdVolResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of NavigatorProdVolResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of NavigatorProdVolResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`cichemId` <- this_object$`cichemId`
      self$`reportedChemicalId` <- this_object$`reportedChemicalId`
      self$`countryRegionType` <- this_object$`countryRegionType`
      self$`year` <- this_object$`year`
      self$`kgCentral` <- this_object$`kgCentral`
      self$`kgMin` <- this_object$`kgMin`
      self$`kgMax` <- this_object$`kgMax`
      self$`hoverText` <- this_object$`hoverText`
      if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("cipher-prod-vol"))) {
        stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"cipher-prod-vol\".", sep = ""))
      }
      self$`projection` <- this_object$`projection`
      self
    },

    #' @description
    #' Validate JSON input with respect to NavigatorProdVolResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for NavigatorProdVolResponse: the required field `cichemId` is missing."))
      }
      # check the required field `projection`
      if (!is.null(input_json$`projection`)) {
        if (!(is.character(input_json$`projection`) && length(input_json$`projection`) == 1)) {
          stop(paste("Error! Invalid data for `projection`. Must be a string:", input_json$`projection`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for NavigatorProdVolResponse: the required field `projection` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of NavigatorProdVolResponse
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
# NavigatorProdVolResponse$unlock()
#
## Below is an example to define the print function
# NavigatorProdVolResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# NavigatorProdVolResponse$lock()

