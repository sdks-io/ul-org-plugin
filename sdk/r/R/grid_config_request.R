#' Create a new GridConfigRequest
#'
#' @description
#' Request body for creating a new UI grid configuration.
#'
#' @docType class
#' @title GridConfigRequest
#' @description GridConfigRequest Class
#' @format An \code{R6Class} generator object
#' @field gridKey Unique logical identifier for the grid. Must not already exist. character [optional]
#' @field gridName Human-readable name of the grid. character [optional]
#' @field description Optional description of the grid purpose. character [optional]
#' @field datasetKey Reference key identifying the data source or dataset contract. character [optional]
#' @field versionNo Version number of the grid definition. Defaults to 1. integer [optional]
#' @field status Lifecycle status of the grid. Must be DRAFT, PUBLISHED, or RETIRED. character [optional]
#' @field isActive Indicates whether the grid definition is active. Defaults to true. character [optional]
#' @field paginationEnabled Indicates whether pagination is enabled. Defaults to true. character [optional]
#' @field pageSizeDefault Default number of rows per page. Must be greater than 0. Defaults to 25. integer [optional]
#' @field pageSizeMax Maximum allowed rows per page. Must be >= pageSizeDefault. Defaults to 500. integer [optional]
#' @field rowSelectionMode Row selection behavior. Must be single, multiple, or none. character [optional]
#' @field defaultSortEnabled Indicates whether default sorting is applied. Defaults to false. character [optional]
#' @field groupDisplayType Row grouping display behavior. Must be singleColumn, multipleColumns, or groupRows. character [optional]
#' @field detailGridKey Optional grid_key of the detail grid for master-detail layouts. Must reference an existing grid and must not equal gridKey. character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
GridConfigRequest <- R6::R6Class(
  "GridConfigRequest",
  public = list(
    `gridKey` = NULL,
    `gridName` = NULL,
    `description` = NULL,
    `datasetKey` = NULL,
    `versionNo` = NULL,
    `status` = NULL,
    `isActive` = NULL,
    `paginationEnabled` = NULL,
    `pageSizeDefault` = NULL,
    `pageSizeMax` = NULL,
    `rowSelectionMode` = NULL,
    `defaultSortEnabled` = NULL,
    `groupDisplayType` = NULL,
    `detailGridKey` = NULL,

    #' @description
    #' Initialize a new GridConfigRequest class.
    #'
    #' @param gridKey Unique logical identifier for the grid. Must not already exist.
    #' @param gridName Human-readable name of the grid.
    #' @param description Optional description of the grid purpose.
    #' @param datasetKey Reference key identifying the data source or dataset contract.
    #' @param versionNo Version number of the grid definition. Defaults to 1.
    #' @param status Lifecycle status of the grid. Must be DRAFT, PUBLISHED, or RETIRED.
    #' @param isActive Indicates whether the grid definition is active. Defaults to true.
    #' @param paginationEnabled Indicates whether pagination is enabled. Defaults to true.
    #' @param pageSizeDefault Default number of rows per page. Must be greater than 0. Defaults to 25.
    #' @param pageSizeMax Maximum allowed rows per page. Must be >= pageSizeDefault. Defaults to 500.
    #' @param rowSelectionMode Row selection behavior. Must be single, multiple, or none.
    #' @param defaultSortEnabled Indicates whether default sorting is applied. Defaults to false.
    #' @param groupDisplayType Row grouping display behavior. Must be singleColumn, multipleColumns, or groupRows.
    #' @param detailGridKey Optional grid_key of the detail grid for master-detail layouts. Must reference an existing grid and must not equal gridKey.
    #' @param ... Other optional arguments.
    initialize = function(`gridKey` = NULL, `gridName` = NULL, `description` = NULL, `datasetKey` = NULL, `versionNo` = NULL, `status` = NULL, `isActive` = NULL, `paginationEnabled` = NULL, `pageSizeDefault` = NULL, `pageSizeMax` = NULL, `rowSelectionMode` = NULL, `defaultSortEnabled` = NULL, `groupDisplayType` = NULL, `detailGridKey` = NULL, ...) {
      if (!is.null(`gridKey`)) {
        if (!(is.character(`gridKey`) && length(`gridKey`) == 1)) {
          stop(paste("Error! Invalid data for `gridKey`. Must be a string:", `gridKey`))
        }
        self$`gridKey` <- `gridKey`
      }
      if (!is.null(`gridName`)) {
        if (!(is.character(`gridName`) && length(`gridName`) == 1)) {
          stop(paste("Error! Invalid data for `gridName`. Must be a string:", `gridName`))
        }
        self$`gridName` <- `gridName`
      }
      if (!is.null(`description`)) {
        if (!(is.character(`description`) && length(`description`) == 1)) {
          stop(paste("Error! Invalid data for `description`. Must be a string:", `description`))
        }
        self$`description` <- `description`
      }
      if (!is.null(`datasetKey`)) {
        if (!(is.character(`datasetKey`) && length(`datasetKey`) == 1)) {
          stop(paste("Error! Invalid data for `datasetKey`. Must be a string:", `datasetKey`))
        }
        self$`datasetKey` <- `datasetKey`
      }
      if (!is.null(`versionNo`)) {
        if (!(is.numeric(`versionNo`) && length(`versionNo`) == 1)) {
          stop(paste("Error! Invalid data for `versionNo`. Must be an integer:", `versionNo`))
        }
        self$`versionNo` <- `versionNo`
      }
      if (!is.null(`status`)) {
        if (!(is.character(`status`) && length(`status`) == 1)) {
          stop(paste("Error! Invalid data for `status`. Must be a string:", `status`))
        }
        self$`status` <- `status`
      }
      if (!is.null(`isActive`)) {
        if (!(is.logical(`isActive`) && length(`isActive`) == 1)) {
          stop(paste("Error! Invalid data for `isActive`. Must be a boolean:", `isActive`))
        }
        self$`isActive` <- `isActive`
      }
      if (!is.null(`paginationEnabled`)) {
        if (!(is.logical(`paginationEnabled`) && length(`paginationEnabled`) == 1)) {
          stop(paste("Error! Invalid data for `paginationEnabled`. Must be a boolean:", `paginationEnabled`))
        }
        self$`paginationEnabled` <- `paginationEnabled`
      }
      if (!is.null(`pageSizeDefault`)) {
        if (!(is.numeric(`pageSizeDefault`) && length(`pageSizeDefault`) == 1)) {
          stop(paste("Error! Invalid data for `pageSizeDefault`. Must be an integer:", `pageSizeDefault`))
        }
        self$`pageSizeDefault` <- `pageSizeDefault`
      }
      if (!is.null(`pageSizeMax`)) {
        if (!(is.numeric(`pageSizeMax`) && length(`pageSizeMax`) == 1)) {
          stop(paste("Error! Invalid data for `pageSizeMax`. Must be an integer:", `pageSizeMax`))
        }
        self$`pageSizeMax` <- `pageSizeMax`
      }
      if (!is.null(`rowSelectionMode`)) {
        if (!(is.character(`rowSelectionMode`) && length(`rowSelectionMode`) == 1)) {
          stop(paste("Error! Invalid data for `rowSelectionMode`. Must be a string:", `rowSelectionMode`))
        }
        self$`rowSelectionMode` <- `rowSelectionMode`
      }
      if (!is.null(`defaultSortEnabled`)) {
        if (!(is.logical(`defaultSortEnabled`) && length(`defaultSortEnabled`) == 1)) {
          stop(paste("Error! Invalid data for `defaultSortEnabled`. Must be a boolean:", `defaultSortEnabled`))
        }
        self$`defaultSortEnabled` <- `defaultSortEnabled`
      }
      if (!is.null(`groupDisplayType`)) {
        if (!(is.character(`groupDisplayType`) && length(`groupDisplayType`) == 1)) {
          stop(paste("Error! Invalid data for `groupDisplayType`. Must be a string:", `groupDisplayType`))
        }
        self$`groupDisplayType` <- `groupDisplayType`
      }
      if (!is.null(`detailGridKey`)) {
        if (!(is.character(`detailGridKey`) && length(`detailGridKey`) == 1)) {
          stop(paste("Error! Invalid data for `detailGridKey`. Must be a string:", `detailGridKey`))
        }
        self$`detailGridKey` <- `detailGridKey`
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
    #' @return GridConfigRequest as a base R list.
    #' @examples
    #' # convert array of GridConfigRequest (x) to a data frame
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
    #' Convert GridConfigRequest to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      GridConfigRequestObject <- list()
      if (!is.null(self$`gridKey`)) {
        GridConfigRequestObject[["gridKey"]] <-
          self$`gridKey`
      }
      if (!is.null(self$`gridName`)) {
        GridConfigRequestObject[["gridName"]] <-
          self$`gridName`
      }
      if (!is.null(self$`description`)) {
        GridConfigRequestObject[["description"]] <-
          self$`description`
      }
      if (!is.null(self$`datasetKey`)) {
        GridConfigRequestObject[["datasetKey"]] <-
          self$`datasetKey`
      }
      if (!is.null(self$`versionNo`)) {
        GridConfigRequestObject[["versionNo"]] <-
          self$`versionNo`
      }
      if (!is.null(self$`status`)) {
        GridConfigRequestObject[["status"]] <-
          self$`status`
      }
      if (!is.null(self$`isActive`)) {
        GridConfigRequestObject[["isActive"]] <-
          self$`isActive`
      }
      if (!is.null(self$`paginationEnabled`)) {
        GridConfigRequestObject[["paginationEnabled"]] <-
          self$`paginationEnabled`
      }
      if (!is.null(self$`pageSizeDefault`)) {
        GridConfigRequestObject[["pageSizeDefault"]] <-
          self$`pageSizeDefault`
      }
      if (!is.null(self$`pageSizeMax`)) {
        GridConfigRequestObject[["pageSizeMax"]] <-
          self$`pageSizeMax`
      }
      if (!is.null(self$`rowSelectionMode`)) {
        GridConfigRequestObject[["rowSelectionMode"]] <-
          self$`rowSelectionMode`
      }
      if (!is.null(self$`defaultSortEnabled`)) {
        GridConfigRequestObject[["defaultSortEnabled"]] <-
          self$`defaultSortEnabled`
      }
      if (!is.null(self$`groupDisplayType`)) {
        GridConfigRequestObject[["groupDisplayType"]] <-
          self$`groupDisplayType`
      }
      if (!is.null(self$`detailGridKey`)) {
        GridConfigRequestObject[["detailGridKey"]] <-
          self$`detailGridKey`
      }
      return(GridConfigRequestObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of GridConfigRequest
    #'
    #' @param input_json the JSON input
    #' @return the instance of GridConfigRequest
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`gridKey`)) {
        self$`gridKey` <- this_object$`gridKey`
      }
      if (!is.null(this_object$`gridName`)) {
        self$`gridName` <- this_object$`gridName`
      }
      if (!is.null(this_object$`description`)) {
        self$`description` <- this_object$`description`
      }
      if (!is.null(this_object$`datasetKey`)) {
        self$`datasetKey` <- this_object$`datasetKey`
      }
      if (!is.null(this_object$`versionNo`)) {
        self$`versionNo` <- this_object$`versionNo`
      }
      if (!is.null(this_object$`status`)) {
        self$`status` <- this_object$`status`
      }
      if (!is.null(this_object$`isActive`)) {
        self$`isActive` <- this_object$`isActive`
      }
      if (!is.null(this_object$`paginationEnabled`)) {
        self$`paginationEnabled` <- this_object$`paginationEnabled`
      }
      if (!is.null(this_object$`pageSizeDefault`)) {
        self$`pageSizeDefault` <- this_object$`pageSizeDefault`
      }
      if (!is.null(this_object$`pageSizeMax`)) {
        self$`pageSizeMax` <- this_object$`pageSizeMax`
      }
      if (!is.null(this_object$`rowSelectionMode`)) {
        self$`rowSelectionMode` <- this_object$`rowSelectionMode`
      }
      if (!is.null(this_object$`defaultSortEnabled`)) {
        self$`defaultSortEnabled` <- this_object$`defaultSortEnabled`
      }
      if (!is.null(this_object$`groupDisplayType`)) {
        self$`groupDisplayType` <- this_object$`groupDisplayType`
      }
      if (!is.null(this_object$`detailGridKey`)) {
        self$`detailGridKey` <- this_object$`detailGridKey`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return GridConfigRequest in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of GridConfigRequest
    #'
    #' @param input_json the JSON input
    #' @return the instance of GridConfigRequest
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`gridKey` <- this_object$`gridKey`
      self$`gridName` <- this_object$`gridName`
      self$`description` <- this_object$`description`
      self$`datasetKey` <- this_object$`datasetKey`
      self$`versionNo` <- this_object$`versionNo`
      self$`status` <- this_object$`status`
      self$`isActive` <- this_object$`isActive`
      self$`paginationEnabled` <- this_object$`paginationEnabled`
      self$`pageSizeDefault` <- this_object$`pageSizeDefault`
      self$`pageSizeMax` <- this_object$`pageSizeMax`
      self$`rowSelectionMode` <- this_object$`rowSelectionMode`
      self$`defaultSortEnabled` <- this_object$`defaultSortEnabled`
      self$`groupDisplayType` <- this_object$`groupDisplayType`
      self$`detailGridKey` <- this_object$`detailGridKey`
      self
    },

    #' @description
    #' Validate JSON input with respect to GridConfigRequest and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of GridConfigRequest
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
# GridConfigRequest$unlock()
#
## Below is an example to define the print function
# GridConfigRequest$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# GridConfigRequest$lock()

