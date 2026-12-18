#' Create a new GridColumnConfigResponse
#'
#' @description
#' Column definition for a UI grid.
#'
#' @docType class
#' @title GridColumnConfigResponse
#' @description GridColumnConfigResponse Class
#' @format An \code{R6Class} generator object
#' @field gridColumnId Primary key for the grid column. integer [optional]
#' @field fieldName Field name from the dataset mapped to this column. character [optional]
#' @field headerName Display label for the column header. character [optional]
#' @field displayOrder Order in which the column appears in the grid. integer [optional]
#' @field dataType Logical data type of the column. character [optional]
#' @field visibleDefault Indicates if the column is visible by default. character [optional]
#' @field sortable Indicates if sorting is enabled. character [optional]
#' @field resizable Indicates if column resizing is allowed. character [optional]
#' @field filterable Indicates if filtering is enabled. character [optional]
#' @field filterType Type of filter to apply (text, number, date, set, boolean, none). character [optional]
#' @field width Fixed column width. integer [optional]
#' @field minWidth Minimum column width. integer [optional]
#' @field maxWidth Maximum column width. integer [optional]
#' @field flex Flex grow value for responsive layout. Defaults to a non-zero value when width is not set. integer [optional]
#' @field pinned Column pin position (left or right). character [optional]
#' @field editable Indicates if the cell is editable. character [optional]
#' @field wrapText Indicates if cell text should wrap. character [optional]
#' @field autoHeight Indicates if row height auto-adjusts based on content. character [optional]
#' @field rowGroup Indicates if the column participates in row grouping. character [optional]
#' @field rowGroupIndex Order of grouping when multiple columns are grouped (0-based). integer [optional]
#' @field sortDefaultDirection Default sort direction (asc, desc). character [optional]
#' @field sortDefaultOrder Priority of default sorting when multiple columns are sorted. integer [optional]
#' @field tooltipField Field used for tooltip content. character [optional]
#' @field headerTooltip Tooltip text for column header. character [optional]
#' @field exportLabel Label to use when exporting data. character [optional]
#' @field isActive Indicates whether the column definition is active. character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
GridColumnConfigResponse <- R6::R6Class(
  "GridColumnConfigResponse",
  public = list(
    `gridColumnId` = NULL,
    `fieldName` = NULL,
    `headerName` = NULL,
    `displayOrder` = NULL,
    `dataType` = NULL,
    `visibleDefault` = NULL,
    `sortable` = NULL,
    `resizable` = NULL,
    `filterable` = NULL,
    `filterType` = NULL,
    `width` = NULL,
    `minWidth` = NULL,
    `maxWidth` = NULL,
    `flex` = NULL,
    `pinned` = NULL,
    `editable` = NULL,
    `wrapText` = NULL,
    `autoHeight` = NULL,
    `rowGroup` = NULL,
    `rowGroupIndex` = NULL,
    `sortDefaultDirection` = NULL,
    `sortDefaultOrder` = NULL,
    `tooltipField` = NULL,
    `headerTooltip` = NULL,
    `exportLabel` = NULL,
    `isActive` = NULL,

    #' @description
    #' Initialize a new GridColumnConfigResponse class.
    #'
    #' @param gridColumnId Primary key for the grid column.
    #' @param fieldName Field name from the dataset mapped to this column.
    #' @param headerName Display label for the column header.
    #' @param displayOrder Order in which the column appears in the grid.
    #' @param dataType Logical data type of the column.
    #' @param visibleDefault Indicates if the column is visible by default.
    #' @param sortable Indicates if sorting is enabled.
    #' @param resizable Indicates if column resizing is allowed.
    #' @param filterable Indicates if filtering is enabled.
    #' @param filterType Type of filter to apply (text, number, date, set, boolean, none).
    #' @param width Fixed column width.
    #' @param minWidth Minimum column width.
    #' @param maxWidth Maximum column width.
    #' @param flex Flex grow value for responsive layout. Defaults to a non-zero value when width is not set.
    #' @param pinned Column pin position (left or right).
    #' @param editable Indicates if the cell is editable.
    #' @param wrapText Indicates if cell text should wrap.
    #' @param autoHeight Indicates if row height auto-adjusts based on content.
    #' @param rowGroup Indicates if the column participates in row grouping.
    #' @param rowGroupIndex Order of grouping when multiple columns are grouped (0-based).
    #' @param sortDefaultDirection Default sort direction (asc, desc).
    #' @param sortDefaultOrder Priority of default sorting when multiple columns are sorted.
    #' @param tooltipField Field used for tooltip content.
    #' @param headerTooltip Tooltip text for column header.
    #' @param exportLabel Label to use when exporting data.
    #' @param isActive Indicates whether the column definition is active.
    #' @param ... Other optional arguments.
    initialize = function(`gridColumnId` = NULL, `fieldName` = NULL, `headerName` = NULL, `displayOrder` = NULL, `dataType` = NULL, `visibleDefault` = NULL, `sortable` = NULL, `resizable` = NULL, `filterable` = NULL, `filterType` = NULL, `width` = NULL, `minWidth` = NULL, `maxWidth` = NULL, `flex` = NULL, `pinned` = NULL, `editable` = NULL, `wrapText` = NULL, `autoHeight` = NULL, `rowGroup` = NULL, `rowGroupIndex` = NULL, `sortDefaultDirection` = NULL, `sortDefaultOrder` = NULL, `tooltipField` = NULL, `headerTooltip` = NULL, `exportLabel` = NULL, `isActive` = NULL, ...) {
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
      if (!is.null(`dataType`)) {
        if (!(is.character(`dataType`) && length(`dataType`) == 1)) {
          stop(paste("Error! Invalid data for `dataType`. Must be a string:", `dataType`))
        }
        self$`dataType` <- `dataType`
      }
      if (!is.null(`visibleDefault`)) {
        if (!(is.logical(`visibleDefault`) && length(`visibleDefault`) == 1)) {
          stop(paste("Error! Invalid data for `visibleDefault`. Must be a boolean:", `visibleDefault`))
        }
        self$`visibleDefault` <- `visibleDefault`
      }
      if (!is.null(`sortable`)) {
        if (!(is.logical(`sortable`) && length(`sortable`) == 1)) {
          stop(paste("Error! Invalid data for `sortable`. Must be a boolean:", `sortable`))
        }
        self$`sortable` <- `sortable`
      }
      if (!is.null(`resizable`)) {
        if (!(is.logical(`resizable`) && length(`resizable`) == 1)) {
          stop(paste("Error! Invalid data for `resizable`. Must be a boolean:", `resizable`))
        }
        self$`resizable` <- `resizable`
      }
      if (!is.null(`filterable`)) {
        if (!(is.logical(`filterable`) && length(`filterable`) == 1)) {
          stop(paste("Error! Invalid data for `filterable`. Must be a boolean:", `filterable`))
        }
        self$`filterable` <- `filterable`
      }
      if (!is.null(`filterType`)) {
        if (!(is.character(`filterType`) && length(`filterType`) == 1)) {
          stop(paste("Error! Invalid data for `filterType`. Must be a string:", `filterType`))
        }
        self$`filterType` <- `filterType`
      }
      if (!is.null(`width`)) {
        if (!(is.numeric(`width`) && length(`width`) == 1)) {
          stop(paste("Error! Invalid data for `width`. Must be an integer:", `width`))
        }
        self$`width` <- `width`
      }
      if (!is.null(`minWidth`)) {
        if (!(is.numeric(`minWidth`) && length(`minWidth`) == 1)) {
          stop(paste("Error! Invalid data for `minWidth`. Must be an integer:", `minWidth`))
        }
        self$`minWidth` <- `minWidth`
      }
      if (!is.null(`maxWidth`)) {
        if (!(is.numeric(`maxWidth`) && length(`maxWidth`) == 1)) {
          stop(paste("Error! Invalid data for `maxWidth`. Must be an integer:", `maxWidth`))
        }
        self$`maxWidth` <- `maxWidth`
      }
      if (!is.null(`flex`)) {
        if (!(is.numeric(`flex`) && length(`flex`) == 1)) {
          stop(paste("Error! Invalid data for `flex`. Must be an integer:", `flex`))
        }
        self$`flex` <- `flex`
      }
      if (!is.null(`pinned`)) {
        if (!(is.character(`pinned`) && length(`pinned`) == 1)) {
          stop(paste("Error! Invalid data for `pinned`. Must be a string:", `pinned`))
        }
        self$`pinned` <- `pinned`
      }
      if (!is.null(`editable`)) {
        if (!(is.logical(`editable`) && length(`editable`) == 1)) {
          stop(paste("Error! Invalid data for `editable`. Must be a boolean:", `editable`))
        }
        self$`editable` <- `editable`
      }
      if (!is.null(`wrapText`)) {
        if (!(is.logical(`wrapText`) && length(`wrapText`) == 1)) {
          stop(paste("Error! Invalid data for `wrapText`. Must be a boolean:", `wrapText`))
        }
        self$`wrapText` <- `wrapText`
      }
      if (!is.null(`autoHeight`)) {
        if (!(is.logical(`autoHeight`) && length(`autoHeight`) == 1)) {
          stop(paste("Error! Invalid data for `autoHeight`. Must be a boolean:", `autoHeight`))
        }
        self$`autoHeight` <- `autoHeight`
      }
      if (!is.null(`rowGroup`)) {
        if (!(is.logical(`rowGroup`) && length(`rowGroup`) == 1)) {
          stop(paste("Error! Invalid data for `rowGroup`. Must be a boolean:", `rowGroup`))
        }
        self$`rowGroup` <- `rowGroup`
      }
      if (!is.null(`rowGroupIndex`)) {
        if (!(is.numeric(`rowGroupIndex`) && length(`rowGroupIndex`) == 1)) {
          stop(paste("Error! Invalid data for `rowGroupIndex`. Must be an integer:", `rowGroupIndex`))
        }
        self$`rowGroupIndex` <- `rowGroupIndex`
      }
      if (!is.null(`sortDefaultDirection`)) {
        if (!(is.character(`sortDefaultDirection`) && length(`sortDefaultDirection`) == 1)) {
          stop(paste("Error! Invalid data for `sortDefaultDirection`. Must be a string:", `sortDefaultDirection`))
        }
        self$`sortDefaultDirection` <- `sortDefaultDirection`
      }
      if (!is.null(`sortDefaultOrder`)) {
        if (!(is.numeric(`sortDefaultOrder`) && length(`sortDefaultOrder`) == 1)) {
          stop(paste("Error! Invalid data for `sortDefaultOrder`. Must be an integer:", `sortDefaultOrder`))
        }
        self$`sortDefaultOrder` <- `sortDefaultOrder`
      }
      if (!is.null(`tooltipField`)) {
        if (!(is.character(`tooltipField`) && length(`tooltipField`) == 1)) {
          stop(paste("Error! Invalid data for `tooltipField`. Must be a string:", `tooltipField`))
        }
        self$`tooltipField` <- `tooltipField`
      }
      if (!is.null(`headerTooltip`)) {
        if (!(is.character(`headerTooltip`) && length(`headerTooltip`) == 1)) {
          stop(paste("Error! Invalid data for `headerTooltip`. Must be a string:", `headerTooltip`))
        }
        self$`headerTooltip` <- `headerTooltip`
      }
      if (!is.null(`exportLabel`)) {
        if (!(is.character(`exportLabel`) && length(`exportLabel`) == 1)) {
          stop(paste("Error! Invalid data for `exportLabel`. Must be a string:", `exportLabel`))
        }
        self$`exportLabel` <- `exportLabel`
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
    #' @return GridColumnConfigResponse as a base R list.
    #' @examples
    #' # convert array of GridColumnConfigResponse (x) to a data frame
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
    #' Convert GridColumnConfigResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      GridColumnConfigResponseObject <- list()
      if (!is.null(self$`gridColumnId`)) {
        GridColumnConfigResponseObject[["gridColumnId"]] <-
          self$`gridColumnId`
      }
      if (!is.null(self$`fieldName`)) {
        GridColumnConfigResponseObject[["fieldName"]] <-
          self$`fieldName`
      }
      if (!is.null(self$`headerName`)) {
        GridColumnConfigResponseObject[["headerName"]] <-
          self$`headerName`
      }
      if (!is.null(self$`displayOrder`)) {
        GridColumnConfigResponseObject[["displayOrder"]] <-
          self$`displayOrder`
      }
      if (!is.null(self$`dataType`)) {
        GridColumnConfigResponseObject[["dataType"]] <-
          self$`dataType`
      }
      if (!is.null(self$`visibleDefault`)) {
        GridColumnConfigResponseObject[["visibleDefault"]] <-
          self$`visibleDefault`
      }
      if (!is.null(self$`sortable`)) {
        GridColumnConfigResponseObject[["sortable"]] <-
          self$`sortable`
      }
      if (!is.null(self$`resizable`)) {
        GridColumnConfigResponseObject[["resizable"]] <-
          self$`resizable`
      }
      if (!is.null(self$`filterable`)) {
        GridColumnConfigResponseObject[["filterable"]] <-
          self$`filterable`
      }
      if (!is.null(self$`filterType`)) {
        GridColumnConfigResponseObject[["filterType"]] <-
          self$`filterType`
      }
      if (!is.null(self$`width`)) {
        GridColumnConfigResponseObject[["width"]] <-
          self$`width`
      }
      if (!is.null(self$`minWidth`)) {
        GridColumnConfigResponseObject[["minWidth"]] <-
          self$`minWidth`
      }
      if (!is.null(self$`maxWidth`)) {
        GridColumnConfigResponseObject[["maxWidth"]] <-
          self$`maxWidth`
      }
      if (!is.null(self$`flex`)) {
        GridColumnConfigResponseObject[["flex"]] <-
          self$`flex`
      }
      if (!is.null(self$`pinned`)) {
        GridColumnConfigResponseObject[["pinned"]] <-
          self$`pinned`
      }
      if (!is.null(self$`editable`)) {
        GridColumnConfigResponseObject[["editable"]] <-
          self$`editable`
      }
      if (!is.null(self$`wrapText`)) {
        GridColumnConfigResponseObject[["wrapText"]] <-
          self$`wrapText`
      }
      if (!is.null(self$`autoHeight`)) {
        GridColumnConfigResponseObject[["autoHeight"]] <-
          self$`autoHeight`
      }
      if (!is.null(self$`rowGroup`)) {
        GridColumnConfigResponseObject[["rowGroup"]] <-
          self$`rowGroup`
      }
      if (!is.null(self$`rowGroupIndex`)) {
        GridColumnConfigResponseObject[["rowGroupIndex"]] <-
          self$`rowGroupIndex`
      }
      if (!is.null(self$`sortDefaultDirection`)) {
        GridColumnConfigResponseObject[["sortDefaultDirection"]] <-
          self$`sortDefaultDirection`
      }
      if (!is.null(self$`sortDefaultOrder`)) {
        GridColumnConfigResponseObject[["sortDefaultOrder"]] <-
          self$`sortDefaultOrder`
      }
      if (!is.null(self$`tooltipField`)) {
        GridColumnConfigResponseObject[["tooltipField"]] <-
          self$`tooltipField`
      }
      if (!is.null(self$`headerTooltip`)) {
        GridColumnConfigResponseObject[["headerTooltip"]] <-
          self$`headerTooltip`
      }
      if (!is.null(self$`exportLabel`)) {
        GridColumnConfigResponseObject[["exportLabel"]] <-
          self$`exportLabel`
      }
      if (!is.null(self$`isActive`)) {
        GridColumnConfigResponseObject[["isActive"]] <-
          self$`isActive`
      }
      return(GridColumnConfigResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of GridColumnConfigResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of GridColumnConfigResponse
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
      if (!is.null(this_object$`dataType`)) {
        self$`dataType` <- this_object$`dataType`
      }
      if (!is.null(this_object$`visibleDefault`)) {
        self$`visibleDefault` <- this_object$`visibleDefault`
      }
      if (!is.null(this_object$`sortable`)) {
        self$`sortable` <- this_object$`sortable`
      }
      if (!is.null(this_object$`resizable`)) {
        self$`resizable` <- this_object$`resizable`
      }
      if (!is.null(this_object$`filterable`)) {
        self$`filterable` <- this_object$`filterable`
      }
      if (!is.null(this_object$`filterType`)) {
        self$`filterType` <- this_object$`filterType`
      }
      if (!is.null(this_object$`width`)) {
        self$`width` <- this_object$`width`
      }
      if (!is.null(this_object$`minWidth`)) {
        self$`minWidth` <- this_object$`minWidth`
      }
      if (!is.null(this_object$`maxWidth`)) {
        self$`maxWidth` <- this_object$`maxWidth`
      }
      if (!is.null(this_object$`flex`)) {
        self$`flex` <- this_object$`flex`
      }
      if (!is.null(this_object$`pinned`)) {
        self$`pinned` <- this_object$`pinned`
      }
      if (!is.null(this_object$`editable`)) {
        self$`editable` <- this_object$`editable`
      }
      if (!is.null(this_object$`wrapText`)) {
        self$`wrapText` <- this_object$`wrapText`
      }
      if (!is.null(this_object$`autoHeight`)) {
        self$`autoHeight` <- this_object$`autoHeight`
      }
      if (!is.null(this_object$`rowGroup`)) {
        self$`rowGroup` <- this_object$`rowGroup`
      }
      if (!is.null(this_object$`rowGroupIndex`)) {
        self$`rowGroupIndex` <- this_object$`rowGroupIndex`
      }
      if (!is.null(this_object$`sortDefaultDirection`)) {
        self$`sortDefaultDirection` <- this_object$`sortDefaultDirection`
      }
      if (!is.null(this_object$`sortDefaultOrder`)) {
        self$`sortDefaultOrder` <- this_object$`sortDefaultOrder`
      }
      if (!is.null(this_object$`tooltipField`)) {
        self$`tooltipField` <- this_object$`tooltipField`
      }
      if (!is.null(this_object$`headerTooltip`)) {
        self$`headerTooltip` <- this_object$`headerTooltip`
      }
      if (!is.null(this_object$`exportLabel`)) {
        self$`exportLabel` <- this_object$`exportLabel`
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
    #' @return GridColumnConfigResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of GridColumnConfigResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of GridColumnConfigResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`gridColumnId` <- this_object$`gridColumnId`
      self$`fieldName` <- this_object$`fieldName`
      self$`headerName` <- this_object$`headerName`
      self$`displayOrder` <- this_object$`displayOrder`
      self$`dataType` <- this_object$`dataType`
      self$`visibleDefault` <- this_object$`visibleDefault`
      self$`sortable` <- this_object$`sortable`
      self$`resizable` <- this_object$`resizable`
      self$`filterable` <- this_object$`filterable`
      self$`filterType` <- this_object$`filterType`
      self$`width` <- this_object$`width`
      self$`minWidth` <- this_object$`minWidth`
      self$`maxWidth` <- this_object$`maxWidth`
      self$`flex` <- this_object$`flex`
      self$`pinned` <- this_object$`pinned`
      self$`editable` <- this_object$`editable`
      self$`wrapText` <- this_object$`wrapText`
      self$`autoHeight` <- this_object$`autoHeight`
      self$`rowGroup` <- this_object$`rowGroup`
      self$`rowGroupIndex` <- this_object$`rowGroupIndex`
      self$`sortDefaultDirection` <- this_object$`sortDefaultDirection`
      self$`sortDefaultOrder` <- this_object$`sortDefaultOrder`
      self$`tooltipField` <- this_object$`tooltipField`
      self$`headerTooltip` <- this_object$`headerTooltip`
      self$`exportLabel` <- this_object$`exportLabel`
      self$`isActive` <- this_object$`isActive`
      self
    },

    #' @description
    #' Validate JSON input with respect to GridColumnConfigResponse and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of GridColumnConfigResponse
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
# GridColumnConfigResponse$unlock()
#
## Below is an example to define the print function
# GridColumnConfigResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# GridColumnConfigResponse$lock()

