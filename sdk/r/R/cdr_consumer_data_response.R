#' Create a new CdrConsumerDataResponse
#'
#' @description
#' EPA CDR Consumer and Commercial use data
#'
#' @docType class
#' @title CdrConsumerDataResponse
#' @description CdrConsumerDataResponse Class
#' @format An \code{R6Class} generator object
#' @field id Table primary key integer
#' @field cichemId Chemical Insights Registry of Chemicals Identifier character
#' @field dtxsid EPA DSSTox Substance Identifier character
#' @field reportedChemicalName Chemical name as reported in source character [optional]
#' @field reportedChemicalId Chemical identifier as reported in source character [optional]
#' @field consumerCommercialProductCategory Consumer or commercial product category in which chemical is used, as reported in EPA CDR character [optional]
#' @field otherCategoryDescription Text description of other category from CDR character [optional]
#' @field epaFacilityRegistryId EPA Facility Registry Service Identifier character [optional]
#' @field siteAddressLine1 Facility address part 1 character [optional]
#' @field siteAddressLine2 Facility address part 2 character [optional]
#' @field siteCity Facility city character [optional]
#' @field siteCountyParish Facility county or parish character [optional]
#' @field siteState Facility state character [optional]
#' @field sitePostalCode Facility postal code character [optional]
#' @field exportDate Date exported from database character
#' @field dataVersion Database version character
#' @field shortCategory Short category name character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
CdrConsumerDataResponse <- R6::R6Class(
  "CdrConsumerDataResponse",
  public = list(
    `id` = NULL,
    `cichemId` = NULL,
    `dtxsid` = NULL,
    `reportedChemicalName` = NULL,
    `reportedChemicalId` = NULL,
    `consumerCommercialProductCategory` = NULL,
    `otherCategoryDescription` = NULL,
    `epaFacilityRegistryId` = NULL,
    `siteAddressLine1` = NULL,
    `siteAddressLine2` = NULL,
    `siteCity` = NULL,
    `siteCountyParish` = NULL,
    `siteState` = NULL,
    `sitePostalCode` = NULL,
    `exportDate` = NULL,
    `dataVersion` = NULL,
    `shortCategory` = NULL,

    #' @description
    #' Initialize a new CdrConsumerDataResponse class.
    #'
    #' @param id Table primary key
    #' @param cichemId Chemical Insights Registry of Chemicals Identifier
    #' @param dtxsid EPA DSSTox Substance Identifier
    #' @param exportDate Date exported from database
    #' @param dataVersion Database version
    #' @param reportedChemicalName Chemical name as reported in source
    #' @param reportedChemicalId Chemical identifier as reported in source
    #' @param consumerCommercialProductCategory Consumer or commercial product category in which chemical is used, as reported in EPA CDR
    #' @param otherCategoryDescription Text description of other category from CDR
    #' @param epaFacilityRegistryId EPA Facility Registry Service Identifier
    #' @param siteAddressLine1 Facility address part 1
    #' @param siteAddressLine2 Facility address part 2
    #' @param siteCity Facility city
    #' @param siteCountyParish Facility county or parish
    #' @param siteState Facility state
    #' @param sitePostalCode Facility postal code
    #' @param shortCategory Short category name
    #' @param ... Other optional arguments.
    initialize = function(`id`, `cichemId`, `dtxsid`, `exportDate`, `dataVersion`, `reportedChemicalName` = NULL, `reportedChemicalId` = NULL, `consumerCommercialProductCategory` = NULL, `otherCategoryDescription` = NULL, `epaFacilityRegistryId` = NULL, `siteAddressLine1` = NULL, `siteAddressLine2` = NULL, `siteCity` = NULL, `siteCountyParish` = NULL, `siteState` = NULL, `sitePostalCode` = NULL, `shortCategory` = NULL, ...) {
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
      if (!is.null(`reportedChemicalName`)) {
        if (!(is.character(`reportedChemicalName`) && length(`reportedChemicalName`) == 1)) {
          stop(paste("Error! Invalid data for `reportedChemicalName`. Must be a string:", `reportedChemicalName`))
        }
        self$`reportedChemicalName` <- `reportedChemicalName`
      }
      if (!is.null(`reportedChemicalId`)) {
        if (!(is.character(`reportedChemicalId`) && length(`reportedChemicalId`) == 1)) {
          stop(paste("Error! Invalid data for `reportedChemicalId`. Must be a string:", `reportedChemicalId`))
        }
        self$`reportedChemicalId` <- `reportedChemicalId`
      }
      if (!is.null(`consumerCommercialProductCategory`)) {
        if (!(is.character(`consumerCommercialProductCategory`) && length(`consumerCommercialProductCategory`) == 1)) {
          stop(paste("Error! Invalid data for `consumerCommercialProductCategory`. Must be a string:", `consumerCommercialProductCategory`))
        }
        self$`consumerCommercialProductCategory` <- `consumerCommercialProductCategory`
      }
      if (!is.null(`otherCategoryDescription`)) {
        if (!(is.character(`otherCategoryDescription`) && length(`otherCategoryDescription`) == 1)) {
          stop(paste("Error! Invalid data for `otherCategoryDescription`. Must be a string:", `otherCategoryDescription`))
        }
        self$`otherCategoryDescription` <- `otherCategoryDescription`
      }
      if (!is.null(`epaFacilityRegistryId`)) {
        if (!(is.character(`epaFacilityRegistryId`) && length(`epaFacilityRegistryId`) == 1)) {
          stop(paste("Error! Invalid data for `epaFacilityRegistryId`. Must be a string:", `epaFacilityRegistryId`))
        }
        self$`epaFacilityRegistryId` <- `epaFacilityRegistryId`
      }
      if (!is.null(`siteAddressLine1`)) {
        if (!(is.character(`siteAddressLine1`) && length(`siteAddressLine1`) == 1)) {
          stop(paste("Error! Invalid data for `siteAddressLine1`. Must be a string:", `siteAddressLine1`))
        }
        self$`siteAddressLine1` <- `siteAddressLine1`
      }
      if (!is.null(`siteAddressLine2`)) {
        if (!(is.character(`siteAddressLine2`) && length(`siteAddressLine2`) == 1)) {
          stop(paste("Error! Invalid data for `siteAddressLine2`. Must be a string:", `siteAddressLine2`))
        }
        self$`siteAddressLine2` <- `siteAddressLine2`
      }
      if (!is.null(`siteCity`)) {
        if (!(is.character(`siteCity`) && length(`siteCity`) == 1)) {
          stop(paste("Error! Invalid data for `siteCity`. Must be a string:", `siteCity`))
        }
        self$`siteCity` <- `siteCity`
      }
      if (!is.null(`siteCountyParish`)) {
        if (!(is.character(`siteCountyParish`) && length(`siteCountyParish`) == 1)) {
          stop(paste("Error! Invalid data for `siteCountyParish`. Must be a string:", `siteCountyParish`))
        }
        self$`siteCountyParish` <- `siteCountyParish`
      }
      if (!is.null(`siteState`)) {
        if (!(is.character(`siteState`) && length(`siteState`) == 1)) {
          stop(paste("Error! Invalid data for `siteState`. Must be a string:", `siteState`))
        }
        self$`siteState` <- `siteState`
      }
      if (!is.null(`sitePostalCode`)) {
        if (!(is.character(`sitePostalCode`) && length(`sitePostalCode`) == 1)) {
          stop(paste("Error! Invalid data for `sitePostalCode`. Must be a string:", `sitePostalCode`))
        }
        self$`sitePostalCode` <- `sitePostalCode`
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
    #' @return CdrConsumerDataResponse as a base R list.
    #' @examples
    #' # convert array of CdrConsumerDataResponse (x) to a data frame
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
    #' Convert CdrConsumerDataResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      CdrConsumerDataResponseObject <- list()
      if (!is.null(self$`id`)) {
        CdrConsumerDataResponseObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`cichemId`)) {
        CdrConsumerDataResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`dtxsid`)) {
        CdrConsumerDataResponseObject[["dtxsid"]] <-
          self$`dtxsid`
      }
      if (!is.null(self$`reportedChemicalName`)) {
        CdrConsumerDataResponseObject[["reportedChemicalName"]] <-
          self$`reportedChemicalName`
      }
      if (!is.null(self$`reportedChemicalId`)) {
        CdrConsumerDataResponseObject[["reportedChemicalId"]] <-
          self$`reportedChemicalId`
      }
      if (!is.null(self$`consumerCommercialProductCategory`)) {
        CdrConsumerDataResponseObject[["consumerCommercialProductCategory"]] <-
          self$`consumerCommercialProductCategory`
      }
      if (!is.null(self$`otherCategoryDescription`)) {
        CdrConsumerDataResponseObject[["otherCategoryDescription"]] <-
          self$`otherCategoryDescription`
      }
      if (!is.null(self$`epaFacilityRegistryId`)) {
        CdrConsumerDataResponseObject[["epaFacilityRegistryId"]] <-
          self$`epaFacilityRegistryId`
      }
      if (!is.null(self$`siteAddressLine1`)) {
        CdrConsumerDataResponseObject[["siteAddressLine1"]] <-
          self$`siteAddressLine1`
      }
      if (!is.null(self$`siteAddressLine2`)) {
        CdrConsumerDataResponseObject[["siteAddressLine2"]] <-
          self$`siteAddressLine2`
      }
      if (!is.null(self$`siteCity`)) {
        CdrConsumerDataResponseObject[["siteCity"]] <-
          self$`siteCity`
      }
      if (!is.null(self$`siteCountyParish`)) {
        CdrConsumerDataResponseObject[["siteCountyParish"]] <-
          self$`siteCountyParish`
      }
      if (!is.null(self$`siteState`)) {
        CdrConsumerDataResponseObject[["siteState"]] <-
          self$`siteState`
      }
      if (!is.null(self$`sitePostalCode`)) {
        CdrConsumerDataResponseObject[["sitePostalCode"]] <-
          self$`sitePostalCode`
      }
      if (!is.null(self$`exportDate`)) {
        CdrConsumerDataResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        CdrConsumerDataResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      if (!is.null(self$`shortCategory`)) {
        CdrConsumerDataResponseObject[["shortCategory"]] <-
          self$`shortCategory`
      }
      return(CdrConsumerDataResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of CdrConsumerDataResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of CdrConsumerDataResponse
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
      if (!is.null(this_object$`reportedChemicalName`)) {
        self$`reportedChemicalName` <- this_object$`reportedChemicalName`
      }
      if (!is.null(this_object$`reportedChemicalId`)) {
        self$`reportedChemicalId` <- this_object$`reportedChemicalId`
      }
      if (!is.null(this_object$`consumerCommercialProductCategory`)) {
        self$`consumerCommercialProductCategory` <- this_object$`consumerCommercialProductCategory`
      }
      if (!is.null(this_object$`otherCategoryDescription`)) {
        self$`otherCategoryDescription` <- this_object$`otherCategoryDescription`
      }
      if (!is.null(this_object$`epaFacilityRegistryId`)) {
        self$`epaFacilityRegistryId` <- this_object$`epaFacilityRegistryId`
      }
      if (!is.null(this_object$`siteAddressLine1`)) {
        self$`siteAddressLine1` <- this_object$`siteAddressLine1`
      }
      if (!is.null(this_object$`siteAddressLine2`)) {
        self$`siteAddressLine2` <- this_object$`siteAddressLine2`
      }
      if (!is.null(this_object$`siteCity`)) {
        self$`siteCity` <- this_object$`siteCity`
      }
      if (!is.null(this_object$`siteCountyParish`)) {
        self$`siteCountyParish` <- this_object$`siteCountyParish`
      }
      if (!is.null(this_object$`siteState`)) {
        self$`siteState` <- this_object$`siteState`
      }
      if (!is.null(this_object$`sitePostalCode`)) {
        self$`sitePostalCode` <- this_object$`sitePostalCode`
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
    #' @return CdrConsumerDataResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of CdrConsumerDataResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of CdrConsumerDataResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`cichemId` <- this_object$`cichemId`
      self$`dtxsid` <- this_object$`dtxsid`
      self$`reportedChemicalName` <- this_object$`reportedChemicalName`
      self$`reportedChemicalId` <- this_object$`reportedChemicalId`
      self$`consumerCommercialProductCategory` <- this_object$`consumerCommercialProductCategory`
      self$`otherCategoryDescription` <- this_object$`otherCategoryDescription`
      self$`epaFacilityRegistryId` <- this_object$`epaFacilityRegistryId`
      self$`siteAddressLine1` <- this_object$`siteAddressLine1`
      self$`siteAddressLine2` <- this_object$`siteAddressLine2`
      self$`siteCity` <- this_object$`siteCity`
      self$`siteCountyParish` <- this_object$`siteCountyParish`
      self$`siteState` <- this_object$`siteState`
      self$`sitePostalCode` <- this_object$`sitePostalCode`
      self$`exportDate` <- this_object$`exportDate`
      self$`dataVersion` <- this_object$`dataVersion`
      self$`shortCategory` <- this_object$`shortCategory`
      self
    },

    #' @description
    #' Validate JSON input with respect to CdrConsumerDataResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for CdrConsumerDataResponse: the required field `id` is missing."))
      }
      # check the required field `cichemId`
      if (!is.null(input_json$`cichemId`)) {
        if (!(is.character(input_json$`cichemId`) && length(input_json$`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", input_json$`cichemId`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for CdrConsumerDataResponse: the required field `cichemId` is missing."))
      }
      # check the required field `dtxsid`
      if (!is.null(input_json$`dtxsid`)) {
        if (!(is.character(input_json$`dtxsid`) && length(input_json$`dtxsid`) == 1)) {
          stop(paste("Error! Invalid data for `dtxsid`. Must be a string:", input_json$`dtxsid`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for CdrConsumerDataResponse: the required field `dtxsid` is missing."))
      }
      # check the required field `exportDate`
      if (!is.null(input_json$`exportDate`)) {
        if (!(is.character(input_json$`exportDate`) && length(input_json$`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", input_json$`exportDate`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for CdrConsumerDataResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for CdrConsumerDataResponse: the required field `dataVersion` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of CdrConsumerDataResponse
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
# CdrConsumerDataResponse$unlock()
#
## Below is an example to define the print function
# CdrConsumerDataResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# CdrConsumerDataResponse$lock()

