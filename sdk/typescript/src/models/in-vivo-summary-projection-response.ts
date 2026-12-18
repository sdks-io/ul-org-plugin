import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/**
 * In vivo summary record - filtered projection (human, dose-response, endocrine-screening,
 * mortality-response)
 */
export type InVivoSummaryProjectionResponse = {
  /** Date when data was exported from database version */
  exportDate: Date;
  /** Database version */
  dataVersion: string;
  /** DSSTox generic substance ID */
  dtxsid: string;
  /** Originator of source data */
  source?: string | null;
  /** Originator subgroup of source data */
  subSource?: string | null;
  /** Effect level type */
  responseType?: string | null;
  /** Effect level subtype */
  responseTypeModifier?: string | null;
  /** Categorization of effect level type */
  responseTypeSupercategory?: string | null;
  /** Qualifier on the numeric value */
  responseQualifier?: string | null;
  /** Numeric value of the record, corresponding to the toxval_type */
  responseValue?: number | null;
  /** Units of the numeric value */
  responseUnits?: string | null;
  /** Study category based on exposure duration */
  studyType?: string | null;
  /** Categorical description of exposure duration */
  durationClass?: string | null;
  /** Numeric length of exposure duration */
  durationValue?: number | null;
  /** Units of the numeric exposure duration */
  durationUnits?: string | null;
  /** Common name of the studied species */
  speciesCommon?: string | null;
  /** Strain of the studied species */
  strain?: string | null;
  /** Sex of the studied species */
  sex?: string | null;
  /** Generation in which the observation was made */
  generation?: string | null;
  /** Lifestage in which the observation was made */
  exposureLifestage?: string | null;
  /** Exposure route to the test chemical */
  exposureRoute?: string | null;
  /** Method through which test chemical exposure occurred */
  exposureMethod?: string | null;
  /** Form or vehicle of test chemical exposure */
  vehicle?: string | null;
  /** Test chemical vehicle */
  media?: string | null;
  /** Treatment-related effect observed within the study group */
  toxicologicalEffect?: string | null;
  /**
   * A flag of whether the record represents data from an experimental study for the test chemical
   */
  testType?: string | null;
  /** A group of records within a source from the same study */
  studyGroup?: string | null;
  /** Long form of the reference */
  citation?: string | null;
  /** The reference Digital Object Identifier */
  doi?: string | null;
  /** Report year */
  reportYear?: string | null;
  /** Study guideline reported by the data source for the record */
  testGuideline?: string | null;
  /** Unique identifier for a record based on select record field values */
  sourceHash?: string | null;
  /** URL for the source */
  sourceUrl?: string | null;
  /** URL for the subsource */
  subsourceUrl?: string | null;
  /** Clowder document link */
  storedSourceRecord?: string | null;
  /**
   * Tag for if the document is where the record was extracted or an additional reference document
   */
  recordSourceLevel?: string | null;
  /** Age at exposure (informational) */
  exposureAge?: string | null;
  /** Units of exposure age (informational) */
  exposureAgeUnits?: string | null;
  /** The year in which the observation was made */
  studyYear?: string | null;
  /** Study population (informational) */
  population?: string | null;
  /** Key finding (informational) */
  keyFinding?: string | null;
  /** Limit test indicator (informational) */
  limitTest?: string | null;
  /** Doses tested (informational) */
  dosesTested?: string | null;
  /** Dose frequency (informational) */
  doseFrequency?: string | null;
  /** Number of individuals per sex per dose (informational) */
  numberIndividualsPerSexPerDose?: string | null;
  /** Outcome lifestage (informational) */
  outcomeLifestage?: string | null;
  /** Organ system (informational) */
  organSystem?: string | null;
  /** Reliability score (informational) */
  reliabilityScore?: string | null;
  /** Chemical form (informational) */
  chemicalForm?: string | null;
  /** Application site (informational) */
  applicationSite?: string | null;
  /** Skin preparation (informational) */
  skinPreparation?: string | null;
  /** Clipped fur (informational) */
  clippedFur?: string | null;
  /** Coverage area (informational) */
  coverageArea?: string | null;
  /** Coverage area units (informational) */
  coverageAreaUnits?: string | null;
  /** Applied dose (informational) */
  appliedDose?: string | null;
  /** Applied dose units (informational) */
  appliedDoseUnits?: string | null;
  /** Concentration (informational) */
  concentration?: string | null;
  /** Concentration units (informational) */
  concentrationUnits?: string | null;
  /** Exposure duration per application (informational) */
  exposureDurationPerApplication?: string | null;
  /** Exposure duration per application units (informational) */
  exposureDurationPerApplicationUnits?: string | null;
  /** Chemical phase (informational) */
  chemicalPhase?: string | null;
  /** Particle diameter (informational) */
  particleDiameter?: string | null;
  /** Particle diameter units (informational) */
  particleDiameterUnits?: string | null;
  /** Injection site (informational) */
  injectionSite?: string | null;
  /** Injection volume (informational) */
  injectionVolume?: string | null;
  /** Injection volume units (informational) */
  injectionVolumeUnits?: string | null;
  /** Autoincrement unique record identifier column */
  id: number;
  /** Chemical Insights Unique Chemical ID */
  cichemId: string;
  /** Autoincremented database identifier for a unique ToxValDB (tamdb) record */
  tamdbId?: number | null;
  /** Assay family classification */
  assayFamily?: string | null;
  /** Adjustment applied to the response type classification */
  responseTypeAdjustment?: string | null;
  /** Category of the response type */
  responseTypeCategory?: string | null;
  /** Exposure duration expressed in days */
  durationDays?: number | null;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const inVivoSummaryProjectionResponseSchema: Schema<InVivoSummaryProjectionResponse> =
  s.object<InVivoSummaryProjectionResponse>(
    {
      exportDate: s.dateTime(),
      dataVersion: s.string(),
      dtxsid: s.string(),
      source: s.optionalNullable(s.string()),
      subSource: s.optionalNullable(s.string()),
      responseType: s.optionalNullable(s.string()),
      responseTypeModifier: s.optionalNullable(s.string()),
      responseTypeSupercategory: s.optionalNullable(s.string()),
      responseQualifier: s.optionalNullable(s.string()),
      responseValue: s.optionalNullable(s.float64()),
      responseUnits: s.optionalNullable(s.string()),
      studyType: s.optionalNullable(s.string()),
      durationClass: s.optionalNullable(s.string()),
      durationValue: s.optionalNullable(s.float64()),
      durationUnits: s.optionalNullable(s.string()),
      speciesCommon: s.optionalNullable(s.string()),
      strain: s.optionalNullable(s.string()),
      sex: s.optionalNullable(s.string()),
      generation: s.optionalNullable(s.string()),
      exposureLifestage: s.optionalNullable(s.string()),
      exposureRoute: s.optionalNullable(s.string()),
      exposureMethod: s.optionalNullable(s.string()),
      vehicle: s.optionalNullable(s.string()),
      media: s.optionalNullable(s.string()),
      toxicologicalEffect: s.optionalNullable(s.string()),
      testType: s.optionalNullable(s.string()),
      studyGroup: s.optionalNullable(s.string()),
      citation: s.optionalNullable(s.string()),
      doi: s.optionalNullable(s.string()),
      reportYear: s.optionalNullable(s.string()),
      testGuideline: s.optionalNullable(s.string()),
      sourceHash: s.optionalNullable(s.string()),
      sourceUrl: s.optionalNullable(s.string()),
      subsourceUrl: s.optionalNullable(s.string()),
      storedSourceRecord: s.optionalNullable(s.string()),
      recordSourceLevel: s.optionalNullable(s.string()),
      exposureAge: s.optionalNullable(s.string()),
      exposureAgeUnits: s.optionalNullable(s.string()),
      studyYear: s.optionalNullable(s.string()),
      population: s.optionalNullable(s.string()),
      keyFinding: s.optionalNullable(s.string()),
      limitTest: s.optionalNullable(s.string()),
      dosesTested: s.optionalNullable(s.string()),
      doseFrequency: s.optionalNullable(s.string()),
      numberIndividualsPerSexPerDose: s.optionalNullable(s.string()),
      outcomeLifestage: s.optionalNullable(s.string()),
      organSystem: s.optionalNullable(s.string()),
      reliabilityScore: s.optionalNullable(s.string()),
      chemicalForm: s.optionalNullable(s.string()),
      applicationSite: s.optionalNullable(s.string()),
      skinPreparation: s.optionalNullable(s.string()),
      clippedFur: s.optionalNullable(s.string()),
      coverageArea: s.optionalNullable(s.string()),
      coverageAreaUnits: s.optionalNullable(s.string()),
      appliedDose: s.optionalNullable(s.string()),
      appliedDoseUnits: s.optionalNullable(s.string()),
      concentration: s.optionalNullable(s.string()),
      concentrationUnits: s.optionalNullable(s.string()),
      exposureDurationPerApplication: s.optionalNullable(s.string()),
      exposureDurationPerApplicationUnits: s.optionalNullable(s.string()),
      chemicalPhase: s.optionalNullable(s.string()),
      particleDiameter: s.optionalNullable(s.string()),
      particleDiameterUnits: s.optionalNullable(s.string()),
      injectionSite: s.optionalNullable(s.string()),
      injectionVolume: s.optionalNullable(s.string()),
      injectionVolumeUnits: s.optionalNullable(s.string()),
      id: s.int(),
      cichemId: s.string(),
      tamdbId: s.optionalNullable(s.int()),
      assayFamily: s.optionalNullable(s.string()),
      responseTypeAdjustment: s.optionalNullable(s.string()),
      responseTypeCategory: s.optionalNullable(s.string()),
      durationDays: s.optionalNullable(s.float64()),
    },
    { additionalProperties: s.json() },
  );
