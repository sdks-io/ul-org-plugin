#' Create a new CdrConsumerSummaryResponse
#'
#' @description
#' Summary of commercial or consumer use categories in EPA CDR
#'
#' @docType class
#' @title CdrConsumerSummaryResponse
#' @description CdrConsumerSummaryResponse Class
#' @format An \code{R6Class} generator object
#' @field id Table primary key integer
#' @field cichemId Chemical Insights Registry of Chemicals Identifier character
#' @field consumerCommercialProductCategory Consumer or commercial product category in which chemical is used, as reported in EPA CDR character [optional]
#' @field numFacilities Number of CDR facilities reporting category integer [optional]
#' @field exportDate Date exported from database character
#' @field dataVersion Database version character
#' @field shortCategory Short category name character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
CdrConsumerSummaryResponse <- R6::R6Class(
  "CdrConsumerSummaryResponse",
  public = list(
    `id` = NULL,
    `cichemId` = NULL,
    `consumerCommercialProductCategory` = NULL,
    `numFacilities` = NULL,
    `exportDate` = NULL,
    `dataVersion` = NULL,
    `shortCategory` = NULL,

    #' @description
    #' Initialize a new CdrConsumerSummaryResponse class.
    #'
    #' @param id Table primary key
    #' @param cichemId Chemical Insights Registry of Chemicals Identifier
    #' @param exportDate Date exported from database
    #' @param dataVersion Database version
    #' @param consumerCommercialProductCategory Consumer or commercial product category in which chemical is used, as reported in EPA CDR
    #' @param numFacilities Number of CDR facilities reporting category
    #' @param shortCategory Short category name
    #' @param ... Other optional arguments.
    initialize = function(`id`, `cichemId`, `exportDate`, `dataVersion`, `consumerCommercialProductCategory` = NULL, `numFacilities` = NULL, `shortCategory` = NULL, ...) {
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
      if (!is.null(`consumerCommercialProductCategory`)) {
        if (!(is.character(`consumerCommercialProductCategory`) && length(`consumerCommercialProductCategory`) == 1)) {
          stop(paste("Error! Invalid data for `consumerCommercialProductCategory`. Must be a string:", `consumerCommercialProductCategory`))
        }
        self$`consumerCommercialProductCategory` <- `consumerCommercialProductCategory`
      }
      if (!is.null(`numFacilities`)) {
        if (!(is.numeric(`numFacilities`) && length(`numFacilities`) == 1)) {
          stop(paste("Error! Invalid data for `numFacilities`. Must be an integer:", `numFacilities`))
        }
        self$`numFacilities` <- `numFacilities`
      }
      if (!is.null(`shortCategory`)) {
        if (!(is.character(`shortCategory`) && length(`shortCategory`) == 1)) {
          stop(paste("Error! Invalid data for `shortCategory`. Must be a string:", `shortCategory`))
        }
        self$`shortCategory` <- `shortCategory`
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
    #' @return CdrConsumerSummaryResponse as a base R list.
    #' @examples
    #' # convert array of CdrConsumerSummaryResponse (x) to a data frame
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
    #' Convert CdrConsumerSummaryResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      CdrConsumerSummaryResponseObject <- list()
      if (!is.null(self$`id`)) {
        CdrConsumerSummaryResponseObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`cichemId`)) {
        CdrConsumerSummaryResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`consumerCommercialProductCategory`)) {
        CdrConsumerSummaryResponseObject[["consumerCommercialProductCategory"]] <-
          self$`consumerCommercialProductCategory`
      }
      if (!is.null(self$`numFacilities`)) {
        CdrConsumerSummaryResponseObject[["numFacilities"]] <-
          self$`numFacilities`
      }
      if (!is.null(self$`exportDate`)) {
        CdrConsumerSummaryResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        CdrConsumerSummaryResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      if (!is.null(self$`shortCategory`)) {
        CdrConsumerSummaryResponseObject[["shortCategory"]] <-
          self$`shortCategory`
      }
      return(CdrConsumerSummaryResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of CdrConsumerSummaryResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of CdrConsumerSummaryResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`cichemId`)) {
        self$`cichemId` <- this_object$`cichemId`
      }
      if (!is.null(this_object$`consumerCommercialProductCategory`)) {
        self$`consumerCommercialProductCategory` <- this_object$`consumerCommercialProductCategory`
      }
      if (!is.null(this_object$`numFacilities`)) {
        self$`numFacilities` <- this_object$`numFacilities`
      }
      if (!is.null(this_object$`exportDate`)) {
        self$`exportDate` <- this_object$`exportDate`
      }
      if (!is.null(this_object$`dataVersion`)) {
        self$`dataVersion` <- this_object$`dataVersion`
      }
      if (!is.null(this_object$`shortCategory`)) {
        self$`shortCategory` <- this_object$`shortCategory`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return CdrConsumerSummaryResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of CdrConsumerSummaryResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of CdrConsumerSummaryResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`cichemId` <- this_object$`cichemId`
      self$`consumerCommercialProductCategory` <- this_object$`consumerCommercialProductCategory`
      self$`numFacilities` <- this_object$`numFacilities`
      self$`exportDate` <- this_object$`exportDate`
      self$`dataVersion` <- this_object$`dataVersion`
      self$`shortCategory` <- this_object$`shortCategory`
      self
    },

    #' @description
    #' Validate JSON input with respect to CdrConsumerSummaryResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for CdrConsumerSummaryResponse: the required field `id` is missing."))
      }
      # check the required field `cichemId`
      if (!is.null(input_json$`cichemId`)) {
        if (!(is.character(input_json$`cichemId`) && length(input_json$`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", input_json$`cichemId`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for CdrConsumerSummaryResponse: the required field `cichemId` is missing."))
      }
      # check the required field `exportDate`
      if (!is.null(input_json$`exportDate`)) {
        if (!(is.character(input_json$`exportDate`) && length(input_json$`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", input_json$`exportDate`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for CdrConsumerSummaryResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for CdrConsumerSummaryResponse: the required field `dataVersion` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of CdrConsumerSummaryResponse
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
# CdrConsumerSummaryResponse$unlock()
#
## Below is an example to define the print function
# CdrConsumerSummaryResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# CdrConsumerSummaryResponse$lock()

