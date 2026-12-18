#' @docType class
#' @title ChemicalCollectionCatalogArrayResponseInner
#'
#' @description ChemicalCollectionCatalogArrayResponseInner Class
#'
#' @format An \code{R6Class} generator object
#'
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
ChemicalCollectionCatalogArrayResponseInner <- R6::R6Class(
  "ChemicalCollectionCatalogArrayResponseInner",
  public = list(
    #' @field actual_instance the object stored in this instance.
    actual_instance = NULL,
    #' @field actual_type the type of the object stored in this instance.
    actual_type = NULL,
    #' @field one_of  a list of types defined in the oneOf schema.
    one_of = list("ChemicalCollectionCatalogFullResponse", "ChemicalCollectionCatalogStandardResponse", "ChemicalCollectionNavigatorChmColsHistoResponse", "ChemicalCollectionNavigatorChmColsResponse", "ChemicalCollectionNavigatorExpColsHistoResponse", "ChemicalCollectionNavigatorExpColsResponse", "ChemicalCollectionNavigatorExpThmbResponse", "ChemicalCollectionNavigatorHzdColsHistoResponse", "ChemicalCollectionNavigatorHzdColsResponse", "ChemicalCollectionNavigatorHzdThmbResponse", "ChemicalCollectionNavigatorTkColsHistoResponse", "ChemicalCollectionNavigatorTkColsResponse", "ChemicalCollectionNavigatorTkThmbResponse"),

    #' @description
    #' Initialize a new ChemicalCollectionCatalogArrayResponseInner.
    #'
    #' @param instance an instance of the object defined in the oneOf schemas: "ChemicalCollectionCatalogFullResponse", "ChemicalCollectionCatalogStandardResponse", "ChemicalCollectionNavigatorChmColsHistoResponse", "ChemicalCollectionNavigatorChmColsResponse", "ChemicalCollectionNavigatorExpColsHistoResponse", "ChemicalCollectionNavigatorExpColsResponse", "ChemicalCollectionNavigatorExpThmbResponse", "ChemicalCollectionNavigatorHzdColsHistoResponse", "ChemicalCollectionNavigatorHzdColsResponse", "ChemicalCollectionNavigatorHzdThmbResponse", "ChemicalCollectionNavigatorTkColsHistoResponse", "ChemicalCollectionNavigatorTkColsResponse", "ChemicalCollectionNavigatorTkThmbResponse"
    initialize = function(instance = NULL) {
      if (is.null(instance)) {
        # do nothing
      } else if (get(class(instance)[[1]], pos = -1)$classname ==  "ChemicalCollectionCatalogFullResponse") {
        self$actual_instance <- instance
        self$actual_type <- "ChemicalCollectionCatalogFullResponse"
      } else if (get(class(instance)[[1]], pos = -1)$classname ==  "ChemicalCollectionCatalogStandardResponse") {
        self$actual_instance <- instance
        self$actual_type <- "ChemicalCollectionCatalogStandardResponse"
      } else if (get(class(instance)[[1]], pos = -1)$classname ==  "ChemicalCollectionNavigatorChmColsHistoResponse") {
        self$actual_instance <- instance
        self$actual_type <- "ChemicalCollectionNavigatorChmColsHistoResponse"
      } else if (get(class(instance)[[1]], pos = -1)$classname ==  "ChemicalCollectionNavigatorChmColsResponse") {
        self$actual_instance <- instance
        self$actual_type <- "ChemicalCollectionNavigatorChmColsResponse"
      } else if (get(class(instance)[[1]], pos = -1)$classname ==  "ChemicalCollectionNavigatorExpColsHistoResponse") {
        self$actual_instance <- instance
        self$actual_type <- "ChemicalCollectionNavigatorExpColsHistoResponse"
      } else if (get(class(instance)[[1]], pos = -1)$classname ==  "ChemicalCollectionNavigatorExpColsResponse") {
        self$actual_instance <- instance
        self$actual_type <- "ChemicalCollectionNavigatorExpColsResponse"
      } else if (get(class(instance)[[1]], pos = -1)$classname ==  "ChemicalCollectionNavigatorExpThmbResponse") {
        self$actual_instance <- instance
        self$actual_type <- "ChemicalCollectionNavigatorExpThmbResponse"
      } else if (get(class(instance)[[1]], pos = -1)$classname ==  "ChemicalCollectionNavigatorHzdColsHistoResponse") {
        self$actual_instance <- instance
        self$actual_type <- "ChemicalCollectionNavigatorHzdColsHistoResponse"
      } else if (get(class(instance)[[1]], pos = -1)$classname ==  "ChemicalCollectionNavigatorHzdColsResponse") {
        self$actual_instance <- instance
        self$actual_type <- "ChemicalCollectionNavigatorHzdColsResponse"
      } else if (get(class(instance)[[1]], pos = -1)$classname ==  "ChemicalCollectionNavigatorHzdThmbResponse") {
        self$actual_instance <- instance
        self$actual_type <- "ChemicalCollectionNavigatorHzdThmbResponse"
      } else if (get(class(instance)[[1]], pos = -1)$classname ==  "ChemicalCollectionNavigatorTkColsHistoResponse") {
        self$actual_instance <- instance
        self$actual_type <- "ChemicalCollectionNavigatorTkColsHistoResponse"
      } else if (get(class(instance)[[1]], pos = -1)$classname ==  "ChemicalCollectionNavigatorTkColsResponse") {
        self$actual_instance <- instance
        self$actual_type <- "ChemicalCollectionNavigatorTkColsResponse"
      } else if (get(class(instance)[[1]], pos = -1)$classname ==  "ChemicalCollectionNavigatorTkThmbResponse") {
        self$actual_instance <- instance
        self$actual_type <- "ChemicalCollectionNavigatorTkThmbResponse"
      } else {
        stop(paste("Failed to initialize ChemicalCollectionCatalogArrayResponseInner with oneOf schemas ChemicalCollectionCatalogFullResponse, ChemicalCollectionCatalogStandardResponse, ChemicalCollectionNavigatorChmColsHistoResponse, ChemicalCollectionNavigatorChmColsResponse, ChemicalCollectionNavigatorExpColsHistoResponse, ChemicalCollectionNavigatorExpColsResponse, ChemicalCollectionNavigatorExpThmbResponse, ChemicalCollectionNavigatorHzdColsHistoResponse, ChemicalCollectionNavigatorHzdColsResponse, ChemicalCollectionNavigatorHzdThmbResponse, ChemicalCollectionNavigatorTkColsHistoResponse, ChemicalCollectionNavigatorTkColsResponse, ChemicalCollectionNavigatorTkThmbResponse. Provided class name: ",
                   get(class(instance)[[1]], pos = -1)$classname))
      }
    },

    #' @description
    #' Deserialize JSON string into an instance of ChemicalCollectionCatalogArrayResponseInner.
    #' An alias to the method `fromJSON` .
    #'
    #' @param input The input JSON.
    #'
    #' @return An instance of ChemicalCollectionCatalogArrayResponseInner.
    fromJSONString = function(input) {
      self$fromJSON(input)
    },

    #' @description
    #' Deserialize JSON string into an instance of ChemicalCollectionCatalogArrayResponseInner.
    #'
    #' @param input The input JSON.
    #'
    #' @return An instance of ChemicalCollectionCatalogArrayResponseInner.
    fromJSON = function(input) {
      matched <- 0 # match counter
      matched_schemas <- list() #names of matched schemas
      error_messages <- list()
      instance <- NULL

      `ChemicalCollectionCatalogStandardResponse_result` <- tryCatch({
          `ChemicalCollectionCatalogStandardResponse`$public_methods$validateJSON(input)
          `ChemicalCollectionCatalogStandardResponse_instance` <- `ChemicalCollectionCatalogStandardResponse`$new()
          instance <- `ChemicalCollectionCatalogStandardResponse_instance`$fromJSON(input)
          instance_type <- "ChemicalCollectionCatalogStandardResponse"
          matched_schemas <- append(matched_schemas, "ChemicalCollectionCatalogStandardResponse")
          matched <- matched + 1
        },
        error = function(err) err
      )

      if (!is.null(`ChemicalCollectionCatalogStandardResponse_result`["error"])) {
        error_messages <- append(error_messages, `ChemicalCollectionCatalogStandardResponse_result`["message"])
      }

      `ChemicalCollectionCatalogFullResponse_result` <- tryCatch({
          `ChemicalCollectionCatalogFullResponse`$public_methods$validateJSON(input)
          `ChemicalCollectionCatalogFullResponse_instance` <- `ChemicalCollectionCatalogFullResponse`$new()
          instance <- `ChemicalCollectionCatalogFullResponse_instance`$fromJSON(input)
          instance_type <- "ChemicalCollectionCatalogFullResponse"
          matched_schemas <- append(matched_schemas, "ChemicalCollectionCatalogFullResponse")
          matched <- matched + 1
        },
        error = function(err) err
      )

      if (!is.null(`ChemicalCollectionCatalogFullResponse_result`["error"])) {
        error_messages <- append(error_messages, `ChemicalCollectionCatalogFullResponse_result`["message"])
      }

      `ChemicalCollectionNavigatorChmColsHistoResponse_result` <- tryCatch({
          `ChemicalCollectionNavigatorChmColsHistoResponse`$public_methods$validateJSON(input)
          `ChemicalCollectionNavigatorChmColsHistoResponse_instance` <- `ChemicalCollectionNavigatorChmColsHistoResponse`$new()
          instance <- `ChemicalCollectionNavigatorChmColsHistoResponse_instance`$fromJSON(input)
          instance_type <- "ChemicalCollectionNavigatorChmColsHistoResponse"
          matched_schemas <- append(matched_schemas, "ChemicalCollectionNavigatorChmColsHistoResponse")
          matched <- matched + 1
        },
        error = function(err) err
      )

      if (!is.null(`ChemicalCollectionNavigatorChmColsHistoResponse_result`["error"])) {
        error_messages <- append(error_messages, `ChemicalCollectionNavigatorChmColsHistoResponse_result`["message"])
      }

      `ChemicalCollectionNavigatorChmColsResponse_result` <- tryCatch({
          `ChemicalCollectionNavigatorChmColsResponse`$public_methods$validateJSON(input)
          `ChemicalCollectionNavigatorChmColsResponse_instance` <- `ChemicalCollectionNavigatorChmColsResponse`$new()
          instance <- `ChemicalCollectionNavigatorChmColsResponse_instance`$fromJSON(input)
          instance_type <- "ChemicalCollectionNavigatorChmColsResponse"
          matched_schemas <- append(matched_schemas, "ChemicalCollectionNavigatorChmColsResponse")
          matched <- matched + 1
        },
        error = function(err) err
      )

      if (!is.null(`ChemicalCollectionNavigatorChmColsResponse_result`["error"])) {
        error_messages <- append(error_messages, `ChemicalCollectionNavigatorChmColsResponse_result`["message"])
      }

      `ChemicalCollectionNavigatorExpColsResponse_result` <- tryCatch({
          `ChemicalCollectionNavigatorExpColsResponse`$public_methods$validateJSON(input)
          `ChemicalCollectionNavigatorExpColsResponse_instance` <- `ChemicalCollectionNavigatorExpColsResponse`$new()
          instance <- `ChemicalCollectionNavigatorExpColsResponse_instance`$fromJSON(input)
          instance_type <- "ChemicalCollectionNavigatorExpColsResponse"
          matched_schemas <- append(matched_schemas, "ChemicalCollectionNavigatorExpColsResponse")
          matched <- matched + 1
        },
        error = function(err) err
      )

      if (!is.null(`ChemicalCollectionNavigatorExpColsResponse_result`["error"])) {
        error_messages <- append(error_messages, `ChemicalCollectionNavigatorExpColsResponse_result`["message"])
      }

      `ChemicalCollectionNavigatorExpColsHistoResponse_result` <- tryCatch({
          `ChemicalCollectionNavigatorExpColsHistoResponse`$public_methods$validateJSON(input)
          `ChemicalCollectionNavigatorExpColsHistoResponse_instance` <- `ChemicalCollectionNavigatorExpColsHistoResponse`$new()
          instance <- `ChemicalCollectionNavigatorExpColsHistoResponse_instance`$fromJSON(input)
          instance_type <- "ChemicalCollectionNavigatorExpColsHistoResponse"
          matched_schemas <- append(matched_schemas, "ChemicalCollectionNavigatorExpColsHistoResponse")
          matched <- matched + 1
        },
        error = function(err) err
      )

      if (!is.null(`ChemicalCollectionNavigatorExpColsHistoResponse_result`["error"])) {
        error_messages <- append(error_messages, `ChemicalCollectionNavigatorExpColsHistoResponse_result`["message"])
      }

      `ChemicalCollectionNavigatorExpThmbResponse_result` <- tryCatch({
          `ChemicalCollectionNavigatorExpThmbResponse`$public_methods$validateJSON(input)
          `ChemicalCollectionNavigatorExpThmbResponse_instance` <- `ChemicalCollectionNavigatorExpThmbResponse`$new()
          instance <- `ChemicalCollectionNavigatorExpThmbResponse_instance`$fromJSON(input)
          instance_type <- "ChemicalCollectionNavigatorExpThmbResponse"
          matched_schemas <- append(matched_schemas, "ChemicalCollectionNavigatorExpThmbResponse")
          matched <- matched + 1
        },
        error = function(err) err
      )

      if (!is.null(`ChemicalCollectionNavigatorExpThmbResponse_result`["error"])) {
        error_messages <- append(error_messages, `ChemicalCollectionNavigatorExpThmbResponse_result`["message"])
      }

      `ChemicalCollectionNavigatorHzdColsHistoResponse_result` <- tryCatch({
          `ChemicalCollectionNavigatorHzdColsHistoResponse`$public_methods$validateJSON(input)
          `ChemicalCollectionNavigatorHzdColsHistoResponse_instance` <- `ChemicalCollectionNavigatorHzdColsHistoResponse`$new()
          instance <- `ChemicalCollectionNavigatorHzdColsHistoResponse_instance`$fromJSON(input)
          instance_type <- "ChemicalCollectionNavigatorHzdColsHistoResponse"
          matched_schemas <- append(matched_schemas, "ChemicalCollectionNavigatorHzdColsHistoResponse")
          matched <- matched + 1
        },
        error = function(err) err
      )

      if (!is.null(`ChemicalCollectionNavigatorHzdColsHistoResponse_result`["error"])) {
        error_messages <- append(error_messages, `ChemicalCollectionNavigatorHzdColsHistoResponse_result`["message"])
      }

      `ChemicalCollectionNavigatorHzdColsResponse_result` <- tryCatch({
          `ChemicalCollectionNavigatorHzdColsResponse`$public_methods$validateJSON(input)
          `ChemicalCollectionNavigatorHzdColsResponse_instance` <- `ChemicalCollectionNavigatorHzdColsResponse`$new()
          instance <- `ChemicalCollectionNavigatorHzdColsResponse_instance`$fromJSON(input)
          instance_type <- "ChemicalCollectionNavigatorHzdColsResponse"
          matched_schemas <- append(matched_schemas, "ChemicalCollectionNavigatorHzdColsResponse")
          matched <- matched + 1
        },
        error = function(err) err
      )

      if (!is.null(`ChemicalCollectionNavigatorHzdColsResponse_result`["error"])) {
        error_messages <- append(error_messages, `ChemicalCollectionNavigatorHzdColsResponse_result`["message"])
      }

      `ChemicalCollectionNavigatorHzdThmbResponse_result` <- tryCatch({
          `ChemicalCollectionNavigatorHzdThmbResponse`$public_methods$validateJSON(input)
          `ChemicalCollectionNavigatorHzdThmbResponse_instance` <- `ChemicalCollectionNavigatorHzdThmbResponse`$new()
          instance <- `ChemicalCollectionNavigatorHzdThmbResponse_instance`$fromJSON(input)
          instance_type <- "ChemicalCollectionNavigatorHzdThmbResponse"
          matched_schemas <- append(matched_schemas, "ChemicalCollectionNavigatorHzdThmbResponse")
          matched <- matched + 1
        },
        error = function(err) err
      )

      if (!is.null(`ChemicalCollectionNavigatorHzdThmbResponse_result`["error"])) {
        error_messages <- append(error_messages, `ChemicalCollectionNavigatorHzdThmbResponse_result`["message"])
      }

      `ChemicalCollectionNavigatorTkColsHistoResponse_result` <- tryCatch({
          `ChemicalCollectionNavigatorTkColsHistoResponse`$public_methods$validateJSON(input)
          `ChemicalCollectionNavigatorTkColsHistoResponse_instance` <- `ChemicalCollectionNavigatorTkColsHistoResponse`$new()
          instance <- `ChemicalCollectionNavigatorTkColsHistoResponse_instance`$fromJSON(input)
          instance_type <- "ChemicalCollectionNavigatorTkColsHistoResponse"
          matched_schemas <- append(matched_schemas, "ChemicalCollectionNavigatorTkColsHistoResponse")
          matched <- matched + 1
        },
        error = function(err) err
      )

      if (!is.null(`ChemicalCollectionNavigatorTkColsHistoResponse_result`["error"])) {
        error_messages <- append(error_messages, `ChemicalCollectionNavigatorTkColsHistoResponse_result`["message"])
      }

      `ChemicalCollectionNavigatorTkColsResponse_result` <- tryCatch({
          `ChemicalCollectionNavigatorTkColsResponse`$public_methods$validateJSON(input)
          `ChemicalCollectionNavigatorTkColsResponse_instance` <- `ChemicalCollectionNavigatorTkColsResponse`$new()
          instance <- `ChemicalCollectionNavigatorTkColsResponse_instance`$fromJSON(input)
          instance_type <- "ChemicalCollectionNavigatorTkColsResponse"
          matched_schemas <- append(matched_schemas, "ChemicalCollectionNavigatorTkColsResponse")
          matched <- matched + 1
        },
        error = function(err) err
      )

      if (!is.null(`ChemicalCollectionNavigatorTkColsResponse_result`["error"])) {
        error_messages <- append(error_messages, `ChemicalCollectionNavigatorTkColsResponse_result`["message"])
      }

      `ChemicalCollectionNavigatorTkThmbResponse_result` <- tryCatch({
          `ChemicalCollectionNavigatorTkThmbResponse`$public_methods$validateJSON(input)
          `ChemicalCollectionNavigatorTkThmbResponse_instance` <- `ChemicalCollectionNavigatorTkThmbResponse`$new()
          instance <- `ChemicalCollectionNavigatorTkThmbResponse_instance`$fromJSON(input)
          instance_type <- "ChemicalCollectionNavigatorTkThmbResponse"
          matched_schemas <- append(matched_schemas, "ChemicalCollectionNavigatorTkThmbResponse")
          matched <- matched + 1
        },
        error = function(err) err
      )

      if (!is.null(`ChemicalCollectionNavigatorTkThmbResponse_result`["error"])) {
        error_messages <- append(error_messages, `ChemicalCollectionNavigatorTkThmbResponse_result`["message"])
      }

      if (matched == 1) {
        # successfully match exactly 1 schema specified in oneOf
        self$actual_instance <- instance
        self$actual_type <- instance_type
      } else if (matched > 1) {
        # more than 1 match
        stop(paste("Multiple matches found when deserializing the input into ChemicalCollectionCatalogArrayResponseInner with oneOf schemas ChemicalCollectionCatalogFullResponse, ChemicalCollectionCatalogStandardResponse, ChemicalCollectionNavigatorChmColsHistoResponse, ChemicalCollectionNavigatorChmColsResponse, ChemicalCollectionNavigatorExpColsHistoResponse, ChemicalCollectionNavigatorExpColsResponse, ChemicalCollectionNavigatorExpThmbResponse, ChemicalCollectionNavigatorHzdColsHistoResponse, ChemicalCollectionNavigatorHzdColsResponse, ChemicalCollectionNavigatorHzdThmbResponse, ChemicalCollectionNavigatorTkColsHistoResponse, ChemicalCollectionNavigatorTkColsResponse, ChemicalCollectionNavigatorTkThmbResponse. Matched schemas: ",
                   paste(matched_schemas, collapse = ", ")))
      } else {
        # no match
        stop(paste("No match found when deserializing the input into ChemicalCollectionCatalogArrayResponseInner with oneOf schemas ChemicalCollectionCatalogFullResponse, ChemicalCollectionCatalogStandardResponse, ChemicalCollectionNavigatorChmColsHistoResponse, ChemicalCollectionNavigatorChmColsResponse, ChemicalCollectionNavigatorExpColsHistoResponse, ChemicalCollectionNavigatorExpColsResponse, ChemicalCollectionNavigatorExpThmbResponse, ChemicalCollectionNavigatorHzdColsHistoResponse, ChemicalCollectionNavigatorHzdColsResponse, ChemicalCollectionNavigatorHzdThmbResponse, ChemicalCollectionNavigatorTkColsHistoResponse, ChemicalCollectionNavigatorTkColsResponse, ChemicalCollectionNavigatorTkThmbResponse. Details: >>",
                   paste(error_messages, collapse = " >> ")))
      }

      self
    },

    #' @description
    #' Serialize ChemicalCollectionCatalogArrayResponseInner to JSON string.
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return JSON string representation of the ChemicalCollectionCatalogArrayResponseInner.
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      if (!is.null(self$actual_instance)) {
        json <- jsonlite::toJSON(simple, auto_unbox = TRUE, ...)
        return(as.character(jsonlite::minify(json)))
      } else {
        return(NULL)
      }
    },

    #' @description
    #' Convert to an R object. This method is deprecated. Use `toSimpleType()` instead.
    toJSON = function() {
      .Deprecated(new = "toSimpleType", msg = "Use the '$toSimpleType()' method instead since that is more clearly named. Use '$toJSONString()' to get a JSON string")
      return(self$toSimpleType())
    },

    #' @description
    #' Convert ChemicalCollectionCatalogArrayResponseInner to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      if (!is.null(self$actual_instance)) {
        return(self$actual_instance$toSimpleType())
      } else {
        return(NULL)
      }
    },

    #' @description
    #' Validate the input JSON with respect to ChemicalCollectionCatalogArrayResponseInner and
    #' throw exception if invalid.
    #'
    #' @param input The input JSON.
    validateJSON = function(input) {
      # backup current values
      actual_instance_bak <- self$actual_instance
      actual_type_bak <- self$actual_type

      # if it's not valid, an error will be thrown
      self$fromJSON(input)

      # no error thrown, restore old values
      self$actual_instance <- actual_instance_bak
      self$actual_type <- actual_type_bak
    },

    #' @description
    #' Returns the string representation of the instance.
    #'
    #' @return The string representation of the instance.
    toString = function() {
      jsoncontent <- c(
        sprintf('"actual_instance": %s', if (is.null(self$actual_instance)) NULL else self$actual_instance$toJSONString()),
        sprintf('"actual_type": "%s"', self$actual_type),
        sprintf('"one_of": "%s"', paste(unlist(self$one_of), collapse = ", "))
      )
      jsoncontent <- paste(jsoncontent, collapse = ",")
      as.character(jsonlite::prettify(paste("{", jsoncontent, "}", sep = "")))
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
#ChemicalCollectionCatalogArrayResponseInner$unlock()
#
## Below is an example to define the print function
#ChemicalCollectionCatalogArrayResponseInner$set("public", "print", function(...) {
#  print(jsonlite::prettify(self$toJSONString()))
#  invisible(self)
#})
## Uncomment below to lock the class to prevent modifications to the method or field
#ChemicalCollectionCatalogArrayResponseInner$lock()

