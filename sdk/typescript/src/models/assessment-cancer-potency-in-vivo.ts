import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** In vivo summary record derived from a cancer potency assessment */
export type AssessmentCancerPotencyInVivo = {
  /** Originator of source data */
  source?: string;
  /** Originator subgroup of source data */
  subSource?: string;
  /** Effect level type */
  responseType?: string;
  /** Effect level subtype */
  responseTypeModifier?: string;
  /** Categorization of effect level type */
  responseTypeSupercategory?: string;
  /** Qualifier on the numeric value */
  responseQualifier?: string;
  /** Numeric value of the in vivo record */
  responseValue?: number;
  /** Units of the numeric value */
  responseUnits?: string;
  /** Study category based on exposure duration */
  studyType?: string;
  /** Categorical description of exposure duration */
  durationClass?: string;
  /** Numeric length of exposure duration */
  durationValue?: number;
  /** Units of the numeric exposure duration */
  durationUnits?: string;
  /** Common name of the studied species */
  speciesCommon?: string;
  /** Strain of the studied species */
  strain?: string;
  /** Sex of the studied species */
  sex?: string;
  /** Generation in which the observation was made */
  generation?: string;
  /** Exposure route to the test chemical */
  exposureRoute?: string;
  /** Method through which test chemical exposure occurred */
  exposureMethod?: string;
  /** Form or vehicle of test chemical exposure */
  vehicle?: string;
  /** Test chemical vehicle */
  media?: string;
  /** Treatment-related effect observed within the study group */
  toxicologicalEffect?: string;
  /** A flag of whether the record represents data from an experimental study */
  testType?: string;
  /** A group of records within a source that are from the same study */
  studyGroup?: string;
  /** Long form of the reference */
  citation?: string;
  /** The reference Digital Object Identifier */
  doi?: string;
  /** Study guideline reported by the data source for the record */
  testGuideline?: string;
  /** Autoincremented database identifier for a unique ToxValDB record */
  tamdbId?: number;
  /** URL for the source */
  sourceUrl?: string;
  /** URL for the subsource */
  subsourceUrl?: string;
  /** Clowder document link */
  storedSourceRecord?: string;
  /** Age at exposure */
  exposureAge?: string;
  /** Units of the exposure age */
  exposureAgeUnits?: string;
  /** The year in which the observation was made */
  studyYear?: string;
  /** Population */
  population?: string;
  /** Key finding */
  keyFinding?: string;
  /** Limit test flag */
  limitTest?: string;
  /** Doses tested */
  dosesTested?: string;
  /** Dose frequency */
  doseFrequency?: string;
  /** Number of individuals per sex per dose */
  numberIndividualsPerSexPerDose?: string;
  /** Outcome lifestage */
  outcomeLifestage?: string;
  /** Organ system */
  organSystem?: string;
  /** Reliability score */
  reliabilityScore?: string;
  /** Chemical form */
  chemicalForm?: string;
  /** Application site */
  applicationSite?: string;
  /** Skin preparation */
  skinPreparation?: string;
  /** Clipped fur flag */
  clippedFur?: string;
  /** Coverage area */
  coverageArea?: string;
  /** Units of the coverage area */
  coverageAreaUnits?: string;
  /** Applied dose */
  appliedDose?: string;
  /** Units of the applied dose */
  appliedDoseUnits?: string;
  /** Concentration */
  concentration?: string;
  /** Units of the concentration */
  concentrationUnits?: string;
  /** Exposure duration per application */
  exposureDurationPerApplication?: string;
  /** Units of the exposure duration per application */
  exposureDurationPerApplicationUnits?: string;
  /** Chemical phase */
  chemicalPhase?: string;
  /** Particle diameter */
  particleDiameter?: string;
  /** Units of the particle diameter */
  particleDiameterUnits?: string;
  /** Injection site */
  injectionSite?: string;
  /** Injection volume */
  injectionVolume?: string;
  /** Units of the injection volume */
  injectionVolumeUnits?: string;
  /** Assay family */
  assayFamily?: string;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const assessmentCancerPotencyInVivoSchema: Schema<AssessmentCancerPotencyInVivo> =
  s.object<AssessmentCancerPotencyInVivo>(
    {
      source: s.optional(s.string()),
      subSource: s.optional(s.string()),
      responseType: s.optional(s.string()),
      responseTypeModifier: s.optional(s.string()),
      responseTypeSupercategory: s.optional(s.string()),
      responseQualifier: s.optional(s.string()),
      responseValue: s.optional(s.float64()),
      responseUnits: s.optional(s.string()),
      studyType: s.optional(s.string()),
      durationClass: s.optional(s.string()),
      durationValue: s.optional(s.float64()),
      durationUnits: s.optional(s.string()),
      speciesCommon: s.optional(s.string()),
      strain: s.optional(s.string()),
      sex: s.optional(s.string()),
      generation: s.optional(s.string()),
      exposureRoute: s.optional(s.string()),
      exposureMethod: s.optional(s.string()),
      vehicle: s.optional(s.string()),
      media: s.optional(s.string()),
      toxicologicalEffect: s.optional(s.string()),
      testType: s.optional(s.string()),
      studyGroup: s.optional(s.string()),
      citation: s.optional(s.string()),
      doi: s.optional(s.string()),
      testGuideline: s.optional(s.string()),
      tamdbId: s.optional(s.int()),
      sourceUrl: s.optional(s.string()),
      subsourceUrl: s.optional(s.string()),
      storedSourceRecord: s.optional(s.string()),
      exposureAge: s.optional(s.string()),
      exposureAgeUnits: s.optional(s.string()),
      studyYear: s.optional(s.string()),
      population: s.optional(s.string()),
      keyFinding: s.optional(s.string()),
      limitTest: s.optional(s.string()),
      dosesTested: s.optional(s.string()),
      doseFrequency: s.optional(s.string()),
      numberIndividualsPerSexPerDose: s.optional(s.string()),
      outcomeLifestage: s.optional(s.string()),
      organSystem: s.optional(s.string()),
      reliabilityScore: s.optional(s.string()),
      chemicalForm: s.optional(s.string()),
      applicationSite: s.optional(s.string()),
      skinPreparation: s.optional(s.string()),
      clippedFur: s.optional(s.string()),
      coverageArea: s.optional(s.string()),
      coverageAreaUnits: s.optional(s.string()),
      appliedDose: s.optional(s.string()),
      appliedDoseUnits: s.optional(s.string()),
      concentration: s.optional(s.string()),
      concentrationUnits: s.optional(s.string()),
      exposureDurationPerApplication: s.optional(s.string()),
      exposureDurationPerApplicationUnits: s.optional(s.string()),
      chemicalPhase: s.optional(s.string()),
      particleDiameter: s.optional(s.string()),
      particleDiameterUnits: s.optional(s.string()),
      injectionSite: s.optional(s.string()),
      injectionVolume: s.optional(s.string()),
      injectionVolumeUnits: s.optional(s.string()),
      assayFamily: s.optional(s.string()),
    },
    { additionalProperties: s.json() },
  );
