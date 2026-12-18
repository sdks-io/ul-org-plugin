#' Create a new ProductCompositionResponse
#'
#' @description
#' Composition of consumer products in CiExpo-Use
#'
#' @docType class
#' @title ProductCompositionResponse
#' @description ProductCompositionResponse Class
#' @format An \code{R6Class} generator object
#' @field id Table primary key integer
#' @field cichemId Chemical Insights Registry of Chemicals Identifier character
#' @field productName Product name as reported in source document character [optional]
#' @field cleanMinWf Cleaned minimum weight fraction of chemical in product, where available numeric [optional]
#' @field cleanCentralWf Cleaned central weight fraction of chemical in product, where available numeric [optional]
#' @field cleanMaxWf Cleaned maximum weight fraction of chemical in product, where available numeric [optional]
#' @field pucKind Product use category kind (e.g., formulation, article, occupation) character [optional]
#' @field generalCategory Product use category general category character [optional]
#' @field productFamily Product Use category product family character [optional]
#' @field productType Product use category product type character [optional]
#' @field upc Universal Product Code associated with product, where available character [optional]
#' @field component Product component character [optional]
#' @field functionCategory Chemical function category, either OECD harmonized category or custom harmonized category character [optional]
#' @field exportDate Date exported from database character
#' @field dataVersion Database version character
#' @field pucClassificationMethod Product use category classification method character [optional]
#' @field pucShort Short name for product use category character [optional]
#' @field pucCombined Combined name for product use category character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
ProductCompositionResponse <- R6::R6Class(
  "ProductCompositionResponse",
  public = list(
    `id` = NULL,
    `cichemId` = NULL,
    `productName` = NULL,
    `cleanMinWf` = NULL,
    `cleanCentralWf` = NULL,
    `cleanMaxWf` = NULL,
    `pucKind` = NULL,
    `generalCategory` = NULL,
    `productFamily` = NULL,
    `productType` = NULL,
    `upc` = NULL,
    `component` = NULL,
    `functionCategory` = NULL,
    `exportDate` = NULL,
    `dataVersion` = NULL,
    `pucClassificationMethod` = NULL,
    `pucShort` = NULL,
    `pucCombined` = NULL,

    #' @description
    #' Initialize a new ProductCompositionResponse class.
    #'
    #' @param id Table primary key
    #' @param cichemId Chemical Insights Registry of Chemicals Identifier
    #' @param exportDate Date exported from database
    #' @param dataVersion Database version
    #' @param productName Product name as reported in source document
    #' @param cleanMinWf Cleaned minimum weight fraction of chemical in product, where available
    #' @param cleanCentralWf Cleaned central weight fraction of chemical in product, where available
    #' @param cleanMaxWf Cleaned maximum weight fraction of chemical in product, where available
    #' @param pucKind Product use category kind (e.g., formulation, article, occupation)
    #' @param generalCategory Product use category general category
    #' @param productFamily Product Use category product family
    #' @param productType Product use category product type
    #' @param upc Universal Product Code associated with product, where available
    #' @param component Product component
    #' @param functionCategory Chemical function category, either OECD harmonized category or custom harmonized category
    #' @param pucClassificationMethod Product use category classification method
    #' @param pucShort Short name for product use category
    #' @param pucCombined Combined name for product use category
    #' @param ... Other optional arguments.
    initialize = function(`id`, `cichemId`, `exportDate`, `dataVersion`, `productName` = NULL, `cleanMinWf` = NULL, `cleanCentralWf` = NULL, `cleanMaxWf` = NULL, `pucKind` = NULL, `generalCategory` = NULL, `productFamily` = NULL, `productType` = NULL, `upc` = NULL, `component` = NULL, `functionCategory` = NULL, `pucClassificationMethod` = NULL, `pucShort` = NULL, `pucCombined` = NULL, ...) {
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
      if (!is.null(`productName`)) {
        if (!(is.character(`productName`) && length(`productName`) == 1)) {
          stop(paste("Error! Invalid data for `productName`. Must be a string:", `productName`))
        }
        self$`productName` <- `productName`
      }
      if (!is.null(`cleanMinWf`)) {
        self$`cleanMinWf` <- `cleanMinWf`
      }
      if (!is.null(`cleanCentralWf`)) {
        self$`cleanCentralWf` <- `cleanCentralWf`
      }
      if (!is.null(`cleanMaxWf`)) {
        self$`cleanMaxWf` <- `cleanMaxWf`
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
      if (!is.null(`upc`)) {
        if (!(is.character(`upc`) && length(`upc`) == 1)) {
          stop(paste("Error! Invalid data for `upc`. Must be a string:", `upc`))
        }
        self$`upc` <- `upc`
      }
      if (!is.null(`component`)) {
        if (!(is.character(`component`) && length(`component`) == 1)) {
          stop(paste("Error! Invalid data for `component`. Must be a string:", `component`))
        }
        self$`component` <- `component`
      }
      if (!is.null(`functionCategory`)) {
        if (!(is.character(`functionCategory`) && length(`functionCategory`) == 1)) {
          stop(paste("Error! Invalid data for `functionCategory`. Must be a string:", `functionCategory`))
        }
        self$`functionCategory` <- `functionCategory`
      }
      if (!is.null(`pucClassificationMethod`)) {
        if (!(is.character(`pucClassificationMethod`) && length(`pucClassificationMethod`) == 1)) {
          stop(paste("Error! Invalid data for `pucClassificationMethod`. Must be a string:", `pucClassificationMethod`))
        }
        self$`pucClassificationMethod` <- `pucClassificationMethod`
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
    #' @return ProductCompositionResponse as a base R list.
    #' @examples
    #' # convert array of ProductCompositionResponse (x) to a data frame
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
    #' Convert ProductCompositionResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      ProductCompositionResponseObject <- list()
      if (!is.null(self$`id`)) {
        ProductCompositionResponseObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`cichemId`)) {
        ProductCompositionResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`productName`)) {
        ProductCompositionResponseObject[["productName"]] <-
          self$`productName`
      }
      if (!is.null(self$`cleanMinWf`)) {
        ProductCompositionResponseObject[["cleanMinWf"]] <-
          self$`cleanMinWf`
      }
      if (!is.null(self$`cleanCentralWf`)) {
        ProductCompositionResponseObject[["cleanCentralWf"]] <-
          self$`cleanCentralWf`
      }
      if (!is.null(self$`cleanMaxWf`)) {
        ProductCompositionResponseObject[["cleanMaxWf"]] <-
          self$`cleanMaxWf`
      }
      if (!is.null(self$`pucKind`)) {
        ProductCompositionResponseObject[["pucKind"]] <-
          self$`pucKind`
      }
      if (!is.null(self$`generalCategory`)) {
        ProductCompositionResponseObject[["generalCategory"]] <-
          self$`generalCategory`
      }
      if (!is.null(self$`productFamily`)) {
        ProductCompositionResponseObject[["productFamily"]] <-
          self$`productFamily`
      }
      if (!is.null(self$`productType`)) {
        ProductCompositionResponseObject[["productType"]] <-
          self$`productType`
      }
      if (!is.null(self$`upc`)) {
        ProductCompositionResponseObject[["upc"]] <-
          self$`upc`
      }
      if (!is.null(self$`component`)) {
        ProductCompositionResponseObject[["component"]] <-
          self$`component`
      }
      if (!is.null(self$`functionCategory`)) {
        ProductCompositionResponseObject[["functionCategory"]] <-
          self$`functionCategory`
      }
      if (!is.null(self$`exportDate`)) {
        ProductCompositionResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        ProductCompositionResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      if (!is.null(self$`pucClassificationMethod`)) {
        ProductCompositionResponseObject[["pucClassificationMethod"]] <-
          self$`pucClassificationMethod`
      }
      if (!is.null(self$`pucShort`)) {
        ProductCompositionResponseObject[["pucShort"]] <-
          self$`pucShort`
      }
      if (!is.null(self$`pucCombined`)) {
        ProductCompositionResponseObject[["pucCombined"]] <-
          self$`pucCombined`
      }
      return(ProductCompositionResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of ProductCompositionResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ProductCompositionResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`cichemId`)) {
        self$`cichemId` <- this_object$`cichemId`
      }
      if (!is.null(this_object$`productName`)) {
        self$`productName` <- this_object$`productName`
      }
      if (!is.null(this_object$`cleanMinWf`)) {
        self$`cleanMinWf` <- this_object$`cleanMinWf`
      }
      if (!is.null(this_object$`cleanCentralWf`)) {
        self$`cleanCentralWf` <- this_object$`cleanCentralWf`
      }
      if (!is.null(this_object$`cleanMaxWf`)) {
        self$`cleanMaxWf` <- this_object$`cleanMaxWf`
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
      if (!is.null(this_object$`upc`)) {
        self$`upc` <- this_object$`upc`
      }
      if (!is.null(this_object$`component`)) {
        self$`component` <- this_object$`component`
      }
      if (!is.null(this_object$`functionCategory`)) {
        self$`functionCategory` <- this_object$`functionCategory`
      }
      if (!is.null(this_object$`exportDate`)) {
        self$`exportDate` <- this_object$`exportDate`
      }
      if (!is.null(this_object$`dataVersion`)) {
        self$`dataVersion` <- this_object$`dataVersion`
      }
      if (!is.null(this_object$`pucClassificationMethod`)) {
        self$`pucClassificationMethod` <- this_object$`pucClassificationMethod`
      }
      if (!is.null(this_object$`pucShort`)) {
        self$`pucShort` <- this_object$`pucShort`
      }
      if (!is.null(this_object$`pucCombined`)) {
        self$`pucCombined` <- this_object$`pucCombined`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return ProductCompositionResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of ProductCompositionResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ProductCompositionResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`cichemId` <- this_object$`cichemId`
      self$`productName` <- this_object$`productName`
      self$`cleanMinWf` <- this_object$`cleanMinWf`
      self$`cleanCentralWf` <- this_object$`cleanCentralWf`
      self$`cleanMaxWf` <- this_object$`cleanMaxWf`
      self$`pucKind` <- this_object$`pucKind`
      self$`generalCategory` <- this_object$`generalCategory`
      self$`productFamily` <- this_object$`productFamily`
      self$`productType` <- this_object$`productType`
      self$`upc` <- this_object$`upc`
      self$`component` <- this_object$`component`
      self$`functionCategory` <- this_object$`functionCategory`
      self$`exportDate` <- this_object$`exportDate`
      self$`dataVersion` <- this_object$`dataVersion`
      self$`pucClassificationMethod` <- this_object$`pucClassificationMethod`
      self$`pucShort` <- this_object$`pucShort`
      self$`pucCombined` <- this_object$`pucCombined`
      self
    },

    #' @description
    #' Validate JSON input with respect to ProductCompositionResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for ProductCompositionResponse: the required field `id` is missing."))
      }
      # check the required field `cichemId`
      if (!is.null(input_json$`cichemId`)) {
        if (!(is.character(input_json$`cichemId`) && length(input_json$`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", input_json$`cichemId`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ProductCompositionResponse: the required field `cichemId` is missing."))
      }
      # check the required field `exportDate`
      if (!is.null(input_json$`exportDate`)) {
        if (!(is.character(input_json$`exportDate`) && length(input_json$`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", input_json$`exportDate`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ProductCompositionResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ProductCompositionResponse: the required field `dataVersion` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of ProductCompositionResponse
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
# ProductCompositionResponse$unlock()
#
## Below is an example to define the print function
# ProductCompositionResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# ProductCompositionResponse$lock()

