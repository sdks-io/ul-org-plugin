#' Create a new GridColumnCreatedResponse
#'
#' @description
#' Confirmation of a newly created grid column.
#'
#' @docType class
#' @title GridColumnCreatedResponse
#' @description GridColumnCreatedResponse Class
#' @format An \code{R6Class} generator object
#' @field gridColumnId Primary key of the created column. integer [optional]
#' @field fieldName Field name from the dataset mapped to this column. character [optional]
#' @field headerName Display label shown in the grid column header. character [optional]
#' @field displayOrder Order in which the column appears in the grid. integer [optional]
#' @field isActive Indicates whether the column definition is active. character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
GridColumnCreatedResponse <- R6::R6Class(
  "GridColumnCreatedResponse",
  public = list(
    `gridColumnId` = NULL,
    `fieldName` = NULL,
    `headerName` = NULL,
    `displayOrder` = NULL,
    `isActive` = NULL,

    #' @description
    #' Initialize a new GridColumnCreatedResponse class.
    #'
    #' @param gridColumnId Primary key of the created column.
    #' @param fieldName Field name from the dataset mapped to this column.
    #' @param headerName Display label shown in the grid column header.
    #' @param displayOrder Order in which the column appears in the grid.
    #' @param isActive Indicates whether the column definition is active.
    #' @param ... Other optional arguments.
    initialize = function(`gridColumnId` = NULL, `fieldName` = NULL, `headerName` = NULL, `displayOrder` = NULL, `isActive` = NULL, ...) {
      if (!is.null(`gridColumnId`)) {
        if (!(is.numeric(`gridColumnId`) && length(`gridColumnId`) == 1)) {
          stop(paste("Error! Invalid data for `gridColumnId`. Must be an integer:", `gridColumnId`))
        }
        self$`gridColumnId` <- `gridColumnId`
      }
      if (!is.null(`fieldName`)) {
        if (!(is.character(`fieldName`) && length(`fieldName`) == 1)) {
          stop(paste("Error! Invalid data for `fieldName`. Must be a string:", `fieldName`))
        }
        self$`fieldName` <- `fieldName`
      }
      if (!is.null(`headerName`)) {
        if (!(is.character(`headerName`) && length(`headerName`) == 1)) {
          stop(paste("Error! Invalid data for `headerName`. Must be a string:", `headerName`))
        }
        self$`headerName` <- `headerName`
      }
      if (!is.null(`displayOrder`)) {
        if (!(is.numeric(`displayOrder`) && length(`displayOrder`) == 1)) {
          stop(paste("Error! Invalid data for `displayOrder`. Must be an integer:", `displayOrder`))
        }
        self$`displayOrder` <- `displayOrder`
      }
      if (!is.null(`isActive`)) {
        if (!(is.logical(`isActive`) && length(`isActive`) == 1)) {
          stop(paste("Error! Invalid data for `isActive`. Must be a boolean:", `isActive`))
        }
        self$`isActive` <- `isActive`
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
    #' @return GridColumnCreatedResponse as a base R list.
    #' @examples
    #' # convert array of GridColumnCreatedResponse (x) to a data frame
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
    #' Convert GridColumnCreatedResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      GridColumnCreatedResponseObject <- list()
      if (!is.null(self$`gridColumnId`)) {
        GridColumnCreatedResponseObject[["gridColumnId"]] <-
          self$`gridColumnId`
      }
      if (!is.null(self$`fieldName`)) {
        GridColumnCreatedResponseObject[["fieldName"]] <-
          self$`fieldName`
      }
      if (!is.null(self$`headerName`)) {
        GridColumnCreatedResponseObject[["headerName"]] <-
          self$`headerName`
      }
      if (!is.null(self$`displayOrder`)) {
        GridColumnCreatedResponseObject[["displayOrder"]] <-
          self$`displayOrder`
      }
      if (!is.null(self$`isActive`)) {
        GridColumnCreatedResponseObject[["isActive"]] <-
          self$`isActive`
      }
      return(GridColumnCreatedResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of GridColumnCreatedResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of GridColumnCreatedResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`gridColumnId`)) {
        self$`gridColumnId` <- this_object$`gridColumnId`
      }
      if (!is.null(this_object$`fieldName`)) {
        self$`fieldName` <- this_object$`fieldName`
      }
      if (!is.null(this_object$`headerName`)) {
        self$`headerName` <- this_object$`headerName`
      }
      if (!is.null(this_object$`displayOrder`)) {
        self$`displayOrder` <- this_object$`displayOrder`
      }
      if (!is.null(this_object$`isActive`)) {
        self$`isActive` <- this_object$`isActive`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return GridColumnCreatedResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of GridColumnCreatedResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of GridColumnCreatedResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`gridColumnId` <- this_object$`gridColumnId`
      self$`fieldName` <- this_object$`fieldName`
      self$`headerName` <- this_object$`headerName`
      self$`displayOrder` <- this_object$`displayOrder`
      self$`isActive` <- this_object$`isActive`
      self
    },

    #' @description
    #' Validate JSON input with respect to GridColumnCreatedResponse and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of GridColumnCreatedResponse
    toString = function() {
      self$toJSONString()
    },

    #' @description
    #' Return true if the values in all fields are valid.
    #'
    #' @return true if the values in all fields are valid.
    isValid = function() {
      TRUE
    },

    #' @description
    #' Return a list of invalid fields (if any).
    #'
    #' @return A list of invalid fields (if any).
    getInvalidFields = function() {
      invalid_fields <- list()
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
# GridColumnCreatedResponse$unlock()
#
## Below is an example to define the print function
# GridColumnCreatedResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# GridColumnCreatedResponse$lock()

