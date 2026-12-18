#' Create a new CarcinogenicClassificationResponse
#'
#' @description
#' Hazard carcinogenic classification record
#'
#' @docType class
#' @title CarcinogenicClassificationResponse
#' @description CarcinogenicClassificationResponse Class
#' @format An \code{R6Class} generator object
#' @field exportDate Date when data was exported from database version character
#' @field dataVersion Database version character
#' @field cichemId Chemical Insights Unique Chemical ID character
#' @field dtxsid DSSTox generic substance ID character
#' @field source The institution or group that the observation was taken from to insert into toxval character [optional]
#' @field exposureRoute The way in which the study group was exposed to the chemical being studied character [optional]
#' @field sourceUrl Web link to the source character [optional]
#' @field citation TBD character [optional]
#' @field studyYear TBD character [optional]
#' @field reportYear TBD character [optional]
#' @field id Autoincrement unique record identifier column integer
#' @field carcinogenicClassification TBD character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
CarcinogenicClassificationResponse <- R6::R6Class(
  "CarcinogenicClassificationResponse",
  public = list(
    `exportDate` = NULL,
    `dataVersion` = NULL,
    `cichemId` = NULL,
    `dtxsid` = NULL,
    `source` = NULL,
    `exposureRoute` = NULL,
    `sourceUrl` = NULL,
    `citation` = NULL,
    `studyYear` = NULL,
    `reportYear` = NULL,
    `id` = NULL,
    `carcinogenicClassification` = NULL,

    #' @description
    #' Initialize a new CarcinogenicClassificationResponse class.
    #'
    #' @param exportDate Date when data was exported from database version
    #' @param dataVersion Database version
    #' @param cichemId Chemical Insights Unique Chemical ID
    #' @param dtxsid DSSTox generic substance ID
    #' @param id Autoincrement unique record identifier column
    #' @param source The institution or group that the observation was taken from to insert into toxval
    #' @param exposureRoute The way in which the study group was exposed to the chemical being studied
    #' @param sourceUrl Web link to the source
    #' @param citation TBD
    #' @param studyYear TBD
    #' @param reportYear TBD
    #' @param carcinogenicClassification TBD
    #' @param ... Other optional arguments.
    initialize = function(`exportDate`, `dataVersion`, `cichemId`, `dtxsid`, `id`, `source` = NULL, `exposureRoute` = NULL, `sourceUrl` = NULL, `citation` = NULL, `studyYear` = NULL, `reportYear` = NULL, `carcinogenicClassification` = NULL, ...) {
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
      if (!missing(`cichemId`)) {
        if (!(is.character(`cichemId`) && length(`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", `cichemId`))
        }
        self$`cichemId` <- `cichemId`
      }
      if (!missing(`dtxsid`)) {
        if (!(is.character(`dtxsid`) && length(`dtxsid`) == 1)) {
          stop(paste("Error! Invalid data for `dtxsid`. Must be a string:", `dtxsid`))
        }
        self$`dtxsid` <- `dtxsid`
      }
      if (!missing(`id`)) {
        if (!(is.numeric(`id`) && length(`id`) == 1)) {
          stop(paste("Error! Invalid data for `id`. Must be an integer:", `id`))
        }
        self$`id` <- `id`
      }
      if (!is.null(`source`)) {
        if (!(is.character(`source`) && length(`source`) == 1)) {
          stop(paste("Error! Invalid data for `source`. Must be a string:", `source`))
        }
        self$`source` <- `source`
      }
      if (!is.null(`exposureRoute`)) {
        if (!(is.character(`exposureRoute`) && length(`exposureRoute`) == 1)) {
          stop(paste("Error! Invalid data for `exposureRoute`. Must be a string:", `exposureRoute`))
        }
        self$`exposureRoute` <- `exposureRoute`
      }
      if (!is.null(`sourceUrl`)) {
        if (!(is.character(`sourceUrl`) && length(`sourceUrl`) == 1)) {
          stop(paste("Error! Invalid data for `sourceUrl`. Must be a string:", `sourceUrl`))
        }
        self$`sourceUrl` <- `sourceUrl`
      }
      if (!is.null(`citation`)) {
        if (!(is.character(`citation`) && length(`citation`) == 1)) {
          stop(paste("Error! Invalid data for `citation`. Must be a string:", `citation`))
        }
        self$`citation` <- `citation`
      }
      if (!is.null(`studyYear`)) {
        if (!(is.character(`studyYear`) && length(`studyYear`) == 1)) {
          stop(paste("Error! Invalid data for `studyYear`. Must be a string:", `studyYear`))
        }
        self$`studyYear` <- `studyYear`
      }
      if (!is.null(`reportYear`)) {
        if (!(is.character(`reportYear`) && length(`reportYear`) == 1)) {
          stop(paste("Error! Invalid data for `reportYear`. Must be a string:", `reportYear`))
        }
        self$`reportYear` <- `reportYear`
      }
      if (!is.null(`carcinogenicClassification`)) {
        if (!(is.character(`carcinogenicClassification`) && length(`carcinogenicClassification`) == 1)) {
          stop(paste("Error! Invalid data for `carcinogenicClassification`. Must be a string:", `carcinogenicClassification`))
        }
        self$`carcinogenicClassification` <- `carcinogenicClassification`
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
    #' @return CarcinogenicClassificationResponse as a base R list.
    #' @examples
    #' # convert array of CarcinogenicClassificationResponse (x) to a data frame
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
    #' Convert CarcinogenicClassificationResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      CarcinogenicClassificationResponseObject <- list()
      if (!is.null(self$`exportDate`)) {
        CarcinogenicClassificationResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        CarcinogenicClassificationResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      if (!is.null(self$`cichemId`)) {
        CarcinogenicClassificationResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`dtxsid`)) {
        CarcinogenicClassificationResponseObject[["dtxsid"]] <-
          self$`dtxsid`
      }
      if (!is.null(self$`source`)) {
        CarcinogenicClassificationResponseObject[["source"]] <-
          self$`source`
      }
      if (!is.null(self$`exposureRoute`)) {
        CarcinogenicClassificationResponseObject[["exposureRoute"]] <-
          self$`exposureRoute`
      }
      if (!is.null(self$`sourceUrl`)) {
        CarcinogenicClassificationResponseObject[["sourceUrl"]] <-
          self$`sourceUrl`
      }
      if (!is.null(self$`citation`)) {
        CarcinogenicClassificationResponseObject[["citation"]] <-
          self$`citation`
      }
      if (!is.null(self$`studyYear`)) {
        CarcinogenicClassificationResponseObject[["studyYear"]] <-
          self$`studyYear`
      }
      if (!is.null(self$`reportYear`)) {
        CarcinogenicClassificationResponseObject[["reportYear"]] <-
          self$`reportYear`
      }
      if (!is.null(self$`id`)) {
        CarcinogenicClassificationResponseObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`carcinogenicClassification`)) {
        CarcinogenicClassificationResponseObject[["carcinogenicClassification"]] <-
          self$`carcinogenicClassification`
      }
      return(CarcinogenicClassificationResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of CarcinogenicClassificationResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of CarcinogenicClassificationResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`exportDate`)) {
        self$`exportDate` <- this_object$`exportDate`
      }
      if (!is.null(this_object$`dataVersion`)) {
        self$`dataVersion` <- this_object$`dataVersion`
      }
      if (!is.null(this_object$`cichemId`)) {
        self$`cichemId` <- this_object$`cichemId`
      }
      if (!is.null(this_object$`dtxsid`)) {
        self$`dtxsid` <- this_object$`dtxsid`
      }
      if (!is.null(this_object$`source`)) {
        self$`source` <- this_object$`source`
      }
      if (!is.null(this_object$`exposureRoute`)) {
        self$`exposureRoute` <- this_object$`exposureRoute`
      }
      if (!is.null(this_object$`sourceUrl`)) {
        self$`sourceUrl` <- this_object$`sourceUrl`
      }
      if (!is.null(this_object$`citation`)) {
        self$`citation` <- this_object$`citation`
      }
      if (!is.null(this_object$`studyYear`)) {
        self$`studyYear` <- this_object$`studyYear`
      }
      if (!is.null(this_object$`reportYear`)) {
        self$`reportYear` <- this_object$`reportYear`
      }
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`carcinogenicClassification`)) {
        self$`carcinogenicClassification` <- this_object$`carcinogenicClassification`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return CarcinogenicClassificationResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of CarcinogenicClassificationResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of CarcinogenicClassificationResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`exportDate` <- this_object$`exportDate`
      self$`dataVersion` <- this_object$`dataVersion`
      self$`cichemId` <- this_object$`cichemId`
      self$`dtxsid` <- this_object$`dtxsid`
      self$`source` <- this_object$`source`
      self$`exposureRoute` <- this_object$`exposureRoute`
      self$`sourceUrl` <- this_object$`sourceUrl`
      self$`citation` <- this_object$`citation`
      self$`studyYear` <- this_object$`studyYear`
      self$`reportYear` <- this_object$`reportYear`
      self$`id` <- this_object$`id`
      self$`carcinogenicClassification` <- this_object$`carcinogenicClassification`
      self
    },

    #' @description
    #' Validate JSON input with respect to CarcinogenicClassificationResponse and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
      # check the required field `exportDate`
      if (!is.null(input_json$`exportDate`)) {
        if (!(is.character(input_json$`exportDate`) && length(input_json$`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", input_json$`exportDate`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for CarcinogenicClassificationResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for CarcinogenicClassificationResponse: the required field `dataVersion` is missing."))
      }
      # check the required field `cichemId`
      if (!is.null(input_json$`cichemId`)) {
        if (!(is.character(input_json$`cichemId`) && length(input_json$`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", input_json$`cichemId`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for CarcinogenicClassificationResponse: the required field `cichemId` is missing."))
      }
      # check the required field `dtxsid`
      if (!is.null(input_json$`dtxsid`)) {
        if (!(is.character(input_json$`dtxsid`) && length(input_json$`dtxsid`) == 1)) {
          stop(paste("Error! Invalid data for `dtxsid`. Must be a string:", input_json$`dtxsid`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for CarcinogenicClassificationResponse: the required field `dtxsid` is missing."))
      }
      # check the required field `id`
      if (!is.null(input_json$`id`)) {
        if (!(is.numeric(input_json$`id`) && length(input_json$`id`) == 1)) {
          stop(paste("Error! Invalid data for `id`. Must be an integer:", input_json$`id`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for CarcinogenicClassificationResponse: the required field `id` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of CarcinogenicClassificationResponse
    toString = function() {
      self$toJSONString()
    },

    #' @description
    #' Return true if the values in all fields are valid.
    #'
    #' @return true if the values in all fields are valid.
    isValid = function() {
      # check if the required `exportDate` is null
      if (is.null(self$`exportDate`)) {
        return(FALSE)
      }

      # check if the required `dataVersion` is null
      if (is.null(self$`dataVersion`)) {
        return(FALSE)
      }

      # check if the required `cichemId` is null
      if (is.null(self$`cichemId`)) {
        return(FALSE)
      }

      # check if the required `dtxsid` is null
      if (is.null(self$`dtxsid`)) {
        return(FALSE)
      }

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
      # check if the required `exportDate` is null
      if (is.null(self$`exportDate`)) {
        invalid_fields["exportDate"] <- "Non-nullable required field `exportDate` cannot be null."
      }

      # check if the required `dataVersion` is null
      if (is.null(self$`dataVersion`)) {
        invalid_fields["dataVersion"] <- "Non-nullable required field `dataVersion` cannot be null."
      }

      # check if the required `cichemId` is null
      if (is.null(self$`cichemId`)) {
        invalid_fields["cichemId"] <- "Non-nullable required field `cichemId` cannot be null."
      }

      # check if the required `dtxsid` is null
      if (is.null(self$`dtxsid`)) {
        invalid_fields["dtxsid"] <- "Non-nullable required field `dtxsid` cannot be null."
      }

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
# CarcinogenicClassificationResponse$unlock()
#
## Below is an example to define the print function
# CarcinogenicClassificationResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# CarcinogenicClassificationResponse$lock()

