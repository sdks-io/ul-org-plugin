#' @docType class
#' @title ChemicalPropertyProjectionResponse
#'
#' @description ChemicalPropertyProjectionResponse Class
#'
#' @format An \code{R6Class} generator object
#'
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
ChemicalPropertyProjectionResponse <- R6::R6Class(
  "ChemicalPropertyProjectionResponse",
  public = list(
    #' @field actual_instance the object stored in this instance.
    actual_instance = NULL,
    #' @field actual_type the type of the object stored in this instance.
    actual_type = NULL,
    #' @field one_of  a list of types defined in the oneOf schema.
    one_of = list("ChemicalPropertyCipherChemPropsResponse", "ChemicalPropertyDetailResponse"),

    #' @description
    #' Initialize a new ChemicalPropertyProjectionResponse.
    #'
    #' @param instance an instance of the object defined in the oneOf schemas: "ChemicalPropertyCipherChemPropsResponse", "ChemicalPropertyDetailResponse"
    initialize = function(instance = NULL) {
      if (is.null(instance)) {
        # do nothing
      } else if (get(class(instance)[[1]], pos = -1)$classname ==  "ChemicalPropertyCipherChemPropsResponse") {
        self$actual_instance <- instance
        self$actual_type <- "ChemicalPropertyCipherChemPropsResponse"
      } else if (get(class(instance)[[1]], pos = -1)$classname ==  "ChemicalPropertyDetailResponse") {
        self$actual_instance <- instance
        self$actual_type <- "ChemicalPropertyDetailResponse"
      } else {
        stop(paste("Failed to initialize ChemicalPropertyProjectionResponse with oneOf schemas ChemicalPropertyCipherChemPropsResponse, ChemicalPropertyDetailResponse. Provided class name: ",
                   get(class(instance)[[1]], pos = -1)$classname))
      }
    },

    #' @description
    #' Deserialize JSON string into an instance of ChemicalPropertyProjectionResponse.
    #' An alias to the method `fromJSON` .
    #'
    #' @param input The input JSON.
    #'
    #' @return An instance of ChemicalPropertyProjectionResponse.
    fromJSONString = function(input) {
      self$fromJSON(input)
    },

    #' @description
    #' Deserialize JSON string into an instance of ChemicalPropertyProjectionResponse.
    #'
    #' @param input The input JSON.
    #'
    #' @return An instance of ChemicalPropertyProjectionResponse.
    fromJSON = function(input) {
      matched <- 0 # match counter
      matched_schemas <- list() #names of matched schemas
      error_messages <- list()
      instance <- NULL

      `ChemicalPropertyDetailResponse_result` <- tryCatch({
          `ChemicalPropertyDetailResponse`$public_methods$validateJSON(input)
          `ChemicalPropertyDetailResponse_instance` <- `ChemicalPropertyDetailResponse`$new()
          instance <- `ChemicalPropertyDetailResponse_instance`$fromJSON(input)
          instance_type <- "ChemicalPropertyDetailResponse"
          matched_schemas <- append(matched_schemas, "ChemicalPropertyDetailResponse")
          matched <- matched + 1
        },
        error = function(err) err
      )

      if (!is.null(`ChemicalPropertyDetailResponse_result`["error"])) {
        error_messages <- append(error_messages, `ChemicalPropertyDetailResponse_result`["message"])
      }

      `ChemicalPropertyCipherChemPropsResponse_result` <- tryCatch({
          `ChemicalPropertyCipherChemPropsResponse`$public_methods$validateJSON(input)
          `ChemicalPropertyCipherChemPropsResponse_instance` <- `ChemicalPropertyCipherChemPropsResponse`$new()
          instance <- `ChemicalPropertyCipherChemPropsResponse_instance`$fromJSON(input)
          instance_type <- "ChemicalPropertyCipherChemPropsResponse"
          matched_schemas <- append(matched_schemas, "ChemicalPropertyCipherChemPropsResponse")
          matched <- matched + 1
        },
        error = function(err) err
      )

      if (!is.null(`ChemicalPropertyCipherChemPropsResponse_result`["error"])) {
        error_messages <- append(error_messages, `ChemicalPropertyCipherChemPropsResponse_result`["message"])
      }

      if (matched == 1) {
        # successfully match exactly 1 schema specified in oneOf
        self$actual_instance <- instance
        self$actual_type <- instance_type
      } else if (matched > 1) {
        # more than 1 match
        stop(paste("Multiple matches found when deserializing the input into ChemicalPropertyProjectionResponse with oneOf schemas ChemicalPropertyCipherChemPropsResponse, ChemicalPropertyDetailResponse. Matched schemas: ",
                   paste(matched_schemas, collapse = ", ")))
      } else {
        # no match
        stop(paste("No match found when deserializing the input into ChemicalPropertyProjectionResponse with oneOf schemas ChemicalPropertyCipherChemPropsResponse, ChemicalPropertyDetailResponse. Details: >>",
                   paste(error_messages, collapse = " >> ")))
      }

      self
    },

    #' @description
    #' Serialize ChemicalPropertyProjectionResponse to JSON string.
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return JSON string representation of the ChemicalPropertyProjectionResponse.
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
    #' Convert ChemicalPropertyProjectionResponse to a base R type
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
    #' Validate the input JSON with respect to ChemicalPropertyProjectionResponse and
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
#ChemicalPropertyProjectionResponse$unlock()
#
## Below is an example to define the print function
#ChemicalPropertyProjectionResponse$set("public", "print", function(...) {
#  print(jsonlite::prettify(self$toJSONString()))
#  invisible(self)
#})
## Uncomment below to lock the class to prevent modifications to the method or field
#ChemicalPropertyProjectionResponse$lock()

