#' Create a new ChemicalCollectionNavigatorHzdThmbResponse
#'
#' @description
#' Hazard thumbnail data-domain summary collection (cipher-hzd-thmb projection). Chemical collections summarizing the chemical coverage in each data domain (i.e. exposure, toxicokinetics, hazard, risk).
#'
#' @docType class
#' @title ChemicalCollectionNavigatorHzdThmbResponse
#' @description ChemicalCollectionNavigatorHzdThmbResponse Class
#' @format An \code{R6Class} generator object
#' @field id Database primary key for the data-domain summary collection integer
#' @field collectionId Collection identifier stored in the collection_id column integer [optional]
#' @field weight Collection weight (higher weight = higher priority) numeric [optional]
#' @field description Collection description character [optional]
#' @field chemicalCount Number of chemicals in collection integer [optional]
#' @field name Short name for collection character [optional]
#' @field subgroup Subdomain within the larger data domain; same value as subdomain, retained for backward compatibility character [optional]
#' @field subdomain Indicates a subdomain within the larger data domain (e.g. in vivo vs. in vitro hazard information) character [optional]
#' @field subdomainCount Number of chemicals in the subdomain integer [optional]
#' @field totalCount Number of chemicals in the full data domain integer [optional]
#' @field projection Projection discriminator identifying this response variant character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
ChemicalCollectionNavigatorHzdThmbResponse <- R6::R6Class(
  "ChemicalCollectionNavigatorHzdThmbResponse",
  public = list(
    `id` = NULL,
    `collectionId` = NULL,
    `weight` = NULL,
    `description` = NULL,
    `chemicalCount` = NULL,
    `name` = NULL,
    `subgroup` = NULL,
    `subdomain` = NULL,
    `subdomainCount` = NULL,
    `totalCount` = NULL,
    `projection` = NULL,

    #' @description
    #' Initialize a new ChemicalCollectionNavigatorHzdThmbResponse class.
    #'
    #' @param id Database primary key for the data-domain summary collection
    #' @param projection Projection discriminator identifying this response variant
    #' @param collectionId Collection identifier stored in the collection_id column
    #' @param weight Collection weight (higher weight = higher priority)
    #' @param description Collection description
    #' @param chemicalCount Number of chemicals in collection
    #' @param name Short name for collection
    #' @param subgroup Subdomain within the larger data domain; same value as subdomain, retained for backward compatibility
    #' @param subdomain Indicates a subdomain within the larger data domain (e.g. in vivo vs. in vitro hazard information)
    #' @param subdomainCount Number of chemicals in the subdomain
    #' @param totalCount Number of chemicals in the full data domain
    #' @param ... Other optional arguments.
    initialize = function(`id`, `projection`, `collectionId` = NULL, `weight` = NULL, `description` = NULL, `chemicalCount` = NULL, `name` = NULL, `subgroup` = NULL, `subdomain` = NULL, `subdomainCount` = NULL, `totalCount` = NULL, ...) {
      if (!missing(`id`)) {
        if (!(is.numeric(`id`) && length(`id`) == 1)) {
          stop(paste("Error! Invalid data for `id`. Must be an integer:", `id`))
        }
        self$`id` <- `id`
      }
      if (!missing(`projection`)) {
        if (!(`projection` %in% c("cipher-hzd-thmb"))) {
          stop(paste("Error! \"", `projection`, "\" cannot be assigned to `projection`. Must be \"cipher-hzd-thmb\".", sep = ""))
        }
        if (!(is.character(`projection`) && length(`projection`) == 1)) {
          stop(paste("Error! Invalid data for `projection`. Must be a string:", `projection`))
        }
        self$`projection` <- `projection`
      }
      if (!is.null(`collectionId`)) {
        if (!(is.numeric(`collectionId`) && length(`collectionId`) == 1)) {
          stop(paste("Error! Invalid data for `collectionId`. Must be an integer:", `collectionId`))
        }
        self$`collectionId` <- `collectionId`
      }
      if (!is.null(`weight`)) {
        self$`weight` <- `weight`
      }
      if (!is.null(`description`)) {
        if (!(is.character(`description`) && length(`description`) == 1)) {
          stop(paste("Error! Invalid data for `description`. Must be a string:", `description`))
        }
        self$`description` <- `description`
      }
      if (!is.null(`chemicalCount`)) {
        if (!(is.numeric(`chemicalCount`) && length(`chemicalCount`) == 1)) {
          stop(paste("Error! Invalid data for `chemicalCount`. Must be an integer:", `chemicalCount`))
        }
        self$`chemicalCount` <- `chemicalCount`
      }
      if (!is.null(`name`)) {
        if (!(is.character(`name`) && length(`name`) == 1)) {
          stop(paste("Error! Invalid data for `name`. Must be a string:", `name`))
        }
        self$`name` <- `name`
      }
      if (!is.null(`subgroup`)) {
        if (!(is.character(`subgroup`) && length(`subgroup`) == 1)) {
          stop(paste("Error! Invalid data for `subgroup`. Must be a string:", `subgroup`))
        }
        self$`subgroup` <- `subgroup`
      }
      if (!is.null(`subdomain`)) {
        if (!(is.character(`subdomain`) && length(`subdomain`) == 1)) {
          stop(paste("Error! Invalid data for `subdomain`. Must be a string:", `subdomain`))
        }
        self$`subdomain` <- `subdomain`
      }
      if (!is.null(`subdomainCount`)) {
        if (!(is.numeric(`subdomainCount`) && length(`subdomainCount`) == 1)) {
          stop(paste("Error! Invalid data for `subdomainCount`. Must be an integer:", `subdomainCount`))
        }
        self$`subdomainCount` <- `subdomainCount`
      }
      if (!is.null(`totalCount`)) {
        if (!(is.numeric(`totalCount`) && length(`totalCount`) == 1)) {
          stop(paste("Error! Invalid data for `totalCount`. Must be an integer:", `totalCount`))
        }
        self$`totalCount` <- `totalCount`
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
    #' @return ChemicalCollectionNavigatorHzdThmbResponse as a base R list.
    #' @examples
    #' # convert array of ChemicalCollectionNavigatorHzdThmbResponse (x) to a data frame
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
    #' Convert ChemicalCollectionNavigatorHzdThmbResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      ChemicalCollectionNavigatorHzdThmbResponseObject <- list()
      if (!is.null(self$`id`)) {
        ChemicalCollectionNavigatorHzdThmbResponseObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`collectionId`)) {
        ChemicalCollectionNavigatorHzdThmbResponseObject[["collectionId"]] <-
          self$`collectionId`
      }
      if (!is.null(self$`weight`)) {
        ChemicalCollectionNavigatorHzdThmbResponseObject[["weight"]] <-
          self$`weight`
      }
      if (!is.null(self$`description`)) {
        ChemicalCollectionNavigatorHzdThmbResponseObject[["description"]] <-
          self$`description`
      }
      if (!is.null(self$`chemicalCount`)) {
        ChemicalCollectionNavigatorHzdThmbResponseObject[["chemicalCount"]] <-
          self$`chemicalCount`
      }
      if (!is.null(self$`name`)) {
        ChemicalCollectionNavigatorHzdThmbResponseObject[["name"]] <-
          self$`name`
      }
      if (!is.null(self$`subgroup`)) {
        ChemicalCollectionNavigatorHzdThmbResponseObject[["subgroup"]] <-
          self$`subgroup`
      }
      if (!is.null(self$`subdomain`)) {
        ChemicalCollectionNavigatorHzdThmbResponseObject[["subdomain"]] <-
          self$`subdomain`
      }
      if (!is.null(self$`subdomainCount`)) {
        ChemicalCollectionNavigatorHzdThmbResponseObject[["subdomainCount"]] <-
          self$`subdomainCount`
      }
      if (!is.null(self$`totalCount`)) {
        ChemicalCollectionNavigatorHzdThmbResponseObject[["totalCount"]] <-
          self$`totalCount`
      }
      if (!is.null(self$`projection`)) {
        ChemicalCollectionNavigatorHzdThmbResponseObject[["projection"]] <-
          self$`projection`
      }
      return(ChemicalCollectionNavigatorHzdThmbResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of ChemicalCollectionNavigatorHzdThmbResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ChemicalCollectionNavigatorHzdThmbResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`collectionId`)) {
        self$`collectionId` <- this_object$`collectionId`
      }
      if (!is.null(this_object$`weight`)) {
        self$`weight` <- this_object$`weight`
      }
      if (!is.null(this_object$`description`)) {
        self$`description` <- this_object$`description`
      }
      if (!is.null(this_object$`chemicalCount`)) {
        self$`chemicalCount` <- this_object$`chemicalCount`
      }
      if (!is.null(this_object$`name`)) {
        self$`name` <- this_object$`name`
      }
      if (!is.null(this_object$`subgroup`)) {
        self$`subgroup` <- this_object$`subgroup`
      }
      if (!is.null(this_object$`subdomain`)) {
        self$`subdomain` <- this_object$`subdomain`
      }
      if (!is.null(this_object$`subdomainCount`)) {
        self$`subdomainCount` <- this_object$`subdomainCount`
      }
      if (!is.null(this_object$`totalCount`)) {
        self$`totalCount` <- this_object$`totalCount`
      }
      if (!is.null(this_object$`projection`)) {
        if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("cipher-hzd-thmb"))) {
          stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"cipher-hzd-thmb\".", sep = ""))
        }
        self$`projection` <- this_object$`projection`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return ChemicalCollectionNavigatorHzdThmbResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of ChemicalCollectionNavigatorHzdThmbResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ChemicalCollectionNavigatorHzdThmbResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`collectionId` <- this_object$`collectionId`
      self$`weight` <- this_object$`weight`
      self$`description` <- this_object$`description`
      self$`chemicalCount` <- this_object$`chemicalCount`
      self$`name` <- this_object$`name`
      self$`subgroup` <- this_object$`subgroup`
      self$`subdomain` <- this_object$`subdomain`
      self$`subdomainCount` <- this_object$`subdomainCount`
      self$`totalCount` <- this_object$`totalCount`
      if (!is.null(this_object$`projection`) && !(this_object$`projection` %in% c("cipher-hzd-thmb"))) {
        stop(paste("Error! \"", this_object$`projection`, "\" cannot be assigned to `projection`. Must be \"cipher-hzd-thmb\".", sep = ""))
      }
      self$`projection` <- this_object$`projection`
      self
    },

    #' @description
    #' Validate JSON input with respect to ChemicalCollectionNavigatorHzdThmbResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for ChemicalCollectionNavigatorHzdThmbResponse: the required field `id` is missing."))
      }
      # check the required field `projection`
      if (!is.null(input_json$`projection`)) {
        if (!(is.character(input_json$`projection`) && length(input_json$`projection`) == 1)) {
          stop(paste("Error! Invalid data for `projection`. Must be a string:", input_json$`projection`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ChemicalCollectionNavigatorHzdThmbResponse: the required field `projection` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of ChemicalCollectionNavigatorHzdThmbResponse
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
      # check if the required `id` is null
      if (is.null(self$`id`)) {
        invalid_fields["id"] <- "Non-nullable required field `id` cannot be null."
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
# ChemicalCollectionNavigatorHzdThmbResponse$unlock()
#
## Below is an example to define the print function
# ChemicalCollectionNavigatorHzdThmbResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# ChemicalCollectionNavigatorHzdThmbResponse$lock()

