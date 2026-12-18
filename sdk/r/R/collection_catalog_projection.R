#' @docType class
#' @title CollectionCatalogProjection
#' @description CollectionCatalogProjection Class
#' @format An \code{R6Class} generator object
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
CollectionCatalogProjection <- R6::R6Class(
  "CollectionCatalogProjection",
  public = list(

    #' @description
    #' Initialize a new CollectionCatalogProjection class.
    #'
    #' @param ... Optional arguments.
    initialize = function(...) {
      local.optional.var <- list(...)
      val <- unlist(local.optional.var)
      enumvec <- .parse_CollectionCatalogProjection()

      if (length(val) == 0L) {
        val = "DUMMY_ENUM"
      } else {
        stopifnot(length(val) == 1L)
      }

      if (!val %in% enumvec) {
        if (!(val=="DUMMY_ENUM")) {
          stop("Use one of the valid values: ",
            paste0(enumvec, collapse = ", "))
        }
      }
      private$value <- val
    },

    #' @description
    #' Convert to an R object. This method is deprecated. Use `toSimpleType()` instead.
    toJSON = function() {
      .Deprecated(new = "toSimpleType", msg = "Use the '$toSimpleType()' method instead since that is more clearly named. Use '$toJSONString()' to get a JSON string")
      return(self$toSimpleType())
    },

    #' @description
    #' Convert CollectionCatalogProjection to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      return(private$value)
    },

    #' @description
    #' Deserialize JSON string into an instance of CollectionCatalogProjection
    #'
    #' @param input_json the JSON input
    #'
    #' @return the instance of CollectionCatalogProjection
    fromJSON = function(input_json) {
      private$value <- jsonlite::fromJSON(input_json,
          simplifyVector = FALSE)
      self
    },

    #' @description
    #' To JSON String
    #'
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return CollectionCatalogProjection in JSON format
    toJSONString = function(...) {
      json <- jsonlite::toJSON(self$toSimpleType(), auto_unbox = TRUE, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of CollectionCatalogProjection
    #'
    #' @param input_json the JSON input
    #'
    #' @return the instance of CollectionCatalogProjection
    fromJSONString = function(input_json) {
      private$value <- jsonlite::fromJSON(input_json,
          simplifyVector = FALSE)
      self
    }
  ),
  private = list(
    value = NULL
  )
)

# add to utils.R
.parse_CollectionCatalogProjection <- function(vals) {
  res <- gsub("^\\[|\\]$", "", "[standard, full, cipher-chm-cols-histo, cipher-chm-cols, cipher-exp-cols, cipher-exp-cols-histo, cipher-exp-thmb, cipher-hzd-cols-histo, cipher-hzd-cols, cipher-hzd-thmb, cipher-tk-cols-histo, cipher-tk-cols, cipher-tk-thmb]")
  unlist(strsplit(res, ", "))
}

