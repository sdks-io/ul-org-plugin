#' @docType class
#' @title InVivoSummaryLookupProjectionResponse
#'
#' @description InVivoSummaryLookupProjectionResponse Class
#'
#' @format An \code{R6Class} generator object
#'
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
InVivoSummaryLookupProjectionResponse <- R6::R6Class(
  "InVivoSummaryLookupProjectionResponse",
  public = list(
    #' @field actual_instance the object stored in this instance.
    actual_instance = NULL,
    #' @field actual_type the type of the object stored in this instance.
    actual_type = NULL,
    #' @field one_of  a list of types defined in the oneOf schema.
    one_of = list("InVivoDoseResponseSearchResponse", "InVivoEndocrineScreeningSearchResponse", "InVivoHumanSearchResponse", "InVivoMortalityResponseSearchResponse", "InVivoNavigatorSearchResponse", "InVivoSummaryDetailSearchResponse"),

    #' @description
    #' Initialize a new InVivoSummaryLookupProjectionResponse.
    #'
    #' @param instance an instance of the object defined in the oneOf schemas: "InVivoDoseResponseSearchResponse", "InVivoEndocrineScreeningSearchResponse", "InVivoHumanSearchResponse", "InVivoMortalityResponseSearchResponse", "InVivoNavigatorSearchResponse", "InVivoSummaryDetailSearchResponse"
    initialize = function(instance = NULL) {
      if (is.null(instance)) {
        # do nothing
      } else if (get(class(instance)[[1]], pos = -1)$classname ==  "InVivoDoseResponseSearchResponse") {
        self$actual_instance <- instance
        self$actual_type <- "InVivoDoseResponseSearchResponse"
      } else if (get(class(instance)[[1]], pos = -1)$classname ==  "InVivoEndocrineScreeningSearchResponse") {
        self$actual_instance <- instance
        self$actual_type <- "InVivoEndocrineScreeningSearchResponse"
      } else if (get(class(instance)[[1]], pos = -1)$classname ==  "InVivoHumanSearchResponse") {
        self$actual_instance <- instance
        self$actual_type <- "InVivoHumanSearchResponse"
      } else if (get(class(instance)[[1]], pos = -1)$classname ==  "InVivoMortalityResponseSearchResponse") {
        self$actual_instance <- instance
        self$actual_type <- "InVivoMortalityResponseSearchResponse"
      } else if (get(class(instance)[[1]], pos = -1)$classname ==  "InVivoNavigatorSearchResponse") {
        self$actual_instance <- instance
        self$actual_type <- "InVivoNavigatorSearchResponse"
      } else if (get(class(instance)[[1]], pos = -1)$classname ==  "InVivoSummaryDetailSearchResponse") {
        self$actual_instance <- instance
        self$actual_type <- "InVivoSummaryDetailSearchResponse"
      } else {
        stop(paste("Failed to initialize InVivoSummaryLookupProjectionResponse with oneOf schemas InVivoDoseResponseSearchResponse, InVivoEndocrineScreeningSearchResponse, InVivoHumanSearchResponse, InVivoMortalityResponseSearchResponse, InVivoNavigatorSearchResponse, InVivoSummaryDetailSearchResponse. Provided class name: ",
                   get(class(instance)[[1]], pos = -1)$classname))
      }
    },

    #' @description
    #' Deserialize JSON string into an instance of InVivoSummaryLookupProjectionResponse.
    #' An alias to the method `fromJSON` .
    #'
    #' @param input The input JSON.
    #'
    #' @return An instance of InVivoSummaryLookupProjectionResponse.
    fromJSONString = function(input) {
      self$fromJSON(input)
    },

    #' @description
    #' Deserialize JSON string into an instance of InVivoSummaryLookupProjectionResponse.
    #'
    #' @param input The input JSON.
    #'
    #' @return An instance of InVivoSummaryLookupProjectionResponse.
    fromJSON = function(input) {
      matched <- 0 # match counter
      matched_schemas <- list() #names of matched schemas
      error_messages <- list()
      instance <- NULL

      `InVivoSummaryDetailSearchResponse_result` <- tryCatch({
          `InVivoSummaryDetailSearchResponse`$public_methods$validateJSON(input)
          `InVivoSummaryDetailSearchResponse_instance` <- `InVivoSummaryDetailSearchResponse`$new()
          instance <- `InVivoSummaryDetailSearchResponse_instance`$fromJSON(input)
          instance_type <- "InVivoSummaryDetailSearchResponse"
          matched_schemas <- append(matched_schemas, "InVivoSummaryDetailSearchResponse")
          matched <- matched + 1
        },
        error = function(err) err
      )

      if (!is.null(`InVivoSummaryDetailSearchResponse_result`["error"])) {
        error_messages <- append(error_messages, `InVivoSummaryDetailSearchResponse_result`["message"])
      }

      `InVivoNavigatorSearchResponse_result` <- tryCatch({
          `InVivoNavigatorSearchResponse`$public_methods$validateJSON(input)
          `InVivoNavigatorSearchResponse_instance` <- `InVivoNavigatorSearchResponse`$new()
          instance <- `InVivoNavigatorSearchResponse_instance`$fromJSON(input)
          instance_type <- "InVivoNavigatorSearchResponse"
          matched_schemas <- append(matched_schemas, "InVivoNavigatorSearchResponse")
          matched <- matched + 1
        },
        error = function(err) err
      )

      if (!is.null(`InVivoNavigatorSearchResponse_result`["error"])) {
        error_messages <- append(error_messages, `InVivoNavigatorSearchResponse_result`["message"])
      }

      `InVivoHumanSearchResponse_result` <- tryCatch({
          `InVivoHumanSearchResponse`$public_methods$validateJSON(input)
          `InVivoHumanSearchResponse_instance` <- `InVivoHumanSearchResponse`$new()
          instance <- `InVivoHumanSearchResponse_instance`$fromJSON(input)
          instance_type <- "InVivoHumanSearchResponse"
          matched_schemas <- append(matched_schemas, "InVivoHumanSearchResponse")
          matched <- matched + 1
        },
        error = function(err) err
      )

      if (!is.null(`InVivoHumanSearchResponse_result`["error"])) {
        error_messages <- append(error_messages, `InVivoHumanSearchResponse_result`["message"])
      }

      `InVivoDoseResponseSearchResponse_result` <- tryCatch({
          `InVivoDoseResponseSearchResponse`$public_methods$validateJSON(input)
          `InVivoDoseResponseSearchResponse_instance` <- `InVivoDoseResponseSearchResponse`$new()
          instance <- `InVivoDoseResponseSearchResponse_instance`$fromJSON(input)
          instance_type <- "InVivoDoseResponseSearchResponse"
          matched_schemas <- append(matched_schemas, "InVivoDoseResponseSearchResponse")
          matched <- matched + 1
        },
        error = function(err) err
      )

      if (!is.null(`InVivoDoseResponseSearchResponse_result`["error"])) {
        error_messages <- append(error_messages, `InVivoDoseResponseSearchResponse_result`["message"])
      }

      `InVivoEndocrineScreeningSearchResponse_result` <- tryCatch({
          `InVivoEndocrineScreeningSearchResponse`$public_methods$validateJSON(input)
          `InVivoEndocrineScreeningSearchResponse_instance` <- `InVivoEndocrineScreeningSearchResponse`$new()
          instance <- `InVivoEndocrineScreeningSearchResponse_instance`$fromJSON(input)
          instance_type <- "InVivoEndocrineScreeningSearchResponse"
          matched_schemas <- append(matched_schemas, "InVivoEndocrineScreeningSearchResponse")
          matched <- matched + 1
        },
        error = function(err) err
      )

      if (!is.null(`InVivoEndocrineScreeningSearchResponse_result`["error"])) {
        error_messages <- append(error_messages, `InVivoEndocrineScreeningSearchResponse_result`["message"])
      }

      `InVivoMortalityResponseSearchResponse_result` <- tryCatch({
          `InVivoMortalityResponseSearchResponse`$public_methods$validateJSON(input)
          `InVivoMortalityResponseSearchResponse_instance` <- `InVivoMortalityResponseSearchResponse`$new()
          instance <- `InVivoMortalityResponseSearchResponse_instance`$fromJSON(input)
          instance_type <- "InVivoMortalityResponseSearchResponse"
          matched_schemas <- append(matched_schemas, "InVivoMortalityResponseSearchResponse")
          matched <- matched + 1
        },
        error = function(err) err
      )

      if (!is.null(`InVivoMortalityResponseSearchResponse_result`["error"])) {
        error_messages <- append(error_messages, `InVivoMortalityResponseSearchResponse_result`["message"])
      }

      if (matched == 1) {
        # successfully match exactly 1 schema specified in oneOf
        self$actual_instance <- instance
        self$actual_type <- instance_type
      } else if (matched > 1) {
        # more than 1 match
        stop(paste("Multiple matches found when deserializing the input into InVivoSummaryLookupProjectionResponse with oneOf schemas InVivoDoseResponseSearchResponse, InVivoEndocrineScreeningSearchResponse, InVivoHumanSearchResponse, InVivoMortalityResponseSearchResponse, InVivoNavigatorSearchResponse, InVivoSummaryDetailSearchResponse. Matched schemas: ",
                   paste(matched_schemas, collapse = ", ")))
      } else {
        # no match
        stop(paste("No match found when deserializing the input into InVivoSummaryLookupProjectionResponse with oneOf schemas InVivoDoseResponseSearchResponse, InVivoEndocrineScreeningSearchResponse, InVivoHumanSearchResponse, InVivoMortalityResponseSearchResponse, InVivoNavigatorSearchResponse, InVivoSummaryDetailSearchResponse. Details: >>",
                   paste(error_messages, collapse = " >> ")))
      }

      self
    },

    #' @description
    #' Serialize InVivoSummaryLookupProjectionResponse to JSON string.
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return JSON string representation of the InVivoSummaryLookupProjectionResponse.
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
    #' Convert InVivoSummaryLookupProjectionResponse to a base R type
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
    #' Validate the input JSON with respect to InVivoSummaryLookupProjectionResponse and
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
#InVivoSummaryLookupProjectionResponse$unlock()
#
## Below is an example to define the print function
#InVivoSummaryLookupProjectionResponse$set("public", "print", function(...) {
#  print(jsonlite::prettify(self$toJSONString()))
#  invisible(self)
#})
## Uncomment below to lock the class to prevent modifications to the method or field
#InVivoSummaryLookupProjectionResponse$lock()

