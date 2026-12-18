#' @docType class
#' @title BioactivitySummaryAssayListProjectionResponse
#'
#' @description BioactivitySummaryAssayListProjectionResponse Class
#'
#' @format An \code{R6Class} generator object
#'
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
BioactivitySummaryAssayListProjectionResponse <- R6::R6Class(
  "BioactivitySummaryAssayListProjectionResponse",
  public = list(
    #' @field actual_instance the object stored in this instance.
    actual_instance = NULL,
    #' @field actual_type the type of the object stored in this instance.
    actual_type = NULL,
    #' @field one_of  a list of types defined in the oneOf schema.
    one_of = list("BioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse", "BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse", "BioactivitySummaryAssayListSearchResponse"),

    #' @description
    #' Initialize a new BioactivitySummaryAssayListProjectionResponse.
    #'
    #' @param instance an instance of the object defined in the oneOf schemas: "BioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse", "BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse", "BioactivitySummaryAssayListSearchResponse"
    initialize = function(instance = NULL) {
      if (is.null(instance)) {
        # do nothing
      } else if (get(class(instance)[[1]], pos = -1)$classname ==  "BioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse") {
        self$actual_instance <- instance
        self$actual_type <- "BioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse"
      } else if (get(class(instance)[[1]], pos = -1)$classname ==  "BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse") {
        self$actual_instance <- instance
        self$actual_type <- "BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse"
      } else if (get(class(instance)[[1]], pos = -1)$classname ==  "BioactivitySummaryAssayListSearchResponse") {
        self$actual_instance <- instance
        self$actual_type <- "BioactivitySummaryAssayListSearchResponse"
      } else {
        stop(paste("Failed to initialize BioactivitySummaryAssayListProjectionResponse with oneOf schemas BioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse, BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse, BioactivitySummaryAssayListSearchResponse. Provided class name: ",
                   get(class(instance)[[1]], pos = -1)$classname))
      }
    },

    #' @description
    #' Deserialize JSON string into an instance of BioactivitySummaryAssayListProjectionResponse.
    #' An alias to the method `fromJSON` .
    #'
    #' @param input The input JSON.
    #'
    #' @return An instance of BioactivitySummaryAssayListProjectionResponse.
    fromJSONString = function(input) {
      self$fromJSON(input)
    },

    #' @description
    #' Deserialize JSON string into an instance of BioactivitySummaryAssayListProjectionResponse.
    #'
    #' @param input The input JSON.
    #'
    #' @return An instance of BioactivitySummaryAssayListProjectionResponse.
    fromJSON = function(input) {
      matched <- 0 # match counter
      matched_schemas <- list() #names of matched schemas
      error_messages <- list()
      instance <- NULL

      `BioactivitySummaryAssayListSearchResponse_result` <- tryCatch({
          `BioactivitySummaryAssayListSearchResponse`$public_methods$validateJSON(input)
          `BioactivitySummaryAssayListSearchResponse_instance` <- `BioactivitySummaryAssayListSearchResponse`$new()
          instance <- `BioactivitySummaryAssayListSearchResponse_instance`$fromJSON(input)
          instance_type <- "BioactivitySummaryAssayListSearchResponse"
          matched_schemas <- append(matched_schemas, "BioactivitySummaryAssayListSearchResponse")
          matched <- matched + 1
        },
        error = function(err) err
      )

      if (!is.null(`BioactivitySummaryAssayListSearchResponse_result`["error"])) {
        error_messages <- append(error_messages, `BioactivitySummaryAssayListSearchResponse_result`["message"])
      }

      `BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse_result` <- tryCatch({
          `BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse`$public_methods$validateJSON(input)
          `BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse_instance` <- `BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse`$new()
          instance <- `BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse_instance`$fromJSON(input)
          instance_type <- "BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse"
          matched_schemas <- append(matched_schemas, "BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse")
          matched <- matched + 1
        },
        error = function(err) err
      )

      if (!is.null(`BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse_result`["error"])) {
        error_messages <- append(error_messages, `BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse_result`["message"])
      }

      `BioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse_result` <- tryCatch({
          `BioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse`$public_methods$validateJSON(input)
          `BioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse_instance` <- `BioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse`$new()
          instance <- `BioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse_instance`$fromJSON(input)
          instance_type <- "BioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse"
          matched_schemas <- append(matched_schemas, "BioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse")
          matched <- matched + 1
        },
        error = function(err) err
      )

      if (!is.null(`BioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse_result`["error"])) {
        error_messages <- append(error_messages, `BioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse_result`["message"])
      }

      if (matched == 1) {
        # successfully match exactly 1 schema specified in oneOf
        self$actual_instance <- instance
        self$actual_type <- instance_type
      } else if (matched > 1) {
        # more than 1 match
        stop(paste("Multiple matches found when deserializing the input into BioactivitySummaryAssayListProjectionResponse with oneOf schemas BioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse, BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse, BioactivitySummaryAssayListSearchResponse. Matched schemas: ",
                   paste(matched_schemas, collapse = ", ")))
      } else {
        # no match
        stop(paste("No match found when deserializing the input into BioactivitySummaryAssayListProjectionResponse with oneOf schemas BioactivitySummaryAssayListNavigatorLstActiveHistoSearchResponse, BioactivitySummaryAssayListNavigatorLstCovHistoSearchResponse, BioactivitySummaryAssayListSearchResponse. Details: >>",
                   paste(error_messages, collapse = " >> ")))
      }

      self
    },

    #' @description
    #' Serialize BioactivitySummaryAssayListProjectionResponse to JSON string.
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return JSON string representation of the BioactivitySummaryAssayListProjectionResponse.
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
    #' Convert BioactivitySummaryAssayListProjectionResponse to a base R type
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
    #' Validate the input JSON with respect to BioactivitySummaryAssayListProjectionResponse and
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
#BioactivitySummaryAssayListProjectionResponse$unlock()
#
## Below is an example to define the print function
#BioactivitySummaryAssayListProjectionResponse$set("public", "print", function(...) {
#  print(jsonlite::prettify(self$toJSONString()))
#  invisible(self)
#})
## Uncomment below to lock the class to prevent modifications to the method or field
#BioactivitySummaryAssayListProjectionResponse$lock()

