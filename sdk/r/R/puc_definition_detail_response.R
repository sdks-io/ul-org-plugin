#' Create a new PucDefinitionDetailResponse
#'
#' @description
#' PucDefinitionDetailResponse Class
#'
#' @docType class
#' @title PucDefinitionDetailResponse
#' @description PucDefinitionDetailResponse Class
#' @format An \code{R6Class} generator object
#' @field id Table primary key integer
#' @field pucKind Product use category kind (e.g., formulation, article, occupation) character [optional]
#' @field generalCategory Product use category general category character [optional]
#' @field productFamily Product Use category product family character [optional]
#' @field productType Product use category product type character [optional]
#' @field pucDefinition Product Use Category definition character [optional]
#' @field pucShort Short name for product use category character [optional]
#' @field pucCombined Combined name for product use category character [optional]
#' @field exportDate Date exported from database character
#' @field dataVersion Database version character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
PucDefinitionDetailResponse <- R6::R6Class(
  "PucDefinitionDetailResponse",
  public = list(
    `id` = NULL,
    `pucKind` = NULL,
    `generalCategory` = NULL,
    `productFamily` = NULL,
    `productType` = NULL,
    `pucDefinition` = NULL,
    `pucShort` = NULL,
    `pucCombined` = NULL,
    `exportDate` = NULL,
    `dataVersion` = NULL,

    #' @description
    #' Initialize a new PucDefinitionDetailResponse class.
    #'
    #' @param id Table primary key
    #' @param exportDate Date exported from database
    #' @param dataVersion Database version
    #' @param pucKind Product use category kind (e.g., formulation, article, occupation)
    #' @param generalCategory Product use category general category
    #' @param productFamily Product Use category product family
    #' @param productType Product use category product type
    #' @param pucDefinition Product Use Category definition
    #' @param pucShort Short name for product use category
    #' @param pucCombined Combined name for product use category
    #' @param ... Other optional arguments.
    initialize = function(`id`, `exportDate`, `dataVersion`, `pucKind` = NULL, `generalCategory` = NULL, `productFamily` = NULL, `productType` = NULL, `pucDefinition` = NULL, `pucShort` = NULL, `pucCombined` = NULL, ...) {
      if (!missing(`id`)) {
        if (!(is.numeric(`id`) && length(`id`) == 1)) {
          stop(paste("Error! Invalid data for `id`. Must be an integer:", `id`))
        }
        self$`id` <- `id`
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
      if (!is.null(`pucKind`)) {
        if (!(is.character(`pucKind`) && length(`pucKind`) == 1)) {
          stop(paste("Error! Invalid data for `pucKind`. Must be a string:", `pucKind`))
        }
        self$`pucKind` <- `pucKind`
      }
      if (!is.null(`generalCategory`)) {
        if (!(is.character(`generalCategory`) && length(`generalCategory`) == 1)) {
          stop(paste("Error! Invalid data for `generalCategory`. Must be a string:", `generalCategory`))
        }
        self$`generalCategory` <- `generalCategory`
      }
      if (!is.null(`productFamily`)) {
        if (!(is.character(`productFamily`) && length(`productFamily`) == 1)) {
          stop(paste("Error! Invalid data for `productFamily`. Must be a string:", `productFamily`))
        }
        self$`productFamily` <- `productFamily`
      }
      if (!is.null(`productType`)) {
        if (!(is.character(`productType`) && length(`productType`) == 1)) {
          stop(paste("Error! Invalid data for `productType`. Must be a string:", `productType`))
        }
        self$`productType` <- `productType`
      }
      if (!is.null(`pucDefinition`)) {
        if (!(is.character(`pucDefinition`) && length(`pucDefinition`) == 1)) {
          stop(paste("Error! Invalid data for `pucDefinition`. Must be a string:", `pucDefinition`))
        }
        self$`pucDefinition` <- `pucDefinition`
      }
      if (!is.null(`pucShort`)) {
        if (!(is.character(`pucShort`) && length(`pucShort`) == 1)) {
          stop(paste("Error! Invalid data for `pucShort`. Must be a string:", `pucShort`))
        }
        self$`pucShort` <- `pucShort`
      }
      if (!is.null(`pucCombined`)) {
        if (!(is.character(`pucCombined`) && length(`pucCombined`) == 1)) {
          stop(paste("Error! Invalid data for `pucCombined`. Must be a string:", `pucCombined`))
        }
        self$`pucCombined` <- `pucCombined`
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
    #' @return PucDefinitionDetailResponse as a base R list.
    #' @examples
    #' # convert array of PucDefinitionDetailResponse (x) to a data frame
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
    #' Convert PucDefinitionDetailResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      PucDefinitionDetailResponseObject <- list()
      if (!is.null(self$`id`)) {
        PucDefinitionDetailResponseObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`pucKind`)) {
        PucDefinitionDetailResponseObject[["pucKind"]] <-
          self$`pucKind`
      }
      if (!is.null(self$`generalCategory`)) {
        PucDefinitionDetailResponseObject[["generalCategory"]] <-
          self$`generalCategory`
      }
      if (!is.null(self$`productFamily`)) {
        PucDefinitionDetailResponseObject[["productFamily"]] <-
          self$`productFamily`
      }
      if (!is.null(self$`productType`)) {
        PucDefinitionDetailResponseObject[["productType"]] <-
          self$`productType`
      }
      if (!is.null(self$`pucDefinition`)) {
        PucDefinitionDetailResponseObject[["pucDefinition"]] <-
          self$`pucDefinition`
      }
      if (!is.null(self$`pucShort`)) {
        PucDefinitionDetailResponseObject[["pucShort"]] <-
          self$`pucShort`
      }
      if (!is.null(self$`pucCombined`)) {
        PucDefinitionDetailResponseObject[["pucCombined"]] <-
          self$`pucCombined`
      }
      if (!is.null(self$`exportDate`)) {
        PucDefinitionDetailResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        PucDefinitionDetailResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      return(PucDefinitionDetailResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of PucDefinitionDetailResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of PucDefinitionDetailResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`pucKind`)) {
        self$`pucKind` <- this_object$`pucKind`
      }
      if (!is.null(this_object$`generalCategory`)) {
        self$`generalCategory` <- this_object$`generalCategory`
      }
      if (!is.null(this_object$`productFamily`)) {
        self$`productFamily` <- this_object$`productFamily`
      }
      if (!is.null(this_object$`productType`)) {
        self$`productType` <- this_object$`productType`
      }
      if (!is.null(this_object$`pucDefinition`)) {
        self$`pucDefinition` <- this_object$`pucDefinition`
      }
      if (!is.null(this_object$`pucShort`)) {
        self$`pucShort` <- this_object$`pucShort`
      }
      if (!is.null(this_object$`pucCombined`)) {
        self$`pucCombined` <- this_object$`pucCombined`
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
    #' @return PucDefinitionDetailResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of PucDefinitionDetailResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of PucDefinitionDetailResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`pucKind` <- this_object$`pucKind`
      self$`generalCategory` <- this_object$`generalCategory`
      self$`productFamily` <- this_object$`productFamily`
      self$`productType` <- this_object$`productType`
      self$`pucDefinition` <- this_object$`pucDefinition`
      self$`pucShort` <- this_object$`pucShort`
      self$`pucCombined` <- this_object$`pucCombined`
      self$`exportDate` <- this_object$`exportDate`
      self$`dataVersion` <- this_object$`dataVersion`
      self
    },

    #' @description
    #' Validate JSON input with respect to PucDefinitionDetailResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for PucDefinitionDetailResponse: the required field `id` is missing."))
      }
      # check the required field `exportDate`
      if (!is.null(input_json$`exportDate`)) {
        if (!(is.character(input_json$`exportDate`) && length(input_json$`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", input_json$`exportDate`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for PucDefinitionDetailResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for PucDefinitionDetailResponse: the required field `dataVersion` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of PucDefinitionDetailResponse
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
# PucDefinitionDetailResponse$unlock()
#
## Below is an example to define the print function
# PucDefinitionDetailResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# PucDefinitionDetailResponse$lock()

