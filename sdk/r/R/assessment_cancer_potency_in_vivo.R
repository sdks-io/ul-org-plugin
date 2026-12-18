#' Create a new AssessmentCancerPotencyInVivo
#'
#' @description
#' In vivo summary record derived from a cancer potency assessment
#'
#' @docType class
#' @title AssessmentCancerPotencyInVivo
#' @description AssessmentCancerPotencyInVivo Class
#' @format An \code{R6Class} generator object
#' @field source Originator of source data character [optional]
#' @field subSource Originator subgroup of source data character [optional]
#' @field responseType Effect level type character [optional]
#' @field responseTypeModifier Effect level subtype character [optional]
#' @field responseTypeSupercategory Categorization of effect level type character [optional]
#' @field responseQualifier Qualifier on the numeric value character [optional]
#' @field responseValue Numeric value of the in vivo record numeric [optional]
#' @field responseUnits Units of the numeric value character [optional]
#' @field studyType Study category based on exposure duration character [optional]
#' @field durationClass Categorical description of exposure duration character [optional]
#' @field durationValue Numeric length of exposure duration numeric [optional]
#' @field durationUnits Units of the numeric exposure duration character [optional]
#' @field speciesCommon Common name of the studied species character [optional]
#' @field strain Strain of the studied species character [optional]
#' @field sex Sex of the studied species character [optional]
#' @field generation Generation in which the observation was made character [optional]
#' @field exposureRoute Exposure route to the test chemical character [optional]
#' @field exposureMethod Method through which test chemical exposure occurred character [optional]
#' @field vehicle Form or vehicle of test chemical exposure character [optional]
#' @field media Test chemical vehicle character [optional]
#' @field toxicologicalEffect Treatment-related effect observed within the study group character [optional]
#' @field testType A flag of whether the record represents data from an experimental study character [optional]
#' @field studyGroup A group of records within a source that are from the same study character [optional]
#' @field citation Long form of the reference character [optional]
#' @field doi The reference Digital Object Identifier character [optional]
#' @field testGuideline Study guideline reported by the data source for the record character [optional]
#' @field tamdbId Autoincremented database identifier for a unique ToxValDB record integer [optional]
#' @field sourceUrl URL for the source character [optional]
#' @field subsourceUrl URL for the subsource character [optional]
#' @field storedSourceRecord Clowder document link character [optional]
#' @field exposureAge Age at exposure character [optional]
#' @field exposureAgeUnits Units of the exposure age character [optional]
#' @field studyYear The year in which the observation was made character [optional]
#' @field population Population character [optional]
#' @field keyFinding Key finding character [optional]
#' @field limitTest Limit test flag character [optional]
#' @field dosesTested Doses tested character [optional]
#' @field doseFrequency Dose frequency character [optional]
#' @field numberIndividualsPerSexPerDose Number of individuals per sex per dose character [optional]
#' @field outcomeLifestage Outcome lifestage character [optional]
#' @field organSystem Organ system character [optional]
#' @field reliabilityScore Reliability score character [optional]
#' @field chemicalForm Chemical form character [optional]
#' @field applicationSite Application site character [optional]
#' @field skinPreparation Skin preparation character [optional]
#' @field clippedFur Clipped fur flag character [optional]
#' @field coverageArea Coverage area character [optional]
#' @field coverageAreaUnits Units of the coverage area character [optional]
#' @field appliedDose Applied dose character [optional]
#' @field appliedDoseUnits Units of the applied dose character [optional]
#' @field concentration Concentration character [optional]
#' @field concentrationUnits Units of the concentration character [optional]
#' @field exposureDurationPerApplication Exposure duration per application character [optional]
#' @field exposureDurationPerApplicationUnits Units of the exposure duration per application character [optional]
#' @field chemicalPhase Chemical phase character [optional]
#' @field particleDiameter Particle diameter character [optional]
#' @field particleDiameterUnits Units of the particle diameter character [optional]
#' @field injectionSite Injection site character [optional]
#' @field injectionVolume Injection volume character [optional]
#' @field injectionVolumeUnits Units of the injection volume character [optional]
#' @field assayFamily Assay family character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
AssessmentCancerPotencyInVivo <- R6::R6Class(
  "AssessmentCancerPotencyInVivo",
  public = list(
    `source` = NULL,
    `subSource` = NULL,
    `responseType` = NULL,
    `responseTypeModifier` = NULL,
    `responseTypeSupercategory` = NULL,
    `responseQualifier` = NULL,
    `responseValue` = NULL,
    `responseUnits` = NULL,
    `studyType` = NULL,
    `durationClass` = NULL,
    `durationValue` = NULL,
    `durationUnits` = NULL,
    `speciesCommon` = NULL,
    `strain` = NULL,
    `sex` = NULL,
    `generation` = NULL,
    `exposureRoute` = NULL,
    `exposureMethod` = NULL,
    `vehicle` = NULL,
    `media` = NULL,
    `toxicologicalEffect` = NULL,
    `testType` = NULL,
    `studyGroup` = NULL,
    `citation` = NULL,
    `doi` = NULL,
    `testGuideline` = NULL,
    `tamdbId` = NULL,
    `sourceUrl` = NULL,
    `subsourceUrl` = NULL,
    `storedSourceRecord` = NULL,
    `exposureAge` = NULL,
    `exposureAgeUnits` = NULL,
    `studyYear` = NULL,
    `population` = NULL,
    `keyFinding` = NULL,
    `limitTest` = NULL,
    `dosesTested` = NULL,
    `doseFrequency` = NULL,
    `numberIndividualsPerSexPerDose` = NULL,
    `outcomeLifestage` = NULL,
    `organSystem` = NULL,
    `reliabilityScore` = NULL,
    `chemicalForm` = NULL,
    `applicationSite` = NULL,
    `skinPreparation` = NULL,
    `clippedFur` = NULL,
    `coverageArea` = NULL,
    `coverageAreaUnits` = NULL,
    `appliedDose` = NULL,
    `appliedDoseUnits` = NULL,
    `concentration` = NULL,
    `concentrationUnits` = NULL,
    `exposureDurationPerApplication` = NULL,
    `exposureDurationPerApplicationUnits` = NULL,
    `chemicalPhase` = NULL,
    `particleDiameter` = NULL,
    `particleDiameterUnits` = NULL,
    `injectionSite` = NULL,
    `injectionVolume` = NULL,
    `injectionVolumeUnits` = NULL,
    `assayFamily` = NULL,

    #' @description
    #' Initialize a new AssessmentCancerPotencyInVivo class.
    #'
    #' @param source Originator of source data
    #' @param subSource Originator subgroup of source data
    #' @param responseType Effect level type
    #' @param responseTypeModifier Effect level subtype
    #' @param responseTypeSupercategory Categorization of effect level type
    #' @param responseQualifier Qualifier on the numeric value
    #' @param responseValue Numeric value of the in vivo record
    #' @param responseUnits Units of the numeric value
    #' @param studyType Study category based on exposure duration
    #' @param durationClass Categorical description of exposure duration
    #' @param durationValue Numeric length of exposure duration
    #' @param durationUnits Units of the numeric exposure duration
    #' @param speciesCommon Common name of the studied species
    #' @param strain Strain of the studied species
    #' @param sex Sex of the studied species
    #' @param generation Generation in which the observation was made
    #' @param exposureRoute Exposure route to the test chemical
    #' @param exposureMethod Method through which test chemical exposure occurred
    #' @param vehicle Form or vehicle of test chemical exposure
    #' @param media Test chemical vehicle
    #' @param toxicologicalEffect Treatment-related effect observed within the study group
    #' @param testType A flag of whether the record represents data from an experimental study
    #' @param studyGroup A group of records within a source that are from the same study
    #' @param citation Long form of the reference
    #' @param doi The reference Digital Object Identifier
    #' @param testGuideline Study guideline reported by the data source for the record
    #' @param tamdbId Autoincremented database identifier for a unique ToxValDB record
    #' @param sourceUrl URL for the source
    #' @param subsourceUrl URL for the subsource
    #' @param storedSourceRecord Clowder document link
    #' @param exposureAge Age at exposure
    #' @param exposureAgeUnits Units of the exposure age
    #' @param studyYear The year in which the observation was made
    #' @param population Population
    #' @param keyFinding Key finding
    #' @param limitTest Limit test flag
    #' @param dosesTested Doses tested
    #' @param doseFrequency Dose frequency
    #' @param numberIndividualsPerSexPerDose Number of individuals per sex per dose
    #' @param outcomeLifestage Outcome lifestage
    #' @param organSystem Organ system
    #' @param reliabilityScore Reliability score
    #' @param chemicalForm Chemical form
    #' @param applicationSite Application site
    #' @param skinPreparation Skin preparation
    #' @param clippedFur Clipped fur flag
    #' @param coverageArea Coverage area
    #' @param coverageAreaUnits Units of the coverage area
    #' @param appliedDose Applied dose
    #' @param appliedDoseUnits Units of the applied dose
    #' @param concentration Concentration
    #' @param concentrationUnits Units of the concentration
    #' @param exposureDurationPerApplication Exposure duration per application
    #' @param exposureDurationPerApplicationUnits Units of the exposure duration per application
    #' @param chemicalPhase Chemical phase
    #' @param particleDiameter Particle diameter
    #' @param particleDiameterUnits Units of the particle diameter
    #' @param injectionSite Injection site
    #' @param injectionVolume Injection volume
    #' @param injectionVolumeUnits Units of the injection volume
    #' @param assayFamily Assay family
    #' @param ... Other optional arguments.
    initialize = function(`source` = NULL, `subSource` = NULL, `responseType` = NULL, `responseTypeModifier` = NULL, `responseTypeSupercategory` = NULL, `responseQualifier` = NULL, `responseValue` = NULL, `responseUnits` = NULL, `studyType` = NULL, `durationClass` = NULL, `durationValue` = NULL, `durationUnits` = NULL, `speciesCommon` = NULL, `strain` = NULL, `sex` = NULL, `generation` = NULL, `exposureRoute` = NULL, `exposureMethod` = NULL, `vehicle` = NULL, `media` = NULL, `toxicologicalEffect` = NULL, `testType` = NULL, `studyGroup` = NULL, `citation` = NULL, `doi` = NULL, `testGuideline` = NULL, `tamdbId` = NULL, `sourceUrl` = NULL, `subsourceUrl` = NULL, `storedSourceRecord` = NULL, `exposureAge` = NULL, `exposureAgeUnits` = NULL, `studyYear` = NULL, `population` = NULL, `keyFinding` = NULL, `limitTest` = NULL, `dosesTested` = NULL, `doseFrequency` = NULL, `numberIndividualsPerSexPerDose` = NULL, `outcomeLifestage` = NULL, `organSystem` = NULL, `reliabilityScore` = NULL, `chemicalForm` = NULL, `applicationSite` = NULL, `skinPreparation` = NULL, `clippedFur` = NULL, `coverageArea` = NULL, `coverageAreaUnits` = NULL, `appliedDose` = NULL, `appliedDoseUnits` = NULL, `concentration` = NULL, `concentrationUnits` = NULL, `exposureDurationPerApplication` = NULL, `exposureDurationPerApplicationUnits` = NULL, `chemicalPhase` = NULL, `particleDiameter` = NULL, `particleDiameterUnits` = NULL, `injectionSite` = NULL, `injectionVolume` = NULL, `injectionVolumeUnits` = NULL, `assayFamily` = NULL, ...) {
      if (!is.null(`source`)) {
        if (!(is.character(`source`) && length(`source`) == 1)) {
          stop(paste("Error! Invalid data for `source`. Must be a string:", `source`))
        }
        self$`source` <- `source`
      }
      if (!is.null(`subSource`)) {
        if (!(is.character(`subSource`) && length(`subSource`) == 1)) {
          stop(paste("Error! Invalid data for `subSource`. Must be a string:", `subSource`))
        }
        self$`subSource` <- `subSource`
      }
      if (!is.null(`responseType`)) {
        if (!(is.character(`responseType`) && length(`responseType`) == 1)) {
          stop(paste("Error! Invalid data for `responseType`. Must be a string:", `responseType`))
        }
        self$`responseType` <- `responseType`
      }
      if (!is.null(`responseTypeModifier`)) {
        if (!(is.character(`responseTypeModifier`) && length(`responseTypeModifier`) == 1)) {
          stop(paste("Error! Invalid data for `responseTypeModifier`. Must be a string:", `responseTypeModifier`))
        }
        self$`responseTypeModifier` <- `responseTypeModifier`
      }
      if (!is.null(`responseTypeSupercategory`)) {
        if (!(is.character(`responseTypeSupercategory`) && length(`responseTypeSupercategory`) == 1)) {
          stop(paste("Error! Invalid data for `responseTypeSupercategory`. Must be a string:", `responseTypeSupercategory`))
        }
        self$`responseTypeSupercategory` <- `responseTypeSupercategory`
      }
      if (!is.null(`responseQualifier`)) {
        if (!(is.character(`responseQualifier`) && length(`responseQualifier`) == 1)) {
          stop(paste("Error! Invalid data for `responseQualifier`. Must be a string:", `responseQualifier`))
        }
        self$`responseQualifier` <- `responseQualifier`
      }
      if (!is.null(`responseValue`)) {
        self$`responseValue` <- `responseValue`
      }
      if (!is.null(`responseUnits`)) {
        if (!(is.character(`responseUnits`) && length(`responseUnits`) == 1)) {
          stop(paste("Error! Invalid data for `responseUnits`. Must be a string:", `responseUnits`))
        }
        self$`responseUnits` <- `responseUnits`
      }
      if (!is.null(`studyType`)) {
        if (!(is.character(`studyType`) && length(`studyType`) == 1)) {
          stop(paste("Error! Invalid data for `studyType`. Must be a string:", `studyType`))
        }
        self$`studyType` <- `studyType`
      }
      if (!is.null(`durationClass`)) {
        if (!(is.character(`durationClass`) && length(`durationClass`) == 1)) {
          stop(paste("Error! Invalid data for `durationClass`. Must be a string:", `durationClass`))
        }
        self$`durationClass` <- `durationClass`
      }
      if (!is.null(`durationValue`)) {
        self$`durationValue` <- `durationValue`
      }
      if (!is.null(`durationUnits`)) {
        if (!(is.character(`durationUnits`) && length(`durationUnits`) == 1)) {
          stop(paste("Error! Invalid data for `durationUnits`. Must be a string:", `durationUnits`))
        }
        self$`durationUnits` <- `durationUnits`
      }
      if (!is.null(`speciesCommon`)) {
        if (!(is.character(`speciesCommon`) && length(`speciesCommon`) == 1)) {
          stop(paste("Error! Invalid data for `speciesCommon`. Must be a string:", `speciesCommon`))
        }
        self$`speciesCommon` <- `speciesCommon`
      }
      if (!is.null(`strain`)) {
        if (!(is.character(`strain`) && length(`strain`) == 1)) {
          stop(paste("Error! Invalid data for `strain`. Must be a string:", `strain`))
        }
        self$`strain` <- `strain`
      }
      if (!is.null(`sex`)) {
        if (!(is.character(`sex`) && length(`sex`) == 1)) {
          stop(paste("Error! Invalid data for `sex`. Must be a string:", `sex`))
        }
        self$`sex` <- `sex`
      }
      if (!is.null(`generation`)) {
        if (!(is.character(`generation`) && length(`generation`) == 1)) {
          stop(paste("Error! Invalid data for `generation`. Must be a string:", `generation`))
        }
        self$`generation` <- `generation`
      }
      if (!is.null(`exposureRoute`)) {
        if (!(is.character(`exposureRoute`) && length(`exposureRoute`) == 1)) {
          stop(paste("Error! Invalid data for `exposureRoute`. Must be a string:", `exposureRoute`))
        }
        self$`exposureRoute` <- `exposureRoute`
      }
      if (!is.null(`exposureMethod`)) {
        if (!(is.character(`exposureMethod`) && length(`exposureMethod`) == 1)) {
          stop(paste("Error! Invalid data for `exposureMethod`. Must be a string:", `exposureMethod`))
        }
        self$`exposureMethod` <- `exposureMethod`
      }
      if (!is.null(`vehicle`)) {
        if (!(is.character(`vehicle`) && length(`vehicle`) == 1)) {
          stop(paste("Error! Invalid data for `vehicle`. Must be a string:", `vehicle`))
        }
        self$`vehicle` <- `vehicle`
      }
      if (!is.null(`media`)) {
        if (!(is.character(`media`) && length(`media`) == 1)) {
          stop(paste("Error! Invalid data for `media`. Must be a string:", `media`))
        }
        self$`media` <- `media`
      }
      if (!is.null(`toxicologicalEffect`)) {
        if (!(is.character(`toxicologicalEffect`) && length(`toxicologicalEffect`) == 1)) {
          stop(paste("Error! Invalid data for `toxicologicalEffect`. Must be a string:", `toxicologicalEffect`))
        }
        self$`toxicologicalEffect` <- `toxicologicalEffect`
      }
      if (!is.null(`testType`)) {
        if (!(is.character(`testType`) && length(`testType`) == 1)) {
          stop(paste("Error! Invalid data for `testType`. Must be a string:", `testType`))
        }
        self$`testType` <- `testType`
      }
      if (!is.null(`studyGroup`)) {
        if (!(is.character(`studyGroup`) && length(`studyGroup`) == 1)) {
          stop(paste("Error! Invalid data for `studyGroup`. Must be a string:", `studyGroup`))
        }
        self$`studyGroup` <- `studyGroup`
      }
      if (!is.null(`citation`)) {
        if (!(is.character(`citation`) && length(`citation`) == 1)) {
          stop(paste("Error! Invalid data for `citation`. Must be a string:", `citation`))
        }
        self$`citation` <- `citation`
      }
      if (!is.null(`doi`)) {
        if (!(is.character(`doi`) && length(`doi`) == 1)) {
          stop(paste("Error! Invalid data for `doi`. Must be a string:", `doi`))
        }
        self$`doi` <- `doi`
      }
      if (!is.null(`testGuideline`)) {
        if (!(is.character(`testGuideline`) && length(`testGuideline`) == 1)) {
          stop(paste("Error! Invalid data for `testGuideline`. Must be a string:", `testGuideline`))
        }
        self$`testGuideline` <- `testGuideline`
      }
      if (!is.null(`tamdbId`)) {
        if (!(is.numeric(`tamdbId`) && length(`tamdbId`) == 1)) {
          stop(paste("Error! Invalid data for `tamdbId`. Must be an integer:", `tamdbId`))
        }
        self$`tamdbId` <- `tamdbId`
      }
      if (!is.null(`sourceUrl`)) {
        if (!(is.character(`sourceUrl`) && length(`sourceUrl`) == 1)) {
          stop(paste("Error! Invalid data for `sourceUrl`. Must be a string:", `sourceUrl`))
        }
        self$`sourceUrl` <- `sourceUrl`
      }
      if (!is.null(`subsourceUrl`)) {
        if (!(is.character(`subsourceUrl`) && length(`subsourceUrl`) == 1)) {
          stop(paste("Error! Invalid data for `subsourceUrl`. Must be a string:", `subsourceUrl`))
        }
        self$`subsourceUrl` <- `subsourceUrl`
      }
      if (!is.null(`storedSourceRecord`)) {
        if (!(is.character(`storedSourceRecord`) && length(`storedSourceRecord`) == 1)) {
          stop(paste("Error! Invalid data for `storedSourceRecord`. Must be a string:", `storedSourceRecord`))
        }
        self$`storedSourceRecord` <- `storedSourceRecord`
      }
      if (!is.null(`exposureAge`)) {
        if (!(is.character(`exposureAge`) && length(`exposureAge`) == 1)) {
          stop(paste("Error! Invalid data for `exposureAge`. Must be a string:", `exposureAge`))
        }
        self$`exposureAge` <- `exposureAge`
      }
      if (!is.null(`exposureAgeUnits`)) {
        if (!(is.character(`exposureAgeUnits`) && length(`exposureAgeUnits`) == 1)) {
          stop(paste("Error! Invalid data for `exposureAgeUnits`. Must be a string:", `exposureAgeUnits`))
        }
        self$`exposureAgeUnits` <- `exposureAgeUnits`
      }
      if (!is.null(`studyYear`)) {
        if (!(is.character(`studyYear`) && length(`studyYear`) == 1)) {
          stop(paste("Error! Invalid data for `studyYear`. Must be a string:", `studyYear`))
        }
        self$`studyYear` <- `studyYear`
      }
      if (!is.null(`population`)) {
        if (!(is.character(`population`) && length(`population`) == 1)) {
          stop(paste("Error! Invalid data for `population`. Must be a string:", `population`))
        }
        self$`population` <- `population`
      }
      if (!is.null(`keyFinding`)) {
        if (!(is.character(`keyFinding`) && length(`keyFinding`) == 1)) {
          stop(paste("Error! Invalid data for `keyFinding`. Must be a string:", `keyFinding`))
        }
        self$`keyFinding` <- `keyFinding`
      }
      if (!is.null(`limitTest`)) {
        if (!(is.character(`limitTest`) && length(`limitTest`) == 1)) {
          stop(paste("Error! Invalid data for `limitTest`. Must be a string:", `limitTest`))
        }
        self$`limitTest` <- `limitTest`
      }
      if (!is.null(`dosesTested`)) {
        if (!(is.character(`dosesTested`) && length(`dosesTested`) == 1)) {
          stop(paste("Error! Invalid data for `dosesTested`. Must be a string:", `dosesTested`))
        }
        self$`dosesTested` <- `dosesTested`
      }
      if (!is.null(`doseFrequency`)) {
        if (!(is.character(`doseFrequency`) && length(`doseFrequency`) == 1)) {
          stop(paste("Error! Invalid data for `doseFrequency`. Must be a string:", `doseFrequency`))
        }
        self$`doseFrequency` <- `doseFrequency`
      }
      if (!is.null(`numberIndividualsPerSexPerDose`)) {
        if (!(is.character(`numberIndividualsPerSexPerDose`) && length(`numberIndividualsPerSexPerDose`) == 1)) {
          stop(paste("Error! Invalid data for `numberIndividualsPerSexPerDose`. Must be a string:", `numberIndividualsPerSexPerDose`))
        }
        self$`numberIndividualsPerSexPerDose` <- `numberIndividualsPerSexPerDose`
      }
      if (!is.null(`outcomeLifestage`)) {
        if (!(is.character(`outcomeLifestage`) && length(`outcomeLifestage`) == 1)) {
          stop(paste("Error! Invalid data for `outcomeLifestage`. Must be a string:", `outcomeLifestage`))
        }
        self$`outcomeLifestage` <- `outcomeLifestage`
      }
      if (!is.null(`organSystem`)) {
        if (!(is.character(`organSystem`) && length(`organSystem`) == 1)) {
          stop(paste("Error! Invalid data for `organSystem`. Must be a string:", `organSystem`))
        }
        self$`organSystem` <- `organSystem`
      }
      if (!is.null(`reliabilityScore`)) {
        if (!(is.character(`reliabilityScore`) && length(`reliabilityScore`) == 1)) {
          stop(paste("Error! Invalid data for `reliabilityScore`. Must be a string:", `reliabilityScore`))
        }
        self$`reliabilityScore` <- `reliabilityScore`
      }
      if (!is.null(`chemicalForm`)) {
        if (!(is.character(`chemicalForm`) && length(`chemicalForm`) == 1)) {
          stop(paste("Error! Invalid data for `chemicalForm`. Must be a string:", `chemicalForm`))
        }
        self$`chemicalForm` <- `chemicalForm`
      }
      if (!is.null(`applicationSite`)) {
        if (!(is.character(`applicationSite`) && length(`applicationSite`) == 1)) {
          stop(paste("Error! Invalid data for `applicationSite`. Must be a string:", `applicationSite`))
        }
        self$`applicationSite` <- `applicationSite`
      }
      if (!is.null(`skinPreparation`)) {
        if (!(is.character(`skinPreparation`) && length(`skinPreparation`) == 1)) {
          stop(paste("Error! Invalid data for `skinPreparation`. Must be a string:", `skinPreparation`))
        }
        self$`skinPreparation` <- `skinPreparation`
      }
      if (!is.null(`clippedFur`)) {
        if (!(is.character(`clippedFur`) && length(`clippedFur`) == 1)) {
          stop(paste("Error! Invalid data for `clippedFur`. Must be a string:", `clippedFur`))
        }
        self$`clippedFur` <- `clippedFur`
      }
      if (!is.null(`coverageArea`)) {
        if (!(is.character(`coverageArea`) && length(`coverageArea`) == 1)) {
          stop(paste("Error! Invalid data for `coverageArea`. Must be a string:", `coverageArea`))
        }
        self$`coverageArea` <- `coverageArea`
      }
      if (!is.null(`coverageAreaUnits`)) {
        if (!(is.character(`coverageAreaUnits`) && length(`coverageAreaUnits`) == 1)) {
          stop(paste("Error! Invalid data for `coverageAreaUnits`. Must be a string:", `coverageAreaUnits`))
        }
        self$`coverageAreaUnits` <- `coverageAreaUnits`
      }
      if (!is.null(`appliedDose`)) {
        if (!(is.character(`appliedDose`) && length(`appliedDose`) == 1)) {
          stop(paste("Error! Invalid data for `appliedDose`. Must be a string:", `appliedDose`))
        }
        self$`appliedDose` <- `appliedDose`
      }
      if (!is.null(`appliedDoseUnits`)) {
        if (!(is.character(`appliedDoseUnits`) && length(`appliedDoseUnits`) == 1)) {
          stop(paste("Error! Invalid data for `appliedDoseUnits`. Must be a string:", `appliedDoseUnits`))
        }
        self$`appliedDoseUnits` <- `appliedDoseUnits`
      }
      if (!is.null(`concentration`)) {
        if (!(is.character(`concentration`) && length(`concentration`) == 1)) {
          stop(paste("Error! Invalid data for `concentration`. Must be a string:", `concentration`))
        }
        self$`concentration` <- `concentration`
      }
      if (!is.null(`concentrationUnits`)) {
        if (!(is.character(`concentrationUnits`) && length(`concentrationUnits`) == 1)) {
          stop(paste("Error! Invalid data for `concentrationUnits`. Must be a string:", `concentrationUnits`))
        }
        self$`concentrationUnits` <- `concentrationUnits`
      }
      if (!is.null(`exposureDurationPerApplication`)) {
        if (!(is.character(`exposureDurationPerApplication`) && length(`exposureDurationPerApplication`) == 1)) {
          stop(paste("Error! Invalid data for `exposureDurationPerApplication`. Must be a string:", `exposureDurationPerApplication`))
        }
        self$`exposureDurationPerApplication` <- `exposureDurationPerApplication`
      }
      if (!is.null(`exposureDurationPerApplicationUnits`)) {
        if (!(is.character(`exposureDurationPerApplicationUnits`) && length(`exposureDurationPerApplicationUnits`) == 1)) {
          stop(paste("Error! Invalid data for `exposureDurationPerApplicationUnits`. Must be a string:", `exposureDurationPerApplicationUnits`))
        }
        self$`exposureDurationPerApplicationUnits` <- `exposureDurationPerApplicationUnits`
      }
      if (!is.null(`chemicalPhase`)) {
        if (!(is.character(`chemicalPhase`) && length(`chemicalPhase`) == 1)) {
          stop(paste("Error! Invalid data for `chemicalPhase`. Must be a string:", `chemicalPhase`))
        }
        self$`chemicalPhase` <- `chemicalPhase`
      }
      if (!is.null(`particleDiameter`)) {
        if (!(is.character(`particleDiameter`) && length(`particleDiameter`) == 1)) {
          stop(paste("Error! Invalid data for `particleDiameter`. Must be a string:", `particleDiameter`))
        }
        self$`particleDiameter` <- `particleDiameter`
      }
      if (!is.null(`particleDiameterUnits`)) {
        if (!(is.character(`particleDiameterUnits`) && length(`particleDiameterUnits`) == 1)) {
          stop(paste("Error! Invalid data for `particleDiameterUnits`. Must be a string:", `particleDiameterUnits`))
        }
        self$`particleDiameterUnits` <- `particleDiameterUnits`
      }
      if (!is.null(`injectionSite`)) {
        if (!(is.character(`injectionSite`) && length(`injectionSite`) == 1)) {
          stop(paste("Error! Invalid data for `injectionSite`. Must be a string:", `injectionSite`))
        }
        self$`injectionSite` <- `injectionSite`
      }
      if (!is.null(`injectionVolume`)) {
        if (!(is.character(`injectionVolume`) && length(`injectionVolume`) == 1)) {
          stop(paste("Error! Invalid data for `injectionVolume`. Must be a string:", `injectionVolume`))
        }
        self$`injectionVolume` <- `injectionVolume`
      }
      if (!is.null(`injectionVolumeUnits`)) {
        if (!(is.character(`injectionVolumeUnits`) && length(`injectionVolumeUnits`) == 1)) {
          stop(paste("Error! Invalid data for `injectionVolumeUnits`. Must be a string:", `injectionVolumeUnits`))
        }
        self$`injectionVolumeUnits` <- `injectionVolumeUnits`
      }
      if (!is.null(`assayFamily`)) {
        if (!(is.character(`assayFamily`) && length(`assayFamily`) == 1)) {
          stop(paste("Error! Invalid data for `assayFamily`. Must be a string:", `assayFamily`))
        }
        self$`assayFamily` <- `assayFamily`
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
    #' @return AssessmentCancerPotencyInVivo as a base R list.
    #' @examples
    #' # convert array of AssessmentCancerPotencyInVivo (x) to a data frame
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
    #' Convert AssessmentCancerPotencyInVivo to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      AssessmentCancerPotencyInVivoObject <- list()
      if (!is.null(self$`source`)) {
        AssessmentCancerPotencyInVivoObject[["source"]] <-
          self$`source`
      }
      if (!is.null(self$`subSource`)) {
        AssessmentCancerPotencyInVivoObject[["subSource"]] <-
          self$`subSource`
      }
      if (!is.null(self$`responseType`)) {
        AssessmentCancerPotencyInVivoObject[["responseType"]] <-
          self$`responseType`
      }
      if (!is.null(self$`responseTypeModifier`)) {
        AssessmentCancerPotencyInVivoObject[["responseTypeModifier"]] <-
          self$`responseTypeModifier`
      }
      if (!is.null(self$`responseTypeSupercategory`)) {
        AssessmentCancerPotencyInVivoObject[["responseTypeSupercategory"]] <-
          self$`responseTypeSupercategory`
      }
      if (!is.null(self$`responseQualifier`)) {
        AssessmentCancerPotencyInVivoObject[["responseQualifier"]] <-
          self$`responseQualifier`
      }
      if (!is.null(self$`responseValue`)) {
        AssessmentCancerPotencyInVivoObject[["responseValue"]] <-
          self$`responseValue`
      }
      if (!is.null(self$`responseUnits`)) {
        AssessmentCancerPotencyInVivoObject[["responseUnits"]] <-
          self$`responseUnits`
      }
      if (!is.null(self$`studyType`)) {
        AssessmentCancerPotencyInVivoObject[["studyType"]] <-
          self$`studyType`
      }
      if (!is.null(self$`durationClass`)) {
        AssessmentCancerPotencyInVivoObject[["durationClass"]] <-
          self$`durationClass`
      }
      if (!is.null(self$`durationValue`)) {
        AssessmentCancerPotencyInVivoObject[["durationValue"]] <-
          self$`durationValue`
      }
      if (!is.null(self$`durationUnits`)) {
        AssessmentCancerPotencyInVivoObject[["durationUnits"]] <-
          self$`durationUnits`
      }
      if (!is.null(self$`speciesCommon`)) {
        AssessmentCancerPotencyInVivoObject[["speciesCommon"]] <-
          self$`speciesCommon`
      }
      if (!is.null(self$`strain`)) {
        AssessmentCancerPotencyInVivoObject[["strain"]] <-
          self$`strain`
      }
      if (!is.null(self$`sex`)) {
        AssessmentCancerPotencyInVivoObject[["sex"]] <-
          self$`sex`
      }
      if (!is.null(self$`generation`)) {
        AssessmentCancerPotencyInVivoObject[["generation"]] <-
          self$`generation`
      }
      if (!is.null(self$`exposureRoute`)) {
        AssessmentCancerPotencyInVivoObject[["exposureRoute"]] <-
          self$`exposureRoute`
      }
      if (!is.null(self$`exposureMethod`)) {
        AssessmentCancerPotencyInVivoObject[["exposureMethod"]] <-
          self$`exposureMethod`
      }
      if (!is.null(self$`vehicle`)) {
        AssessmentCancerPotencyInVivoObject[["vehicle"]] <-
          self$`vehicle`
      }
      if (!is.null(self$`media`)) {
        AssessmentCancerPotencyInVivoObject[["media"]] <-
          self$`media`
      }
      if (!is.null(self$`toxicologicalEffect`)) {
        AssessmentCancerPotencyInVivoObject[["toxicologicalEffect"]] <-
          self$`toxicologicalEffect`
      }
      if (!is.null(self$`testType`)) {
        AssessmentCancerPotencyInVivoObject[["testType"]] <-
          self$`testType`
      }
      if (!is.null(self$`studyGroup`)) {
        AssessmentCancerPotencyInVivoObject[["studyGroup"]] <-
          self$`studyGroup`
      }
      if (!is.null(self$`citation`)) {
        AssessmentCancerPotencyInVivoObject[["citation"]] <-
          self$`citation`
      }
      if (!is.null(self$`doi`)) {
        AssessmentCancerPotencyInVivoObject[["doi"]] <-
          self$`doi`
      }
      if (!is.null(self$`testGuideline`)) {
        AssessmentCancerPotencyInVivoObject[["testGuideline"]] <-
          self$`testGuideline`
      }
      if (!is.null(self$`tamdbId`)) {
        AssessmentCancerPotencyInVivoObject[["tamdbId"]] <-
          self$`tamdbId`
      }
      if (!is.null(self$`sourceUrl`)) {
        AssessmentCancerPotencyInVivoObject[["sourceUrl"]] <-
          self$`sourceUrl`
      }
      if (!is.null(self$`subsourceUrl`)) {
        AssessmentCancerPotencyInVivoObject[["subsourceUrl"]] <-
          self$`subsourceUrl`
      }
      if (!is.null(self$`storedSourceRecord`)) {
        AssessmentCancerPotencyInVivoObject[["storedSourceRecord"]] <-
          self$`storedSourceRecord`
      }
      if (!is.null(self$`exposureAge`)) {
        AssessmentCancerPotencyInVivoObject[["exposureAge"]] <-
          self$`exposureAge`
      }
      if (!is.null(self$`exposureAgeUnits`)) {
        AssessmentCancerPotencyInVivoObject[["exposureAgeUnits"]] <-
          self$`exposureAgeUnits`
      }
      if (!is.null(self$`studyYear`)) {
        AssessmentCancerPotencyInVivoObject[["studyYear"]] <-
          self$`studyYear`
      }
      if (!is.null(self$`population`)) {
        AssessmentCancerPotencyInVivoObject[["population"]] <-
          self$`population`
      }
      if (!is.null(self$`keyFinding`)) {
        AssessmentCancerPotencyInVivoObject[["keyFinding"]] <-
          self$`keyFinding`
      }
      if (!is.null(self$`limitTest`)) {
        AssessmentCancerPotencyInVivoObject[["limitTest"]] <-
          self$`limitTest`
      }
      if (!is.null(self$`dosesTested`)) {
        AssessmentCancerPotencyInVivoObject[["dosesTested"]] <-
          self$`dosesTested`
      }
      if (!is.null(self$`doseFrequency`)) {
        AssessmentCancerPotencyInVivoObject[["doseFrequency"]] <-
          self$`doseFrequency`
      }
      if (!is.null(self$`numberIndividualsPerSexPerDose`)) {
        AssessmentCancerPotencyInVivoObject[["numberIndividualsPerSexPerDose"]] <-
          self$`numberIndividualsPerSexPerDose`
      }
      if (!is.null(self$`outcomeLifestage`)) {
        AssessmentCancerPotencyInVivoObject[["outcomeLifestage"]] <-
          self$`outcomeLifestage`
      }
      if (!is.null(self$`organSystem`)) {
        AssessmentCancerPotencyInVivoObject[["organSystem"]] <-
          self$`organSystem`
      }
      if (!is.null(self$`reliabilityScore`)) {
        AssessmentCancerPotencyInVivoObject[["reliabilityScore"]] <-
          self$`reliabilityScore`
      }
      if (!is.null(self$`chemicalForm`)) {
        AssessmentCancerPotencyInVivoObject[["chemicalForm"]] <-
          self$`chemicalForm`
      }
      if (!is.null(self$`applicationSite`)) {
        AssessmentCancerPotencyInVivoObject[["applicationSite"]] <-
          self$`applicationSite`
      }
      if (!is.null(self$`skinPreparation`)) {
        AssessmentCancerPotencyInVivoObject[["skinPreparation"]] <-
          self$`skinPreparation`
      }
      if (!is.null(self$`clippedFur`)) {
        AssessmentCancerPotencyInVivoObject[["clippedFur"]] <-
          self$`clippedFur`
      }
      if (!is.null(self$`coverageArea`)) {
        AssessmentCancerPotencyInVivoObject[["coverageArea"]] <-
          self$`coverageArea`
      }
      if (!is.null(self$`coverageAreaUnits`)) {
        AssessmentCancerPotencyInVivoObject[["coverageAreaUnits"]] <-
          self$`coverageAreaUnits`
      }
      if (!is.null(self$`appliedDose`)) {
        AssessmentCancerPotencyInVivoObject[["appliedDose"]] <-
          self$`appliedDose`
      }
      if (!is.null(self$`appliedDoseUnits`)) {
        AssessmentCancerPotencyInVivoObject[["appliedDoseUnits"]] <-
          self$`appliedDoseUnits`
      }
      if (!is.null(self$`concentration`)) {
        AssessmentCancerPotencyInVivoObject[["concentration"]] <-
          self$`concentration`
      }
      if (!is.null(self$`concentrationUnits`)) {
        AssessmentCancerPotencyInVivoObject[["concentrationUnits"]] <-
          self$`concentrationUnits`
      }
      if (!is.null(self$`exposureDurationPerApplication`)) {
        AssessmentCancerPotencyInVivoObject[["exposureDurationPerApplication"]] <-
          self$`exposureDurationPerApplication`
      }
      if (!is.null(self$`exposureDurationPerApplicationUnits`)) {
        AssessmentCancerPotencyInVivoObject[["exposureDurationPerApplicationUnits"]] <-
          self$`exposureDurationPerApplicationUnits`
      }
      if (!is.null(self$`chemicalPhase`)) {
        AssessmentCancerPotencyInVivoObject[["chemicalPhase"]] <-
          self$`chemicalPhase`
      }
      if (!is.null(self$`particleDiameter`)) {
        AssessmentCancerPotencyInVivoObject[["particleDiameter"]] <-
          self$`particleDiameter`
      }
      if (!is.null(self$`particleDiameterUnits`)) {
        AssessmentCancerPotencyInVivoObject[["particleDiameterUnits"]] <-
          self$`particleDiameterUnits`
      }
      if (!is.null(self$`injectionSite`)) {
        AssessmentCancerPotencyInVivoObject[["injectionSite"]] <-
          self$`injectionSite`
      }
      if (!is.null(self$`injectionVolume`)) {
        AssessmentCancerPotencyInVivoObject[["injectionVolume"]] <-
          self$`injectionVolume`
      }
      if (!is.null(self$`injectionVolumeUnits`)) {
        AssessmentCancerPotencyInVivoObject[["injectionVolumeUnits"]] <-
          self$`injectionVolumeUnits`
      }
      if (!is.null(self$`assayFamily`)) {
        AssessmentCancerPotencyInVivoObject[["assayFamily"]] <-
          self$`assayFamily`
      }
      return(AssessmentCancerPotencyInVivoObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of AssessmentCancerPotencyInVivo
    #'
    #' @param input_json the JSON input
    #' @return the instance of AssessmentCancerPotencyInVivo
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`source`)) {
        self$`source` <- this_object$`source`
      }
      if (!is.null(this_object$`subSource`)) {
        self$`subSource` <- this_object$`subSource`
      }
      if (!is.null(this_object$`responseType`)) {
        self$`responseType` <- this_object$`responseType`
      }
      if (!is.null(this_object$`responseTypeModifier`)) {
        self$`responseTypeModifier` <- this_object$`responseTypeModifier`
      }
      if (!is.null(this_object$`responseTypeSupercategory`)) {
        self$`responseTypeSupercategory` <- this_object$`responseTypeSupercategory`
      }
      if (!is.null(this_object$`responseQualifier`)) {
        self$`responseQualifier` <- this_object$`responseQualifier`
      }
      if (!is.null(this_object$`responseValue`)) {
        self$`responseValue` <- this_object$`responseValue`
      }
      if (!is.null(this_object$`responseUnits`)) {
        self$`responseUnits` <- this_object$`responseUnits`
      }
      if (!is.null(this_object$`studyType`)) {
        self$`studyType` <- this_object$`studyType`
      }
      if (!is.null(this_object$`durationClass`)) {
        self$`durationClass` <- this_object$`durationClass`
      }
      if (!is.null(this_object$`durationValue`)) {
        self$`durationValue` <- this_object$`durationValue`
      }
      if (!is.null(this_object$`durationUnits`)) {
        self$`durationUnits` <- this_object$`durationUnits`
      }
      if (!is.null(this_object$`speciesCommon`)) {
        self$`speciesCommon` <- this_object$`speciesCommon`
      }
      if (!is.null(this_object$`strain`)) {
        self$`strain` <- this_object$`strain`
      }
      if (!is.null(this_object$`sex`)) {
        self$`sex` <- this_object$`sex`
      }
      if (!is.null(this_object$`generation`)) {
        self$`generation` <- this_object$`generation`
      }
      if (!is.null(this_object$`exposureRoute`)) {
        self$`exposureRoute` <- this_object$`exposureRoute`
      }
      if (!is.null(this_object$`exposureMethod`)) {
        self$`exposureMethod` <- this_object$`exposureMethod`
      }
      if (!is.null(this_object$`vehicle`)) {
        self$`vehicle` <- this_object$`vehicle`
      }
      if (!is.null(this_object$`media`)) {
        self$`media` <- this_object$`media`
      }
      if (!is.null(this_object$`toxicologicalEffect`)) {
        self$`toxicologicalEffect` <- this_object$`toxicologicalEffect`
      }
      if (!is.null(this_object$`testType`)) {
        self$`testType` <- this_object$`testType`
      }
      if (!is.null(this_object$`studyGroup`)) {
        self$`studyGroup` <- this_object$`studyGroup`
      }
      if (!is.null(this_object$`citation`)) {
        self$`citation` <- this_object$`citation`
      }
      if (!is.null(this_object$`doi`)) {
        self$`doi` <- this_object$`doi`
      }
      if (!is.null(this_object$`testGuideline`)) {
        self$`testGuideline` <- this_object$`testGuideline`
      }
      if (!is.null(this_object$`tamdbId`)) {
        self$`tamdbId` <- this_object$`tamdbId`
      }
      if (!is.null(this_object$`sourceUrl`)) {
        self$`sourceUrl` <- this_object$`sourceUrl`
      }
      if (!is.null(this_object$`subsourceUrl`)) {
        self$`subsourceUrl` <- this_object$`subsourceUrl`
      }
      if (!is.null(this_object$`storedSourceRecord`)) {
        self$`storedSourceRecord` <- this_object$`storedSourceRecord`
      }
      if (!is.null(this_object$`exposureAge`)) {
        self$`exposureAge` <- this_object$`exposureAge`
      }
      if (!is.null(this_object$`exposureAgeUnits`)) {
        self$`exposureAgeUnits` <- this_object$`exposureAgeUnits`
      }
      if (!is.null(this_object$`studyYear`)) {
        self$`studyYear` <- this_object$`studyYear`
      }
      if (!is.null(this_object$`population`)) {
        self$`population` <- this_object$`population`
      }
      if (!is.null(this_object$`keyFinding`)) {
        self$`keyFinding` <- this_object$`keyFinding`
      }
      if (!is.null(this_object$`limitTest`)) {
        self$`limitTest` <- this_object$`limitTest`
      }
      if (!is.null(this_object$`dosesTested`)) {
        self$`dosesTested` <- this_object$`dosesTested`
      }
      if (!is.null(this_object$`doseFrequency`)) {
        self$`doseFrequency` <- this_object$`doseFrequency`
      }
      if (!is.null(this_object$`numberIndividualsPerSexPerDose`)) {
        self$`numberIndividualsPerSexPerDose` <- this_object$`numberIndividualsPerSexPerDose`
      }
      if (!is.null(this_object$`outcomeLifestage`)) {
        self$`outcomeLifestage` <- this_object$`outcomeLifestage`
      }
      if (!is.null(this_object$`organSystem`)) {
        self$`organSystem` <- this_object$`organSystem`
      }
      if (!is.null(this_object$`reliabilityScore`)) {
        self$`reliabilityScore` <- this_object$`reliabilityScore`
      }
      if (!is.null(this_object$`chemicalForm`)) {
        self$`chemicalForm` <- this_object$`chemicalForm`
      }
      if (!is.null(this_object$`applicationSite`)) {
        self$`applicationSite` <- this_object$`applicationSite`
      }
      if (!is.null(this_object$`skinPreparation`)) {
        self$`skinPreparation` <- this_object$`skinPreparation`
      }
      if (!is.null(this_object$`clippedFur`)) {
        self$`clippedFur` <- this_object$`clippedFur`
      }
      if (!is.null(this_object$`coverageArea`)) {
        self$`coverageArea` <- this_object$`coverageArea`
      }
      if (!is.null(this_object$`coverageAreaUnits`)) {
        self$`coverageAreaUnits` <- this_object$`coverageAreaUnits`
      }
      if (!is.null(this_object$`appliedDose`)) {
        self$`appliedDose` <- this_object$`appliedDose`
      }
      if (!is.null(this_object$`appliedDoseUnits`)) {
        self$`appliedDoseUnits` <- this_object$`appliedDoseUnits`
      }
      if (!is.null(this_object$`concentration`)) {
        self$`concentration` <- this_object$`concentration`
      }
      if (!is.null(this_object$`concentrationUnits`)) {
        self$`concentrationUnits` <- this_object$`concentrationUnits`
      }
      if (!is.null(this_object$`exposureDurationPerApplication`)) {
        self$`exposureDurationPerApplication` <- this_object$`exposureDurationPerApplication`
      }
      if (!is.null(this_object$`exposureDurationPerApplicationUnits`)) {
        self$`exposureDurationPerApplicationUnits` <- this_object$`exposureDurationPerApplicationUnits`
      }
      if (!is.null(this_object$`chemicalPhase`)) {
        self$`chemicalPhase` <- this_object$`chemicalPhase`
      }
      if (!is.null(this_object$`particleDiameter`)) {
        self$`particleDiameter` <- this_object$`particleDiameter`
      }
      if (!is.null(this_object$`particleDiameterUnits`)) {
        self$`particleDiameterUnits` <- this_object$`particleDiameterUnits`
      }
      if (!is.null(this_object$`injectionSite`)) {
        self$`injectionSite` <- this_object$`injectionSite`
      }
      if (!is.null(this_object$`injectionVolume`)) {
        self$`injectionVolume` <- this_object$`injectionVolume`
      }
      if (!is.null(this_object$`injectionVolumeUnits`)) {
        self$`injectionVolumeUnits` <- this_object$`injectionVolumeUnits`
      }
      if (!is.null(this_object$`assayFamily`)) {
        self$`assayFamily` <- this_object$`assayFamily`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return AssessmentCancerPotencyInVivo in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of AssessmentCancerPotencyInVivo
    #'
    #' @param input_json the JSON input
    #' @return the instance of AssessmentCancerPotencyInVivo
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`source` <- this_object$`source`
      self$`subSource` <- this_object$`subSource`
      self$`responseType` <- this_object$`responseType`
      self$`responseTypeModifier` <- this_object$`responseTypeModifier`
      self$`responseTypeSupercategory` <- this_object$`responseTypeSupercategory`
      self$`responseQualifier` <- this_object$`responseQualifier`
      self$`responseValue` <- this_object$`responseValue`
      self$`responseUnits` <- this_object$`responseUnits`
      self$`studyType` <- this_object$`studyType`
      self$`durationClass` <- this_object$`durationClass`
      self$`durationValue` <- this_object$`durationValue`
      self$`durationUnits` <- this_object$`durationUnits`
      self$`speciesCommon` <- this_object$`speciesCommon`
      self$`strain` <- this_object$`strain`
      self$`sex` <- this_object$`sex`
      self$`generation` <- this_object$`generation`
      self$`exposureRoute` <- this_object$`exposureRoute`
      self$`exposureMethod` <- this_object$`exposureMethod`
      self$`vehicle` <- this_object$`vehicle`
      self$`media` <- this_object$`media`
      self$`toxicologicalEffect` <- this_object$`toxicologicalEffect`
      self$`testType` <- this_object$`testType`
      self$`studyGroup` <- this_object$`studyGroup`
      self$`citation` <- this_object$`citation`
      self$`doi` <- this_object$`doi`
      self$`testGuideline` <- this_object$`testGuideline`
      self$`tamdbId` <- this_object$`tamdbId`
      self$`sourceUrl` <- this_object$`sourceUrl`
      self$`subsourceUrl` <- this_object$`subsourceUrl`
      self$`storedSourceRecord` <- this_object$`storedSourceRecord`
      self$`exposureAge` <- this_object$`exposureAge`
      self$`exposureAgeUnits` <- this_object$`exposureAgeUnits`
      self$`studyYear` <- this_object$`studyYear`
      self$`population` <- this_object$`population`
      self$`keyFinding` <- this_object$`keyFinding`
      self$`limitTest` <- this_object$`limitTest`
      self$`dosesTested` <- this_object$`dosesTested`
      self$`doseFrequency` <- this_object$`doseFrequency`
      self$`numberIndividualsPerSexPerDose` <- this_object$`numberIndividualsPerSexPerDose`
      self$`outcomeLifestage` <- this_object$`outcomeLifestage`
      self$`organSystem` <- this_object$`organSystem`
      self$`reliabilityScore` <- this_object$`reliabilityScore`
      self$`chemicalForm` <- this_object$`chemicalForm`
      self$`applicationSite` <- this_object$`applicationSite`
      self$`skinPreparation` <- this_object$`skinPreparation`
      self$`clippedFur` <- this_object$`clippedFur`
      self$`coverageArea` <- this_object$`coverageArea`
      self$`coverageAreaUnits` <- this_object$`coverageAreaUnits`
      self$`appliedDose` <- this_object$`appliedDose`
      self$`appliedDoseUnits` <- this_object$`appliedDoseUnits`
      self$`concentration` <- this_object$`concentration`
      self$`concentrationUnits` <- this_object$`concentrationUnits`
      self$`exposureDurationPerApplication` <- this_object$`exposureDurationPerApplication`
      self$`exposureDurationPerApplicationUnits` <- this_object$`exposureDurationPerApplicationUnits`
      self$`chemicalPhase` <- this_object$`chemicalPhase`
      self$`particleDiameter` <- this_object$`particleDiameter`
      self$`particleDiameterUnits` <- this_object$`particleDiameterUnits`
      self$`injectionSite` <- this_object$`injectionSite`
      self$`injectionVolume` <- this_object$`injectionVolume`
      self$`injectionVolumeUnits` <- this_object$`injectionVolumeUnits`
      self$`assayFamily` <- this_object$`assayFamily`
      self
    },

    #' @description
    #' Validate JSON input with respect to AssessmentCancerPotencyInVivo and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of AssessmentCancerPotencyInVivo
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
# AssessmentCancerPotencyInVivo$unlock()
#
## Below is an example to define the print function
# AssessmentCancerPotencyInVivo$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# AssessmentCancerPotencyInVivo$lock()

