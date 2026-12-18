#' Create a new ProductCategoryResponse
#'
#' @description
#' Summary of product category occurrence in CiExpo-Use
#'
#' @docType class
#' @title ProductCategoryResponse
#' @description ProductCategoryResponse Class
#' @format An \code{R6Class} generator object
#' @field id Table primary key integer
#' @field cichemId Chemical Insights Chemical Identifier character
#' @field dtxsid EPA DSSTox Substance Identifier character
#' @field pucKind Product use category kind (e.g., formulation, article, occupation) character [optional]
#' @field generalCategory Product use category general category character [optional]
#' @field productFamily Product Use category product family character [optional]
#' @field productType Product use category product type character [optional]
#' @field numProducts Number of products integer [optional]
#' @field numProdsAuto Number of Products Auto-assigned integer [optional]
#' @field pucShort Short name for product use category character [optional]
#' @field pucCombined Combined name for product use category character [optional]
#' @field exportDate Date exported from database character
#' @field dataVersion Database version character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
ProductCategoryResponse <- R6::R6Class(
  "ProductCategoryResponse",
  public = list(
    `id` = NULL,
    `cichemId` = NULL,
    `dtxsid` = NULL,
    `pucKind` = NULL,
    `generalCategory` = NULL,
    `productFamily` = NULL,
    `productType` = NULL,
    `numProducts` = NULL,
    `numProdsAuto` = NULL,
    `pucShort` = NULL,
    `pucCombined` = NULL,
    `exportDate` = NULL,
    `dataVersion` = NULL,

    #' @description
    #' Initialize a new ProductCategoryResponse class.
    #'
    #' @param id Table primary key
    #' @param cichemId Chemical Insights Chemical Identifier
    #' @param dtxsid EPA DSSTox Substance Identifier
    #' @param exportDate Date exported from database
    #' @param dataVersion Database version
    #' @param pucKind Product use category kind (e.g., formulation, article, occupation)
    #' @param generalCategory Product use category general category
    #' @param productFamily Product Use category product family
    #' @param productType Product use category product type
    #' @param numProducts Number of products
    #' @param numProdsAuto Number of Products Auto-assigned
    #' @param pucShort Short name for product use category
    #' @param pucCombined Combined name for product use category
    #' @param ... Other optional arguments.
    initialize = function(`id`, `cichemId`, `dtxsid`, `exportDate`, `dataVersion`, `pucKind` = NULL, `generalCategory` = NULL, `productFamily` = NULL, `productType` = NULL, `numProducts` = NULL, `numProdsAuto` = NULL, `pucShort` = NULL, `pucCombined` = NULL, ...) {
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
      if (!missing(`dtxsid`)) {
        if (!(is.character(`dtxsid`) && length(`dtxsid`) == 1)) {
          stop(paste("Error! Invalid data for `dtxsid`. Must be a string:", `dtxsid`))
        }
        self$`dtxsid` <- `dtxsid`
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
      if (!is.null(`numProducts`)) {
        if (!(is.numeric(`numProducts`) && length(`numProducts`) == 1)) {
          stop(paste("Error! Invalid data for `numProducts`. Must be an integer:", `numProducts`))
        }
        self$`numProducts` <- `numProducts`
      }
      if (!is.null(`numProdsAuto`)) {
        if (!(is.numeric(`numProdsAuto`) && length(`numProdsAuto`) == 1)) {
          stop(paste("Error! Invalid data for `numProdsAuto`. Must be an integer:", `numProdsAuto`))
        }
        self$`numProdsAuto` <- `numProdsAuto`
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
    #' @return ProductCategoryResponse as a base R list.
    #' @examples
    #' # convert array of ProductCategoryResponse (x) to a data frame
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
    #' Convert ProductCategoryResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      ProductCategoryResponseObject <- list()
      if (!is.null(self$`id`)) {
        ProductCategoryResponseObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`cichemId`)) {
        ProductCategoryResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`dtxsid`)) {
        ProductCategoryResponseObject[["dtxsid"]] <-
          self$`dtxsid`
      }
      if (!is.null(self$`pucKind`)) {
        ProductCategoryResponseObject[["pucKind"]] <-
          self$`pucKind`
      }
      if (!is.null(self$`generalCategory`)) {
        ProductCategoryResponseObject[["generalCategory"]] <-
          self$`generalCategory`
      }
      if (!is.null(self$`productFamily`)) {
        ProductCategoryResponseObject[["productFamily"]] <-
          self$`productFamily`
      }
      if (!is.null(self$`productType`)) {
        ProductCategoryResponseObject[["productType"]] <-
          self$`productType`
      }
      if (!is.null(self$`numProducts`)) {
        ProductCategoryResponseObject[["numProducts"]] <-
          self$`numProducts`
      }
      if (!is.null(self$`numProdsAuto`)) {
        ProductCategoryResponseObject[["numProdsAuto"]] <-
          self$`numProdsAuto`
      }
      if (!is.null(self$`pucShort`)) {
        ProductCategoryResponseObject[["pucShort"]] <-
          self$`pucShort`
      }
      if (!is.null(self$`pucCombined`)) {
        ProductCategoryResponseObject[["pucCombined"]] <-
          self$`pucCombined`
      }
      if (!is.null(self$`exportDate`)) {
        ProductCategoryResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        ProductCategoryResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      return(ProductCategoryResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of ProductCategoryResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ProductCategoryResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`cichemId`)) {
        self$`cichemId` <- this_object$`cichemId`
      }
      if (!is.null(this_object$`dtxsid`)) {
        self$`dtxsid` <- this_object$`dtxsid`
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
      if (!is.null(this_object$`numProducts`)) {
        self$`numProducts` <- this_object$`numProducts`
      }
      if (!is.null(this_object$`numProdsAuto`)) {
        self$`numProdsAuto` <- this_object$`numProdsAuto`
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
    #' @return ProductCategoryResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of ProductCategoryResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ProductCategoryResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`cichemId` <- this_object$`cichemId`
      self$`dtxsid` <- this_object$`dtxsid`
      self$`pucKind` <- this_object$`pucKind`
      self$`generalCategory` <- this_object$`generalCategory`
      self$`productFamily` <- this_object$`productFamily`
      self$`productType` <- this_object$`productType`
      self$`numProducts` <- this_object$`numProducts`
      self$`numProdsAuto` <- this_object$`numProdsAuto`
      self$`pucShort` <- this_object$`pucShort`
      self$`pucCombined` <- this_object$`pucCombined`
      self$`exportDate` <- this_object$`exportDate`
      self$`dataVersion` <- this_object$`dataVersion`
      self
    },

    #' @description
    #' Validate JSON input with respect to ProductCategoryResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for ProductCategoryResponse: the required field `id` is missing."))
      }
      # check the required field `cichemId`
      if (!is.null(input_json$`cichemId`)) {
        if (!(is.character(input_json$`cichemId`) && length(input_json$`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", input_json$`cichemId`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ProductCategoryResponse: the required field `cichemId` is missing."))
      }
      # check the required field `dtxsid`
      if (!is.null(input_json$`dtxsid`)) {
        if (!(is.character(input_json$`dtxsid`) && length(input_json$`dtxsid`) == 1)) {
          stop(paste("Error! Invalid data for `dtxsid`. Must be a string:", input_json$`dtxsid`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ProductCategoryResponse: the required field `dtxsid` is missing."))
      }
      # check the required field `exportDate`
      if (!is.null(input_json$`exportDate`)) {
        if (!(is.character(input_json$`exportDate`) && length(input_json$`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", input_json$`exportDate`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ProductCategoryResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ProductCategoryResponse: the required field `dataVersion` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of ProductCategoryResponse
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

      # check if the required `dtxsid` is null
      if (is.null(self$`dtxsid`)) {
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

      # check if the required `dtxsid` is null
      if (is.null(self$`dtxsid`)) {
        invalid_fields["dtxsid"] <- "Non-nullable required field `dtxsid` cannot be null."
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
# ProductCategoryResponse$unlock()
#
## Below is an example to define the print function
# ProductCategoryResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# ProductCategoryResponse$lock()

