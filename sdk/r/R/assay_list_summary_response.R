#' Create a new AssayListSummaryResponse
#'
#' @description
#' Curated assay lists with member endpoints (aeid) and endpoint counts.
#'
#' @docType class
#' @title AssayListSummaryResponse
#' @description AssayListSummaryResponse Class
#' @format An \code{R6Class} generator object
#' @field id Surrogate bigint row key for this materialized view (ROW_NUMBER) integer
#' @field assayListId invitrodb assay list (collection) id integer [optional]
#' @field name Assay collection (list) name character [optional]
#' @field description Assay collection (list) description character [optional]
#' @field aeid invitrodb assay endpoint id (aeid) integer [optional]
#' @field nAssayEndpointsInList Number of assay endpoints defined in the collection integer [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
AssayListSummaryResponse <- R6::R6Class(
  "AssayListSummaryResponse",
  public = list(
    `id` = NULL,
    `assayListId` = NULL,
    `name` = NULL,
    `description` = NULL,
    `aeid` = NULL,
    `nAssayEndpointsInList` = NULL,

    #' @description
    #' Initialize a new AssayListSummaryResponse class.
    #'
    #' @param id Surrogate bigint row key for this materialized view (ROW_NUMBER)
    #' @param assayListId invitrodb assay list (collection) id
    #' @param name Assay collection (list) name
    #' @param description Assay collection (list) description
    #' @param aeid invitrodb assay endpoint id (aeid)
    #' @param nAssayEndpointsInList Number of assay endpoints defined in the collection
    #' @param ... Other optional arguments.
    initialize = function(`id`, `assayListId` = NULL, `name` = NULL, `description` = NULL, `aeid` = NULL, `nAssayEndpointsInList` = NULL, ...) {
      if (!missing(`id`)) {
        if (!(is.numeric(`id`) && length(`id`) == 1)) {
          stop(paste("Error! Invalid data for `id`. Must be an integer:", `id`))
        }
        self$`id` <- `id`
      }
      if (!is.null(`assayListId`)) {
        if (!(is.numeric(`assayListId`) && length(`assayListId`) == 1)) {
          stop(paste("Error! Invalid data for `assayListId`. Must be an integer:", `assayListId`))
        }
        self$`assayListId` <- `assayListId`
      }
      if (!is.null(`name`)) {
        if (!(is.character(`name`) && length(`name`) == 1)) {
          stop(paste("Error! Invalid data for `name`. Must be a string:", `name`))
        }
        self$`name` <- `name`
      }
      if (!is.null(`description`)) {
        if (!(is.character(`description`) && length(`description`) == 1)) {
          stop(paste("Error! Invalid data for `description`. Must be a string:", `description`))
        }
        self$`description` <- `description`
      }
      if (!is.null(`aeid`)) {
        if (!(is.numeric(`aeid`) && length(`aeid`) == 1)) {
          stop(paste("Error! Invalid data for `aeid`. Must be an integer:", `aeid`))
        }
        self$`aeid` <- `aeid`
      }
      if (!is.null(`nAssayEndpointsInList`)) {
        if (!(is.numeric(`nAssayEndpointsInList`) && length(`nAssayEndpointsInList`) == 1)) {
          stop(paste("Error! Invalid data for `nAssayEndpointsInList`. Must be an integer:", `nAssayEndpointsInList`))
        }
        self$`nAssayEndpointsInList` <- `nAssayEndpointsInList`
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
    #' @return AssayListSummaryResponse as a base R list.
    #' @examples
    #' # convert array of AssayListSummaryResponse (x) to a data frame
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
    #' Convert AssayListSummaryResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      AssayListSummaryResponseObject <- list()
      if (!is.null(self$`id`)) {
        AssayListSummaryResponseObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`assayListId`)) {
        AssayListSummaryResponseObject[["assayListId"]] <-
          self$`assayListId`
      }
      if (!is.null(self$`name`)) {
        AssayListSummaryResponseObject[["name"]] <-
          self$`name`
      }
      if (!is.null(self$`description`)) {
        AssayListSummaryResponseObject[["description"]] <-
          self$`description`
      }
      if (!is.null(self$`aeid`)) {
        AssayListSummaryResponseObject[["aeid"]] <-
          self$`aeid`
      }
      if (!is.null(self$`nAssayEndpointsInList`)) {
        AssayListSummaryResponseObject[["nAssayEndpointsInList"]] <-
          self$`nAssayEndpointsInList`
      }
      return(AssayListSummaryResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of AssayListSummaryResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of AssayListSummaryResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`assayListId`)) {
        self$`assayListId` <- this_object$`assayListId`
      }
      if (!is.null(this_object$`name`)) {
        self$`name` <- this_object$`name`
      }
      if (!is.null(this_object$`description`)) {
        self$`description` <- this_object$`description`
      }
      if (!is.null(this_object$`aeid`)) {
        self$`aeid` <- this_object$`aeid`
      }
      if (!is.null(this_object$`nAssayEndpointsInList`)) {
        self$`nAssayEndpointsInList` <- this_object$`nAssayEndpointsInList`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return AssayListSummaryResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of AssayListSummaryResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of AssayListSummaryResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`assayListId` <- this_object$`assayListId`
      self$`name` <- this_object$`name`
      self$`description` <- this_object$`description`
      self$`aeid` <- this_object$`aeid`
      self$`nAssayEndpointsInList` <- this_object$`nAssayEndpointsInList`
      self
    },

    #' @description
    #' Validate JSON input with respect to AssayListSummaryResponse and throw an exception if invalid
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
        stop(paste("The JSON input `", input, "` is invalid for AssayListSummaryResponse: the required field `id` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of AssayListSummaryResponse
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
# AssayListSummaryResponse$unlock()
#
## Below is an example to define the print function
# AssayListSummaryResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# AssayListSummaryResponse$lock()

