#' @docType class
#' @title CollectionChemicalByCichemResponse
#'
#' @description CollectionChemicalByCichemResponse Class
#'
#' @format An \code{R6Class} generator object
#'
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
CollectionChemicalByCichemResponse <- R6::R6Class(
  "CollectionChemicalByCichemResponse",
  public = list(
    #' @field actual_instance the object stored in this instance.
    actual_instance = NULL,
    #' @field actual_type the type of the object stored in this instance.
    actual_type = NULL,
    #' @field one_of  a list of types defined in the oneOf schema.
    one_of = list("CollectionChemicalDetailsResponse", "CollectionChemicalFullResponse", "CollectionChemicalNavigatorChmColsHistoResponse", "CollectionChemicalNavigatorChmColsResponse", "CollectionChemicalNavigatorExpColsHistoResponse", "CollectionChemicalNavigatorExpColsResponse", "CollectionChemicalNavigatorHzdColsHistoResponse", "CollectionChemicalNavigatorHzdColsResponse", "CollectionChemicalNavigatorTkColsHistoResponse", "CollectionChemicalNavigatorTkColsResponse"),

    #' @description
    #' Initialize a new CollectionChemicalByCichemResponse.
    #'
    #' @param instance an instance of the object defined in the oneOf schemas: "CollectionChemicalDetailsResponse", "CollectionChemicalFullResponse", "CollectionChemicalNavigatorChmColsHistoResponse", "CollectionChemicalNavigatorChmColsResponse", "CollectionChemicalNavigatorExpColsHistoResponse", "CollectionChemicalNavigatorExpColsResponse", "CollectionChemicalNavigatorHzdColsHistoResponse", "CollectionChemicalNavigatorHzdColsResponse", "CollectionChemicalNavigatorTkColsHistoResponse", "CollectionChemicalNavigatorTkColsResponse"
    initialize = function(instance = NULL) {
      if (is.null(instance)) {
        # do nothing
      } else if (get(class(instance)[[1]], pos = -1)$classname ==  "CollectionChemicalDetailsResponse") {
        self$actual_instance <- instance
        self$actual_type <- "CollectionChemicalDetailsResponse"
      } else if (get(class(instance)[[1]], pos = -1)$classname ==  "CollectionChemicalFullResponse") {
        self$actual_instance <- instance
        self$actual_type <- "CollectionChemicalFullResponse"
      } else if (get(class(instance)[[1]], pos = -1)$classname ==  "CollectionChemicalNavigatorChmColsHistoResponse") {
        self$actual_instance <- instance
        self$actual_type <- "CollectionChemicalNavigatorChmColsHistoResponse"
      } else if (get(class(instance)[[1]], pos = -1)$classname ==  "CollectionChemicalNavigatorChmColsResponse") {
        self$actual_instance <- instance
        self$actual_type <- "CollectionChemicalNavigatorChmColsResponse"
      } else if (get(class(instance)[[1]], pos = -1)$classname ==  "CollectionChemicalNavigatorExpColsHistoResponse") {
        self$actual_instance <- instance
        self$actual_type <- "CollectionChemicalNavigatorExpColsHistoResponse"
      } else if (get(class(instance)[[1]], pos = -1)$classname ==  "CollectionChemicalNavigatorExpColsResponse") {
        self$actual_instance <- instance
        self$actual_type <- "CollectionChemicalNavigatorExpColsResponse"
      } else if (get(class(instance)[[1]], pos = -1)$classname ==  "CollectionChemicalNavigatorHzdColsHistoResponse") {
        self$actual_instance <- instance
        self$actual_type <- "CollectionChemicalNavigatorHzdColsHistoResponse"
      } else if (get(class(instance)[[1]], pos = -1)$classname ==  "CollectionChemicalNavigatorHzdColsResponse") {
        self$actual_instance <- instance
        self$actual_type <- "CollectionChemicalNavigatorHzdColsResponse"
      } else if (get(class(instance)[[1]], pos = -1)$classname ==  "CollectionChemicalNavigatorTkColsHistoResponse") {
        self$actual_instance <- instance
        self$actual_type <- "CollectionChemicalNavigatorTkColsHistoResponse"
      } else if (get(class(instance)[[1]], pos = -1)$classname ==  "CollectionChemicalNavigatorTkColsResponse") {
        self$actual_instance <- instance
        self$actual_type <- "CollectionChemicalNavigatorTkColsResponse"
      } else {
        stop(paste("Failed to initialize CollectionChemicalByCichemResponse with oneOf schemas CollectionChemicalDetailsResponse, CollectionChemicalFullResponse, CollectionChemicalNavigatorChmColsHistoResponse, CollectionChemicalNavigatorChmColsResponse, CollectionChemicalNavigatorExpColsHistoResponse, CollectionChemicalNavigatorExpColsResponse, CollectionChemicalNavigatorHzdColsHistoResponse, CollectionChemicalNavigatorHzdColsResponse, CollectionChemicalNavigatorTkColsHistoResponse, CollectionChemicalNavigatorTkColsResponse. Provided class name: ",
                   get(class(instance)[[1]], pos = -1)$classname))
      }
    },

    #' @description
    #' Deserialize JSON string into an instance of CollectionChemicalByCichemResponse.
    #' An alias to the method `fromJSON` .
    #'
    #' @param input The input JSON.
    #'
    #' @return An instance of CollectionChemicalByCichemResponse.
    fromJSONString = function(input) {
      self$fromJSON(input)
    },

    #' @description
    #' Deserialize JSON string into an instance of CollectionChemicalByCichemResponse.
    #'
    #' @param input The input JSON.
    #'
    #' @return An instance of CollectionChemicalByCichemResponse.
    fromJSON = function(input) {
      matched <- 0 # match counter
      matched_schemas <- list() #names of matched schemas
      error_messages <- list()
      instance <- NULL

      `CollectionChemicalFullResponse_result` <- tryCatch({
          `CollectionChemicalFullResponse`$public_methods$validateJSON(input)
          `CollectionChemicalFullResponse_instance` <- `CollectionChemicalFullResponse`$new()
          instance <- `CollectionChemicalFullResponse_instance`$fromJSON(input)
          instance_type <- "CollectionChemicalFullResponse"
          matched_schemas <- append(matched_schemas, "CollectionChemicalFullResponse")
          matched <- matched + 1
        },
        error = function(err) err
      )

      if (!is.null(`CollectionChemicalFullResponse_result`["error"])) {
        error_messages <- append(error_messages, `CollectionChemicalFullResponse_result`["message"])
      }

      `CollectionChemicalDetailsResponse_result` <- tryCatch({
          `CollectionChemicalDetailsResponse`$public_methods$validateJSON(input)
          `CollectionChemicalDetailsResponse_instance` <- `CollectionChemicalDetailsResponse`$new()
          instance <- `CollectionChemicalDetailsResponse_instance`$fromJSON(input)
          instance_type <- "CollectionChemicalDetailsResponse"
          matched_schemas <- append(matched_schemas, "CollectionChemicalDetailsResponse")
          matched <- matched + 1
        },
        error = function(err) err
      )

      if (!is.null(`CollectionChemicalDetailsResponse_result`["error"])) {
        error_messages <- append(error_messages, `CollectionChemicalDetailsResponse_result`["message"])
      }

      `CollectionChemicalNavigatorChmColsResponse_result` <- tryCatch({
          `CollectionChemicalNavigatorChmColsResponse`$public_methods$validateJSON(input)
          `CollectionChemicalNavigatorChmColsResponse_instance` <- `CollectionChemicalNavigatorChmColsResponse`$new()
          instance <- `CollectionChemicalNavigatorChmColsResponse_instance`$fromJSON(input)
          instance_type <- "CollectionChemicalNavigatorChmColsResponse"
          matched_schemas <- append(matched_schemas, "CollectionChemicalNavigatorChmColsResponse")
          matched <- matched + 1
        },
        error = function(err) err
      )

      if (!is.null(`CollectionChemicalNavigatorChmColsResponse_result`["error"])) {
        error_messages <- append(error_messages, `CollectionChemicalNavigatorChmColsResponse_result`["message"])
      }

      `CollectionChemicalNavigatorChmColsHistoResponse_result` <- tryCatch({
          `CollectionChemicalNavigatorChmColsHistoResponse`$public_methods$validateJSON(input)
          `CollectionChemicalNavigatorChmColsHistoResponse_instance` <- `CollectionChemicalNavigatorChmColsHistoResponse`$new()
          instance <- `CollectionChemicalNavigatorChmColsHistoResponse_instance`$fromJSON(input)
          instance_type <- "CollectionChemicalNavigatorChmColsHistoResponse"
          matched_schemas <- append(matched_schemas, "CollectionChemicalNavigatorChmColsHistoResponse")
          matched <- matched + 1
        },
        error = function(err) err
      )

      if (!is.null(`CollectionChemicalNavigatorChmColsHistoResponse_result`["error"])) {
        error_messages <- append(error_messages, `CollectionChemicalNavigatorChmColsHistoResponse_result`["message"])
      }

      `CollectionChemicalNavigatorExpColsResponse_result` <- tryCatch({
          `CollectionChemicalNavigatorExpColsResponse`$public_methods$validateJSON(input)
          `CollectionChemicalNavigatorExpColsResponse_instance` <- `CollectionChemicalNavigatorExpColsResponse`$new()
          instance <- `CollectionChemicalNavigatorExpColsResponse_instance`$fromJSON(input)
          instance_type <- "CollectionChemicalNavigatorExpColsResponse"
          matched_schemas <- append(matched_schemas, "CollectionChemicalNavigatorExpColsResponse")
          matched <- matched + 1
        },
        error = function(err) err
      )

      if (!is.null(`CollectionChemicalNavigatorExpColsResponse_result`["error"])) {
        error_messages <- append(error_messages, `CollectionChemicalNavigatorExpColsResponse_result`["message"])
      }

      `CollectionChemicalNavigatorExpColsHistoResponse_result` <- tryCatch({
          `CollectionChemicalNavigatorExpColsHistoResponse`$public_methods$validateJSON(input)
          `CollectionChemicalNavigatorExpColsHistoResponse_instance` <- `CollectionChemicalNavigatorExpColsHistoResponse`$new()
          instance <- `CollectionChemicalNavigatorExpColsHistoResponse_instance`$fromJSON(input)
          instance_type <- "CollectionChemicalNavigatorExpColsHistoResponse"
          matched_schemas <- append(matched_schemas, "CollectionChemicalNavigatorExpColsHistoResponse")
          matched <- matched + 1
        },
        error = function(err) err
      )

      if (!is.null(`CollectionChemicalNavigatorExpColsHistoResponse_result`["error"])) {
        error_messages <- append(error_messages, `CollectionChemicalNavigatorExpColsHistoResponse_result`["message"])
      }

      `CollectionChemicalNavigatorHzdColsResponse_result` <- tryCatch({
          `CollectionChemicalNavigatorHzdColsResponse`$public_methods$validateJSON(input)
          `CollectionChemicalNavigatorHzdColsResponse_instance` <- `CollectionChemicalNavigatorHzdColsResponse`$new()
          instance <- `CollectionChemicalNavigatorHzdColsResponse_instance`$fromJSON(input)
          instance_type <- "CollectionChemicalNavigatorHzdColsResponse"
          matched_schemas <- append(matched_schemas, "CollectionChemicalNavigatorHzdColsResponse")
          matched <- matched + 1
        },
        error = function(err) err
      )

      if (!is.null(`CollectionChemicalNavigatorHzdColsResponse_result`["error"])) {
        error_messages <- append(error_messages, `CollectionChemicalNavigatorHzdColsResponse_result`["message"])
      }

      `CollectionChemicalNavigatorHzdColsHistoResponse_result` <- tryCatch({
          `CollectionChemicalNavigatorHzdColsHistoResponse`$public_methods$validateJSON(input)
          `CollectionChemicalNavigatorHzdColsHistoResponse_instance` <- `CollectionChemicalNavigatorHzdColsHistoResponse`$new()
          instance <- `CollectionChemicalNavigatorHzdColsHistoResponse_instance`$fromJSON(input)
          instance_type <- "CollectionChemicalNavigatorHzdColsHistoResponse"
          matched_schemas <- append(matched_schemas, "CollectionChemicalNavigatorHzdColsHistoResponse")
          matched <- matched + 1
        },
        error = function(err) err
      )

      if (!is.null(`CollectionChemicalNavigatorHzdColsHistoResponse_result`["error"])) {
        error_messages <- append(error_messages, `CollectionChemicalNavigatorHzdColsHistoResponse_result`["message"])
      }

      `CollectionChemicalNavigatorTkColsResponse_result` <- tryCatch({
          `CollectionChemicalNavigatorTkColsResponse`$public_methods$validateJSON(input)
          `CollectionChemicalNavigatorTkColsResponse_instance` <- `CollectionChemicalNavigatorTkColsResponse`$new()
          instance <- `CollectionChemicalNavigatorTkColsResponse_instance`$fromJSON(input)
          instance_type <- "CollectionChemicalNavigatorTkColsResponse"
          matched_schemas <- append(matched_schemas, "CollectionChemicalNavigatorTkColsResponse")
          matched <- matched + 1
        },
        error = function(err) err
      )

      if (!is.null(`CollectionChemicalNavigatorTkColsResponse_result`["error"])) {
        error_messages <- append(error_messages, `CollectionChemicalNavigatorTkColsResponse_result`["message"])
      }

      `CollectionChemicalNavigatorTkColsHistoResponse_result` <- tryCatch({
          `CollectionChemicalNavigatorTkColsHistoResponse`$public_methods$validateJSON(input)
          `CollectionChemicalNavigatorTkColsHistoResponse_instance` <- `CollectionChemicalNavigatorTkColsHistoResponse`$new()
          instance <- `CollectionChemicalNavigatorTkColsHistoResponse_instance`$fromJSON(input)
          instance_type <- "CollectionChemicalNavigatorTkColsHistoResponse"
          matched_schemas <- append(matched_schemas, "CollectionChemicalNavigatorTkColsHistoResponse")
          matched <- matched + 1
        },
        error = function(err) err
      )

      if (!is.null(`CollectionChemicalNavigatorTkColsHistoResponse_result`["error"])) {
        error_messages <- append(error_messages, `CollectionChemicalNavigatorTkColsHistoResponse_result`["message"])
      }

      if (matched == 1) {
        # successfully match exactly 1 schema specified in oneOf
        self$actual_instance <- instance
        self$actual_type <- instance_type
      } else if (matched > 1) {
        # more than 1 match
        stop(paste("Multiple matches found when deserializing the input into CollectionChemicalByCichemResponse with oneOf schemas CollectionChemicalDetailsResponse, CollectionChemicalFullResponse, CollectionChemicalNavigatorChmColsHistoResponse, CollectionChemicalNavigatorChmColsResponse, CollectionChemicalNavigatorExpColsHistoResponse, CollectionChemicalNavigatorExpColsResponse, CollectionChemicalNavigatorHzdColsHistoResponse, CollectionChemicalNavigatorHzdColsResponse, CollectionChemicalNavigatorTkColsHistoResponse, CollectionChemicalNavigatorTkColsResponse. Matched schemas: ",
                   paste(matched_schemas, collapse = ", ")))
      } else {
        # no match
        stop(paste("No match found when deserializing the input into CollectionChemicalByCichemResponse with oneOf schemas CollectionChemicalDetailsResponse, CollectionChemicalFullResponse, CollectionChemicalNavigatorChmColsHistoResponse, CollectionChemicalNavigatorChmColsResponse, CollectionChemicalNavigatorExpColsHistoResponse, CollectionChemicalNavigatorExpColsResponse, CollectionChemicalNavigatorHzdColsHistoResponse, CollectionChemicalNavigatorHzdColsResponse, CollectionChemicalNavigatorTkColsHistoResponse, CollectionChemicalNavigatorTkColsResponse. Details: >>",
                   paste(error_messages, collapse = " >> ")))
      }

      self
    },

    #' @description
    #' Serialize CollectionChemicalByCichemResponse to JSON string.
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return JSON string representation of the CollectionChemicalByCichemResponse.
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
    #' Convert CollectionChemicalByCichemResponse to a base R type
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
    #' Validate the input JSON with respect to CollectionChemicalByCichemResponse and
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
#CollectionChemicalByCichemResponse$unlock()
#
## Below is an example to define the print function
#CollectionChemicalByCichemResponse$set("public", "print", function(...) {
#  print(jsonlite::prettify(self$toJSONString()))
#  invisible(self)
#})
## Uncomment below to lock the class to prevent modifications to the method or field
#CollectionChemicalByCichemResponse$lock()

