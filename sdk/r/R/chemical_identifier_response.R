#' @docType class
#' @title ChemicalIdentifierResponse
#'
#' @description ChemicalIdentifierResponse Class
#'
#' @format An \code{R6Class} generator object
#'
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
ChemicalIdentifierResponse <- R6::R6Class(
  "ChemicalIdentifierResponse",
  public = list(
    #' @field actual_instance the object stored in this instance.
    actual_instance = NULL,
    #' @field actual_type the type of the object stored in this instance.
    actual_type = NULL,
    #' @field one_of  a list of types defined in the oneOf schema.
    one_of = list("ChemicalIdentifierFullResponse", "ChemicalIdentifierHeaderResponse", "ChemicalIdentifierSynonymsResponse"),

    #' @description
    #' Initialize a new ChemicalIdentifierResponse.
    #'
    #' @param instance an instance of the object defined in the oneOf schemas: "ChemicalIdentifierFullResponse", "ChemicalIdentifierHeaderResponse", "ChemicalIdentifierSynonymsResponse"
    initialize = function(instance = NULL) {
      if (is.null(instance)) {
        # do nothing
      } else if (get(class(instance)[[1]], pos = -1)$classname ==  "ChemicalIdentifierFullResponse") {
        self$actual_instance <- instance
        self$actual_type <- "ChemicalIdentifierFullResponse"
      } else if (get(class(instance)[[1]], pos = -1)$classname ==  "ChemicalIdentifierHeaderResponse") {
        self$actual_instance <- instance
        self$actual_type <- "ChemicalIdentifierHeaderResponse"
      } else if (get(class(instance)[[1]], pos = -1)$classname ==  "ChemicalIdentifierSynonymsResponse") {
        self$actual_instance <- instance
        self$actual_type <- "ChemicalIdentifierSynonymsResponse"
      } else {
        stop(paste("Failed to initialize ChemicalIdentifierResponse with oneOf schemas ChemicalIdentifierFullResponse, ChemicalIdentifierHeaderResponse, ChemicalIdentifierSynonymsResponse. Provided class name: ",
                   get(class(instance)[[1]], pos = -1)$classname))
      }
    },

    #' @description
    #' Deserialize JSON string into an instance of ChemicalIdentifierResponse.
    #' An alias to the method `fromJSON` .
    #'
    #' @param input The input JSON.
    #'
    #' @return An instance of ChemicalIdentifierResponse.
    fromJSONString = function(input) {
      self$fromJSON(input)
    },

    #' @description
    #' Deserialize JSON string into an instance of ChemicalIdentifierResponse.
    #'
    #' @param input The input JSON.
    #'
    #' @return An instance of ChemicalIdentifierResponse.
    fromJSON = function(input) {
      matched <- 0 # match counter
      matched_schemas <- list() #names of matched schemas
      error_messages <- list()
      instance <- NULL

      `ChemicalIdentifierFullResponse_result` <- tryCatch({
          `ChemicalIdentifierFullResponse`$public_methods$validateJSON(input)
          `ChemicalIdentifierFullResponse_instance` <- `ChemicalIdentifierFullResponse`$new()
          instance <- `ChemicalIdentifierFullResponse_instance`$fromJSON(input)
          instance_type <- "ChemicalIdentifierFullResponse"
          matched_schemas <- append(matched_schemas, "ChemicalIdentifierFullResponse")
          matched <- matched + 1
        },
        error = function(err) err
      )

      if (!is.null(`ChemicalIdentifierFullResponse_result`["error"])) {
        error_messages <- append(error_messages, `ChemicalIdentifierFullResponse_result`["message"])
      }

      `ChemicalIdentifierHeaderResponse_result` <- tryCatch({
          `ChemicalIdentifierHeaderResponse`$public_methods$validateJSON(input)
          `ChemicalIdentifierHeaderResponse_instance` <- `ChemicalIdentifierHeaderResponse`$new()
          instance <- `ChemicalIdentifierHeaderResponse_instance`$fromJSON(input)
          instance_type <- "ChemicalIdentifierHeaderResponse"
          matched_schemas <- append(matched_schemas, "ChemicalIdentifierHeaderResponse")
          matched <- matched + 1
        },
        error = function(err) err
      )

      if (!is.null(`ChemicalIdentifierHeaderResponse_result`["error"])) {
        error_messages <- append(error_messages, `ChemicalIdentifierHeaderResponse_result`["message"])
      }

      `ChemicalIdentifierSynonymsResponse_result` <- tryCatch({
          `ChemicalIdentifierSynonymsResponse`$public_methods$validateJSON(input)
          `ChemicalIdentifierSynonymsResponse_instance` <- `ChemicalIdentifierSynonymsResponse`$new()
          instance <- `ChemicalIdentifierSynonymsResponse_instance`$fromJSON(input)
          instance_type <- "ChemicalIdentifierSynonymsResponse"
          matched_schemas <- append(matched_schemas, "ChemicalIdentifierSynonymsResponse")
          matched <- matched + 1
        },
        error = function(err) err
      )

      if (!is.null(`ChemicalIdentifierSynonymsResponse_result`["error"])) {
        error_messages <- append(error_messages, `ChemicalIdentifierSynonymsResponse_result`["message"])
      }

      if (matched == 1) {
        # successfully match exactly 1 schema specified in oneOf
        self$actual_instance <- instance
        self$actual_type <- instance_type
      } else if (matched > 1) {
        # more than 1 match
        stop(paste("Multiple matches found when deserializing the input into ChemicalIdentifierResponse with oneOf schemas ChemicalIdentifierFullResponse, ChemicalIdentifierHeaderResponse, ChemicalIdentifierSynonymsResponse. Matched schemas: ",
                   paste(matched_schemas, collapse = ", ")))
      } else {
        # no match
        stop(paste("No match found when deserializing the input into ChemicalIdentifierResponse with oneOf schemas ChemicalIdentifierFullResponse, ChemicalIdentifierHeaderResponse, ChemicalIdentifierSynonymsResponse. Details: >>",
                   paste(error_messages, collapse = " >> ")))
      }

      self
    },

    #' @description
    #' Serialize ChemicalIdentifierResponse to JSON string.
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return JSON string representation of the ChemicalIdentifierResponse.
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
    #' Convert ChemicalIdentifierResponse to a base R type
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
    #' Validate the input JSON with respect to ChemicalIdentifierResponse and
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
#ChemicalIdentifierResponse$unlock()
#
## Below is an example to define the print function
#ChemicalIdentifierResponse$set("public", "print", function(...) {
#  print(jsonlite::prettify(self$toJSONString()))
#  invisible(self)
#})
## Uncomment below to lock the class to prevent modifications to the method or field
#ChemicalIdentifierResponse$lock()

