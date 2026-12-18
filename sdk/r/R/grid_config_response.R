#' Create a new GridConfigResponse
#'
#' @description
#' UI grid configuration including grid metadata and ordered column definitions.
#'
#' @docType class
#' @title GridConfigResponse
#' @description GridConfigResponse Class
#' @format An \code{R6Class} generator object
#' @field gridId Primary key for the grid. integer [optional]
#' @field gridKey Unique logical identifier for the grid used by frontend and APIs. character [optional]
#' @field gridName Human-readable name of the grid. character [optional]
#' @field description Optional description of the grid purpose. character [optional]
#' @field datasetKey Reference key identifying the data source or dataset contract. character [optional]
#' @field versionNo Version number of the grid definition. integer [optional]
#' @field status Lifecycle status of the grid definition: DRAFT, PUBLISHED, or RETIRED. character [optional]
#' @field isActive Indicates whether the grid definition is active. character [optional]
#' @field paginationEnabled Indicates whether pagination is enabled. character [optional]
#' @field pageSizeDefault Default number of rows per page. integer [optional]
#' @field pageSizeMax Maximum allowed number of rows per page. integer [optional]
#' @field rowSelectionMode Row selection behavior (single, multiple, none). character [optional]
#' @field defaultSortEnabled Indicates if default sorting is applied. character [optional]
#' @field groupDisplayType Specifies row grouping display behavior (singleColumn, multipleColumns, groupRows). character [optional]
#' @field detailGridKey Optional grid_key of the detail grid used in a master-detail layout. Null for standard grids. character [optional]
#' @field detailGrid Nested detail grid configuration when detailGridKey is set. Null for standard grids. Loaded one level deep only. (Recursive: same shape as `GridConfigResponse`.) object [optional]
#' @field columns  list(\link{GridColumnConfigResponse}) [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
GridConfigResponse <- R6::R6Class(
  "GridConfigResponse",
  public = list(
    `gridId` = NULL,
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
    `detailGrid` = NULL,
    `columns` = NULL,

    #' @description
    #' Initialize a new GridConfigResponse class.
    #'
    #' @param gridId Primary key for the grid.
    #' @param gridKey Unique logical identifier for the grid used by frontend and APIs.
    #' @param gridName Human-readable name of the grid.
    #' @param description Optional description of the grid purpose.
    #' @param datasetKey Reference key identifying the data source or dataset contract.
    #' @param versionNo Version number of the grid definition.
    #' @param status Lifecycle status of the grid definition: DRAFT, PUBLISHED, or RETIRED.
    #' @param isActive Indicates whether the grid definition is active.
    #' @param paginationEnabled Indicates whether pagination is enabled.
    #' @param pageSizeDefault Default number of rows per page.
    #' @param pageSizeMax Maximum allowed number of rows per page.
    #' @param rowSelectionMode Row selection behavior (single, multiple, none).
    #' @param defaultSortEnabled Indicates if default sorting is applied.
    #' @param groupDisplayType Specifies row grouping display behavior (singleColumn, multipleColumns, groupRows).
    #' @param detailGridKey Optional grid_key of the detail grid used in a master-detail layout. Null for standard grids.
    #' @param detailGrid Nested detail grid configuration when detailGridKey is set. Null for standard grids. Loaded one level deep only. (Recursive: same shape as `GridConfigResponse`.)
    #' @param columns columns
    #' @param ... Other optional arguments.
    initialize = function(`gridId` = NULL, `gridKey` = NULL, `gridName` = NULL, `description` = NULL, `datasetKey` = NULL, `versionNo` = NULL, `status` = NULL, `isActive` = NULL, `paginationEnabled` = NULL, `pageSizeDefault` = NULL, `pageSizeMax` = NULL, `rowSelectionMode` = NULL, `defaultSortEnabled` = NULL, `groupDisplayType` = NULL, `detailGridKey` = NULL, `detailGrid` = NULL, `columns` = NULL, ...) {
      if (!is.null(`gridId`)) {
        if (!(is.numeric(`gridId`) && length(`gridId`) == 1)) {
          stop(paste("Error! Invalid data for `gridId`. Must be an integer:", `gridId`))
        }
        self$`gridId` <- `gridId`
      }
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
      if (!is.null(`detailGrid`)) {
        self$`detailGrid` <- `detailGrid`
      }
      if (!is.null(`columns`)) {
        stopifnot(is.vector(`columns`), length(`columns`) != 0)
        sapply(`columns`, function(x) stopifnot(R6::is.R6(x)))
        self$`columns` <- `columns`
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
    #' @return GridConfigResponse as a base R list.
    #' @examples
    #' # convert array of GridConfigResponse (x) to a data frame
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
    #' Convert GridConfigResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      GridConfigResponseObject <- list()
      if (!is.null(self$`gridId`)) {
        GridConfigResponseObject[["gridId"]] <-
          self$`gridId`
      }
      if (!is.null(self$`gridKey`)) {
        GridConfigResponseObject[["gridKey"]] <-
          self$`gridKey`
      }
      if (!is.null(self$`gridName`)) {
        GridConfigResponseObject[["gridName"]] <-
          self$`gridName`
      }
      if (!is.null(self$`description`)) {
        GridConfigResponseObject[["description"]] <-
          self$`description`
      }
      if (!is.null(self$`datasetKey`)) {
        GridConfigResponseObject[["datasetKey"]] <-
          self$`datasetKey`
      }
      if (!is.null(self$`versionNo`)) {
        GridConfigResponseObject[["versionNo"]] <-
          self$`versionNo`
      }
      if (!is.null(self$`status`)) {
        GridConfigResponseObject[["status"]] <-
          self$`status`
      }
      if (!is.null(self$`isActive`)) {
        GridConfigResponseObject[["isActive"]] <-
          self$`isActive`
      }
      if (!is.null(self$`paginationEnabled`)) {
        GridConfigResponseObject[["paginationEnabled"]] <-
          self$`paginationEnabled`
      }
      if (!is.null(self$`pageSizeDefault`)) {
        GridConfigResponseObject[["pageSizeDefault"]] <-
          self$`pageSizeDefault`
      }
      if (!is.null(self$`pageSizeMax`)) {
        GridConfigResponseObject[["pageSizeMax"]] <-
          self$`pageSizeMax`
      }
      if (!is.null(self$`rowSelectionMode`)) {
        GridConfigResponseObject[["rowSelectionMode"]] <-
          self$`rowSelectionMode`
      }
      if (!is.null(self$`defaultSortEnabled`)) {
        GridConfigResponseObject[["defaultSortEnabled"]] <-
          self$`defaultSortEnabled`
      }
      if (!is.null(self$`groupDisplayType`)) {
        GridConfigResponseObject[["groupDisplayType"]] <-
          self$`groupDisplayType`
      }
      if (!is.null(self$`detailGridKey`)) {
        GridConfigResponseObject[["detailGridKey"]] <-
          self$`detailGridKey`
      }
      if (!is.null(self$`detailGrid`)) {
        GridConfigResponseObject[["detailGrid"]] <-
          self$`detailGrid`
      }
      if (!is.null(self$`columns`)) {
        GridConfigResponseObject[["columns"]] <-
          self$extractSimpleType(self$`columns`)
      }
      return(GridConfigResponseObject)
    },

    extractSimpleType = function(x) {
      if (R6::is.R6(x)) {
        return(x$toSimpleType())
      } else if (!self$hasNestedR6(x)) {
        return(x)
      }
      lapply(x, self$extractSimpleType)
    },

    hasNestedR6 = function(x) {
      if (R6::is.R6(x)) {
        return(TRUE)
      }
      if (is.list(x)) {
        for (item in x) {
          if (self$hasNestedR6(item)) {
            return(TRUE)
          }
        }
      }
      FALSE
    },

    #' @description
    #' Deserialize JSON string into an instance of GridConfigResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of GridConfigResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`gridId`)) {
        self$`gridId` <- this_object$`gridId`
      }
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
      if (!is.null(this_object$`detailGrid`)) {
        self$`detailGrid` <- this_object$`detailGrid`
      }
      if (!is.null(this_object$`columns`)) {
        self$`columns` <- ApiClient$new()$deserializeObj(this_object$`columns`, "array[GridColumnConfigResponse]", loadNamespace("chemicalinsights"))
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return GridConfigResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of GridConfigResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of GridConfigResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`gridId` <- this_object$`gridId`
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
      self$`detailGrid` <- this_object$`detailGrid`
      self$`columns` <- ApiClient$new()$deserializeObj(this_object$`columns`, "array[GridColumnConfigResponse]", loadNamespace("chemicalinsights"))
      self
    },

    #' @description
    #' Validate JSON input with respect to GridConfigResponse and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of GridConfigResponse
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
# GridConfigResponse$unlock()
#
## Below is an example to define the print function
# GridConfigResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# GridConfigResponse$lock()

