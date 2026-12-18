import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";

/** Full hazard assessment projection */
export type AssessmentDetail = {
  /** Autoincrement unique record identifier column */
  id: number;
  /** Date when data was exported from database version */
  exportDate: Date;
  /** Database version */
  dataVersion: string;
  /** DSSTox generic substance ID */
  dtxsid: string;
  /** Chemical Insights Unique Chemical ID */
  cichemId: string;
  /** Originator of source data */
  source?: string | null;
  /** Originator subgroup of source data */
  subSource?: string | null;
  /** TBD */
  assessmentValueNameFull?: string | null;
  /** Effect level type */
  assessmentValueNameAbbreviated?: string | null;
  /** Effect level subtype */
  assessmentValueDetails?: string | null;
  /** Adjustment applied to the assessment value name */
  assessmentValueNameAdjustment?: string | null;
  /** Category of the assessment value name */
  assessmentValueNameCategory?: string | null;
  /** TBD */
  assessmentValueType?: string | null;
  /** Numeric value of the record, corresponding to the toxval_type */
  assessmentValue?: number | null;
  /** Units of the numeric value */
  assessmentUnits?: string | null;
  /** Numeric length of exposure duration */
  durationValue?: number | null;
  /** Units of the numeric exposure duration */
  durationUnits?: string | null;
  /** Exposure duration expressed in days */
  durationDays?: number | null;
  /** Exposure route to the test chemical */
  exposureRoute?: string | null;
  /** Test chemical vehicle */
  media?: string | null;
  /**
   * A group of records within a source that are from the same study, based on study parameters like
   * chemical identifiers, study type, exposure, study duration, and reference information
   */
  studyGroup?: string | null;
  /** Long form of the reference */
  citation?: string | null;
  /** The reference Digital Object Identifier */
  doi?: string | null;
  /** Report year */
  reportYear?: string | null;
  /** Unique identifier for a record based on select record field values */
  sourceHash?: string | null;
  /** URL for the source */
  sourceUrl?: string | null;
  /** URL for the subsource */
  subsourceUrl?: string | null;
  /** Clowder document link */
  storedSourceRecord?: string | null;
  /**
   * Tag for if the document is where the record was extracted (various) or an additional reference
   * document ("origin")
   */
  recordSourceLevel?: string | null;
  /** The year in which the observation was made */
  studyYear?: string | null;
  /** TBD */
  population?: string | null;
  /** TBD */
  totalUncertaintyFactor?: string | null;
  /** PubMed identifier */
  pmid?: string | null;
  /** Study category based on exposure duration */
  studyType?: string | null;
  /** Autoincremented database identifier for the assessment record in TAMDB */
  tamdbId?: number | null;
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const assessmentDetailSchema: Schema<AssessmentDetail> = s.object<AssessmentDetail>(
  {
    id: s.int(),
    exportDate: s.dateTime(),
    dataVersion: s.string(),
    dtxsid: s.string(),
    cichemId: s.string(),
    source: s.optionalNullable(s.string()),
    subSource: s.optionalNullable(s.string()),
    assessmentValueNameFull: s.optionalNullable(s.string()),
    assessmentValueNameAbbreviated: s.optionalNullable(s.string()),
    assessmentValueDetails: s.optionalNullable(s.string()),
    assessmentValueNameAdjustment: s.optionalNullable(s.string()),
    assessmentValueNameCategory: s.optionalNullable(s.string()),
    assessmentValueType: s.optionalNullable(s.string()),
    assessmentValue: s.optionalNullable(s.float64()),
    assessmentUnits: s.optionalNullable(s.string()),
    durationValue: s.optionalNullable(s.float64()),
    durationUnits: s.optionalNullable(s.string()),
    durationDays: s.optionalNullable(s.float64()),
    exposureRoute: s.optionalNullable(s.string()),
    media: s.optionalNullable(s.string()),
    studyGroup: s.optionalNullable(s.string()),
    citation: s.optionalNullable(s.string()),
    doi: s.optionalNullable(s.string()),
    reportYear: s.optionalNullable(s.string()),
    sourceHash: s.optionalNullable(s.string()),
    sourceUrl: s.optionalNullable(s.string()),
    subsourceUrl: s.optionalNullable(s.string()),
    storedSourceRecord: s.optionalNullable(s.string()),
    recordSourceLevel: s.optionalNullable(s.string()),
    studyYear: s.optionalNullable(s.string()),
    population: s.optionalNullable(s.string()),
    totalUncertaintyFactor: s.optionalNullable(s.string()),
    pmid: s.optionalNullable(s.string()),
    studyType: s.optionalNullable(s.string()),
    tamdbId: s.optionalNullable(s.int()),
  },
  { additionalProperties: s.json() },
);
