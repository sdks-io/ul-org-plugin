#' Create a new HtppCategoryResponse
#'
#' @description
#' HTPP category summary response
#'
#' @docType class
#' @title HtppCategoryResponse
#' @description HtppCategoryResponse Class
#' @format An \code{R6Class} generator object
#' @field id Unique identifier integer
#' @field cichemId Chemical Insights Unique Chemical ID character
#' @field spid Sample identifier character [optional]
#' @field species Species character [optional]
#' @field cellType Cell type character [optional]
#' @field catName Category name character [optional]
#' @field htppChannel HTPP channel character [optional]
#' @field htppModule HTPP module character [optional]
#' @field htppCompartment HTPP compartment character [optional]
#' @field hitcall Hit call value numeric [optional]
#' @field ac50 AC50 value numeric [optional]
#' @field seriesName Series name character [optional]
#' @field profileSeriesName Profile series name character [optional]
#' @field studyName Study name character [optional]
#' @field studySource Study source character [optional]
#' @field isInVitro In vitro flag character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
HtppCategoryResponse <- R6::R6Class(
  "HtppCategoryResponse",
  public = list(
    `id` = NULL,
    `cichemId` = NULL,
    `spid` = NULL,
    `species` = NULL,
    `cellType` = NULL,
    `catName` = NULL,
    `htppChannel` = NULL,
    `htppModule` = NULL,
    `htppCompartment` = NULL,
    `hitcall` = NULL,
    `ac50` = NULL,
    `seriesName` = NULL,
    `profileSeriesName` = NULL,
    `studyName` = NULL,
    `studySource` = NULL,
    `isInVitro` = NULL,

    #' @description
    #' Initialize a new HtppCategoryResponse class.
    #'
    #' @param id Unique identifier
    #' @param cichemId Chemical Insights Unique Chemical ID
    #' @param spid Sample identifier
    #' @param species Species
    #' @param cellType Cell type
    #' @param catName Category name
    #' @param htppChannel HTPP channel
    #' @param htppModule HTPP module
    #' @param htppCompartment HTPP compartment
    #' @param hitcall Hit call value
    #' @param ac50 AC50 value
    #' @param seriesName Series name
    #' @param profileSeriesName Profile series name
    #' @param studyName Study name
    #' @param studySource Study source
    #' @param isInVitro In vitro flag
    #' @param ... Other optional arguments.
    initialize = function(`id`, `cichemId`, `spid` = NULL, `species` = NULL, `cellType` = NULL, `catName` = NULL, `htppChannel` = NULL, `htppModule` = NULL, `htppCompartment` = NULL, `hitcall` = NULL, `ac50` = NULL, `seriesName` = NULL, `profileSeriesName` = NULL, `studyName` = NULL, `studySource` = NULL, `isInVitro` = NULL, ...) {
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
      if (!is.null(`spid`)) {
        if (!(is.character(`spid`) && length(`spid`) == 1)) {
          stop(paste("Error! Invalid data for `spid`. Must be a string:", `spid`))
        }
        self$`spid` <- `spid`
      }
      if (!is.null(`species`)) {
        if (!(is.character(`species`) && length(`species`) == 1)) {
          stop(paste("Error! Invalid data for `species`. Must be a string:", `species`))
        }
        self$`species` <- `species`
      }
      if (!is.null(`cellType`)) {
        if (!(is.character(`cellType`) && length(`cellType`) == 1)) {
          stop(paste("Error! Invalid data for `cellType`. Must be a string:", `cellType`))
        }
        self$`cellType` <- `cellType`
      }
      if (!is.null(`catName`)) {
        if (!(is.character(`catName`) && length(`catName`) == 1)) {
          stop(paste("Error! Invalid data for `catName`. Must be a string:", `catName`))
        }
        self$`catName` <- `catName`
      }
      if (!is.null(`htppChannel`)) {
        if (!(is.character(`htppChannel`) && length(`htppChannel`) == 1)) {
          stop(paste("Error! Invalid data for `htppChannel`. Must be a string:", `htppChannel`))
        }
        self$`htppChannel` <- `htppChannel`
      }
      if (!is.null(`htppModule`)) {
        if (!(is.character(`htppModule`) && length(`htppModule`) == 1)) {
          stop(paste("Error! Invalid data for `htppModule`. Must be a string:", `htppModule`))
        }
        self$`htppModule` <- `htppModule`
      }
      if (!is.null(`htppCompartment`)) {
        if (!(is.character(`htppCompartment`) && length(`htppCompartment`) == 1)) {
          stop(paste("Error! Invalid data for `htppCompartment`. Must be a string:", `htppCompartment`))
        }
        self$`htppCompartment` <- `htppCompartment`
      }
      if (!is.null(`hitcall`)) {
        self$`hitcall` <- `hitcall`
      }
      if (!is.null(`ac50`)) {
        self$`ac50` <- `ac50`
      }
      if (!is.null(`seriesName`)) {
        if (!(is.character(`seriesName`) && length(`seriesName`) == 1)) {
          stop(paste("Error! Invalid data for `seriesName`. Must be a string:", `seriesName`))
        }
        self$`seriesName` <- `seriesName`
      }
      if (!is.null(`profileSeriesName`)) {
        if (!(is.character(`profileSeriesName`) && length(`profileSeriesName`) == 1)) {
          stop(paste("Error! Invalid data for `profileSeriesName`. Must be a string:", `profileSeriesName`))
        }
        self$`profileSeriesName` <- `profileSeriesName`
      }
      if (!is.null(`studyName`)) {
        if (!(is.character(`studyName`) && length(`studyName`) == 1)) {
          stop(paste("Error! Invalid data for `studyName`. Must be a string:", `studyName`))
        }
        self$`studyName` <- `studyName`
      }
      if (!is.null(`studySource`)) {
        if (!(is.character(`studySource`) && length(`studySource`) == 1)) {
          stop(paste("Error! Invalid data for `studySource`. Must be a string:", `studySource`))
        }
        self$`studySource` <- `studySource`
      }
      if (!is.null(`isInVitro`)) {
        if (!(is.logical(`isInVitro`) && length(`isInVitro`) == 1)) {
          stop(paste("Error! Invalid data for `isInVitro`. Must be a boolean:", `isInVitro`))
        }
        self$`isInVitro` <- `isInVitro`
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
    #' @return HtppCategoryResponse as a base R list.
    #' @examples
    #' # convert array of HtppCategoryResponse (x) to a data frame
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
    #' Convert HtppCategoryResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      HtppCategoryResponseObject <- list()
      if (!is.null(self$`id`)) {
        HtppCategoryResponseObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`cichemId`)) {
        HtppCategoryResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`spid`)) {
        HtppCategoryResponseObject[["spid"]] <-
          self$`spid`
      }
      if (!is.null(self$`species`)) {
        HtppCategoryResponseObject[["species"]] <-
          self$`species`
      }
      if (!is.null(self$`cellType`)) {
        HtppCategoryResponseObject[["cellType"]] <-
          self$`cellType`
      }
      if (!is.null(self$`catName`)) {
        HtppCategoryResponseObject[["catName"]] <-
          self$`catName`
      }
      if (!is.null(self$`htppChannel`)) {
        HtppCategoryResponseObject[["htppChannel"]] <-
          self$`htppChannel`
      }
      if (!is.null(self$`htppModule`)) {
        HtppCategoryResponseObject[["htppModule"]] <-
          self$`htppModule`
      }
      if (!is.null(self$`htppCompartment`)) {
        HtppCategoryResponseObject[["htppCompartment"]] <-
          self$`htppCompartment`
      }
      if (!is.null(self$`hitcall`)) {
        HtppCategoryResponseObject[["hitcall"]] <-
          self$`hitcall`
      }
      if (!is.null(self$`ac50`)) {
        HtppCategoryResponseObject[["ac50"]] <-
          self$`ac50`
      }
      if (!is.null(self$`seriesName`)) {
        HtppCategoryResponseObject[["seriesName"]] <-
          self$`seriesName`
      }
      if (!is.null(self$`profileSeriesName`)) {
        HtppCategoryResponseObject[["profileSeriesName"]] <-
          self$`profileSeriesName`
      }
      if (!is.null(self$`studyName`)) {
        HtppCategoryResponseObject[["studyName"]] <-
          self$`studyName`
      }
      if (!is.null(self$`studySource`)) {
        HtppCategoryResponseObject[["studySource"]] <-
          self$`studySource`
      }
      if (!is.null(self$`isInVitro`)) {
        HtppCategoryResponseObject[["isInVitro"]] <-
          self$`isInVitro`
      }
      return(HtppCategoryResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of HtppCategoryResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of HtppCategoryResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`cichemId`)) {
        self$`cichemId` <- this_object$`cichemId`
      }
      if (!is.null(this_object$`spid`)) {
        self$`spid` <- this_object$`spid`
      }
      if (!is.null(this_object$`species`)) {
        self$`species` <- this_object$`species`
      }
      if (!is.null(this_object$`cellType`)) {
        self$`cellType` <- this_object$`cellType`
      }
      if (!is.null(this_object$`catName`)) {
        self$`catName` <- this_object$`catName`
      }
      if (!is.null(this_object$`htppChannel`)) {
        self$`htppChannel` <- this_object$`htppChannel`
      }
      if (!is.null(this_object$`htppModule`)) {
        self$`htppModule` <- this_object$`htppModule`
      }
      if (!is.null(this_object$`htppCompartment`)) {
        self$`htppCompartment` <- this_object$`htppCompartment`
      }
      if (!is.null(this_object$`hitcall`)) {
        self$`hitcall` <- this_object$`hitcall`
      }
      if (!is.null(this_object$`ac50`)) {
        self$`ac50` <- this_object$`ac50`
      }
      if (!is.null(this_object$`seriesName`)) {
        self$`seriesName` <- this_object$`seriesName`
      }
      if (!is.null(this_object$`profileSeriesName`)) {
        self$`profileSeriesName` <- this_object$`profileSeriesName`
      }
      if (!is.null(this_object$`studyName`)) {
        self$`studyName` <- this_object$`studyName`
      }
      if (!is.null(this_object$`studySource`)) {
        self$`studySource` <- this_object$`studySource`
      }
      if (!is.null(this_object$`isInVitro`)) {
        self$`isInVitro` <- this_object$`isInVitro`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return HtppCategoryResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of HtppCategoryResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of HtppCategoryResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`cichemId` <- this_object$`cichemId`
      self$`spid` <- this_object$`spid`
      self$`species` <- this_object$`species`
      self$`cellType` <- this_object$`cellType`
      self$`catName` <- this_object$`catName`
      self$`htppChannel` <- this_object$`htppChannel`
      self$`htppModule` <- this_object$`htppModule`
      self$`htppCompartment` <- this_object$`htppCompartment`
      self$`hitcall` <- this_object$`hitcall`
      self$`ac50` <- this_object$`ac50`
      self$`seriesName` <- this_object$`seriesName`
      self$`profileSeriesName` <- this_object$`profileSeriesName`
      self$`studyName` <- this_object$`studyName`
      self$`studySource` <- this_object$`studySource`
      self$`isInVitro` <- this_object$`isInVitro`
      self
    },

    #' @description
    #' Validate JSON input with respect to HtppCategoryResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for HtppCategoryResponse: the required field `id` is missing."))
      }
      # check the required field `cichemId`
      if (!is.null(input_json$`cichemId`)) {
        if (!(is.character(input_json$`cichemId`) && length(input_json$`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", input_json$`cichemId`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for HtppCategoryResponse: the required field `cichemId` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of HtppCategoryResponse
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
# HtppCategoryResponse$unlock()
#
## Below is an example to define the print function
# HtppCategoryResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# HtppCategoryResponse$lock()

