#' @docType class
#' @title AssessmentProjectionResponse
#'
#' @description AssessmentProjectionResponse Class
#'
#' @format An \code{R6Class} generator object
#'
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
AssessmentProjectionResponse <- R6::R6Class(
  "AssessmentProjectionResponse",
  public = list(
    #' @field actual_instance the object stored in this instance.
    actual_instance = NULL,
    #' @field actual_type the type of the object stored in this instance.
    actual_type = NULL,
    #' @field one_of  a list of types defined in the oneOf schema.
    one_of = list("AssessmentCancerPotencySearchResponse", "AssessmentDetailSearchResponse", "AssessmentNavigatorSearchResponse", "AssessmentNoncancerSearchResponse"),

    #' @description
    #' Initialize a new AssessmentProjectionResponse.
    #'
    #' @param instance an instance of the object defined in the oneOf schemas: "AssessmentCancerPotencySearchResponse", "AssessmentDetailSearchResponse", "AssessmentNavigatorSearchResponse", "AssessmentNoncancerSearchResponse"
    initialize = function(instance = NULL) {
      if (is.null(instance)) {
        # do nothing
      } else if (get(class(instance)[[1]], pos = -1)$classname ==  "AssessmentCancerPotencySearchResponse") {
        self$actual_instance <- instance
        self$actual_type <- "AssessmentCancerPotencySearchResponse"
      } else if (get(class(instance)[[1]], pos = -1)$classname ==  "AssessmentDetailSearchResponse") {
        self$actual_instance <- instance
        self$actual_type <- "AssessmentDetailSearchResponse"
      } else if (get(class(instance)[[1]], pos = -1)$classname ==  "AssessmentNavigatorSearchResponse") {
        self$actual_instance <- instance
        self$actual_type <- "AssessmentNavigatorSearchResponse"
      } else if (get(class(instance)[[1]], pos = -1)$classname ==  "AssessmentNoncancerSearchResponse") {
        self$actual_instance <- instance
        self$actual_type <- "AssessmentNoncancerSearchResponse"
      } else {
        stop(paste("Failed to initialize AssessmentProjectionResponse with oneOf schemas AssessmentCancerPotencySearchResponse, AssessmentDetailSearchResponse, AssessmentNavigatorSearchResponse, AssessmentNoncancerSearchResponse. Provided class name: ",
                   get(class(instance)[[1]], pos = -1)$classname))
      }
    },

    #' @description
    #' Deserialize JSON string into an instance of AssessmentProjectionResponse.
    #' An alias to the method `fromJSON` .
    #'
    #' @param input The input JSON.
    #'
    #' @return An instance of AssessmentProjectionResponse.
    fromJSONString = function(input) {
      self$fromJSON(input)
    },

    #' @description
    #' Deserialize JSON string into an instance of AssessmentProjectionResponse.
    #'
    #' @param input The input JSON.
    #'
    #' @return An instance of AssessmentProjectionResponse.
    fromJSON = function(input) {
      matched <- 0 # match counter
      matched_schemas <- list() #names of matched schemas
      error_messages <- list()
      instance <- NULL

      `AssessmentDetailSearchResponse_result` <- tryCatch({
          `AssessmentDetailSearchResponse`$public_methods$validateJSON(input)
          `AssessmentDetailSearchResponse_instance` <- `AssessmentDetailSearchResponse`$new()
          instance <- `AssessmentDetailSearchResponse_instance`$fromJSON(input)
          instance_type <- "AssessmentDetailSearchResponse"
          matched_schemas <- append(matched_schemas, "AssessmentDetailSearchResponse")
          matched <- matched + 1
        },
        error = function(err) err
      )

      if (!is.null(`AssessmentDetailSearchResponse_result`["error"])) {
        error_messages <- append(error_messages, `AssessmentDetailSearchResponse_result`["message"])
      }

      `AssessmentNavigatorSearchResponse_result` <- tryCatch({
          `AssessmentNavigatorSearchResponse`$public_methods$validateJSON(input)
          `AssessmentNavigatorSearchResponse_instance` <- `AssessmentNavigatorSearchResponse`$new()
          instance <- `AssessmentNavigatorSearchResponse_instance`$fromJSON(input)
          instance_type <- "AssessmentNavigatorSearchResponse"
          matched_schemas <- append(matched_schemas, "AssessmentNavigatorSearchResponse")
          matched <- matched + 1
        },
        error = function(err) err
      )

      if (!is.null(`AssessmentNavigatorSearchResponse_result`["error"])) {
        error_messages <- append(error_messages, `AssessmentNavigatorSearchResponse_result`["message"])
      }

      `AssessmentNoncancerSearchResponse_result` <- tryCatch({
          `AssessmentNoncancerSearchResponse`$public_methods$validateJSON(input)
          `AssessmentNoncancerSearchResponse_instance` <- `AssessmentNoncancerSearchResponse`$new()
          instance <- `AssessmentNoncancerSearchResponse_instance`$fromJSON(input)
          instance_type <- "AssessmentNoncancerSearchResponse"
          matched_schemas <- append(matched_schemas, "AssessmentNoncancerSearchResponse")
          matched <- matched + 1
        },
        error = function(err) err
      )

      if (!is.null(`AssessmentNoncancerSearchResponse_result`["error"])) {
        error_messages <- append(error_messages, `AssessmentNoncancerSearchResponse_result`["message"])
      }

      `AssessmentCancerPotencySearchResponse_result` <- tryCatch({
          `AssessmentCancerPotencySearchResponse`$public_methods$validateJSON(input)
          `AssessmentCancerPotencySearchResponse_instance` <- `AssessmentCancerPotencySearchResponse`$new()
          instance <- `AssessmentCancerPotencySearchResponse_instance`$fromJSON(input)
          instance_type <- "AssessmentCancerPotencySearchResponse"
          matched_schemas <- append(matched_schemas, "AssessmentCancerPotencySearchResponse")
          matched <- matched + 1
        },
        error = function(err) err
      )

      if (!is.null(`AssessmentCancerPotencySearchResponse_result`["error"])) {
        error_messages <- append(error_messages, `AssessmentCancerPotencySearchResponse_result`["message"])
      }

      if (matched == 1) {
        # successfully match exactly 1 schema specified in oneOf
        self$actual_instance <- instance
        self$actual_type <- instance_type
      } else if (matched > 1) {
        # more than 1 match
        stop(paste("Multiple matches found when deserializing the input into AssessmentProjectionResponse with oneOf schemas AssessmentCancerPotencySearchResponse, AssessmentDetailSearchResponse, AssessmentNavigatorSearchResponse, AssessmentNoncancerSearchResponse. Matched schemas: ",
                   paste(matched_schemas, collapse = ", ")))
      } else {
        # no match
        stop(paste("No match found when deserializing the input into AssessmentProjectionResponse with oneOf schemas AssessmentCancerPotencySearchResponse, AssessmentDetailSearchResponse, AssessmentNavigatorSearchResponse, AssessmentNoncancerSearchResponse. Details: >>",
                   paste(error_messages, collapse = " >> ")))
      }

      self
    },

    #' @description
    #' Serialize AssessmentProjectionResponse to JSON string.
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return JSON string representation of the AssessmentProjectionResponse.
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
    #' Convert AssessmentProjectionResponse to a base R type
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
    #' Validate the input JSON with respect to AssessmentProjectionResponse and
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
#AssessmentProjectionResponse$unlock()
#
## Below is an example to define the print function
#AssessmentProjectionResponse$set("public", "print", function(...) {
#  print(jsonlite::prettify(self$toJSONString()))
#  invisible(self)
#})
## Uncomment below to lock the class to prevent modifications to the method or field
#AssessmentProjectionResponse$lock()

