#' Create a new ScAllDataResponse
#'
#' @description
#' Single-concentration (sc) points joined to chemical/sample and endpoint; one row per sc1 point.
#'
#' @docType class
#' @title ScAllDataResponse
#' @description ScAllDataResponse Class
#' @format An \code{R6Class} generator object
#' @field id  integer
#' @field cichemId  character
#' @field dsstoxSubstanceId  character [optional]
#' @field aeid  integer [optional]
#' @field assayComponentEndpointName  character [optional]
#' @field acid  integer [optional]
#' @field conc  numeric [optional]
#' @field bval  numeric [optional]
#' @field pval  numeric [optional]
#' @field resp  numeric [optional]
#' @field bmad  numeric [optional]
#' @field maxMed  numeric [optional]
#' @field coff  numeric [optional]
#' @field hitc  numeric [optional]
#' @field tmpi  integer [optional]
#' @field chid  integer [optional]
#' @field spid  character [optional]
#' @field s0id  integer [optional]
#' @field s1id  integer [optional]
#' @field s2id  integer [optional]
#' @field exportDate  character
#' @field dataVersion  character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
ScAllDataResponse <- R6::R6Class(
  "ScAllDataResponse",
  public = list(
    `id` = NULL,
    `cichemId` = NULL,
    `dsstoxSubstanceId` = NULL,
    `aeid` = NULL,
    `assayComponentEndpointName` = NULL,
    `acid` = NULL,
    `conc` = NULL,
    `bval` = NULL,
    `pval` = NULL,
    `resp` = NULL,
    `bmad` = NULL,
    `maxMed` = NULL,
    `coff` = NULL,
    `hitc` = NULL,
    `tmpi` = NULL,
    `chid` = NULL,
    `spid` = NULL,
    `s0id` = NULL,
    `s1id` = NULL,
    `s2id` = NULL,
    `exportDate` = NULL,
    `dataVersion` = NULL,

    #' @description
    #' Initialize a new ScAllDataResponse class.
    #'
    #' @param id id
    #' @param cichemId cichemId
    #' @param exportDate exportDate
    #' @param dataVersion dataVersion
    #' @param dsstoxSubstanceId dsstoxSubstanceId
    #' @param aeid aeid
    #' @param assayComponentEndpointName assayComponentEndpointName
    #' @param acid acid
    #' @param conc conc
    #' @param bval bval
    #' @param pval pval
    #' @param resp resp
    #' @param bmad bmad
    #' @param maxMed maxMed
    #' @param coff coff
    #' @param hitc hitc
    #' @param tmpi tmpi
    #' @param chid chid
    #' @param spid spid
    #' @param s0id s0id
    #' @param s1id s1id
    #' @param s2id s2id
    #' @param ... Other optional arguments.
    initialize = function(`id`, `cichemId`, `exportDate`, `dataVersion`, `dsstoxSubstanceId` = NULL, `aeid` = NULL, `assayComponentEndpointName` = NULL, `acid` = NULL, `conc` = NULL, `bval` = NULL, `pval` = NULL, `resp` = NULL, `bmad` = NULL, `maxMed` = NULL, `coff` = NULL, `hitc` = NULL, `tmpi` = NULL, `chid` = NULL, `spid` = NULL, `s0id` = NULL, `s1id` = NULL, `s2id` = NULL, ...) {
      if (!missing(`id`)) {
        if (!(is.numeric(`id`) && length(`id`) == 1)) {
          stop(paste("Error! Invalid data for `id`. Must be an integer:", `id`))
        }
        self$`id` <- `id`
      }
      if (!missing(`cichemId`)) {
        if (!(is.character(`cichemId`) && length(`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", `cichemId`))
        }
        self$`cichemId` <- `cichemId`
      }
      if (!missing(`exportDate`)) {
        if (!(is.character(`exportDate`) && length(`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", `exportDate`))
        }
        self$`exportDate` <- `exportDate`
      }
      if (!missing(`dataVersion`)) {
        if (!(is.character(`dataVersion`) && length(`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", `dataVersion`))
        }
        self$`dataVersion` <- `dataVersion`
      }
      if (!is.null(`dsstoxSubstanceId`)) {
        if (!(is.character(`dsstoxSubstanceId`) && length(`dsstoxSubstanceId`) == 1)) {
          stop(paste("Error! Invalid data for `dsstoxSubstanceId`. Must be a string:", `dsstoxSubstanceId`))
        }
        self$`dsstoxSubstanceId` <- `dsstoxSubstanceId`
      }
      if (!is.null(`aeid`)) {
        if (!(is.numeric(`aeid`) && length(`aeid`) == 1)) {
          stop(paste("Error! Invalid data for `aeid`. Must be an integer:", `aeid`))
        }
        self$`aeid` <- `aeid`
      }
      if (!is.null(`assayComponentEndpointName`)) {
        if (!(is.character(`assayComponentEndpointName`) && length(`assayComponentEndpointName`) == 1)) {
          stop(paste("Error! Invalid data for `assayComponentEndpointName`. Must be a string:", `assayComponentEndpointName`))
        }
        self$`assayComponentEndpointName` <- `assayComponentEndpointName`
      }
      if (!is.null(`acid`)) {
        if (!(is.numeric(`acid`) && length(`acid`) == 1)) {
          stop(paste("Error! Invalid data for `acid`. Must be an integer:", `acid`))
        }
        self$`acid` <- `acid`
      }
      if (!is.null(`conc`)) {
        self$`conc` <- `conc`
      }
      if (!is.null(`bval`)) {
        self$`bval` <- `bval`
      }
      if (!is.null(`pval`)) {
        self$`pval` <- `pval`
      }
      if (!is.null(`resp`)) {
        self$`resp` <- `resp`
      }
      if (!is.null(`bmad`)) {
        self$`bmad` <- `bmad`
      }
      if (!is.null(`maxMed`)) {
        self$`maxMed` <- `maxMed`
      }
      if (!is.null(`coff`)) {
        self$`coff` <- `coff`
      }
      if (!is.null(`hitc`)) {
        self$`hitc` <- `hitc`
      }
      if (!is.null(`tmpi`)) {
        if (!(is.numeric(`tmpi`) && length(`tmpi`) == 1)) {
          stop(paste("Error! Invalid data for `tmpi`. Must be an integer:", `tmpi`))
        }
        self$`tmpi` <- `tmpi`
      }
      if (!is.null(`chid`)) {
        if (!(is.numeric(`chid`) && length(`chid`) == 1)) {
          stop(paste("Error! Invalid data for `chid`. Must be an integer:", `chid`))
        }
        self$`chid` <- `chid`
      }
      if (!is.null(`spid`)) {
        if (!(is.character(`spid`) && length(`spid`) == 1)) {
          stop(paste("Error! Invalid data for `spid`. Must be a string:", `spid`))
        }
        self$`spid` <- `spid`
      }
      if (!is.null(`s0id`)) {
        if (!(is.numeric(`s0id`) && length(`s0id`) == 1)) {
          stop(paste("Error! Invalid data for `s0id`. Must be an integer:", `s0id`))
        }
        self$`s0id` <- `s0id`
      }
      if (!is.null(`s1id`)) {
        if (!(is.numeric(`s1id`) && length(`s1id`) == 1)) {
          stop(paste("Error! Invalid data for `s1id`. Must be an integer:", `s1id`))
        }
        self$`s1id` <- `s1id`
      }
      if (!is.null(`s2id`)) {
        if (!(is.numeric(`s2id`) && length(`s2id`) == 1)) {
          stop(paste("Error! Invalid data for `s2id`. Must be an integer:", `s2id`))
        }
        self$`s2id` <- `s2id`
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
    #' @return ScAllDataResponse as a base R list.
    #' @examples
    #' # convert array of ScAllDataResponse (x) to a data frame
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
    #' Convert ScAllDataResponse to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      ScAllDataResponseObject <- list()
      if (!is.null(self$`id`)) {
        ScAllDataResponseObject[["id"]] <-
          self$`id`
      }
      if (!is.null(self$`cichemId`)) {
        ScAllDataResponseObject[["cichemId"]] <-
          self$`cichemId`
      }
      if (!is.null(self$`dsstoxSubstanceId`)) {
        ScAllDataResponseObject[["dsstoxSubstanceId"]] <-
          self$`dsstoxSubstanceId`
      }
      if (!is.null(self$`aeid`)) {
        ScAllDataResponseObject[["aeid"]] <-
          self$`aeid`
      }
      if (!is.null(self$`assayComponentEndpointName`)) {
        ScAllDataResponseObject[["assayComponentEndpointName"]] <-
          self$`assayComponentEndpointName`
      }
      if (!is.null(self$`acid`)) {
        ScAllDataResponseObject[["acid"]] <-
          self$`acid`
      }
      if (!is.null(self$`conc`)) {
        ScAllDataResponseObject[["conc"]] <-
          self$`conc`
      }
      if (!is.null(self$`bval`)) {
        ScAllDataResponseObject[["bval"]] <-
          self$`bval`
      }
      if (!is.null(self$`pval`)) {
        ScAllDataResponseObject[["pval"]] <-
          self$`pval`
      }
      if (!is.null(self$`resp`)) {
        ScAllDataResponseObject[["resp"]] <-
          self$`resp`
      }
      if (!is.null(self$`bmad`)) {
        ScAllDataResponseObject[["bmad"]] <-
          self$`bmad`
      }
      if (!is.null(self$`maxMed`)) {
        ScAllDataResponseObject[["maxMed"]] <-
          self$`maxMed`
      }
      if (!is.null(self$`coff`)) {
        ScAllDataResponseObject[["coff"]] <-
          self$`coff`
      }
      if (!is.null(self$`hitc`)) {
        ScAllDataResponseObject[["hitc"]] <-
          self$`hitc`
      }
      if (!is.null(self$`tmpi`)) {
        ScAllDataResponseObject[["tmpi"]] <-
          self$`tmpi`
      }
      if (!is.null(self$`chid`)) {
        ScAllDataResponseObject[["chid"]] <-
          self$`chid`
      }
      if (!is.null(self$`spid`)) {
        ScAllDataResponseObject[["spid"]] <-
          self$`spid`
      }
      if (!is.null(self$`s0id`)) {
        ScAllDataResponseObject[["s0id"]] <-
          self$`s0id`
      }
      if (!is.null(self$`s1id`)) {
        ScAllDataResponseObject[["s1id"]] <-
          self$`s1id`
      }
      if (!is.null(self$`s2id`)) {
        ScAllDataResponseObject[["s2id"]] <-
          self$`s2id`
      }
      if (!is.null(self$`exportDate`)) {
        ScAllDataResponseObject[["exportDate"]] <-
          self$`exportDate`
      }
      if (!is.null(self$`dataVersion`)) {
        ScAllDataResponseObject[["dataVersion"]] <-
          self$`dataVersion`
      }
      return(ScAllDataResponseObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of ScAllDataResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ScAllDataResponse
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`id`)) {
        self$`id` <- this_object$`id`
      }
      if (!is.null(this_object$`cichemId`)) {
        self$`cichemId` <- this_object$`cichemId`
      }
      if (!is.null(this_object$`dsstoxSubstanceId`)) {
        self$`dsstoxSubstanceId` <- this_object$`dsstoxSubstanceId`
      }
      if (!is.null(this_object$`aeid`)) {
        self$`aeid` <- this_object$`aeid`
      }
      if (!is.null(this_object$`assayComponentEndpointName`)) {
        self$`assayComponentEndpointName` <- this_object$`assayComponentEndpointName`
      }
      if (!is.null(this_object$`acid`)) {
        self$`acid` <- this_object$`acid`
      }
      if (!is.null(this_object$`conc`)) {
        self$`conc` <- this_object$`conc`
      }
      if (!is.null(this_object$`bval`)) {
        self$`bval` <- this_object$`bval`
      }
      if (!is.null(this_object$`pval`)) {
        self$`pval` <- this_object$`pval`
      }
      if (!is.null(this_object$`resp`)) {
        self$`resp` <- this_object$`resp`
      }
      if (!is.null(this_object$`bmad`)) {
        self$`bmad` <- this_object$`bmad`
      }
      if (!is.null(this_object$`maxMed`)) {
        self$`maxMed` <- this_object$`maxMed`
      }
      if (!is.null(this_object$`coff`)) {
        self$`coff` <- this_object$`coff`
      }
      if (!is.null(this_object$`hitc`)) {
        self$`hitc` <- this_object$`hitc`
      }
      if (!is.null(this_object$`tmpi`)) {
        self$`tmpi` <- this_object$`tmpi`
      }
      if (!is.null(this_object$`chid`)) {
        self$`chid` <- this_object$`chid`
      }
      if (!is.null(this_object$`spid`)) {
        self$`spid` <- this_object$`spid`
      }
      if (!is.null(this_object$`s0id`)) {
        self$`s0id` <- this_object$`s0id`
      }
      if (!is.null(this_object$`s1id`)) {
        self$`s1id` <- this_object$`s1id`
      }
      if (!is.null(this_object$`s2id`)) {
        self$`s2id` <- this_object$`s2id`
      }
      if (!is.null(this_object$`exportDate`)) {
        self$`exportDate` <- this_object$`exportDate`
      }
      if (!is.null(this_object$`dataVersion`)) {
        self$`dataVersion` <- this_object$`dataVersion`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return ScAllDataResponse in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of ScAllDataResponse
    #'
    #' @param input_json the JSON input
    #' @return the instance of ScAllDataResponse
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`id` <- this_object$`id`
      self$`cichemId` <- this_object$`cichemId`
      self$`dsstoxSubstanceId` <- this_object$`dsstoxSubstanceId`
      self$`aeid` <- this_object$`aeid`
      self$`assayComponentEndpointName` <- this_object$`assayComponentEndpointName`
      self$`acid` <- this_object$`acid`
      self$`conc` <- this_object$`conc`
      self$`bval` <- this_object$`bval`
      self$`pval` <- this_object$`pval`
      self$`resp` <- this_object$`resp`
      self$`bmad` <- this_object$`bmad`
      self$`maxMed` <- this_object$`maxMed`
      self$`coff` <- this_object$`coff`
      self$`hitc` <- this_object$`hitc`
      self$`tmpi` <- this_object$`tmpi`
      self$`chid` <- this_object$`chid`
      self$`spid` <- this_object$`spid`
      self$`s0id` <- this_object$`s0id`
      self$`s1id` <- this_object$`s1id`
      self$`s2id` <- this_object$`s2id`
      self$`exportDate` <- this_object$`exportDate`
      self$`dataVersion` <- this_object$`dataVersion`
      self
    },

    #' @description
    #' Validate JSON input with respect to ScAllDataResponse and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
      # check the required field `id`
      if (!is.null(input_json$`id`)) {
        if (!(is.numeric(input_json$`id`) && length(input_json$`id`) == 1)) {
          stop(paste("Error! Invalid data for `id`. Must be an integer:", input_json$`id`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ScAllDataResponse: the required field `id` is missing."))
      }
      # check the required field `cichemId`
      if (!is.null(input_json$`cichemId`)) {
        if (!(is.character(input_json$`cichemId`) && length(input_json$`cichemId`) == 1)) {
          stop(paste("Error! Invalid data for `cichemId`. Must be a string:", input_json$`cichemId`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ScAllDataResponse: the required field `cichemId` is missing."))
      }
      # check the required field `exportDate`
      if (!is.null(input_json$`exportDate`)) {
        if (!(is.character(input_json$`exportDate`) && length(input_json$`exportDate`) == 1)) {
          stop(paste("Error! Invalid data for `exportDate`. Must be a string:", input_json$`exportDate`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ScAllDataResponse: the required field `exportDate` is missing."))
      }
      # check the required field `dataVersion`
      if (!is.null(input_json$`dataVersion`)) {
        if (!(is.character(input_json$`dataVersion`) && length(input_json$`dataVersion`) == 1)) {
          stop(paste("Error! Invalid data for `dataVersion`. Must be a string:", input_json$`dataVersion`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for ScAllDataResponse: the required field `dataVersion` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of ScAllDataResponse
    toString = function() {
      self$toJSONString()
    },

    #' @description
    #' Return true if the values in all fields are valid.
    #'
    #' @return true if the values in all fields are valid.
    isValid = function() {
      # check if the required `id` is null
      if (is.null(self$`id`)) {
        return(FALSE)
      }

      # check if the required `cichemId` is null
      if (is.null(self$`cichemId`)) {
        return(FALSE)
      }

      # check if the required `exportDate` is null
      if (is.null(self$`exportDate`)) {
        return(FALSE)
      }

      # check if the required `dataVersion` is null
      if (is.null(self$`dataVersion`)) {
        return(FALSE)
      }

      TRUE
    },

    #' @description
    #' Return a list of invalid fields (if any).
    #'
    #' @return A list of invalid fields (if any).
    getInvalidFields = function() {
      invalid_fields <- list()
      # check if the required `id` is null
      if (is.null(self$`id`)) {
        invalid_fields["id"] <- "Non-nullable required field `id` cannot be null."
      }

      # check if the required `cichemId` is null
      if (is.null(self$`cichemId`)) {
        invalid_fields["cichemId"] <- "Non-nullable required field `cichemId` cannot be null."
      }

      # check if the required `exportDate` is null
      if (is.null(self$`exportDate`)) {
        invalid_fields["exportDate"] <- "Non-nullable required field `exportDate` cannot be null."
      }

      # check if the required `dataVersion` is null
      if (is.null(self$`dataVersion`)) {
        invalid_fields["dataVersion"] <- "Non-nullable required field `dataVersion` cannot be null."
      }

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
# ScAllDataResponse$unlock()
#
## Below is an example to define the print function
# ScAllDataResponse$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# ScAllDataResponse$lock()

